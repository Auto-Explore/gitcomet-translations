"""The model providers the panel can use: over plain HTTPS, or through a CLI.

The tool is standard library only, so each provider is a small JSON-over-HTTPS
adapter rather than an SDK. A model in models.json names its provider, its
model id, its prices and the environment variable that holds its key, which
is always named *_API_KEY. The translate workflow passes each of those
secrets by name, and nothing else.

Run with --local, a model whose models.json entry has a "local" block uses the
command-line tool named there instead: `claude-code` (Claude Code) or `codex`
(Codex CLI). The tool asks each CLI how it is signed in first. Only a Claude
subscription or a ChatGPT sign-in counts nothing against the run cap; signed
in any other way, the call is billed to an API account, so it counts at the
model's API prices. A CLI runs with no tools, in an empty folder, with an
environment that carries no keys.

Every adapter takes a system prompt and a user prompt and returns the reply
text and the tokens used. The panel asks for JSON and parses the reply itself.
"""

from __future__ import annotations

import json
import os
import shutil
import subprocess
import tempfile
import time
import urllib.error
import urllib.request
from dataclasses import dataclass, field

DEFAULT_MAX_OUTPUT_TOKENS = 32000
# The CLIs bill the same companies as the APIs, so independence is by family.
FAMILY = {"claude-code": "anthropic", "codex": "openai"}


class ProviderError(Exception):
    pass


class ReplyError(ProviderError):
    """A model answered, but the answer cannot be used. The panel retries the
    batch instead of stopping the run."""


@dataclass
class Usage:
    input_tokens: int = 0
    output_tokens: int = 0


@dataclass
class Model:
    name: str
    provider: str
    model: str
    role: str
    secret: str
    effort: str | None = None
    input_usd_per_mtok: float = 0.0
    output_usd_per_mtok: float = 0.0
    max_output_tokens: int = DEFAULT_MAX_OUTPUT_TOKENS
    usage: Usage = field(default_factory=Usage)

    @property
    def cost_usd(self) -> float:
        return (self.usage.input_tokens * self.input_usd_per_mtok + self.usage.output_tokens * self.output_usd_per_mtok) / 1e6

    @property
    def family(self) -> str:
        return FAMILY.get(self.provider, self.provider)

    def worst_case_usd(self, prompt_chars: int) -> float:
        """The most one call can cost: a token for every two characters of
        prompt, which overestimates English, and the whole output allowance."""
        return (prompt_chars / 2 * self.input_usd_per_mtok + self.max_output_tokens * self.output_usd_per_mtok) / 1e6

    @classmethod
    def from_json(cls, entry: dict, local: bool = False, subscription: bool = False) -> "Model":
        """A model from models.json. With local, a model that has a "local"
        block runs through that CLI; it costs nothing against the cap only
        when subscription says the CLI is signed in with a subscription."""
        model = cls(
            name=entry["name"], provider=entry["provider"], model=entry["model"], role=entry["role"],
            secret=entry["secret"], effort=entry.get("effort"),
            input_usd_per_mtok=float(entry.get("input_usd_per_mtok", 0)),
            output_usd_per_mtok=float(entry.get("output_usd_per_mtok", 0)),
            max_output_tokens=int(entry.get("max_output_tokens", DEFAULT_MAX_OUTPUT_TOKENS)),
        )
        if local and entry.get("local"):
            swap = entry["local"]
            model.provider = swap["provider"]
            model.model = swap.get("model", model.model)
            model.effort = swap.get("effort", model.effort)
            if subscription:
                model.input_usd_per_mtok = model.output_usd_per_mtok = 0.0
        return model


def secret(name: str) -> str:
    value = os.environ.get(name)
    if not value:
        raise ProviderError(f"{name} is not set")
    return value


def _post(url: str, headers: dict[str, str], body: dict, attempts: int = 4) -> dict:
    data = json.dumps(body).encode("utf-8")
    for attempt in range(attempts):
        request = urllib.request.Request(url, data=data, headers={"content-type": "application/json", **headers})
        try:
            with urllib.request.urlopen(request, timeout=600) as response:
                return json.loads(response.read().decode("utf-8"))
        except urllib.error.HTTPError as e:
            detail = e.read().decode("utf-8", "replace")[:500]
            if e.code in (429, 500, 502, 503, 504, 529) and attempt + 1 < attempts:
                time.sleep(float(e.headers.get("retry-after") or 2 ** (attempt + 2)))
                continue
            raise ProviderError(f"HTTP {e.code} from {url}: {detail}") from e
        except urllib.error.URLError as e:
            if attempt + 1 < attempts:
                time.sleep(2 ** (attempt + 2))
                continue
            raise ProviderError(f"cannot reach {url}: {e.reason}") from e
    raise ProviderError(f"no answer from {url}")


def _anthropic(model: Model, system: str, user: str) -> tuple[str, Usage]:
    body: dict = {
        "model": model.model,
        "max_tokens": model.max_output_tokens,
        "system": system,
        "messages": [{"role": "user", "content": user}],
    }
    if model.effort:
        body["output_config"] = {"effort": model.effort}
    reply = _post(
        "https://api.anthropic.com/v1/messages",
        {"x-api-key": secret(model.secret), "anthropic-version": "2023-06-01"},
        body,
    )
    if reply.get("stop_reason") == "refusal":
        raise ReplyError(f"{model.name} declined the request")
    if reply.get("stop_reason") == "max_tokens":
        raise ReplyError(f"{model.name} ran out of output tokens")
    text = "".join(b.get("text", "") for b in reply.get("content", []) if b.get("type") == "text")
    u = reply.get("usage", {})
    return text, Usage(u.get("input_tokens", 0), u.get("output_tokens", 0))


def _openai(model: Model, system: str, user: str) -> tuple[str, Usage]:
    """OpenAI's Responses API."""
    body: dict = {
        "model": model.model,
        "instructions": system,
        "input": user,
        "text": {"format": {"type": "json_object"}},
        "max_output_tokens": model.max_output_tokens,
    }
    if model.effort:
        body["reasoning"] = {"effort": model.effort}
    reply = _post("https://api.openai.com/v1/responses", {"authorization": f"Bearer {secret(model.secret)}"}, body)
    text = "".join(
        part.get("text", "")
        for item in reply.get("output", []) if item.get("type") == "message"
        for part in item.get("content", []) if part.get("type") == "output_text"
    )
    u = reply.get("usage", {})
    return text, Usage(u.get("input_tokens", 0), u.get("output_tokens", 0))


def _deepseek(model: Model, system: str, user: str) -> tuple[str, Usage]:
    """DeepSeek's OpenAI-compatible chat completions."""
    body: dict = {
        "model": model.model,
        "messages": [{"role": "system", "content": system}, {"role": "user", "content": user}],
        "response_format": {"type": "json_object"},
        "max_tokens": model.max_output_tokens,
    }
    if model.effort:
        body["reasoning_effort"] = model.effort
    reply = _post("https://api.deepseek.com/chat/completions", {"authorization": f"Bearer {secret(model.secret)}"}, body)
    text = reply["choices"][0]["message"].get("content") or ""
    u = reply.get("usage", {})
    return text, Usage(u.get("prompt_tokens", 0), u.get("completion_tokens", 0))


def _google(model: Model, system: str, user: str) -> tuple[str, Usage]:
    body = {
        "systemInstruction": {"parts": [{"text": system}]},
        "contents": [{"role": "user", "parts": [{"text": user}]}],
        "generationConfig": {"responseMimeType": "application/json", "maxOutputTokens": model.max_output_tokens},
    }
    url = f"https://generativelanguage.googleapis.com/v1beta/models/{model.model}:generateContent"
    reply = _post(url, {"x-goog-api-key": secret(model.secret)}, body)
    parts = reply.get("candidates", [{}])[0].get("content", {}).get("parts", [])
    u = reply.get("usageMetadata", {})
    return "".join(p.get("text", "") for p in parts), Usage(u.get("promptTokenCount", 0), u.get("candidatesTokenCount", 0))


# ------------------------------------------------- command-line tools, --local

CLI_TIMEOUT = 1800
# What a CLI may see of the environment: where things are, the language, the
# proxy, and its own sign-in. Never a key: model keys would bill an API
# account instead of the subscription, and a GitHub token is none of its business.
CLI_ENV = (
    "PATH", "HOME", "USER", "LOGNAME", "LANG", "LC_ALL", "LC_CTYPE", "TMPDIR", "TMP", "TEMP",
    "XDG_CONFIG_HOME", "XDG_DATA_HOME", "XDG_CACHE_HOME", "XDG_RUNTIME_DIR",
    "HTTPS_PROXY", "HTTP_PROXY", "NO_PROXY", "https_proxy", "http_proxy", "no_proxy",
    "SSL_CERT_FILE", "SSL_CERT_DIR", "NODE_EXTRA_CA_CERTS",
    "SYSTEMROOT", "APPDATA", "LOCALAPPDATA", "USERPROFILE",
    "CODEX_HOME", "CLAUDE_CONFIG_DIR", "CLAUDE_CODE_OAUTH_TOKEN",
)


def cli_env() -> dict[str, str]:
    return {k: os.environ[k] for k in CLI_ENV if k in os.environ}


def _run_cli(argv: list[str], stdin: str, cwd: str, stderr_too: bool = False) -> str:
    exe = shutil.which(argv[0])
    if exe is None:
        raise ProviderError(f"{argv[0]} is not installed or not on PATH")
    env = cli_env()
    try:
        done = subprocess.run([exe, *argv[1:]], input=stdin, capture_output=True, text=True,
                              cwd=cwd, env=env, timeout=CLI_TIMEOUT)
    except subprocess.TimeoutExpired as e:
        raise ProviderError(f"{argv[0]} gave no answer in {CLI_TIMEOUT} seconds") from e
    if done.returncode != 0:
        raise ProviderError(f"{argv[0]} exited with {done.returncode}: {(done.stderr or done.stdout)[-500:]}")
    return done.stdout + (done.stderr if stderr_too else "")


def _claude_code(model: Model, system: str, user: str) -> tuple[str, Usage]:
    """Claude Code in print mode, with no tools, in an empty folder."""
    argv = [_claude_bin(), "-p", "--model", model.model,
            "--system-prompt", system, "--tools", "", "--output-format", "json",
            "--no-session-persistence", "--strict-mcp-config", "--disable-slash-commands"]
    if model.effort:
        argv += ["--effort", model.effort]
    with tempfile.TemporaryDirectory(prefix="l10n-claude-") as cwd:
        out = _run_cli(argv, user, cwd)
    try:
        reply = json.loads(out)
    except json.JSONDecodeError as e:
        raise ProviderError(f"claude printed no JSON result: {out[-300:]}") from e
    if reply.get("is_error"):
        raise ProviderError(f"claude: {reply.get('result', 'unknown error')}")
    if not isinstance(reply.get("result"), str):
        raise ReplyError("claude returned no text")
    u = reply.get("usage", {})
    tokens_in = u.get("input_tokens", 0) + u.get("cache_read_input_tokens", 0) + u.get("cache_creation_input_tokens", 0)
    return reply.get("result", ""), Usage(tokens_in, u.get("output_tokens", 0))


def _codex(model: Model, system: str, user: str) -> tuple[str, Usage]:
    """Codex CLI's exec mode: read-only, no shell, no web search, no user
    configuration, signed in with ChatGPT, and nothing saved."""
    with tempfile.TemporaryDirectory(prefix="l10n-codex-") as cwd:
        last = os.path.join(cwd, "last-message.txt")
        argv = [_codex_bin(), "exec", "--model", model.model,
                "--sandbox", "read-only", "--skip-git-repo-check", "--ephemeral", "--json",
                "--ignore-user-config",
                "-c", "features.shell_tool=false", "-c", 'web_search="disabled"',
                "-c", 'shell_environment_policy.inherit="none"', "-c", 'forced_login_method="chatgpt"',
                "--output-last-message", last]
        if model.effort:
            argv += ["-c", f'model_reasoning_effort="{model.effort}"']
        argv.append("-")
        out = _run_cli(argv, f"{system}\n\n---\n\n{user}", cwd)
        usage = Usage()
        for line in out.splitlines():
            try:
                event = json.loads(line)
            except json.JSONDecodeError:
                continue
            if not isinstance(event, dict):
                continue
            if event.get("type") == "turn.completed":
                u = event.get("usage", {})
                usage.input_tokens += u.get("input_tokens", 0)
                usage.output_tokens += u.get("output_tokens", 0)
            elif event.get("type") in ("turn.failed", "error"):
                raise ProviderError(f"codex: {json.dumps(event)[:300]}")
        try:
            with open(last, encoding="utf-8") as f:
                text = f.read()
        except OSError as e:
            raise ProviderError("codex wrote no final message") from e
    return text, usage


def _claude_bin() -> str:
    return os.environ.get("L10N_CLAUDE_BIN", "claude")


def _codex_bin() -> str:
    return os.environ.get("L10N_CODEX_BIN", "codex")


# How `claude auth status --json` names a subscription sign-in: `claude auth
# login` with a Claude account, or the token `claude setup-token` makes from one.
CLAUDE_SUBSCRIPTION_METHODS = ("claude.ai", "oauth_token")


def sign_in(provider: str) -> str:
    """How a CLI is signed in: "subscription" (Claude Code with a Claude
    account, Codex with ChatGPT), "api-key" (billed to an API account), or
    "none" (not signed in, not installed, or not a CLI)."""
    try:
        with tempfile.TemporaryDirectory(prefix="l10n-auth-") as cwd:
            if provider == "claude-code":
                # Exits 1 when signed out, which _run_cli reports as an error.
                status = json.loads(_run_cli([_claude_bin(), "auth", "status", "--json"], "", cwd))
                if not status.get("loggedIn"):
                    return "none"
                return "subscription" if status.get("authMethod") in CLAUDE_SUBSCRIPTION_METHODS else "api-key"
            if provider == "codex":
                out = _run_cli([_codex_bin(), "login", "status"], "", cwd, stderr_too=True).lower()
                if "chatgpt" in out:
                    return "subscription"
                return "api-key" if "api key" in out else "none"
    except (ProviderError, ValueError, AttributeError):
        return "none"
    return "none"


def subscription(provider: str) -> bool:
    return sign_in(provider) == "subscription"


PROVIDERS = {"anthropic": _anthropic, "openai": _openai, "deepseek": _deepseek, "google": _google,
             "claude-code": _claude_code, "codex": _codex}
LOCAL_PROVIDERS = ("claude-code", "codex")


def call(model: Model, system: str, user: str) -> str:
    adapter = PROVIDERS.get(model.provider)
    if adapter is None:
        raise ProviderError(f"{model.name}: unknown provider {model.provider}; known: {', '.join(PROVIDERS)}")
    text, usage = adapter(model, system, user)
    model.usage.input_tokens += usage.input_tokens
    model.usage.output_tokens += usage.output_tokens
    return text


def parse_json(text: str) -> dict:
    """The first JSON object in a reply, tolerating a code fence around it."""
    start = text.find("{")
    end = text.rfind("}")
    if start < 0 or end < start:
        raise ReplyError("the reply holds no JSON object")
    try:
        value = json.loads(text[start : end + 1])
    except json.JSONDecodeError as e:
        raise ReplyError(f"the reply is not valid JSON: {e}") from e
    if not isinstance(value, dict):
        raise ReplyError("the reply is not a JSON object")
    return value

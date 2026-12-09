"""The model providers the panel can use, over plain HTTPS.

The tool is standard library only, so each provider is a small JSON-over-HTTPS
adapter rather than an SDK. A model in models.json names its provider, its
model id and the secret that holds its key. Adding a model from a provider
already here is one entry in models.json and one repository secret.

Every adapter takes a system prompt and a user prompt and returns the reply
text and the tokens used. The panel asks for JSON and parses the reply itself.
"""

from __future__ import annotations

import json
import os
import time
import urllib.error
import urllib.request
from dataclasses import dataclass, field

SECRETS_ENV = "L10N_SECRETS"  # the workflow passes toJSON(secrets) here


class ProviderError(Exception):
    pass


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
    usage: Usage = field(default_factory=Usage)

    @property
    def cost_usd(self) -> float:
        return (self.usage.input_tokens * self.input_usd_per_mtok + self.usage.output_tokens * self.output_usd_per_mtok) / 1e6

    @classmethod
    def from_json(cls, entry: dict) -> "Model":
        return cls(
            name=entry["name"], provider=entry["provider"], model=entry["model"], role=entry["role"],
            secret=entry["secret"], effort=entry.get("effort"),
            input_usd_per_mtok=float(entry.get("input_usd_per_mtok", 0)),
            output_usd_per_mtok=float(entry.get("output_usd_per_mtok", 0)),
        )


def secret(name: str) -> str:
    value = os.environ.get(name)
    if not value and os.environ.get(SECRETS_ENV):
        value = json.loads(os.environ[SECRETS_ENV]).get(name)
    if not value:
        raise ProviderError(f"the secret {name} is not set")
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
        "max_tokens": 16000,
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
        raise ProviderError(f"{model.name} declined the request")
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
        "generationConfig": {"responseMimeType": "application/json"},
    }
    url = f"https://generativelanguage.googleapis.com/v1beta/models/{model.model}:generateContent"
    reply = _post(url, {"x-goog-api-key": secret(model.secret)}, body)
    parts = reply.get("candidates", [{}])[0].get("content", {}).get("parts", [])
    u = reply.get("usageMetadata", {})
    return "".join(p.get("text", "") for p in parts), Usage(u.get("promptTokenCount", 0), u.get("candidatesTokenCount", 0))


PROVIDERS = {"anthropic": _anthropic, "openai": _openai, "deepseek": _deepseek, "google": _google}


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
        raise ProviderError("the reply holds no JSON object")
    try:
        value = json.loads(text[start : end + 1])
    except json.JSONDecodeError as e:
        raise ProviderError(f"the reply is not valid JSON: {e}") from e
    if not isinstance(value, dict):
        raise ProviderError("the reply is not a JSON object")
    return value

"""The --local providers, driven through stand-in command-line tools."""

import json
import os
import stat
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))

from l10n import providers  # noqa: E402
from l10n.providers import Model, ProviderError  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent

# Each stand-in answers its sign-in question from a file beside it, and
# returns what it was given, including the names in its environment.
FAKE_CLAUDE = """#!/usr/bin/env python3
import json, os, sys
from pathlib import Path
args = sys.argv[1:]
if args[:2] == ["auth", "status"]:
    status = json.loads(Path(__file__).with_name("claude-auth.json").read_text())
    print(json.dumps(status)); sys.exit(0 if status.get("loggedIn") else 1)
assert args[0] == "-p" and args[args.index("--tools") + 1] == ""
for flag in ("--no-session-persistence", "--strict-mcp-config", "--disable-slash-commands"):
    assert flag in args, flag
if args[args.index("--model") + 1] == "signed-out":
    print(json.dumps({"is_error": True, "result": "Not signed in"})); sys.exit(0)
print(json.dumps({"is_error": False,
                  "result": json.dumps({"system": args[args.index("--system-prompt") + 1], "user": sys.stdin.read(),
                                        "effort": args[args.index("--effort") + 1], "cwd": os.listdir("."),
                                        "env": sorted(os.environ)}),
                  "usage": {"input_tokens": 10, "cache_read_input_tokens": 5, "output_tokens": 7}}))
"""

FAKE_CODEX = """#!/usr/bin/env python3
import json, os, sys
from pathlib import Path
args = sys.argv[1:]
if args[:2] == ["login", "status"]:
    print(Path(__file__).with_name("codex-login.txt").read_text(), file=sys.stderr); sys.exit(0)
assert args[0] == "exec" and args[-1] == "-" and "--ephemeral" in args and "--ignore-user-config" in args
assert args[args.index("--sandbox") + 1] == "read-only"
if args[args.index("--model") + 1] == "broken":
    print(json.dumps({"type": "turn.failed", "error": {"message": "quota"}})); sys.exit(0)
configs = [args[i + 1] for i, a in enumerate(args) if a == "-c"]
with open(args[args.index("--output-last-message") + 1], "w") as f:
    json.dump({"prompt": sys.stdin.read(), "configs": configs, "env": sorted(os.environ)}, f)
print(json.dumps({"type": "thread.started"}))
print(json.dumps({"type": "turn.completed", "usage": {"input_tokens": 100, "output_tokens": 20}}))
"""

# Everything a CLI must not see: model keys would bill an API account, and the
# GitHub token is none of its business.
SECRETS = ("ANTHROPIC_API_KEY", "OPENAI_API_KEY", "DEEPSEEK_API_KEY", "GH_TOKEN", "GITHUB_TOKEN", "L10N_APP_PRIVATE_KEY")


class LocalProviders(unittest.TestCase):
    def setUp(self):
        self.dir = Path(tempfile.mkdtemp())
        self.addCleanup(lambda: __import__("shutil").rmtree(self.dir, ignore_errors=True))
        names = ("L10N_CLAUDE_BIN", "L10N_CODEX_BIN", *SECRETS)
        saved = {k: os.environ.get(k) for k in names}
        self.addCleanup(lambda: [os.environ.pop(k, None) if v is None else os.environ.__setitem__(k, v) for k, v in saved.items()])
        for name, body in (("claude", FAKE_CLAUDE), ("codex", FAKE_CODEX)):
            path = self.dir / name
            path.write_text(body.replace("#!/usr/bin/env python3", "#!" + sys.executable), encoding="utf-8")
            path.chmod(path.stat().st_mode | stat.S_IXUSR)
            os.environ[f"L10N_{name.upper()}_BIN"] = str(path)
        for name in SECRETS:
            os.environ[name] = "must-not-leak"
        self.sign_in(claude={"loggedIn": True, "authMethod": "claude.ai"}, codex="Logged in using ChatGPT")

    def sign_in(self, claude=None, codex=None):
        if claude is not None:
            (self.dir / "claude-auth.json").write_text(json.dumps(claude), encoding="utf-8")
        if codex is not None:
            (self.dir / "codex-login.txt").write_text(codex, encoding="utf-8")

    def model(self, provider, model="m", effort="high"):
        return Model(name="x", provider=provider, model=model, role="proposer", secret="NONE", effort=effort)

    def test_claude_code_runs_without_tools_keys_or_a_project_folder(self):
        m = self.model("claude-code")
        reply = json.loads(providers.call(m, "the system", "the user"))
        self.assertEqual({k: reply[k] for k in ("system", "user", "effort", "cwd")},
                         {"system": "the system", "user": "the user", "effort": "high", "cwd": []})
        self.assertEqual((m.usage.input_tokens, m.usage.output_tokens), (15, 7))

    def test_no_key_or_token_reaches_a_cli(self):  # F5, F6
        for provider in ("claude-code", "codex"):
            with self.subTest(provider=provider):
                env = set(json.loads(providers.call(self.model(provider), "s", "u"))["env"])
                self.assertFalse(env & set(SECRETS), env & set(SECRETS))
                self.assertLessEqual(env, set(providers.CLI_ENV), env - set(providers.CLI_ENV))

    def test_claude_code_error_is_reported(self):
        with self.assertRaisesRegex(ProviderError, "Not signed in"):
            providers.call(self.model("claude-code", "signed-out"), "s", "u")

    def test_codex_reads_the_last_message_and_counts_tokens(self):
        m = self.model("codex")
        reply = json.loads(providers.call(m, "the system", "the user"))
        self.assertIn("the system", reply["prompt"])
        self.assertTrue(reply["prompt"].endswith("the user"))
        self.assertEqual((m.usage.input_tokens, m.usage.output_tokens), (100, 20))

    def test_codex_runs_with_no_shell_no_web_and_only_a_chatgpt_sign_in(self):  # F6
        configs = json.loads(providers.call(self.model("codex"), "s", "u"))["configs"]
        for setting in ('model_reasoning_effort="high"', "features.shell_tool=false", 'web_search="disabled"',
                        'shell_environment_policy.inherit="none"', 'forced_login_method="chatgpt"'):
            self.assertIn(setting, configs)

    def test_codex_failure_is_reported(self):
        with self.assertRaisesRegex(ProviderError, "quota"):
            providers.call(self.model("codex", "broken"), "s", "u")

    def test_a_missing_cli_is_named(self):
        os.environ["L10N_CODEX_BIN"] = "no-such-codex-binary"
        with self.assertRaisesRegex(ProviderError, "not installed"):
            providers.call(self.model("codex"), "s", "u")

    def test_the_sign_in_is_asked_of_each_cli(self):  # F27
        cases = [
            ({"loggedIn": True, "authMethod": "claude.ai"}, True),
            ({"loggedIn": True, "authMethod": "oauth_token"}, True),
            ({"loggedIn": True, "authMethod": "api_key"}, False),
            ({"loggedIn": False, "authMethod": "none"}, False),
        ]
        for status, expected in cases:
            with self.subTest(claude=status):
                self.sign_in(claude=status)
                self.assertIs(providers.subscription("claude-code"), expected)
        for text, expected in (("Logged in using ChatGPT", True), ("Logged in using an API key - sk-proj-***", False),
                               ("Not logged in", False)):
            with self.subTest(codex=text):
                self.sign_in(codex=text)
                self.assertIs(providers.subscription("codex"), expected)
        self.sign_in(claude={"loggedIn": True, "authMethod": "api_key"}, codex="Logged in using an API key - sk-***")
        self.assertEqual((providers.sign_in("claude-code"), providers.sign_in("codex")), ("api-key", "api-key"))
        os.environ["L10N_CODEX_BIN"] = "no-such-codex-binary"
        self.assertIs(providers.subscription("codex"), False)
        self.assertEqual(providers.sign_in("codex"), "none")
        self.assertIs(providers.subscription("deepseek"), False)

    def test_local_costs_nothing_only_on_a_subscription(self):  # F27
        entries = json.loads((ROOT / "models.json").read_text(encoding="utf-8"))["models"]
        api = {e["name"]: Model.from_json(e) for e in entries}
        signed_in = {e["name"]: Model.from_json(e, local=True, subscription=True) for e in entries}
        api_key = {e["name"]: Model.from_json(e, local=True, subscription=False) for e in entries}
        self.assertEqual(api["claude-opus"].provider, "anthropic")
        self.assertEqual(signed_in["claude-opus"].provider, "claude-code")
        self.assertEqual(signed_in["gpt-astra"].provider, "codex")
        self.assertEqual(signed_in["deepseek-pro"].provider, "deepseek")  # no local block: still its API key
        for models in (signed_in, api_key):
            models["claude-opus"].usage.output_tokens = 10**6
        self.assertEqual(signed_in["claude-opus"].cost_usd, 0)
        self.assertEqual(api_key["claude-opus"].cost_usd, api["claude-opus"].output_usd_per_mtok)
        self.assertGreater(signed_in["deepseek-pro"].output_usd_per_mtok, 0)
        # The family stays the company's, so a judge cannot be the proposers' company through its CLI.
        self.assertEqual(signed_in["claude-opus"].family, api["claude-opus"].family)


if __name__ == "__main__":
    unittest.main()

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

FAKE_CLAUDE = """#!/usr/bin/env python3
import json, os, sys
args = sys.argv[1:]
assert "ANTHROPIC_API_KEY" not in os.environ, "the API key must not reach the CLI"
assert args[0] == "-p" and args[args.index("--tools") + 1] == ""
if args[args.index("--model") + 1] == "signed-out":
    print(json.dumps({"is_error": True, "result": "Not signed in"})); sys.exit(0)
print(json.dumps({"is_error": False,
                  "result": json.dumps({"system": args[args.index("--system-prompt") + 1], "user": sys.stdin.read(),
                                        "effort": args[args.index("--effort") + 1], "cwd": os.listdir(".")}),
                  "usage": {"input_tokens": 10, "cache_read_input_tokens": 5, "output_tokens": 7}}))
"""

FAKE_CODEX = """#!/usr/bin/env python3
import json, os, sys
args = sys.argv[1:]
assert "OPENAI_API_KEY" not in os.environ, "the API key must not reach the CLI"
assert args[0] == "exec" and args[-1] == "-" and "--ephemeral" in args
assert args[args.index("--sandbox") + 1] == "read-only"
if args[args.index("--model") + 1] == "broken":
    print(json.dumps({"type": "turn.failed", "error": {"message": "quota"}})); sys.exit(0)
with open(args[args.index("--output-last-message") + 1], "w") as f:
    json.dump({"prompt": sys.stdin.read(), "config": args[args.index("-c") + 1]}, f)
print(json.dumps({"type": "thread.started"}))
print(json.dumps({"type": "turn.completed", "usage": {"input_tokens": 100, "output_tokens": 20}}))
"""


class LocalProviders(unittest.TestCase):
    def setUp(self):
        self.dir = tempfile.TemporaryDirectory()
        self.addCleanup(self.dir.cleanup)
        saved = {k: os.environ.get(k) for k in ("L10N_CLAUDE_BIN", "L10N_CODEX_BIN", "ANTHROPIC_API_KEY", "OPENAI_API_KEY")}
        self.addCleanup(lambda: [os.environ.pop(k, None) if v is None else os.environ.__setitem__(k, v) for k, v in saved.items()])
        for name, body in (("claude", FAKE_CLAUDE), ("codex", FAKE_CODEX)):
            path = Path(self.dir.name) / name
            path.write_text(body.replace("#!/usr/bin/env python3", "#!" + sys.executable), encoding="utf-8")
            path.chmod(path.stat().st_mode | stat.S_IXUSR)
            os.environ[f"L10N_{name.upper()}_BIN"] = str(path)
        os.environ["ANTHROPIC_API_KEY"] = "sk-must-not-leak"
        os.environ["OPENAI_API_KEY"] = "sk-must-not-leak"

    def model(self, provider, model="m", effort="high"):
        return Model(name="x", provider=provider, model=model, role="proposer", secret="NONE", effort=effort)

    def test_claude_code_runs_without_tools_keys_or_a_project_folder(self):
        m = self.model("claude-code")
        reply = json.loads(providers.call(m, "the system", "the user"))
        self.assertEqual(reply, {"system": "the system", "user": "the user", "effort": "high", "cwd": []})
        self.assertEqual((m.usage.input_tokens, m.usage.output_tokens), (15, 7))

    def test_claude_code_error_is_reported(self):
        with self.assertRaisesRegex(ProviderError, "Not signed in"):
            providers.call(self.model("claude-code", "signed-out"), "s", "u")

    def test_codex_reads_the_last_message_and_counts_tokens(self):
        m = self.model("codex")
        reply = json.loads(providers.call(m, "the system", "the user"))
        self.assertIn("the system", reply["prompt"])
        self.assertTrue(reply["prompt"].endswith("the user"))
        self.assertEqual(reply["config"], 'model_reasoning_effort="high"')
        self.assertEqual((m.usage.input_tokens, m.usage.output_tokens), (100, 20))

    def test_codex_failure_is_reported(self):
        with self.assertRaisesRegex(ProviderError, "quota"):
            providers.call(self.model("codex", "broken"), "s", "u")

    def test_a_missing_cli_is_named(self):
        os.environ["L10N_CODEX_BIN"] = "no-such-codex-binary"
        with self.assertRaisesRegex(ProviderError, "not installed"):
            providers.call(self.model("codex"), "s", "u")

    def test_local_swaps_the_provider_and_costs_nothing(self):
        entries = json.loads((ROOT / "models.json").read_text(encoding="utf-8"))["models"]
        api = {e["name"]: Model.from_json(e) for e in entries}
        local = {e["name"]: Model.from_json(e, local=True) for e in entries}
        self.assertEqual(api["claude-opus"].provider, "anthropic")
        self.assertEqual(local["claude-opus"].provider, "claude-code")
        self.assertEqual(local["gpt-astra"].provider, "codex")
        self.assertEqual(local["deepseek-pro"].provider, "deepseek")  # no local block: still its API key
        local["claude-opus"].usage.output_tokens = 10**6
        self.assertEqual(local["claude-opus"].cost_usd, 0)
        self.assertGreater(local["deepseek-pro"].output_usd_per_mtok, 0)


if __name__ == "__main__":
    unittest.main()

"""The model panel (F-5), with scripted models: no network, no keys."""

from __future__ import annotations

import json
import re
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))

from test_check import Catalog  # noqa: E402
from l10n import translate  # noqa: E402
from l10n.providers import ProviderError  # noqa: E402
from l10n.repo import load  # noqa: E402

MODELS = {
    "panel": {"proposers": 2, "debate_rounds": 1, "back_translation": True, "low_score": 2},
    "budget": {"run_cap_usd": 0},
    "models": [
        {"name": "model-a", "provider": "anthropic", "model": "a-1", "role": "proposer", "secret": "A_KEY"},
        {"name": "model-b", "provider": "openai", "model": "b-1", "role": "proposer", "secret": "B_KEY"},
        {"name": "model-c", "provider": "deepseek", "model": "c-1", "role": "judge", "secret": "C_KEY"},
    ],
}

AR_FORMS = ["zero", "one", "two", "few", "many", "other"]


def items(user: str) -> list[dict]:
    return [json.loads(line) for line in user.splitlines() if line.startswith("{")]


def fake_translation(english: str, tag: str) -> str:
    """A stand-in translation that keeps tokens and Fluent syntax."""
    if "->" in english:
        selector = re.search(r"\{\s*(\$\w+)\s*->", english).group(1)
        token = (re.findall(r"⟦\d+⟧", english) or [""])[-1]
        forms = AR_FORMS if tag == "ar" else ["other"]
        if len(forms) == 1:
            return f"{token} [{tag}]"
        lines = [f"{'   *' if f == 'other' else '    '}[{f}] {token} {tag}-{f}" for f in forms]
        return "{ " + selector + " ->\n" + "\n".join(lines) + "\n}"
    marks = re.match(r"^(#{1,6} |[-*] |\d+\. )?", english).group(0)
    return marks + f"[{tag}] " + english[len(marks):]


class Script:
    """Answers each step of the panel the way a well-behaved model would."""

    def __init__(self, tag: str = "ar", disagree: set[str] | None = None, drop_tokens: set[str] | None = None,
                 meaning_lost: set[str] | None = None):
        self.tag = tag
        self.disagree = disagree or set()
        self.drop_tokens = drop_tokens or set()
        self.meaning_lost = meaning_lost or set()
        self.calls: list[tuple[str, str]] = []

    def __call__(self, model, system: str, user: str) -> str:
        model.usage.input_tokens += 1000
        model.usage.output_tokens += 200
        if user.startswith("Translate each item."):
            self.calls.append((model.name, "propose"))
            out = {}
            for it in items(user):
                text = fake_translation(it["english"], self.tag)
                if it["key"] in self.drop_tokens:
                    text = re.sub(r"⟦\d+⟧", "", text)
                if it["key"] in self.disagree and model.name == "model-b":
                    text += " (b)"
                out[it["key"]] = text
            return json.dumps({"translations": out}, ensure_ascii=False)
        if user.startswith("Translators disagreed"):
            self.calls.append((model.name, "debate"))
            return json.dumps({"choices": {it["key"]: {"text": it["candidates"]["A"], "reason": "reads better"}
                                           for it in items(user)}}, ensure_ascii=False)
        if user.startswith("You did not write"):
            self.calls.append((model.name, "judge"))
            return json.dumps({"results": {it["key"]: {"text": it["candidates"]["A"],
                                                       "scores": {"accuracy": 3, "terminology": 3, "fluency": 1, "style": 3}}
                                           for it in items(user)}}, ensure_ascii=False)
        if user.startswith("Translate each into English"):
            self.calls.append((model.name, "back"))
            return json.dumps({"english": {it["key"]: it["text"] for it in items(user)}}, ensure_ascii=False)
        if "back-translation" in user:
            self.calls.append((model.name, "compare"))
            return json.dumps({"same": {it["key"]: it["key"] not in self.meaning_lost for it in items(user)}})
        raise AssertionError(f"unexpected prompt: {user[:80]}")


class Panel(unittest.TestCase):
    def setUp(self):
        self.c = Catalog()
        self.addCleanup(self.c.close)
        self.c.write("models.json", json.dumps(MODELS))
        self.c.refresh_status()

    def run_panel(self, script: Script, **kw):
        repo, problems = load(self.c.root)
        self.assertEqual(problems, [])
        return translate.run(repo, kw.get("locales", [script.tag]), kw.get("surfaces"), False, call=script,
                             transcript_dir=kw.get("transcript"))

    def meta(self, rel: str) -> dict:
        return json.loads((self.c.root / rel).read_text(encoding="utf-8"))

    def text(self, rel: str) -> str:
        return (self.c.root / rel).read_text(encoding="utf-8")

    def test_japanese_desktop_end_to_end(self):
        script = Script("ja", disagree={"about-title"})
        summaries, panel = self.run_panel(script, surfaces=["desktop"], transcript=self.c.root / "out")
        self.assertEqual(summaries[0]["translated"], 2)
        ja = self.text("locales/ja/desktop/settings.ftl")
        self.assertIn("about-title = [ja] About { -brand-name } { $version }", ja)
        self.assertIn("    .aria-label = About { -brand-name }", ja)
        self.assertIn("# origin: ai\nremotes-sign-in-failed = [ja] Could not sign in to GitHub.", ja)
        records = self.meta("meta/ja/desktop/settings.ftl.json")
        self.assertEqual(records["about-title"]["panel"]["scores"], {"accuracy": 3, "terminology": 3, "fluency": 1, "style": 3})
        self.assertFalse(records["about-title"]["panel"]["agreed"])
        self.assertTrue(records["remotes-sign-in-failed"]["panel"]["agreed"])
        # The people's translations in the file were kept.
        self.assertIn("settings-general-language-label = 言語", ja)
        self.assertIn(("model-a", "debate"), script.calls)
        self.assertEqual(self.c.problems(), [])
        transcript = json.loads(self.text("out/transcript.json"))
        self.assertEqual({m["name"] for m in transcript["models"]}, {"model-a", "model-b", "model-c"})
        self.assertGreater(len(transcript["steps"]), 4)

    def test_arabic_plural_forms_and_low_scores(self):
        self.c.edit("locales/ar/desktop/settings.ftl", "# origin: edited\n", "")
        self.c.edit_json("meta/ar/desktop/settings.ftl.json", lambda d: d.pop("changes-file-count"))
        # Delete the human Arabic so the panel has to produce all six forms.
        self.c.edit("locales/ar/desktop/settings.ftl", self.text("locales/ar/desktop/settings.ftl")[
            self.text("locales/ar/desktop/settings.ftl").index("# Screen: Changes."):
            self.text("locales/ar/desktop/settings.ftl").index("-brand-name")], "")
        self.c.refresh_status()
        summaries, _ = self.run_panel(Script("ar"), surfaces=["desktop"])
        ar = self.text("locales/ar/desktop/settings.ftl")
        for form in AR_FORMS:
            self.assertIn(f"[{form}] {{ $count }} ar-{form}", ar)
        self.assertEqual(self.c.problems(), [])
        status = json.loads(self.text("status.json"))["locales"]["ar"]
        self.assertGreaterEqual(status["low_score"], 1)

    def test_page_code_stays_byte_identical(self):
        self.run_panel(Script("ja"), surfaces=["docs"])
        page = self.text("locales/ja/docs/getting-started/index.md")
        self.assertIn("```sh\ngitcomet open .\n```", page)
        self.assertIn("`gitcomet --help`", page)
        self.assertIn("](../guide/index.md)", page)
        self.assertIn("{#getting-started}", page)
        self.assertIn("title: [ja] Getting started", page)
        self.assertIn("origin: ai", page)
        self.assertEqual(self.meta("meta/ja/docs/getting-started/index.md.json")["page"]["origin"], "ai")
        self.assertEqual(self.c.problems(), [])

    def test_human_text_is_never_touched_and_ai_text_is_retranslated(self):
        self.c.edit("source/desktop/settings.ftl", "= Language", "= Display language")
        self.c.edit("source/desktop/settings.ftl", "[one] { $count } file", "[one] { $count } changed file")
        self.c.refresh_status()
        before = self.text("locales/ar/desktop/settings.ftl")
        self.run_panel(Script("ar"), surfaces=["desktop"])
        ar = self.text("locales/ar/desktop/settings.ftl")
        self.assertIn("settings-general-language-label = [ar] Display language", ar)
        human = before[before.index("changes-file-count"):before.index("-brand-name")]
        self.assertIn(human.strip(), ar)
        self.assertTrue(self.meta("meta/ar/desktop/settings.ftl.json")["changes-file-count"]["stale"])

    def test_identical_english_reuses_a_human_translation(self):
        self.c.write("source/desktop/remotes.ftl",
                     "# Screen: Remotes, push. Shown when signing in to GitHub fails.\nremotes-push-sign-in-failed = Could not sign in to GitHub.\n")
        self.c.write("source/desktop/settings.ftl", self.text("source/desktop/settings.ftl"))
        self.c.edit_json("meta/ar/desktop/settings.ftl.json", lambda d: d.update({"remotes-sign-in-failed": {
            "origin": "reviewed", "stale": False, "source_hash": "x", "ai_hash": None, "text_hash": None,
            "reviewed_by": ["layla"]}}))
        self.c.edit("locales/ar/desktop/settings.ftl", "remotes-sign-in-failed =", "# origin: reviewed\nremotes-sign-in-failed =")
        repo, _ = load(self.c.root)
        from l10n import record
        record.run(repo, [])
        # Make the reviewed record current against its English.
        self.c.edit_json("meta/ar/desktop/settings.ftl.json", lambda d: d["remotes-sign-in-failed"].update({"stale": False}))
        script = Script("ar")
        summaries, _ = self.run_panel(script, surfaces=["desktop"])
        remotes = [s for s in summaries if s["file"].endswith("remotes.ftl")][0]
        self.assertEqual((remotes["reused"], remotes["translated"]), (1, 0))
        self.assertIn("remotes-push-sign-in-failed = تعذّر تسجيل الدخول إلى GitHub.", self.text("locales/ar/desktop/remotes.ftl"))
        rec = self.meta("meta/ar/desktop/remotes.ftl.json")["remotes-push-sign-in-failed"]
        self.assertEqual(rec["reused_from"], "locales/ar/desktop/settings.ftl#remotes-sign-in-failed")

    def test_a_lost_token_is_retried_then_reported(self):
        script = Script("ja", drop_tokens={"about-title"})
        summaries, _ = self.run_panel(script, surfaces=["desktop"])
        self.assertEqual(summaries[0]["failed"], ["about-title"])
        self.assertNotIn("about-title", self.text("locales/ja/desktop/settings.ftl"))
        self.assertEqual(sum(1 for c in script.calls if c[1] == "propose"), 4)  # two rounds
        self.assertEqual(self.c.problems(), [])

    def test_lost_meaning_goes_round_once_more(self):
        script = Script("ja", meaning_lost={"remotes-sign-in-failed"})
        self.run_panel(script, surfaces=["desktop"])
        rec = self.meta("meta/ja/desktop/settings.ftl.json")["remotes-sign-in-failed"]
        self.assertEqual(rec["panel"]["back_translation"], "differs")

    def test_panel_is_models_json_alone(self):
        def models(change):
            data = json.loads(json.dumps(MODELS))
            change(data)
            self.c.write("models.json", json.dumps(data))
            repo, _ = load(self.c.root)
            return translate.Panel.from_repo(repo, Script())

        with self.assertRaisesRegex(ProviderError, "asks for 2 proposers but lists 1"):
            models(lambda d: d["models"].pop(1))
        panel = models(lambda d: (d["models"].pop(1), d["panel"].update({"proposers": 1})))
        self.assertEqual([m.name for m in panel.proposers], ["model-a"])
        with self.assertRaisesRegex(ProviderError, "different providers"):
            models(lambda d: d["models"][1].update({"provider": "anthropic"}))
        with self.assertRaisesRegex(ProviderError, "no judge"):
            models(lambda d: d["models"].pop(2))
        three = models(lambda d: (d["panel"].update({"proposers": 3}),
                                  d["models"].append({"name": "model-d", "provider": "mistral", "model": "d",
                                                      "role": "proposer", "secret": "D"})))
        self.assertEqual(len(three.proposers), 3)

    def test_run_cap_stops_the_run(self):
        data = json.loads(json.dumps(MODELS))
        data["budget"]["run_cap_usd"] = 0.001
        for m in data["models"]:
            m["input_usd_per_mtok"] = 4
            m["output_usd_per_mtok"] = 20
        self.c.write("models.json", json.dumps(data))
        with self.assertRaises(translate.BudgetExceeded):
            self.run_panel(Script("ja"), surfaces=["desktop"])
        self.assertEqual(self.c.problems(), [])


class Protection(unittest.TestCase):
    def test_placeables_become_tokens_and_come_back(self):
        text, tokens = translate.protect_fluent("m = { $n ->\n    [one] { $n } file\n   *[other] { $n } files\n}")
        self.assertNotIn("{ $n }", text)
        self.assertIn("{ $n ->", text)
        self.assertEqual(translate.restore(text, tokens).count("{ $n }"), 2)

    def test_restore_refuses_a_missing_token(self):
        with self.assertRaises(ValueError):
            translate.restore("no tokens", ["{ $x }"])

    def test_markdown_protection(self):
        text, tokens = translate.protect_markdown("Run `git status`, see [docs](a/b.md) or https://x.dev.")
        self.assertEqual(tokens, ["`git status`", "(a/b.md)", "https://x.dev."])
        self.assertIn("[docs]⟦1⟧", text)


if __name__ == "__main__":
    unittest.main()

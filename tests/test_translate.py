"""The model panel (F-5), with scripted models: no network, no keys."""

from __future__ import annotations

import io
import json
import os
import re
import sys
import unittest
from contextlib import redirect_stderr, redirect_stdout
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))

from test_check import Catalog  # noqa: E402
from l10n import check, fluent, markdown, providers, record, translate  # noqa: E402
from l10n.providers import ProviderError  # noqa: E402
from l10n.repo import load  # noqa: E402

MODELS = {
    "panel": {"proposers": 2, "debate_rounds": 1, "back_translation": True, "low_score": 2},
    "budget": {"run_cap_usd": 25},
    "models": [
        {"name": "model-a", "provider": "anthropic", "model": "a-1", "role": "proposer", "secret": "A_API_KEY",
         "input_usd_per_mtok": 4, "output_usd_per_mtok": 20, "max_output_tokens": 2000},
        {"name": "model-b", "provider": "openai", "model": "b-1", "role": "proposer", "secret": "B_API_KEY",
         "input_usd_per_mtok": 8, "output_usd_per_mtok": 40, "max_output_tokens": 2000},
        {"name": "model-c", "provider": "deepseek", "model": "c-1", "role": "judge", "secret": "C_API_KEY",
         "input_usd_per_mtok": 1, "output_usd_per_mtok": 4, "max_output_tokens": 2000},
    ],
}

AR_FORMS = ["zero", "one", "two", "few", "many", "other"]
PAGE = "locales/ja/docs/getting-started/index.md"
PAGE_META = "meta/ja/docs/getting-started/index.md.json"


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
    if english.startswith("."):  # a message with only attributes
        return "\n".join(re.sub(r"= ", f"= [{tag}] ", line, count=1) for line in english.split("\n"))
    marks = re.match(r"^(#{1,6} |[-*] |\d+\. )?", english).group(0)
    return marks + f"[{tag}] " + english[len(marks):]


class Script:
    """Answers each step of the panel the way a well-behaved model would."""

    def __init__(self, tag: str = "ar", disagree: set[str] | None = None, drop_tokens: set[str] | None = None,
                 meaning_lost: set[str] | None = None, verdict=None):
        self.tag = tag
        self.disagree = disagree or set()
        self.drop_tokens = drop_tokens or set()
        self.meaning_lost = meaning_lost or set()
        self.verdict = verdict  # key -> what the judge says about it, to test bad verdicts
        self.calls: list[tuple[str, str]] = []
        self.prompts: list[str] = []

    def __call__(self, model, system: str, user: str) -> str:
        model.usage.input_tokens += 1000
        model.usage.output_tokens += 200
        self.prompts.append(user)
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
            results = {}
            for it in items(user):
                v = {"text": it["candidates"]["A"], "scores": {"accuracy": 3, "terminology": 3, "fluency": 1, "style": 3}}
                if self.verdict and it["key"] in self.verdict:
                    v = self.verdict[it["key"]](v)
                if v is not None:
                    results[it["key"]] = v
            return json.dumps({"results": results}, ensure_ascii=False)
        if user.startswith("Translate each into English"):
            self.calls.append((model.name, "back"))
            return json.dumps({"english": {it["key"]: it["text"] for it in items(user)}}, ensure_ascii=False)
        if user.startswith("For each item, is the back-translation"):
            self.calls.append((model.name, "compare"))
            return json.dumps({"same": {it["key"]: it["key"] not in self.meaning_lost for it in items(user)}})
        raise AssertionError(f"unexpected prompt: {user[:80]}")


class PanelCase(unittest.TestCase):
    def setUp(self):
        self.c = Catalog()
        self.addCleanup(self.c.close)
        self.c.write("models.json", json.dumps(MODELS))
        self.c.refresh_status()

    def models(self, change) -> None:
        data = json.loads(json.dumps(MODELS))
        change(data)
        self.c.write("models.json", json.dumps(data))

    def run_panel(self, script: Script, **kw) -> translate.Result:
        repo, problems = load(self.c.root)
        self.assertEqual(problems, [])
        return translate.run(repo, kw.get("locales", [script.tag]), kw.get("surfaces"), kw.get("dry_run", False),
                             call=script, transcript_dir=kw.get("transcript"))

    def record(self, *authors: str) -> None:
        repo, _ = load(self.c.root)
        record.run(repo, list(authors))

    def meta(self, rel: str) -> dict:
        return json.loads((self.c.root / rel).read_text(encoding="utf-8"))

    def text(self, rel: str) -> str:
        return (self.c.root / rel).read_text(encoding="utf-8")

    def summary(self, result: translate.Result, name: str) -> dict:
        return next(s for s in result.summaries if s["file"].endswith(name))


class Panel(PanelCase):
    def test_japanese_desktop_end_to_end(self):
        script = Script("ja", disagree={"about-title"})
        result = self.run_panel(script, surfaces=["desktop"], transcript=self.c.root / "out")
        self.assertEqual(self.summary(result, "settings.ftl")["translated"], 2)
        ja = self.text("locales/ja/desktop/settings.ftl")
        self.assertIn("about-title = [ja] About { -brand-name } { $version }", ja)
        self.assertIn("    .aria-label = About { -brand-name }", ja)
        self.assertIn("# origin: ai\nremotes-sign-in-failed = [ja] Could not sign in to GitHub.", ja)
        # about-title refers to the brand term, so the English term comes along (F14).
        self.assertIn("\n-brand-name = GitComet\n", ja)
        records = self.meta("meta/ja/desktop/settings.ftl.json")
        self.assertEqual(records["about-title"]["panel"]["scores"], {"accuracy": 3, "terminology": 3, "fluency": 1, "style": 3})
        self.assertFalse(records["about-title"]["panel"]["agreed"])
        self.assertTrue(records["remotes-sign-in-failed"]["panel"]["agreed"])
        self.assertEqual(records["remotes-sign-in-failed"]["panel"]["back_translation"], "same")
        self.assertTrue(records["about-title"]["guidance_hash"])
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
        ar = self.text("locales/ar/desktop/settings.ftl")
        self.c.edit("locales/ar/desktop/settings.ftl", ar[ar.index("# Screen: Changes."):ar.index("-brand-name")], "")
        self.c.refresh_status()
        self.run_panel(Script("ar"), surfaces=["desktop"])
        ar = self.text("locales/ar/desktop/settings.ftl")
        for form in AR_FORMS:
            self.assertIn(f"[{form}] {{ $count }} ar-{form}", ar)
        self.assertEqual(self.c.problems(), [])
        status = json.loads(self.text("status.json"))["locales"]["ar"]
        self.assertGreaterEqual(status["low_score"], 1)

    def test_page_code_stays_byte_identical(self):
        self.run_panel(Script("ja"), surfaces=["docs"])
        page = self.text(PAGE)
        self.assertIn("```sh\ngitcomet open .\n```", page)
        self.assertIn("`gitcomet --help`", page)
        self.assertIn("](../guide/index.md)", page)
        self.assertIn("{#getting-started}", page)
        self.assertIn('title: "[ja] Getting started"', page)
        self.assertIn("origin: ai", page)
        self.assertEqual(self.meta(PAGE_META)["page"]["origin"], "ai")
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
        self.assertEqual(self.c.problems(), [])

    def test_identical_english_reuses_a_human_translation(self):
        self.c.edit_json("locales.json", lambda d: next(l for l in d["locales"] if l["tag"] == "ar")["reviewers"].append("layla"))
        repo, _ = load(self.c.root)
        record.run(repo, [])
        self.assertEqual(record.review(repo, "layla", ["locales/ar/desktop/settings.ftl"])[1], [])
        self.c.write("source/desktop/remotes.ftl",
                     "# Screen: Remotes, push. Shown when signing in to GitHub fails.\n"
                     "remotes-push-sign-in-failed = Could not sign in to GitHub.\n")
        self.c.refresh_status()
        script = Script("ar")
        result = self.run_panel(script, surfaces=["desktop"])
        remotes = self.summary(result, "remotes.ftl")
        self.assertEqual((remotes["reused"], remotes["translated"]), (1, 0))
        self.assertIn("remotes-push-sign-in-failed = تعذّر تسجيل الدخول إلى GitHub.", self.text("locales/ar/desktop/remotes.ftl"))
        rec = self.meta("meta/ar/desktop/remotes.ftl.json")["remotes-push-sign-in-failed"]
        self.assertEqual(rec["reused_from"], "locales/ar/desktop/settings.ftl#remotes-sign-in-failed")
        self.assertEqual(script.calls, [])
        self.assertEqual(self.c.problems(), [])

    def test_a_lost_token_is_retried_then_reported(self):
        script = Script("ja", drop_tokens={"about-title"})
        result = self.run_panel(script, surfaces=["desktop"])
        self.assertEqual(self.summary(result, "settings.ftl")["failed"], ["about-title"])
        self.assertNotIn("about-title", self.text("locales/ja/desktop/settings.ftl"))
        self.assertEqual(sum(1 for c in script.calls if c[1] == "propose"), 4)  # two rounds
        # The second round is told what went wrong in the first.
        retries = [p for p in script.prompts if p.startswith("Translate each item.") and "last_attempt_problems" in p]
        self.assertEqual(len(retries), 2)
        self.assertEqual(self.c.problems(), [])

    def test_panel_is_models_json_alone(self):
        def panel(change):
            self.models(change)
            repo, _ = load(self.c.root)
            return translate.Panel.from_repo(repo, Script())

        with self.assertRaisesRegex(ProviderError, "asks for 2 proposers but lists 1"):
            panel(lambda d: d["models"].pop(1))
        one = panel(lambda d: (d["models"].pop(1), d["panel"].update({"proposers": 1})))
        self.assertEqual([m.name for m in one.proposers], ["model-a"])
        with self.assertRaisesRegex(ProviderError, "different providers"):
            panel(lambda d: d["models"][1].update({"provider": "anthropic"}))
        with self.assertRaisesRegex(ProviderError, "no judge"):
            panel(lambda d: d["models"].pop(2))
        three = panel(lambda d: (d["panel"].update({"proposers": 3}),
                                 d["models"].append({"name": "model-d", "provider": "google", "model": "d",
                                                     "role": "proposer", "secret": "D_API_KEY",
                                                     "input_usd_per_mtok": 1, "output_usd_per_mtok": 1})))
        self.assertEqual(len(three.proposers), 3)


class Findings(PanelCase):
    """One test per review finding, named after what must hold."""

    def test_a_persons_edit_not_yet_recorded_is_never_overwritten(self):  # F1
        self.record()
        self.c.edit("locales/ar/desktop/settings.ftl", "settings-general-language-label = اللغة",
                    "settings-general-language-label = لغة العرض")
        self.c.edit("source/desktop/settings.ftl", "= Language", "= Display language")
        self.c.refresh_status()
        result = self.run_panel(Script("ar"), surfaces=["desktop"])
        self.assertIn("settings-general-language-label = لغة العرض", self.text("locales/ar/desktop/settings.ftl"))
        self.assertEqual(self.summary(result, "settings.ftl")["pending"], ["settings-general-language-label"])
        # The record is left for the record job, which credits the person.
        self.assertEqual(self.meta("meta/ar/desktop/settings.ftl.json")["settings-general-language-label"]["origin"], "ai")
        self.assertEqual(self.c.problems(), [])
        # Pages too.
        self.run_panel(Script("ja"), surfaces=["docs"])
        self.c.edit(PAGE, "[ja] Install GitComet", "GitComet をインストール")
        self.c.edit("source/docs/getting-started/index.md", "then open a repository", "then open a folder")
        self.c.refresh_status()
        result = self.run_panel(Script("ja"), surfaces=["docs"])
        self.assertIn("GitComet をインストール", self.text(PAGE))
        self.assertEqual(self.summary(result, "index.md")["pending"], ["page"])

    def test_meaning_lost_twice_is_not_written(self):  # F2
        result = self.run_panel(Script("ja", meaning_lost={"remotes-sign-in-failed"}), surfaces=["desktop"])
        s = self.summary(result, "settings.ftl")
        self.assertEqual(s["failed"], ["remotes-sign-in-failed"])
        self.assertNotIn("remotes-sign-in-failed", self.text("locales/ja/desktop/settings.ftl"))
        self.assertNotIn("remotes-sign-in-failed", self.meta("meta/ja/desktop/settings.ftl.json"))
        self.assertEqual(result.failed, 1)

    def test_an_out_of_date_ai_translation_that_cannot_be_replaced_goes(self):  # F2
        self.run_panel(Script("ja"), surfaces=["desktop", "docs"])
        self.c.edit("source/desktop/settings.ftl", "Could not sign in to GitHub.", "Could not sign in to GitHub. Try again.")
        self.c.edit("source/docs/getting-started/index.md", "then open a repository", "then open a folder")
        self.c.refresh_status()
        result = self.run_panel(Script("ja", meaning_lost={"remotes-sign-in-failed", "block-2"}), surfaces=["desktop", "docs"])
        self.assertEqual(self.summary(result, "settings.ftl")["removed"], ["remotes-sign-in-failed"])
        self.assertNotIn("Could not sign in", self.text("locales/ja/desktop/settings.ftl"))
        self.assertEqual(self.summary(result, "index.md")["removed"], ["page"])
        self.assertFalse((self.c.root / PAGE).exists())
        self.assertFalse((self.c.root / PAGE_META).exists())
        self.assertEqual(self.c.problems(), [])

    def test_memory_needs_text_whose_english_has_not_changed(self):  # F7
        self.record()
        self.c.edit("source/desktop/settings.ftl", "= Language", "= Display language")
        self.c.write("source/desktop/view.ftl",
                     "# Screen: View menu. Opens the display language picker.\nview-display-language = Display language\n")
        self.c.refresh_status()
        result = self.run_panel(Script("ja"), surfaces=["desktop"])
        self.assertEqual(self.summary(result, "view.ftl")["reused"], 0)
        self.assertIn("view-display-language = [ja] Display language", self.text("locales/ja/desktop/view.ftl"))

    def test_the_page_title_counts(self):  # F13
        self.run_panel(Script("ja"), surfaces=["docs"])
        self.c.edit(PAGE, 'title: "[ja] Getting started"', "title: はじめに")
        self.record("kenji")
        self.assertEqual(self.meta(PAGE_META)["page"]["origin"], "edited")
        self.assertEqual(self.meta(PAGE_META)["page"]["edited_by"], ["kenji"])
        self.c.edit("source/docs/getting-started/index.md", "title: Getting started", "title: First steps")
        self.c.refresh_status()
        result = self.run_panel(Script("ja"), surfaces=["docs"])
        s = self.summary(result, "index.md")
        self.assertEqual((s["todo"], s["stale"]), (0, ["page"]))  # a person's page: listed, never replaced
        self.assertIn("title: はじめに", self.text(PAGE))
        self.record()
        self.assertTrue(self.meta(PAGE_META)["page"]["stale"])
        self.assertEqual(self.c.problems(), [])

    def test_terms_are_copied_and_ai_messages_needing_missing_ones_go(self):  # F14
        self.c.write("source/desktop/help.ftl",
                     "# Screen: Remotes, help. Follows the sign-in error.\nremotes-help = { remotes-sign-in-failed } Check your token.\n")
        self.c.refresh_status()
        result = self.run_panel(Script("ja", meaning_lost={"remotes-sign-in-failed"}), surfaces=["desktop"])
        ja = self.text("locales/ja/desktop/settings.ftl")
        self.assertIn("-brand-name = GitComet", ja)
        self.assertFalse((self.c.root / "locales/ja/desktop/help.ftl").exists())  # it needs a message that failed
        self.assertIn("removed remotes-help: it needs messages not translated yet", self.summary(result, "help.ftl")["notes"])
        self.assertEqual(self.c.problems(), [])
        # The check catches a missing term or message too.
        self.c.edit("locales/ja/desktop/settings.ftl", "-brand-name = GitComet", "")
        self.assertTrue(any("refers to the term -brand-name, which no ja file of desktop has" in p for p in self.c.problems()))

    def test_template_tags_and_html_are_protected(self):  # F15, C
        text, tokens = translate.protect_markdown(
            'Press {{ key | kbd }} or {% if mac %}Cmd{% endif %}. <kbd>Esc</kbd> closes <!-- note -->.')
        self.assertEqual(tokens, ["{{ key | kbd }}", "{% if mac %}", "{% endif %}", "<kbd>", "</kbd>", "<!-- note -->"])
        self.assertTrue(translate.has_prose(text))
        self.assertFalse(translate.has_prose(translate.protect_markdown("{% set x = [\n  1\n] %}\n{{ table(x) }}")[0]))

    def test_a_bad_verdict_is_not_written(self):  # F17
        verdict = {
            "about-title": lambda v: None,  # left out
            "remotes-sign-in-failed": lambda v: {**v, "scores": {**v["scores"], "accuracy": "3"}},
        }
        result = self.run_panel(Script("ja", verdict=verdict), surfaces=["desktop"])
        self.assertEqual(sorted(self.summary(result, "settings.ftl")["failed"]), ["about-title", "remotes-sign-in-failed"])
        self.assertEqual(translate.verdict({"text": "x", "scores": {k: 3.0 for k in translate.SCORES}})[2], [])
        self.assertTrue(translate.verdict({"text": "x", "scores": {k: True for k in translate.SCORES}})[2])

    def test_only_true_means_the_same(self):  # F17
        class Says(Script):
            def __call__(self, model, system, user):
                if user.startswith("For each item, is the back-translation"):
                    return json.dumps({"same": {it["key"]: "false" for it in items(user)}})
                return super().__call__(model, system, user)

        result = self.run_panel(Says("ja"), surfaces=["desktop"])
        self.assertEqual(sorted(self.summary(result, "settings.ftl")["failed"]), ["about-title", "remotes-sign-in-failed"])

    def test_legal_files_stop_the_run_before_any_call(self):  # F18
        self.c.write("source/docs/legal/privacy.md", "# Privacy\n\nWe keep your data safe.\n")
        script = Script("ja")
        with self.assertRaisesRegex(translate.Refused, "source/docs/legal/privacy.md"):
            self.run_panel(script, surfaces=["docs"])
        self.assertEqual(script.calls, [])

    def test_english_that_is_gone_is_tidied_in_every_language(self):  # F19
        self.run_panel(Script("ja"), surfaces=["desktop", "docs"])
        self.c.edit("source/desktop/settings.ftl",
                    "\n# Screen: Remotes. Shown when signing in to GitHub fails.\nremotes-sign-in-failed = Could not sign in to GitHub.\n", "\n")
        (self.c.root / "source/docs/getting-started/index.md").unlink()
        self.c.refresh_status()
        result = self.run_panel(Script("ja"), surfaces=["desktop"])  # Japanese and desktop only
        self.assertNotIn("remotes-sign-in-failed", self.text("locales/ar/desktop/settings.ftl"))
        self.assertNotIn("remotes-sign-in-failed", self.text("locales/ja/desktop/settings.ftl"))
        self.assertFalse((self.c.root / "locales/ar/docs/getting-started/index.md").exists())
        self.assertFalse((self.c.root / PAGE).exists())
        self.assertTrue(any(s["removed"] for s in result.summaries))
        self.assertEqual(self.c.problems(), [])

    def test_front_matter_keeps_what_it_does_not_translate(self):  # F20, F35
        self.c.edit_json("surfaces.json", lambda d: next(s for s in d["surfaces"] if s["id"] == "docs").update(
            {"fields": ["title", "description", "navTitle"]}))
        self.c.write("source/docs/getting-started/index.md", self.text("source/docs/getting-started/index.md").replace(
            "title: Getting started\n",
            "title: Getting started\nnavTitle: Start\ntags:\n  - setup\n  - install\n"
            "description: >\n  Install GitComet\n  and open a repository.\norder: 3\n"))
        self.c.refresh_status()
        self.run_panel(Script("ja"), surfaces=["docs"])
        page = self.text(PAGE)
        self.assertIn('navTitle: "[ja] Start"', page)
        self.assertIn('description: "[ja] Install GitComet and open a repository."', page)
        self.assertIn("tags:\n  - setup\n  - install\n", page)
        self.assertIn("order: 3\n", page)
        self.assertEqual(self.c.problems(), [])
        # English moves the page; every translation follows, the person's too.
        self.c.edit(PAGE, '"[ja] Start"', "はじめに")
        self.record("kenji")
        self.c.edit("source/docs/getting-started/index.md", "order: 3", "order: 4")
        self.c.refresh_status()
        self.assertTrue(any("front matter navTitle" not in p and "order stays as in English" in p for p in self.c.problems()))
        self.run_panel(Script("ja"), surfaces=["docs"])
        self.assertIn("order: 4\n", self.text(PAGE))
        self.assertIn("navTitle: はじめに", self.text(PAGE))
        self.assertEqual(self.c.problems(), [])

    def test_glossary_changes_retranslate_ai_and_list_people(self):  # F21
        self.run_panel(Script("ja"), surfaces=["desktop"])
        self.record()
        self.c.edit_json("glossary/terms.json", lambda d: d["protected"].remove("GitHub"))
        self.c.refresh_status()
        script = Script("ja")
        result = self.run_panel(script, surfaces=["desktop"])
        s = self.summary(result, "settings.ftl")
        self.assertEqual(s["todo"], 1)  # the AI message that mentions GitHub
        self.assertEqual(s["translated"], 1)
        # Instructions change: every AI message, and the person's messages are listed.
        self.c.write("locales/ja/instructions.md", self.text("locales/ja/instructions.md") + "\n- **New.** A new rule.\n")
        result = self.run_panel(Script("ja"), surfaces=["desktop"])
        s = self.summary(result, "settings.ftl")
        self.assertEqual(s["translated"], 2)
        self.assertEqual(sorted(s["guidance"]), ["changes-file-count", "settings-general-language-label"])

    def test_the_cost_of_a_call_is_checked_before_it_is_made(self):  # F26
        self.models(lambda d: d["budget"].update({"run_cap_usd": 0.03}))
        script = Script("ja")
        result = self.run_panel(script, surfaces=["desktop"])
        self.assertIn("could cost up to", result.stopped)
        # Each call could cost up to $0.04 or $0.08 at these prices, so none was made.
        self.assertEqual(script.calls, [])

    def test_work_goes_in_batches(self):  # F29
        self.models(lambda d: d["panel"].update({"batch_items": 1}))
        script = Script("ja")
        self.run_panel(script, surfaces=["desktop"])
        self.assertEqual(sum(1 for c in script.calls if c[1] == "propose"), 4)  # two batches of one, two proposers
        self.assertEqual(self.c.problems(), [])

    def test_memory_is_built_once_per_language(self):  # F30
        with mock.patch.object(translate, "human_memory", wraps=translate.human_memory) as memory:
            self.run_panel(Script("ja"))
        self.assertEqual(memory.call_count, 1)

    def test_a_message_with_only_attributes(self):  # F31
        self.c.edit("source/desktop/settings.ftl", "## Settings\n",
                    "## Settings\n\n# Screen: Toolbar. The refresh button, read by screen readers.\n"
                    "toolbar-refresh =\n    .aria-label = Refresh\n    .title = Refresh the repository\n")
        self.c.refresh_status()
        self.run_panel(Script("ja"), surfaces=["desktop"])
        self.assertIn("toolbar-refresh =\n    .aria-label = [ja] Refresh\n    .title = [ja] Refresh the repository",
                      self.text("locales/ja/desktop/settings.ftl"))
        self.assertEqual(self.c.problems(), [])

    def test_debate_and_back_translation_follow_models_json(self):  # F37
        self.models(lambda d: d["panel"].update({"debate_rounds": 0, "back_translation": False}))
        script = Script("ja", disagree={"about-title"})
        self.run_panel(script, surfaces=["desktop"])
        steps = {c[1] for c in script.calls}
        self.assertEqual(steps, {"propose", "judge"})
        self.models(lambda d: d["panel"].update({"debate_rounds": 2}))
        self.c.write("locales/ja/desktop/settings.ftl", "")
        (self.c.root / "meta/ja/desktop/settings.ftl.json").unlink()
        self.c.refresh_status()
        script = Script("ja", disagree={"about-title"})
        self.run_panel(script, surfaces=["desktop"])
        # Both proposers chose the same candidate in the first round, so there is no second.
        self.assertEqual(sum(1 for c in script.calls if c[1] == "debate"), 2)

    def test_the_judge_and_back_translator_are_independent_by_family(self):  # F38
        def local_panel(change):
            data = json.loads(json.dumps(MODELS))
            change(data)
            self.c.write("models.json", json.dumps(data))
            repo, _ = load(self.c.root)
            return translate.Panel.from_repo(repo, Script(), local=True, subscription=lambda p: True)

        with self.assertRaisesRegex(ProviderError, "judge must come from a provider no proposer uses"):
            local_panel(lambda d: d["models"][2].update({"provider": "anthropic"}))
        with self.assertRaisesRegex(ProviderError, "judge must come from a provider no proposer uses"):
            local_panel(lambda d: d["models"][2].update({"provider": "openai"}))
        with self.assertRaisesRegex(ProviderError, "back-translator"):
            local_panel(lambda d: d["models"].append({**d["models"][0], "name": "back", "role": "back-translator"}))
        with self.assertRaisesRegex(ProviderError, "different providers"):
            local_panel(lambda d: (d["models"][0].update({"provider": "google", "local": {"provider": "codex"}}),
                                   d["models"][1].update({"local": {"provider": "codex"}})))

    def test_stale_text_a_person_wrote_gets_a_suggestion_beside_it(self):  # D
        self.c.edit("source/desktop/settings.ftl", "[one] { $count } file", "[one] { $count } changed file")
        self.c.refresh_status()
        result = self.run_panel(Script("ar"), surfaces=["desktop"])
        s = self.summary(result, "settings.ftl")
        self.assertEqual((s["suggested"], s["stale"]), (1, ["changes-file-count"]))
        ar = self.text("locales/ar/desktop/settings.ftl")
        self.assertIn("# origin: edited stale\n# suggestion: changes-file-count = { $count ->\n# suggestion:     [zero]", ar)
        self.assertIn("    [zero] لا توجد ملفات", ar)  # the person's text is still the text
        rec = self.meta("meta/ar/desktop/settings.ftl.json")["changes-file-count"]
        self.assertTrue(rec["stale"])
        self.assertEqual(self.c.problems(), [])
        # The record job keeps the suggestion while it is stale; a person's edit ends it.
        self.record()
        self.assertIn("# suggestion:", self.text("locales/ar/desktop/settings.ftl"))
        self.c.edit("locales/ar/desktop/settings.ftl", "[one] ملف واحد", "[one] ملف واحد معدّل")
        self.record("amira")
        ar = self.text("locales/ar/desktop/settings.ftl")
        self.assertNotIn("# suggestion:", ar)
        self.assertIn("# origin: edited\nchanges-file-count", ar)
        self.assertEqual(self.c.problems(), [])


class ExitCodes(PanelCase):
    def main(self, *args: str) -> tuple[int, str]:
        sys.path.insert(0, str(Path(translate.__file__).resolve().parent.parent))
        import importlib
        cli = importlib.import_module("l10n.__main__")
        out, err = io.StringIO(), io.StringIO()
        with redirect_stdout(out), redirect_stderr(err):
            code = cli.main(["--root", str(self.c.root), *args])
        return code, out.getvalue() + err.getvalue()

    def test_codes(self):
        self.assertEqual(self.main("translate", "--dry-run", "--locale", "ja")[0], 0)
        env = {"A_API_KEY": "a", "B_API_KEY": "b", "C_API_KEY": "c"}
        with mock.patch.dict(os.environ, env), mock.patch.object(providers, "call", Script("ja")):
            code, out = self.main("translate", "--locale", "ja", "--surface", "desktop")
        self.assertEqual(code, 0, out)
        with mock.patch.dict(os.environ, env), \
                mock.patch.object(providers, "call", Script("ja", meaning_lost={"page", "block-0", "block-2"})):
            code, out = self.main("translate", "--locale", "ja", "--surface", "docs")
        self.assertEqual(code, 2, out)
        code, out = self.main("translate", "--locale", "ja", "--surface", "docs")
        self.assertEqual(code, 1)
        self.assertIn("set A_API_KEY, B_API_KEY, C_API_KEY first", out)
        self.c.write("source/docs/legal/terms.md", "# Terms\n")
        self.assertEqual(self.main("translate", "--dry-run")[0], 1)


class Protection(unittest.TestCase):
    def test_placeables_become_tokens_and_come_back(self):
        text, tokens = translate.protect_fluent("m = { $n ->\n    [one] { $n } file\n   *[other] { $n } files\n}")
        self.assertNotIn("{ $n }", text)
        self.assertIn("{ $n ->", text)
        self.assertEqual(translate.restore(text, tokens).count("{ $n }"), 2)

    def test_protection_is_byte_for_byte(self):  # F32
        for raw in ['m = Size { NUMBER({ $n }) }', 'm = Gap {"a  b"} here',
                    'm = { NUMBER($n, minimumFractionDigits: 2) } files', 'm = {"{"} braces {"}"}',
                    'm = { $n ->\n    [one] { $n } "quoted" file\n   *[other] {  $n  } files\n}']:
            text, tokens = translate.protect_fluent(raw)
            self.assertEqual("m = " + translate.restore(text, tokens), raw)
            self.assertNotIn("$n }", text.replace("{ $n ->", ""))

    def test_restore_refuses_a_missing_token(self):
        with self.assertRaises(ValueError):
            translate.restore("no tokens", ["{ $x }"])

    def test_markdown_protection(self):
        text, tokens = translate.protect_markdown("Run `git status`, see [docs](a/b.md) or https://x.dev.")
        self.assertEqual(tokens, ["`git status`", "(a/b.md)", "https://x.dev."])
        self.assertIn("[docs]⟦1⟧", text)

    def test_format_entry_for_messages_with_only_attributes(self):  # F31
        entry = translate.format_entry("m", ".aria-label = A\n.title = B", has_value=False)
        parsed = fluent.parse(entry + "\n").entries[0]
        self.assertEqual((parsed.value, sorted(parsed.attributes)), (None, ["aria-label", "title"]))

    def test_blocks_respect_long_fences_and_html_blocks(self):  # F33, F34
        body = ("Intro.\n\n````markdown\n```sh\nls\n```\n````\n\nAfter the fence.\n\n"
                '<a href="x.csv" download>Download</a>. Then open it.\n\n'
                '<div class="note">\nSkip me.\n</div>\n\n<!-- a comment\n\nwith a blank line -->\n\nLast.\n')
        blocks = translate.split_blocks(body)
        self.assertEqual("\n".join(t for t, _ in blocks), body)
        prose = [t for t, ok in blocks if ok]
        self.assertEqual(prose, ["Intro.", "After the fence.", '<a href="x.csv" download>Download</a>. Then open it.', "Last."])


class CheckMarkup(unittest.TestCase):
    def test_new_markup_in_a_page_is_rejected(self):  # F15
        english = "Install GitComet, then open a repository."
        for added in ['<script>alert(1)</script>', '{{ "x" | safe }}', '{% include "secret.njk" %}',
                      '<div onclick="steal()">', "<!-- hidden -->"]:
            problems = markdown.compare(markdown.read(english), markdown.read("[ja] " + english + " " + added))
            self.assertTrue(problems, added)
        same = '<img alt="Screenshot" src="a.png"> Install.'
        self.assertEqual(markdown.compare(markdown.read(same), markdown.read('<img alt="スクリーンショット" src="a.png"> インストール。')), [])

    def test_new_markup_in_a_message_is_rejected(self):  # F15
        c = Catalog()
        self.addCleanup(c.close)
        repo, _ = load(c.root)
        src = fluent.parse("# c\nm = Read the <a href=\"{ $url }\">guide</a>.\n").entries[0]
        good = fluent.parse("m = <a href=\"{ $url }\">ガイド</a>を読んでください。\n").entries[0]
        bad = fluent.parse("m = <a href=\"{ $url }\" onclick=\"x()\">ガイド</a>\n").entries[0]
        self.assertEqual(check.compare_entry(repo, repo.locale("ja"), src, good), [])
        self.assertTrue(any("HTML and template tags" in p for p in check.compare_entry(repo, repo.locale("ja"), src, bad)))


if __name__ == "__main__":
    unittest.main()

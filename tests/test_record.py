"""The after-merge job (F-13) and review marking (F-14), on the test catalog."""

from __future__ import annotations

import json
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))

from test_check import Catalog  # noqa: E402
from l10n import record  # noqa: E402
from l10n.repo import load  # noqa: E402

AR = "locales/ar/desktop/settings.ftl"
AR_META = "meta/ar/desktop/settings.ftl.json"


class AfterMerge(unittest.TestCase):
    def setUp(self):
        self.c = Catalog()
        self.addCleanup(self.c.close)
        self.c.write("TRANSLATORS.md", (Path(__file__).resolve().parent.parent / "TRANSLATORS.md").read_text(encoding="utf-8"))
        self.record()  # settle the fixture first, as the job would have

    def record(self, *authors: str) -> list[Path]:
        repo, problems = load(self.c.root)
        self.assertEqual(problems, [])
        return record.run(repo, list(authors))

    def meta(self, rel: str = AR_META) -> dict:
        return json.loads((self.c.root / rel).read_text(encoding="utf-8"))

    def text(self, rel: str = AR) -> str:
        return (self.c.root / rel).read_text(encoding="utf-8")

    def status(self) -> dict:
        return json.loads((self.c.root / "status.json").read_text(encoding="utf-8"))["locales"]

    def test_settled_catalog_passes_and_is_stable(self):
        self.assertEqual(self.c.problems(), [])
        self.assertEqual(self.record(), [])

    def test_a_one_line_edit_becomes_edited(self):
        self.c.edit(AR, "= اللغة", "= لغة الواجهة")
        self.record("amira")
        rec = self.meta()["settings-general-language-label"]
        self.assertEqual((rec["origin"], rec["edited_by"]), ("edited", ["amira"]))
        self.assertIn("# origin: edited\nsettings-general-language-label = لغة الواجهة", self.text())
        self.assertEqual(self.status()["ar"]["ai"], 0)
        self.assertIn("## Arabic\n\n- @amira", (self.c.root / "TRANSLATORS.md").read_text(encoding="utf-8"))
        self.assertEqual(self.c.problems(), [])

    def test_a_new_human_translation_gets_a_record(self):
        self.c.edit("locales/ja/desktop/settings.ftl", "changes-file-count", "remotes-sign-in-failed = GitHub にサインインできませんでした。\nchanges-file-count")
        self.record("kenji")
        rec = self.meta("meta/ja/desktop/settings.ftl.json")["remotes-sign-in-failed"]
        self.assertEqual(rec["origin"], "edited")
        self.assertIn("# Screen: Remotes. Shown when signing in to GitHub fails.\n# origin: edited\nremotes-sign-in-failed", self.text("locales/ja/desktop/settings.ftl"))
        self.assertEqual(self.c.problems(), [])

    def test_english_change_makes_human_text_stale_until_touched(self):
        self.c.edit("source/desktop/settings.ftl", "[one] { $count } file", "[one] { $count } changed file")
        self.record()
        rec = self.meta()["changes-file-count"]
        self.assertTrue(rec["stale"])
        self.assertIn("# origin: edited stale\nchanges-file-count", self.text())
        self.assertEqual(self.status()["ar"]["stale"], 1)
        self.assertEqual(self.c.problems(), [])
        # A person updates the translation: no longer stale.
        self.c.edit(AR, "[one] ملف واحد", "[one] ملف واحد معدّل")
        self.record("amira")
        self.assertFalse(self.meta()["changes-file-count"]["stale"])

    def test_english_change_leaves_ai_text_to_the_translate_job(self):
        self.c.edit("source/desktop/settings.ftl", "= Language", "= Display language")
        self.record()
        rec = self.meta()["settings-general-language-label"]
        self.assertEqual((rec["origin"], rec["stale"]), ("ai", False))

    def test_a_page_edit_updates_its_front_matter(self):
        page = "locales/ar/docs/getting-started/index.md"
        self.c.edit(page, "ثبّت GitComet", "نزّل GitComet وثبّته")
        self.record("amira")
        self.assertEqual(self.meta("meta/ar/docs/getting-started/index.md.json")["page"]["origin"], "edited")
        self.assertIn("origin: edited", self.text(page))
        self.assertEqual(self.c.problems(), [])

    def test_a_listed_reviewer_marks_a_file_reviewed(self):
        self.c.edit_json("locales.json", lambda d: next(l for l in d["locales"] if l["tag"] == "ar")["reviewers"].append("layla"))
        repo, _ = load(self.c.root)
        written, refused = record.review(repo, "layla", {AR: None})
        self.assertEqual(refused, [])
        meta = self.meta()
        self.assertEqual(meta["settings-general-language-label"]["origin"], "reviewed")
        self.assertEqual(meta["settings-general-language-label"]["reviewed_by"], ["layla"])
        self.assertIn("# origin: reviewed\nsettings-general-language-label", self.text())
        self.assertEqual(self.status()["ar"]["ai"], 0)

    def test_an_unlisted_reviewer_is_refused(self):
        repo, _ = load(self.c.root)
        written, refused = record.review(repo, "mallory", {AR: None})
        self.assertEqual(written, [])
        self.assertIn("mallory is not a listed reviewer for ar", refused[0])

    def test_an_approval_marks_only_what_the_pull_request_changed(self):
        self.c.edit_json("locales.json", lambda d: next(l for l in d["locales"] if l["tag"] == "ar")["reviewers"].append("layla"))
        before = self.text()
        self.c.edit(AR, "= اللغة", "= لغة الواجهة")
        repo, _ = load(self.c.root)
        targets = record.changed_messages(repo, {AR: before})
        self.assertEqual(targets, {AR: {"settings-general-language-label"}})
        record.review(repo, "layla", targets)
        meta = self.meta()
        self.assertEqual(meta["settings-general-language-label"]["origin"], "reviewed")
        self.assertEqual(meta["changes-file-count"]["origin"], "edited")

    def test_an_edit_after_review_is_edited_again(self):
        self.c.edit_json("locales.json", lambda d: next(l for l in d["locales"] if l["tag"] == "ar")["reviewers"].append("layla"))
        repo, _ = load(self.c.root)
        record.review(repo, "layla", {AR: None})
        self.c.edit(AR, "= اللغة", "= لغة الواجهة")
        self.record("omar")
        self.assertEqual(self.meta()["settings-general-language-label"]["origin"], "edited")


if __name__ == "__main__":
    unittest.main()

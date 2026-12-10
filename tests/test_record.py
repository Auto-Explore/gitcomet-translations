"""The after-merge job (F-13) and review marking (F-14), on the test catalog."""

from __future__ import annotations

import io
import json
import os
import subprocess
import sys
import unittest
from contextlib import redirect_stderr, redirect_stdout
from datetime import datetime, timezone
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))

from test_check import Catalog  # noqa: E402
from l10n import github, record  # noqa: E402
from l10n.repo import load  # noqa: E402

AR = "locales/ar/desktop/settings.ftl"
AR_META = "meta/ar/desktop/settings.ftl.json"
JA = "locales/ja/desktop/settings.ftl"


def add_reviewer(c: Catalog, tag: str, login: str) -> None:
    c.edit_json("locales.json", lambda d: next(l for l in d["locales"] if l["tag"] == tag)["reviewers"].append(login))


class RecordCase(unittest.TestCase):
    def setUp(self):
        self.c = Catalog()
        self.addCleanup(self.c.close)
        self.c.write("TRANSLATORS.md", (Path(__file__).resolve().parent.parent / "TRANSLATORS.md").read_text(encoding="utf-8"))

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

    def translators(self) -> str:
        return (self.c.root / "TRANSLATORS.md").read_text(encoding="utf-8")


class AfterMerge(RecordCase):
    def setUp(self):
        super().setUp()
        self.record()  # settle the fixture first, as the job would have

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
        self.assertIn("## Arabic\n\n- @amira", self.translators())
        self.assertEqual(self.c.problems(), [])

    def test_a_new_human_translation_gets_a_record(self):
        self.c.edit(JA, "changes-file-count", "remotes-sign-in-failed = GitHub にサインインできませんでした。\nchanges-file-count")
        self.record("kenji")
        rec = self.meta("meta/ja/desktop/settings.ftl.json")["remotes-sign-in-failed"]
        self.assertEqual(rec["origin"], "edited")
        self.assertIn("# Screen: Remotes. Shown when signing in to GitHub fails.\n# origin: edited\nremotes-sign-in-failed",
                      self.text(JA))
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

    def test_a_title_edit_alone_is_an_edit(self):  # F13
        page = "locales/ar/docs/getting-started/index.md"
        self.c.edit_json("meta/ar/docs/getting-started/index.md.json", lambda d: None)
        repo, _ = load(self.c.root)
        before = record.page_hash(self.text(page), record.page_fields(repo.surface("docs")))
        self.c.edit(page, "title: البدء", "title: البداية")
        self.assertNotEqual(record.page_hash(self.text(page), record.page_fields(repo.surface("docs"))), before)

    def test_front_matter_lists_and_folded_text_survive(self):  # F20
        page = "locales/ar/docs/getting-started/index.md"
        extra = "tags:\n  - setup\n  - install\ndescription: >\n  Two lines\n  of text\n"
        self.c.edit("source/docs/getting-started/index.md", "title: Getting started\n", "title: Getting started\n" + extra)
        self.c.edit(page, "title: البدء\n", "title: البدء\n" + extra.replace("Two lines\n  of text", "سطران\n  من النص"))
        self.record("amira")
        self.assertIn("tags:\n  - setup\n  - install\ndescription: >\n  سطران\n  من النص\norigin: edited", self.text(page))
        self.assertEqual(self.c.problems(), [])

    def test_a_listed_reviewer_marks_a_file_reviewed(self):
        add_reviewer(self.c, "ar", "layla")
        repo, _ = load(self.c.root)
        written, refused = record.review(repo, "layla", [AR])
        self.assertEqual(refused, [])
        meta = self.meta()
        self.assertEqual(meta["settings-general-language-label"]["origin"], "reviewed")
        self.assertEqual(meta["settings-general-language-label"]["reviewed_by"], ["layla"])
        self.assertIn("# origin: reviewed\nsettings-general-language-label", self.text())
        self.assertEqual(self.status()["ar"]["ai"], 0)
        # Only the file and the status were written.
        self.assertEqual({p.relative_to(self.c.root).as_posix() for p in written},
                         {AR, AR_META, "status.json", "README.md"})

    def test_an_unlisted_reviewer_is_refused(self):
        repo, _ = load(self.c.root)
        written, refused = record.review(repo, "mallory", [AR])
        self.assertEqual(written, [])
        self.assertIn("mallory is not a listed reviewer for ar", refused[0])

    def test_a_refused_review_writes_nothing(self):  # F23
        self.c.edit(AR, "= اللغة", "= لغة الواجهة")  # a person's edit, not yet recorded
        before = {p: p.read_bytes() for p in self.c.root.rglob("*") if p.is_file()}
        tools = Path(record.__file__).resolve().parent
        out = subprocess.run([sys.executable, str(tools), "--root", str(self.c.root), "review", "--reviewer", "stranger",
                              "--file", AR], capture_output=True, text=True)
        self.assertEqual(out.returncode, 1)
        self.assertIn("Nothing was written.", out.stderr)
        self.assertEqual({p: p.read_bytes() for p in self.c.root.rglob("*") if p.is_file()}, before)
        # One refused target refuses them all.
        add_reviewer(self.c, "ar", "layla")
        repo, _ = load(self.c.root)
        written, refused = record.review(repo, "layla", [AR, "locales/ja/desktop/settings.ftl"])
        self.assertEqual(written, [])
        self.assertIn("layla is not a listed reviewer for ja", refused[0])

    def test_review_targets_stay_inside_the_language(self):  # F10
        add_reviewer(self.c, "ar", "layla")
        repo, _ = load(self.c.root)
        for target in ["locales/ar/desktop/../../ja/desktop/settings.ftl", "locales/ar/desktop/./settings.ftl",
                       "locales/ar/../ja/desktop/settings.ftl", "locales/ar/desktop/settings.ftl/..",
                       "locales/ar/desktop/missing.ftl", "meta/ar/desktop/settings.ftl.json"]:
            written, refused = record.review(repo, "layla", [target])
            self.assertEqual(written, [], target)
            self.assertTrue(refused, target)
        os.symlink("../../ja/desktop", self.c.root / "locales/ar/desktop/sub")
        os.symlink(".", self.c.root / "source/desktop/sub")
        (self.c.root / "meta/ja/desktop").mkdir(parents=True, exist_ok=True)
        os.symlink("../../ja/desktop", self.c.root / "meta/ar/desktop/sub")
        self.assertTrue(any("symbolic links are not allowed" in p for p in self.c.problems()))
        repo, _ = load(self.c.root)
        written, refused = record.review(repo, "layla", ["locales/ar/desktop/sub/settings.ftl"])
        self.assertEqual(written, [])
        self.assertTrue(refused)

    def test_an_edit_after_review_is_edited_again(self):
        add_reviewer(self.c, "ar", "layla")
        repo, _ = load(self.c.root)
        record.review(repo, "layla", [AR])
        self.c.edit(AR, "= اللغة", "= لغة الواجهة")
        self.record("omar")
        self.assertEqual(self.meta()["settings-general-language-label"]["origin"], "edited")


class FakeGitHub:
    """What the record job asks GitHub, answered from a script."""

    def __init__(self):
        self.pulls: dict[str, dict] = {}
        self.review_lists: dict[int, list[dict]] = {}
        self.comments: list[dict] = []
        self.authors: dict[str, str] = {}

    def pull_for_commit(self, sha):
        return self.pulls.get(sha)

    def commit_author(self, sha):
        return self.authors.get(sha)

    def reviews(self, number):
        return self.review_lists.get(number, [])

    def comments_since(self, since):
        return [c for c in self.comments if github.timestamp(c["created_at"]) >= since]

    def latest_comment_id(self):
        return max([c["id"] for c in self.comments], default=0)

    def merged(self, sha, number, author, approvals=(), head="head", stale_approvals=()):
        self.pulls[sha] = {"number": number, "user": {"login": author, "type": "Bot" if author.endswith("[bot]") else "User"},
                           "head": {"sha": head}, "merge_commit_sha": sha}
        reviews = [{"id": n, "user": {"login": a}, "state": "APPROVED", "commit_id": head,
                    "submitted_at": "2026-01-01T00:00:00Z"} for n, a in enumerate(approvals)]
        reviews += [{"id": 100 + n, "user": {"login": a}, "state": "APPROVED", "commit_id": "older",
                     "submitted_at": "2026-01-01T00:00:00Z"} for n, a in enumerate(stale_approvals)]
        self.review_lists[number] = reviews

    def comment(self, cid, login, body, when):
        self.comments.append({"id": cid, "user": {"login": login}, "body": body, "created_at": iso(when)})


def iso(when: int) -> str:
    return datetime.fromtimestamp(when, timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


class Replay(RecordCase):
    """record --github: every merge and /reviewed comment since the last run, in order (F8, F9, F22)."""

    T0 = 1_780_000_000

    def setUp(self):
        super().setUp()
        add_reviewer(self.c, "ar", "layla")
        self.c.refresh_status()
        self.gh = FakeGitHub()
        self.clock = self.T0
        self.git("init", "-q", "-b", "main")
        self.commit("base")
        self.run_job()  # the first run records the files as they are

    def git(self, *args: str, when: int | None = None) -> str:
        env = dict(os.environ, GIT_AUTHOR_NAME="t", GIT_AUTHOR_EMAIL="t@example.com",
                   GIT_COMMITTER_NAME="t", GIT_COMMITTER_EMAIL="t@example.com")
        if when is not None:
            env["GIT_AUTHOR_DATE"] = env["GIT_COMMITTER_DATE"] = f"@{when} +0000"
        return subprocess.run(["git", *args], cwd=self.c.root, check=True, capture_output=True, text=True,
                              env=env).stdout.strip()

    def commit(self, message: str) -> str:
        self.clock += 60
        self.git("add", "-A")
        self.git("commit", "-q", "--allow-empty", "-m", message, when=self.clock)
        return self.git("rev-parse", "HEAD")

    def run_job(self) -> tuple[list[str], list[str]]:
        repo, problems = load(self.c.root)
        self.assertEqual(problems, [])
        written, log = record.run_github(repo, self.gh)
        if written:
            self.commit(record.RECORDS_SUBJECT)
        return [p.relative_to(self.c.root).as_posix() for p in written], log

    def test_every_merge_is_credited_in_one_run(self):  # F8
        self.c.edit(AR, "= اللغة", "= لغة الواجهة")
        self.gh.merged(self.commit("Fix the language label"), 11, "amira")
        self.c.edit(AR, "[one] ملف واحد", "[one] ملف واحد فقط")
        self.gh.merged(self.commit("Fix the file count"), 12, "omar", approvals=["layla"])
        written, log = self.run_job()
        meta = self.meta()
        self.assertEqual(meta["settings-general-language-label"]["edited_by"], ["amira"])
        self.assertEqual(meta["settings-general-language-label"]["origin"], "edited")
        self.assertEqual(meta["changes-file-count"]["edited_by"], ["omar"])
        self.assertEqual((meta["changes-file-count"]["origin"], meta["changes-file-count"]["reviewed_by"]), ("reviewed", ["layla"]))
        self.assertIn("- @amira\n- @omar", self.translators())
        self.assertIn(record.STATE, written)
        self.assertEqual(self.c.problems(), [])
        # Nothing new: nothing written, no commit.
        self.assertEqual(self.run_job()[0], [])

    def test_staleness_is_against_the_english_of_the_time(self):  # F8
        self.c.edit(AR, "= اللغة", "= لغة الواجهة")
        self.gh.merged(self.commit("A person's fix"), 11, "amira")
        self.c.edit("source/desktop/settings.ftl", "= Language", "= Display language")
        self.c.refresh_status()
        self.gh.merged(self.commit("English sync"), 12, "gitcomet-translations[bot]")
        self.run_job()
        rec = self.meta()["settings-general-language-label"]
        self.assertEqual((rec["origin"], rec["stale"], rec["edited_by"]), ("edited", True, ["amira"]))

    def test_only_an_approval_of_the_last_commit_counts(self):  # F9
        self.c.edit(AR, "= اللغة", "= لغة الواجهة")
        self.gh.merged(self.commit("Fix"), 11, "amira", stale_approvals=["layla"])
        self.run_job()
        self.assertEqual(self.meta()["settings-general-language-label"]["origin"], "edited")
        self.assertEqual(github.effective_approvers([
            {"id": 1, "user": {"login": "layla"}, "state": "APPROVED", "commit_id": "h", "submitted_at": "2026-01-01T00:00:00Z"},
            {"id": 2, "user": {"login": "layla"}, "state": "CHANGES_REQUESTED", "commit_id": "h", "submitted_at": "2026-01-02T00:00:00Z"},
            {"id": 3, "user": {"login": "omar"}, "state": "APPROVED", "commit_id": "h", "submitted_at": "2026-01-01T00:00:00Z"},
            {"id": 4, "user": {"login": "omar"}, "state": "COMMENTED", "commit_id": "h", "submitted_at": "2026-01-03T00:00:00Z"},
        ], "h"), {"omar"})

    def test_approving_the_tools_text_reviews_nothing(self):  # F9
        self.c.edit(AR, "= اللغة", "= لغة العرض")
        h = None
        repo, _ = load(self.c.root)
        surface = repo.surface("desktop")
        units = record.translated_units(surface, self.text("source/desktop/settings.ftl"), self.text())
        h = units["settings-general-language-label"]
        self.c.edit_json(AR_META, lambda d: d["settings-general-language-label"].update({"ai_hash": h, "text_hash": h}))
        self.c.refresh_status()
        self.gh.merged(self.commit("Translate with the model panel"), 13, "gitcomet-translations[bot]", approvals=["layla"])
        self.run_job()
        rec = self.meta()["settings-general-language-label"]
        self.assertEqual((rec["origin"], rec["reviewed_by"], rec["edited_by"]), ("ai", [], []))

    def test_reviewed_comments_apply_in_order(self):  # F22
        self.gh.comment(5001, "layla", f"/reviewed {AR}", self.clock + 30)
        self.c.edit(AR, "= اللغة", "= لغة الواجهة")
        self.clock += 60
        self.gh.merged(self.commit("A later fix"), 14, "amira")
        self.gh.comment(5002, "mallory", f"/reviewed {AR}", self.clock + 30)
        self.gh.comment(5003, "layla", "/reviewed locales/ar/desktop/../../ja/desktop/settings.ftl", self.clock + 40)
        written, log = self.run_job()
        meta = self.meta()
        self.assertEqual(meta["changes-file-count"]["origin"], "reviewed")  # reviewed, untouched since
        self.assertEqual(meta["settings-general-language-label"]["origin"], "edited")  # changed after the review
        self.assertTrue(any("mallory" in line and "refused" in line for line in log))
        self.assertTrue(any("5003" not in line and "../" in line and "refused" in line for line in log))
        state = json.loads((self.c.root / record.STATE).read_text(encoding="utf-8"))
        self.assertEqual(state["comment"], 5003)
        # A comment is applied once.
        self.c.edit(AR, "= لغة الواجهة", "= لغة الواجهة الجديدة")
        self.gh.merged(self.commit("Another fix"), 15, "omar")
        self.run_job()
        self.assertEqual(self.meta()["settings-general-language-label"]["edited_by"], ["amira", "omar"])
        self.assertEqual(self.meta()["changes-file-count"]["reviewed_by"], ["layla"])

    def test_a_push_without_a_pull_request_credits_the_commit_author(self):
        self.c.edit(AR, "= اللغة", "= لغة الواجهة")
        sha = self.commit("Direct fix")
        self.gh.authors[sha] = "maintainer"
        self.run_job()
        self.assertEqual(self.meta()["settings-general-language-label"]["edited_by"], ["maintainer"])


if __name__ == "__main__":
    unittest.main()

"""The check against a small catalog, and against each seeded mistake.

Run from the repository root: python3 -m unittest discover -s tests
"""

from __future__ import annotations

import json
import os
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from l10n import check, fluent, status  # noqa: E402
from l10n.guidance import ascii_word  # noqa: E402
from l10n.repo import load  # noqa: E402

SOURCE_FTL = """\
## Settings

# Screen: Settings, General. Label of the language selector.
settings-general-language-label = Language

# Screen: Changes. { $count } is the number of changed files.
changes-file-count = { $count ->
    [one] { $count } file
   *[other] { $count } files
}

# Screen: About. The product name; never translated.
-brand-name = GitComet

# Screen: About dialog. { $version } is the version number.
about-title = About { -brand-name } { $version }
    .aria-label = About { -brand-name }

# Screen: Remotes. Shown when signing in to GitHub fails.
remotes-sign-in-failed = Could not sign in to GitHub.
"""

AR_FTL = """\
# Screen: Settings, General. Label of the language selector.
# origin: ai
settings-general-language-label = اللغة

# Screen: Changes. { $count } is the number of changed files.
# origin: edited
changes-file-count = { $count ->
    [zero] لا توجد ملفات
    [one] ملف واحد
    [two] ملفان
    [few] { $count } ملفات
    [many] { $count } ملفًا
   *[other] { $count } ملف
}

-brand-name = GitComet

about-title = حول { -brand-name } { $version }
    .aria-label = حول { -brand-name }

remotes-sign-in-failed = تعذّر تسجيل الدخول إلى GitHub.
"""

JA_FTL = """\
settings-general-language-label = 言語
changes-file-count = { $count } 個のファイル
"""

SOURCE_MD = """\
---
title: Getting started
---
# Getting started {#getting-started}

Install GitComet, then open a repository. See [the guide](../guide/index.md) or <https://gitcomet.dev>.

```sh
gitcomet open .
```

Run `gitcomet --help` for options.
"""

AR_MD = """\
---
title: البدء
origin: ai
---
# البدء {#getting-started}

ثبّت GitComet ثم افتح مستودعًا. راجع [الدليل](../guide/index.md) أو <https://gitcomet.dev>.

```sh
gitcomet open .
```

شغّل `gitcomet --help` لعرض الخيارات.
"""

def _hashes(text: str) -> dict[str, str]:
    return {e.id: e.content_hash() for e in fluent.parse(text).entries}


_SRC, _AR = _hashes(SOURCE_FTL), _hashes(AR_FTL)
AR_RECORDS = {
    "settings-general-language-label": {
        "origin": "ai", "stale": False, "source_hash": _SRC["settings-general-language-label"],
        "ai_hash": _AR["settings-general-language-label"],
        "panel": {"scores": {"accuracy": 3, "terminology": 3, "fluency": 1, "style": 3}},
    },
    "changes-file-count": {
        "origin": "edited", "stale": False, "source_hash": _SRC["changes-file-count"],
        "ai_hash": "000000000000", "text_hash": _AR["changes-file-count"],
    },
}


class Catalog:
    """A throwaway copy of the repository's manifests with a small catalog."""

    def __init__(self) -> None:
        self.dir = tempfile.TemporaryDirectory()
        self.root = Path(self.dir.name)
        for name in ("locales.json", "surfaces.json", "models.json", "glossary/terms.json", "README.md"):
            (self.root / name).parent.mkdir(parents=True, exist_ok=True)
            shutil.copy(ROOT / name, self.root / name)
        for instructions in ROOT.glob("locales/*/instructions.md"):
            target = self.root / instructions.relative_to(ROOT)
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy(instructions, target)
        self.write("source/desktop/settings.ftl", SOURCE_FTL)
        self.write("locales/ar/desktop/settings.ftl", AR_FTL)
        self.write("locales/ja/desktop/settings.ftl", JA_FTL)
        self.write("source/docs/getting-started/index.md", SOURCE_MD)
        self.write("locales/ar/docs/getting-started/index.md", AR_MD)
        self.write("meta/ar/desktop/settings.ftl.json", json.dumps(AR_RECORDS))
        self.write("meta/ar/docs/getting-started/index.md.json", json.dumps({"page": {"origin": "ai"}}))
        self.refresh_status()

    def write(self, rel: str, text: str) -> None:
        path = self.root / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding="utf-8")

    def edit(self, rel: str, old: str, new: str) -> None:
        path = self.root / rel
        text = path.read_text(encoding="utf-8")
        assert old in text, f"{old!r} not in {rel}"
        path.write_text(text.replace(old, new, 1), encoding="utf-8")

    def edit_json(self, rel: str, change) -> None:
        path = self.root / rel
        data = json.loads(path.read_text(encoding="utf-8"))
        change(data)
        path.write_text(json.dumps(data, ensure_ascii=False), encoding="utf-8")

    def refresh_status(self) -> None:
        repo, problems = load(self.root)
        assert not problems, problems
        status.write(repo)

    def problems(self, base: str | None = None) -> list[str]:
        return [str(p) for p in check.run(self.root, base)]

    def close(self) -> None:
        self.dir.cleanup()


class CleanCatalog(unittest.TestCase):
    def test_the_real_repository_passes(self):
        self.assertEqual([str(p) for p in check.run(ROOT)], [])

    def test_the_package_fixture_passes_and_matches_the_manifests(self):
        fixture = ROOT / "tests" / "fixtures" / "catalog"
        self.assertEqual([str(p) for p in check.run(fixture)], [])
        names = ["locales.json", "surfaces.json", "models.json", "glossary/terms.json"]
        names += [p.relative_to(ROOT).as_posix() for p in ROOT.glob("locales/*/instructions.md")]
        for name in names:
            self.assertEqual((fixture / name).read_text(encoding="utf-8"), (ROOT / name).read_text(encoding="utf-8"),
                             f"tests/fixtures/catalog/{name} must be a copy of {name}")

    def test_the_test_catalog_passes(self):
        c = Catalog()
        self.addCleanup(c.close)
        self.assertEqual(c.problems(), [])

    def test_status_counts_the_records(self):
        c = Catalog()
        self.addCleanup(c.close)
        data = json.loads((c.root / "status.json").read_text(encoding="utf-8"))
        ar = data["locales"]["ar"]
        # Five source messages plus one page; two messages and the page have records.
        self.assertEqual(ar["messages"], 6)
        self.assertEqual((ar["ai"], ar["edited"], ar["reviewed"], ar["missing"]), (2, 1, 0, 3))
        self.assertEqual(ar["low_score"], 1)
        self.assertEqual(ar["tier"], "ai")
        self.assertEqual(data["locales"]["ja"]["missing"], 6)


class SeededMistakes(unittest.TestCase):
    """Each test seeds one mistake and expects the check to name it."""

    def setUp(self):
        self.c = Catalog()
        self.addCleanup(self.c.close)

    def assertFails(self, fragment: str, base: str | None = None):
        problems = self.c.problems(base)
        self.assertTrue(any(fragment in p for p in problems), f"expected {fragment!r} in {problems}")

    # Fluent
    def test_missing_placeholder(self):
        self.c.edit("locales/ar/desktop/settings.ftl", "حول { -brand-name } { $version }", "حول { -brand-name }")
        self.assertFails("about-title: placeholder { $version } is missing")

    def test_renamed_placeholder(self):
        self.c.edit("locales/ar/desktop/settings.ftl", "{ $version }", "{ $versio }")
        self.assertFails("placeholder { $versio } is not in English")

    def test_missing_plural_form(self):
        self.c.edit("locales/ar/desktop/settings.ftl", "    [two] ملفان\n", "")
        self.assertFails("plural select on $count is missing [two]")

    def test_plural_select_dropped_in_arabic(self):
        self.c.edit("locales/ar/desktop/settings.ftl", "    [zero] لا توجد ملفات\n", "")
        self.assertFails("is missing [zero]")

    def test_plural_form_the_language_lacks(self):
        self.c.edit("locales/ja/desktop/settings.ftl", "changes-file-count = { $count } 個のファイル",
                    "changes-file-count = { $count ->\n    [one] 1 個のファイル\n   *[other] { $count } 個のファイル\n}")
        self.assertFails("plural form [one] does not exist in Japanese")

    def test_syntax_error(self):
        self.c.edit("locales/ar/desktop/settings.ftl", "= اللغة", "= { اللغة")
        self.assertFails("settings-general-language-label:")

    def test_missing_default_variant(self):
        self.c.edit("locales/ar/desktop/settings.ftl", "   *[other] { $count } ملف", "    [other] { $count } ملف")
        self.assertFails("needs one default variant")

    def test_attribute_dropped(self):
        self.c.edit("locales/ar/desktop/settings.ftl", "    .aria-label = حول { -brand-name }\n", "")
        self.assertFails("attributes must match English")

    def test_term_reference_replaced(self):
        self.c.edit("locales/ar/desktop/settings.ftl", "حول { -brand-name } { $version }", "حول جيت كومت { $version }")
        self.assertFails("term references must match English")

    def test_protected_word_translated(self):
        self.c.edit("locales/ar/desktop/settings.ftl", "إلى GitHub.", "إلى جيت هب.")
        self.assertFails("keep 'GitHub' exactly as written")

    def test_protected_word_inside_japanese_text_is_found(self):  # F36
        self.c.write("locales/ja/desktop/settings.ftl", JA_FTL + "remotes-sign-in-failed = GitHubにサインインできませんでした。\n")
        self.assertEqual(self.c.problems(), [])
        self.c.edit("locales/ja/desktop/settings.ftl", "GitHubに", "ギットハブに")
        self.assertFails("keep 'GitHub' exactly as written")

    def test_protected_word_at_the_start_of_an_attribute_is_found(self):
        entry = fluent.parse("home-page = Git GUI\n    .description = Git क्लाइंट\n").entries[0]
        self.assertEqual(ascii_word("Git").findall(entry.all_info().plain_text), ["Git", "Git"])

    def test_a_term_the_language_lacks_is_named(self):  # F14
        self.c.edit("locales/ar/desktop/settings.ftl", "-brand-name = GitComet\n", "")
        self.assertFails("refers to the term -brand-name, which no ar file of desktop has")

    def test_unknown_id(self):
        self.c.edit("locales/ar/desktop/settings.ftl", "settings-general-language-label =", "settings-general-langauge-label =")
        self.assertFails("settings-general-langauge-label: not in the English file")

    def test_duplicate_translation(self):
        self.c.edit("locales/ja/desktop/settings.ftl", "changes-file-count", "settings-general-language-label")
        self.assertFails("translated twice")

    def test_translation_without_english_file(self):
        self.c.write("locales/ar/desktop/history.ftl", "history-title = السجل\n")
        self.assertFails("no English file source/desktop/history.ftl")

    def test_source_without_translator_comment(self):
        self.c.edit("source/desktop/settings.ftl", "# Screen: Remotes. Shown when signing in to GitHub fails.\n", "")
        self.assertFails("remotes-sign-in-failed: needs a translator comment")

    def test_source_id_not_lowercase(self):
        self.c.edit("source/desktop/settings.ftl", "remotes-sign-in-failed =", "remotesSignInFailed =")
        self.assertFails("remotesSignInFailed: ids are lowercase words")

    def test_source_duplicate_id_across_files(self):
        self.c.write("source/desktop/other.ftl", "# Screen: x.\nsettings-general-language-label = Language\n")
        self.assertFails("settings-general-language-label: already defined in source/desktop/")

    # Pages
    def test_code_block_changed(self):
        self.c.edit("locales/ar/docs/getting-started/index.md", "gitcomet open .", "gitcomet افتح .")
        self.assertFails("code blocks must match English")

    def test_inline_code_changed(self):
        self.c.edit("locales/ar/docs/getting-started/index.md", "`gitcomet --help`", "`gitcomet --مساعدة`")
        self.assertFails("inline code must match English")

    def test_link_target_changed(self):
        self.c.edit("locales/ar/docs/getting-started/index.md", "(../guide/index.md)", "(../دليل/index.md)")
        self.assertFails("URLs and link targets must match English")

    def test_url_dropped(self):
        self.c.edit("locales/ar/docs/getting-started/index.md", " أو <https://gitcomet.dev>", "")
        self.assertFails("URLs and link targets must match English")

    def test_heading_dropped_or_moved_to_another_level(self):
        english = "## One\n\nText.\n\n### Two\n\n```sh\n# a comment\n```\n"
        for name in ("source", "locales/ar"):
            path = f"{name}/docs/getting-started/index.md"
            self.c.write(path, (self.c.root / path).read_text(encoding="utf-8") + "\n" + english)
        self.assertEqual(self.c.problems(), [])
        self.c.edit("locales/ar/docs/getting-started/index.md", "### Two", "## Two")
        self.assertFails("headings must match English in number, order and level: 3 in English, 3 here")
        self.c.edit("locales/ar/docs/getting-started/index.md", "## Two", "Two")
        self.assertFails("3 in English, 2 here")

    def test_heading_id_changed(self):
        self.c.edit("locales/ar/docs/getting-started/index.md", "{#getting-started}", "{#البدء}")
        self.assertFails("heading ids must match English")

    def test_front_matter_key_dropped(self):
        self.c.edit("locales/ar/docs/getting-started/index.md", "title: البدء\n", "")
        self.assertFails("front matter needs title")

    def with_order(self):
        """The English page gains a field the tool does not translate."""
        self.c.edit("source/docs/getting-started/index.md", "title: Getting started\n", "title: Getting started\norder: 3\n")
        self.c.edit("locales/ar/docs/getting-started/index.md", "title: البدء\n", "title: البدء\norder: 3\n")
        self.assertEqual(self.c.problems(), [])

    def test_front_matter_the_tool_copies_is_not_translated(self):  # F20, F35
        self.with_order()
        self.c.edit("locales/ar/docs/getting-started/index.md", "order: 3", "order: ٣")
        self.assertFails("front matter order stays as in English: the tool copies it")

    def test_front_matter_key_the_english_lacks(self):  # F20
        self.c.edit("locales/ar/docs/getting-started/index.md", "title: البدء\n", "title: البدء\nlayout: rtl\n")
        self.assertFails("front matter layout is not in the English page")

    def test_front_matter_title_is_one_line(self):  # F20
        self.c.edit("locales/ar/docs/getting-started/index.md", "title: البدء\n", "title:\n  - البدء\n")
        self.assertFails("front matter title is one line of text, as in English")

    # Layout and the manifests
    def test_launch_language_without_instructions(self):
        (self.c.root / "locales/hi/instructions.md").unlink()
        self.assertFails("locales/hi/instructions.md: every launch language needs its instructions")

    def test_glossary_term_for_unknown_language(self):
        self.c.edit_json("glossary/terms.json", lambda d: d["terms"][0]["translations"].update({"fr": "commit"}))
        self.assertFails("commit: unknown locale fr")

    def test_unknown_locale_folder(self):
        self.c.write("locales/fr/desktop/settings.ftl", "")
        self.assertFails("locales/fr: unknown locale")

    def test_unknown_surface_folder(self):
        self.c.write("source/cli/help.ftl", "")
        self.assertFails("source/cli: unknown surface")

    def test_unknown_surface_under_a_locale(self):
        self.c.write("locales/ar/cli/help.ftl", "")
        self.assertFails("locales/ar/cli: unknown surface")

    def test_pseudo_language_committed(self):
        self.c.write("locales/en-XA/desktop/settings.ftl", "")
        self.assertFails("pseudo-languages are generated at build time")

    def test_legal_document_as_a_page(self):
        self.c.write("source/docs/legal/privacy.md", "# Privacy\n")
        self.assertFails("legal and policy documents stay English")

    def test_manifest_unknown_key(self):
        self.c.edit_json("locales.json", lambda d: d["locales"][1].update({"colour": "red"}))
        self.assertFails("zh-Hans: unknown key colour")

    def test_manifest_bad_tag(self):
        self.c.edit_json("locales.json", lambda d: d["locales"][1].update({"tag": "zh_Hans"}))
        self.assertFails("zh_Hans: not a BCP 47 tag")

    def test_chinese_never_falls_back_to_chinese(self):
        self.c.edit_json("locales.json", lambda d: d["locales"][2].update({"fallback": ["zh-Hans", "en"]}))
        self.assertFails("zh-Hant: fallback must be [\"en\"]")

    def test_model_secret_is_a_model_key(self):  # F5
        self.c.edit_json("models.json", lambda d: d["models"][0].update({"secret": "L10N_APP_PRIVATE_KEY"}))
        self.assertFails("claude-opus: secret must be the name of an environment variable ending in _API_KEY")

    def test_model_prices_are_required(self):  # F26
        self.c.edit_json("models.json", lambda d: d["models"][2].pop("output_usd_per_mtok"))
        self.assertFails("deepseek-pro: input_usd_per_mtok and output_usd_per_mtok must be its API prices")

    def test_panel_settings_are_checked(self):  # F37
        self.c.edit_json("models.json", lambda d: d["panel"].update({"debate_rounds": 9, "back_translation": "no"}))
        self.assertFails("panel.debate_rounds must be a whole number from 0 to 3")
        self.assertFails("panel.back_translation must be true or false")

    def test_surface_unknown_format(self):
        self.c.edit_json("surfaces.json", lambda d: d["surfaces"][0].update({"format": "po"}))
        self.assertFails("desktop: format must be one of")

    def test_surface_listed_twice(self):
        self.c.edit_json("surfaces.json", lambda d: d["surfaces"].append(dict(d["surfaces"][0])))
        self.assertFails("desktop: listed twice")

    # Markers, records and status
    def test_marker_disagrees_with_record(self):
        self.c.edit("locales/ar/desktop/settings.ftl", "# origin: edited", "# origin: reviewed")
        self.assertFails("the origin marker says reviewed but its record says edited")

    def test_marker_without_record(self):
        self.c.edit("locales/ar/desktop/settings.ftl", "-brand-name = GitComet", "# origin: reviewed\n-brand-name = GitComet")
        self.assertFails("-brand-name: has an origin marker but no record")

    def test_page_origin_disagrees_with_record(self):
        self.c.edit("locales/ar/docs/getting-started/index.md", "origin: ai", "origin: reviewed")
        self.assertFails("front matter says reviewed but its record says ai")

    def test_status_edited_by_hand(self):
        self.c.edit_json("status.json", lambda d: d["locales"]["ar"].update({"tier": "reviewed"}))
        self.assertFails("status.json: does not match the records")

    def test_record_changed_without_status(self):
        self.c.edit_json("meta/ar/desktop/settings.ftl.json", lambda d: d["changes-file-count"].update({"origin": "reviewed"}))
        self.assertFails("status.json: does not match the records")

    def test_readme_table_out_of_date(self):
        self.c.edit("README.md", "| Arabic (`ar`) | ai |", "| Arabic (`ar`) | reviewed |")
        self.assertFails("README.md: the status table is out of date")

    def test_record_with_unknown_origin(self):
        self.c.edit_json("meta/ar/desktop/settings.ftl.json", lambda d: d["changes-file-count"].update({"origin": "human"}))
        self.assertFails("changes-file-count: origin must be one of")

    def test_symbolic_links_are_refused(self):  # A
        outside = self.c.root.parent / (self.c.root.name + "-outside.ftl")
        outside.write_text("settings-general-language-label = x\n", encoding="utf-8")
        self.addCleanup(outside.unlink)
        for rel in ("locales/ar/desktop/linked.ftl", "source/desktop/linked.ftl", "meta/ar/desktop/linked.ftl.json"):
            with self.subTest(rel=rel):
                link = self.c.root / rel
                link.parent.mkdir(parents=True, exist_ok=True)
                os.symlink(outside, link)
                self.assertFails(f"{rel}: symbolic links are not allowed here")
                link.unlink()
        os.symlink(self.c.root / "locales/ar/desktop", self.c.root / "locales/ar/docs/linked")
        self.assertFails("locales/ar/docs/linked: symbolic links are not allowed here")

    def git(self, *args):
        subprocess.run(["git", "-c", "user.name=t", "-c", "user.email=t@example.com", *args],
                       cwd=self.c.root, check=True, capture_output=True)

    def commit_base(self):
        self.git("init", "-q", "-b", "main")
        self.git("add", "-A")
        self.git("commit", "-qm", "base")

    def test_an_english_change_may_bring_its_status(self):  # F12
        self.commit_base()
        self.c.edit("source/desktop/settings.ftl", "remotes-sign-in-failed = Could not sign in to GitHub.\n",
                    "remotes-sign-in-failed = Could not sign in to GitHub.\n\n"
                    "# Screen: Remotes. Shown when the remote is gone.\nremotes-missing = The remote is gone.\n")
        self.assertFails("status.json: does not match the records")
        self.c.refresh_status()
        self.git("commit", "-qam", "change")
        self.assertEqual(self.c.problems(base="HEAD~1"), [])

    def test_a_record_moved_out_of_meta_is_seen(self):
        self.commit_base()
        self.git("mv", "meta/ar/desktop/settings.ftl.json", "settings.ftl.json")
        self.git("commit", "-qm", "move")
        self.assertFails("meta/ar/desktop/settings.ftl.json: written only by the tool", base="HEAD~1")

    def test_pull_request_edits_meta(self):
        git = ["git", "-c", "user.name=t", "-c", "user.email=t@example.com"]
        subprocess.run(["git", "init", "-q", "-b", "main"], cwd=self.c.root, check=True)
        subprocess.run(git + ["add", "-A"], cwd=self.c.root, check=True)
        subprocess.run(git + ["commit", "-qm", "base"], cwd=self.c.root, check=True)
        self.c.edit_json("meta/ar/desktop/settings.ftl.json", lambda d: d["changes-file-count"].update({"stale": True}))
        self.c.refresh_status()
        subprocess.run(git + ["commit", "-qam", "change"], cwd=self.c.root, check=True)
        self.assertFails("meta/ar/desktop/settings.ftl.json: written only by the tool", base="HEAD~1")


class FluentReader(unittest.TestCase):
    def test_reads_selects_functions_and_attributes(self):
        res = fluent.parse(
            "# c\nmsg = { NUMBER($n, minimumFractionDigits: 2) } and { $x ->\n"
            "    [a] A { $y }\n   *[b] B\n}\n    .title = T { other-msg }\n"
        )
        self.assertEqual(res.errors, [])
        (e,) = res.entries
        self.assertEqual(e.info.variables, {"n", "x", "y"})
        self.assertEqual([s.keys for s in e.info.selects], [["a", "b"]])
        self.assertEqual(e.attribute_info["title"].messages, {"other-msg"})

    def test_reports_junk(self):
        res = fluent.parse("this is not fluent\n")
        self.assertTrue(res.errors)

    def test_hash_ignores_comments_and_indentation(self):
        a = fluent.parse("# one\nm = { $n ->\n    [one] x\n   *[other] y\n}\n").entries[0]
        b = fluent.parse("# two\n# origin: ai\nm = { $n ->\n  [one] x\n *[other] y\n}\n").entries[0]
        self.assertEqual(a.content_hash(), b.content_hash())


if __name__ == "__main__":
    unittest.main()

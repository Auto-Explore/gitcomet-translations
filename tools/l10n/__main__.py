"""Run as: python3 tools/l10n <command>

Commands:
  check [--base REF]   everything a pull request must pass; no model, no network
  status [--write]     the per-language roll-up; --write updates status.json and the README table
  record (--github OWNER/REPO | --author L ...)
                       after merges: replay every merge and /reviewed comment since the last
                       run (--github), or credit L with what changed; then records, markers,
                       status and credits
  review --reviewer L --file PATH ...
                       mark whole files reviewed by L, a reviewer listed for the language
  translate [--locale T] [--surface S] [--local] [--dry-run] [--transcript DIR]
                       run the model panel on what is missing or out of date;
                       --local uses the signed-in Claude Code and Codex CLIs

translate exits 0 when everything was done, 2 when some messages failed or the
run stopped early (what was written passed the checks), and 1 when nothing
could run.
"""

from __future__ import annotations

import argparse
import os
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from l10n import check, github, record, status, translate  # noqa: E402
from l10n.git import GitError  # noqa: E402
from l10n.providers import ProviderError  # noqa: E402
from l10n.repo import load  # noqa: E402


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(prog="tools/l10n", description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent.parent.parent, help="the repository root")
    sub = parser.add_subparsers(dest="command", required=True)
    c = sub.add_parser("check", help="check the whole repository")
    c.add_argument("--base", help="also fail when files only the tool writes changed since this ref")
    s = sub.add_parser("status", help="show or write the status roll-up")
    s.add_argument("--write", action="store_true", help="write status.json and the README table")
    r = sub.add_parser("record", help="update records, markers and status after merges")
    who = r.add_mutually_exclusive_group()
    who.add_argument("--github", metavar="OWNER/REPO", help="replay merges and /reviewed comments from GitHub")
    who.add_argument("--author", action="append", default=[], help="GitHub login to credit for human edits")
    v = sub.add_parser("review", help="mark whole translation files reviewed")
    v.add_argument("--reviewer", required=True, help="GitHub login of a reviewer listed in locales.json")
    v.add_argument("--file", action="append", required=True, help="a translation file under locales/")
    t = sub.add_parser("translate", help="run the model panel")
    t.add_argument("--locale", action="append", help="only this language (repeatable)")
    t.add_argument("--surface", action="append", help="only this surface (repeatable)")
    t.add_argument("--local", action="store_true", help="use each model's local CLI from models.json (subscriptions)")
    t.add_argument("--dry-run", action="store_true", help="list the work without calling any model")
    t.add_argument("--transcript", type=Path, help="write the full exchange and token use here")
    args = parser.parse_args(argv)
    root = args.root.resolve()

    if args.command == "check":
        problems = check.run(root, args.base)
        annotate = os.environ.get("GITHUB_ACTIONS") == "true"
        for p in problems:
            print(p)
            if annotate:
                line = f",line={p.line}" if p.line else ""
                print(f"::error file={p.path}{line}::{_escape(p.message)}")
        if problems:
            print(f"\n{len(problems)} problem{'s' if len(problems) != 1 else ''}.", file=sys.stderr)
            return 1
        print("l10n check: no problems.")
        return 0

    repo, problems = load(root)
    if problems:
        for p in problems:
            print(p)
        return 1
    if args.command == "translate":
        try:
            result = translate.run(repo, args.locale, args.surface, args.dry_run,
                                   transcript_dir=args.transcript, local=args.local)
        except (ProviderError, translate.Refused) as e:
            print(f"l10n translate: {e}", file=sys.stderr)
            return 1
        print_summary(result)
        if result.panel:
            for m in result.panel.models:
                print(f"{m.name}: {m.usage.input_tokens} in, {m.usage.output_tokens} out, ${m.cost_usd:.2f}")
        if result.stopped:
            print(f"l10n translate: {result.stopped}", file=sys.stderr)
            return 2 if result.changed else 1
        return 2 if result.failed else 0
    if args.command == "record":
        try:
            if args.github:
                written, log = record.run_github(repo, github.Client(args.github))
                for line in log:
                    print(line)
            else:
                written = record.run(repo, args.author)
        except (github.GitHubError, GitError) as e:
            print(f"l10n record: {e}", file=sys.stderr)
            return 1
        for path in written:
            print(f"wrote {path.relative_to(root)}")
        return 0
    if args.command == "review":
        written, refused = record.review(repo, args.reviewer, args.file)
        for line in refused:
            print(f"refused: {line}", file=sys.stderr)
        if refused:
            print("Nothing was written.", file=sys.stderr)
            return 1
        for path in written:
            print(f"wrote {path.relative_to(root)}")
        return 0
    if args.write:
        for path in status.write(repo):
            print(f"wrote {path.relative_to(root)}")
        return 0
    print(status.render_table(repo, status.compute(repo)))
    return 0


def print_summary(result) -> None:
    printed = False
    for s_ in result.summaries:
        parts = []
        if s_["todo"]:
            parts.append(f"{s_['todo']} to do, {s_['reused']} reused, {s_['translated']} translated")
        if s_["suggested"]:
            parts.append(f"{s_['suggested']} suggestions written beside stale text")
        labels = (("failed", "failed"), ("removed", "removed"), ("stale", "stale, a person decides"),
                  ("guidance", "written before the glossary or instructions changed"),
                  ("pending", "changed by a person since, so left alone"))
        for key, label in labels:
            if s_[key]:
                parts.append(f"{label}: {', '.join(s_[key])}")
        if s_["skipped"]:
            parts.append(f"skipped: {s_['skipped']}")
        parts += s_.get("notes", [])
        if parts:
            print(f"{s_['file']}: " + "; ".join(parts))
            printed = True
    if not printed:
        print("Nothing to translate.")


def _escape(text: str) -> str:
    return text.replace("%", "%25").replace("\r", "%0D").replace("\n", "%0A")


if __name__ == "__main__":
    sys.exit(main())

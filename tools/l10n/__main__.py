"""Run as: python3 tools/l10n <command>

Commands:
  check [--base REF]   everything a pull request must pass; no model, no network
  status [--write]     the per-language roll-up; --write updates status.json and the README table
  record [--author L]  after a merge: turn people's changes into records, markers and status
  review --reviewer L (--file PATH | --base REF)
                       mark a whole file, or what changed since REF, as reviewed by L
  translate [--locale T] [--surface S] [--local] [--dry-run] [--transcript DIR]
                       run the model panel on what is missing or out of date;
                       --local uses the signed-in Claude Code and Codex CLIs
"""

from __future__ import annotations

import argparse
import os
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from l10n import check, record, status, translate  # noqa: E402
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
    r = sub.add_parser("record", help="update records, markers and status after a merge")
    r.add_argument("--author", action="append", default=[], help="GitHub login to credit for human edits")
    v = sub.add_parser("review", help="mark translations reviewed")
    v.add_argument("--reviewer", required=True, help="GitHub login of a reviewer listed in locales.json")
    group = v.add_mutually_exclusive_group(required=True)
    group.add_argument("--file", action="append", help="a translation file under locales/ to mark whole")
    group.add_argument("--base", help="mark the messages that changed since this ref")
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
            summaries, panel = translate.run(repo, args.locale, args.surface, args.dry_run,
                                              transcript_dir=args.transcript, local=args.local)
        except (ProviderError, translate.BudgetExceeded) as e:
            print(f"l10n translate: {e}", file=sys.stderr)
            return 1
        failed = 0
        for s_ in summaries:
            if s_["todo"]:
                print(f"{s_['file']}: {s_['todo']} to do, {s_['reused']} reused, {s_['translated']} translated"
                      + (f", failed: {', '.join(s_['failed'])}" if s_["failed"] else ""))
                failed += len(s_["failed"])
        if panel:
            for m in panel.models:
                print(f"{m.name}: {m.usage.input_tokens} in, {m.usage.output_tokens} out, ${m.cost_usd:.2f}")
        return 1 if failed else 0
    if args.command == "record":
        for path in record.run(repo, args.author):
            print(f"wrote {path.relative_to(root)}")
        return 0
    if args.command == "review":
        if args.file:
            targets = {f: None for f in args.file}
        else:
            names = subprocess.run(["git", "diff", "--name-only", f"{args.base}...HEAD", "--", "locales/"],
                                   cwd=root, check=True, capture_output=True, text=True).stdout.split()
            before = {}
            for n in names:
                shown = subprocess.run(["git", "show", f"{args.base}:{n}"], cwd=root, capture_output=True, text=True)
                before[n] = shown.stdout if shown.returncode == 0 else ""
            targets = record.changed_messages(repo, before)
        written, refused = record.review(repo, args.reviewer, targets)
        for path in written:
            print(f"wrote {path.relative_to(root)}")
        for line in refused:
            print(f"refused: {line}", file=sys.stderr)
        return 1 if refused and not written else 0
    if args.write:
        for path in status.write(repo):
            print(f"wrote {path.relative_to(root)}")
        return 0
    print(status.render_table(repo, status.compute(repo)))
    return 0


def _escape(text: str) -> str:
    return text.replace("%", "%25").replace("\r", "%0D").replace("\n", "%0A")


if __name__ == "__main__":
    sys.exit(main())

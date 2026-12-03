"""Run as: python3 tools/l10n <command>

Commands:
  check [--base REF]   everything a pull request must pass; no model, no network
  status [--write]     the per-language roll-up; --write updates status.json and the README table
"""

from __future__ import annotations

import argparse
import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from l10n import check, status  # noqa: E402
from l10n.repo import load  # noqa: E402


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(prog="tools/l10n", description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent.parent.parent, help="the repository root")
    sub = parser.add_subparsers(dest="command", required=True)
    c = sub.add_parser("check", help="check the whole repository")
    c.add_argument("--base", help="also fail when files only the tool writes changed since this ref")
    s = sub.add_parser("status", help="show or write the status roll-up")
    s.add_argument("--write", action="store_true", help="write status.json and the README table")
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

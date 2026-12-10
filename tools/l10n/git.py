"""The few git commands the record job needs, reading history without a checkout."""

from __future__ import annotations

import subprocess
from pathlib import Path


class GitError(Exception):
    pass


class Git:
    def __init__(self, root: Path):
        self.root = root
        self._cache: dict[tuple[str, str], str | None] = {}

    def run(self, *args: str) -> str:
        done = subprocess.run(["git", *args], cwd=self.root, capture_output=True, text=True)
        if done.returncode != 0:
            raise GitError(f"git {' '.join(args)}: {done.stderr.strip()[:300]}")
        return done.stdout

    def rev(self, ref: str) -> str:
        return self.run("rev-parse", "--verify", ref + "^{commit}").strip()

    def parent(self, commit: str) -> str | None:
        out = self.run("rev-list", "--parents", "-n", "1", commit).split()
        return out[1] if len(out) > 1 else None

    def first_parent_range(self, base: str, head: str) -> list[str]:
        """Commits on the first-parent line after base up to head, oldest first."""
        return self.run("rev-list", "--first-parent", "--reverse", f"{base}..{head}").split()

    def is_ancestor(self, a: str, b: str) -> bool:
        return subprocess.run(["git", "merge-base", "--is-ancestor", a, b], cwd=self.root,
                              capture_output=True).returncode == 0

    def time(self, commit: str) -> int:
        """When a commit landed, as a Unix time: the committer date, which for a
        merged pull request is when it merged."""
        return int(self.run("show", "-s", "--format=%ct", commit).strip())

    def subject(self, commit: str) -> str:
        return self.run("show", "-s", "--format=%s", commit).strip()

    def changed(self, a: str, b: str, *paths: str) -> list[str]:
        out = self.run("-c", "core.quotePath=false", "diff", "--name-only", "--no-renames", a, b, "--", *paths)
        return [p for p in out.split("\n") if p]

    def last_commit_touching(self, path: str, rev: str = "HEAD") -> str | None:
        out = self.run("log", "-1", "--format=%H", rev, "--", path).strip()
        return out or None

    def files(self, rev: str, path: str) -> list[str]:
        return [p for p in self.run("ls-tree", "-r", "--name-only", rev, "--", path).split("\n") if p]

    def show(self, rev: str, path: str) -> str | None:
        """A file's text at a commit, or None if it did not exist there."""
        key = (rev, path)
        if key not in self._cache:
            done = subprocess.run(["git", "show", f"{rev}:{path}"], cwd=self.root, capture_output=True)
            self._cache[key] = done.stdout.decode("utf-8") if done.returncode == 0 else None
        return self._cache[key]

    def show_many(self, rev: str, paths: list[str]) -> dict[str, str | None]:
        """Many files at one commit with one git process."""
        wanted = [p for p in paths if (rev, p) not in self._cache]
        if wanted:
            data = "".join(f"{rev}:{p}\n" for p in wanted).encode("utf-8")
            out = subprocess.run(["git", "cat-file", "--batch"], cwd=self.root, input=data, capture_output=True).stdout
            pos = 0
            for p in wanted:
                end = out.index(b"\n", pos)
                header = out[pos:end].split()
                pos = end + 1
                if len(header) < 3 or header[-1] == b"missing" or header[1] != b"blob":
                    self._cache[(rev, p)] = None
                    continue
                size = int(header[2])
                self._cache[(rev, p)] = out[pos : pos + size].decode("utf-8")
                pos += size + 1
        return {p: self._cache[(rev, p)] for p in paths}

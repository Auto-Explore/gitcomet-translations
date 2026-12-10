"""A small GitHub REST client for the record job: standard library only.

It reads the token from GH_TOKEN or GITHUB_TOKEN. The record job needs only
read access: which pull request merged a commit, its reviews, and the
`/reviewed` comments.
"""

from __future__ import annotations

import json
import os
import re
import time
import urllib.error
import urllib.parse
import urllib.request
from datetime import datetime, timezone

API = "https://api.github.com"


class GitHubError(Exception):
    pass


class Client:
    def __init__(self, repo: str, token: str | None = None, api: str | None = None):
        if not re.fullmatch(r"[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+", repo):
            raise GitHubError(f"not a repository name: {repo}")
        self.repo = repo
        self.token = token or os.environ.get("GH_TOKEN") or os.environ.get("GITHUB_TOKEN")
        # GitHub Actions sets GITHUB_API_URL; anywhere else it is api.github.com.
        self.api = (api or os.environ.get("GITHUB_API_URL") or API).rstrip("/")

    def _get(self, url: str) -> tuple[object, str | None]:
        headers = {"accept": "application/vnd.github+json", "x-github-api-version": "2022-11-28",
                   "user-agent": "gitcomet-translations-l10n"}
        if self.token:
            headers["authorization"] = f"Bearer {self.token}"
        for attempt in range(4):
            try:
                with urllib.request.urlopen(urllib.request.Request(url, headers=headers), timeout=60) as r:
                    return json.loads(r.read().decode("utf-8")), _next_link(r.headers.get("link"))
            except urllib.error.HTTPError as e:
                if e.code in (500, 502, 503, 504) and attempt < 3:
                    time.sleep(2 ** (attempt + 1))
                    continue
                raise GitHubError(f"HTTP {e.code} from {url}: {e.read().decode('utf-8', 'replace')[:300]}") from e
            except urllib.error.URLError as e:
                if attempt < 3:
                    time.sleep(2 ** (attempt + 1))
                    continue
                raise GitHubError(f"cannot reach {url}: {e.reason}") from e
        raise GitHubError(f"no answer from {url}")

    def get(self, path: str, **params) -> object:
        return self._get(self._url(path, params))[0]

    def paginate(self, path: str, **params) -> list:
        params.setdefault("per_page", 100)
        url: str | None = self._url(path, params)
        out: list = []
        while url:
            page, url = self._get(url)
            if not isinstance(page, list):
                raise GitHubError(f"expected a list from {path}")
            out += page
        return out

    def _url(self, path: str, params: dict) -> str:
        query = ("?" + urllib.parse.urlencode(params)) if params else ""
        return f"{self.api}/repos/{self.repo}/{path}{query}"

    # What the record job asks.

    def pull_for_commit(self, sha: str) -> dict | None:
        """The pull request that merged a commit on the default branch, if any."""
        pulls = self.get(f"commits/{sha}/pulls")
        if not isinstance(pulls, list):
            return None
        merged = [p for p in pulls if p.get("merge_commit_sha") == sha] or [p for p in pulls if p.get("merged_at")]
        return merged[0] if merged else None

    def commit_author(self, sha: str) -> str | None:
        data = self.get(f"commits/{sha}")
        author = (data or {}).get("author") if isinstance(data, dict) else None
        return author.get("login") if isinstance(author, dict) else None

    def reviews(self, number: int) -> list[dict]:
        return self.paginate(f"pulls/{number}/reviews")

    def comments_since(self, since: int) -> list[dict]:
        """Issue and pull request comments updated since a Unix time, oldest first."""
        stamp = datetime.fromtimestamp(since, timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
        return self.paginate("issues/comments", since=stamp, sort="created", direction="asc")

    def latest_comment_id(self) -> int:
        page = self.get("issues/comments", sort="created", direction="desc", per_page=1)
        return int(page[0]["id"]) if isinstance(page, list) and page else 0


def _next_link(header: str | None) -> str | None:
    for part in (header or "").split(","):
        m = re.search(r'<([^>]+)>;\s*rel="next"', part)
        if m:
            return m.group(1)
    return None


def is_bot(user: dict | None) -> bool:
    return not user or user.get("type") == "Bot" or str(user.get("login", "")).endswith("[bot]")


def effective_approvers(reviews: list[dict], head_sha: str) -> set[str]:
    """Who approved the pull request's final commit and did not later request
    changes or have the approval dismissed. Comments do not change a verdict."""
    latest: dict[str, dict] = {}
    for r in sorted(reviews, key=lambda r: (r.get("submitted_at") or "", r.get("id") or 0)):
        login = (r.get("user") or {}).get("login")
        if login and r.get("state") in ("APPROVED", "CHANGES_REQUESTED", "DISMISSED"):
            latest[login] = r
    return {login for login, r in latest.items() if r["state"] == "APPROVED" and r.get("commit_id") == head_sha}


def timestamp(iso: str) -> int:
    return int(datetime.strptime(iso, "%Y-%m-%dT%H:%M:%SZ").replace(tzinfo=timezone.utc).timestamp())

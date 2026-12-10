"""Where each translation came from: the records in meta/ and the markers.

Two commands write records, and nothing else does:

- `l10n translate` writes the record of each message or page it translates.
  When the English of a person's text changes, it marks that record stale
  and keeps the tool's suggestion in it. It touches no other record, so a
  person's edit that has not been recorded yet is never taken for the tool's.
- `l10n record` runs after merges. With --github it replays every merge to
  main and every `/reviewed` comment since it last ran, oldest first, so no
  merge is skipped and every change is credited to the people who made it:
  - text a person changed is `edited`, credited to the author of the pull
    request that merged it, or of the commit when there was none;
  - a reviewer listed for the language who approved the pull request's last
    commit marks the text people changed in it `reviewed`; approving the
    tool's translations reviews nothing;
  - `/reviewed locales/<tag>/<surface>/<file>` from a listed reviewer marks
    the whole file reviewed, as it stood on main when they commented.
  It then makes the records agree with the files: a person's text whose
  English changed since is `stale`, and records of text that is gone are
  dropped. The markers, status.json, the README table and TRANSLATORS.md
  follow, and meta/.recorded.json says how far it got.

Without --github, `l10n record` compares the files with their records and
credits the --author logins it is given, which is enough for a single merge.
"""

from __future__ import annotations

import hashlib
import json
import re
from pathlib import Path

from . import fluent, github, markdown, status
from .git import Git
from .guidance import Guide
from .repo import FORMATS, Repo

STATE = "meta/.recorded.json"
RECORDS_SUBJECT = "Update translation records"
DEFAULT_FIELDS = ("title", "description")
REVIEWED = re.compile(r"/reviewed\s+(\S+)")

Key = tuple  # (tag, surface id, path within the surface)


# ---------------------------------------------------------------- hashes


def text_hash(text: str) -> str:
    return hashlib.sha256(text.strip().encode("utf-8")).hexdigest()[:12]


def page_fields(surface: dict) -> list[str]:
    """The front matter keys a surface translates."""
    return list(surface.get("fields", DEFAULT_FIELDS))


def page_hash(text: str, fields) -> str:
    """A page's body and the front matter it translates. Layout, quoting and
    the fields that stay as in English do not count."""
    front, _, body = markdown.split(text)
    parts = [body.strip()]
    for key in fields:
        f = front.get(key)
        if f is not None and f.value is not None:
            parts.append(f"{key}: {f.value.strip()}")
    return hashlib.sha256("\n".join(parts).encode("utf-8")).hexdigest()[:12]


def english_units(surface: dict, text: str) -> dict[str, str]:
    """Unit -> content hash of the English: Fluent message ids, or "page"."""
    if surface["format"] == "fluent":
        return {e.id: e.content_hash() for e in fluent.parse(text).entries}
    return {"page": page_hash(text, page_fields(surface))}


def english_words(surface: dict, text: str) -> dict[str, str]:
    """Unit -> the English the guidance hash looks for glossary terms in."""
    if surface["format"] == "fluent":
        return {e.id: e.all_info().plain_text for e in fluent.parse(text).entries}
    return {"page": text}


def translated_units(surface: dict, english_text: str, text: str) -> dict[str, str] | None:
    """Unit -> content hash of what a translation holds, for the units the
    English has. A term left exactly as in English is not a translation.
    None if the file cannot be read."""
    if surface["format"] != "fluent":
        return {"page": page_hash(text, page_fields(surface))}
    res = fluent.parse(text)
    if res.errors:
        return None
    english = fluent.parse(english_text).by_id()
    out: dict[str, str] = {}
    for e in res.entries:
        src = english.get(e.id)
        if src is None or (e.is_term and e.content_hash() == src.content_hash()):
            continue
        out.setdefault(e.id, e.content_hash())
    return out


# ---------------------------------------------------------------- records


def blank(origin: str, source_hash: str | None, current: str | None, guidance: str | None = None) -> dict:
    return {
        "origin": origin, "stale": False, "source_hash": source_hash, "ai_hash": None, "text_hash": current,
        "guidance_hash": guidance, "panel": None, "reused_from": None, "edited_by": [], "reviewed_by": [],
        "suggestion": None,
    }


def ai_record(source_hash: str, current: str, guidance: str | None, panel: dict | None,
              reused_from: str | None = None) -> dict:
    rec = blank("ai", source_hash, current, guidance)
    rec.update(ai_hash=current, panel=panel, reused_from=reused_from)
    return rec


def known_text(record: dict) -> str | None:
    return record.get("text_hash") or record.get("ai_hash")


def is_current(record: dict, current: str) -> bool:
    """Whether a record describes this text: the text it last recorded, or
    for the tool's text, what the tool wrote."""
    return current == known_text(record) or (record.get("origin") == "ai" and current == record.get("ai_hash"))


def _added(people, who) -> list[str]:
    out = list(people or [])
    for w in who:
        if w not in out:
            out.append(w)
    return out


def update(record: dict | None, source_hash: str, current: str, authors: list[str],
           guidance: str | None = None) -> dict:
    """The record for a unit whose text is now `current`, changed by authors
    against the English whose hash is source_hash."""
    if record is None:
        rec = blank("edited", source_hash, current, guidance)
        rec["edited_by"] = _added([], authors)
        return rec
    rec = dict(record)
    if current != known_text(rec):
        if not (rec.get("origin") == "ai" and current == rec.get("ai_hash")):
            # A person changed it, against the English as it was then.
            rec["origin"] = "edited"
            rec["edited_by"] = _added(rec.get("edited_by"), authors)
            rec["source_hash"] = source_hash
            rec["guidance_hash"] = guidance
            rec["suggestion"] = None
        rec["text_hash"] = current
    return rec


def reviewed(record: dict, source_hash: str, reviewer: str, guidance: str | None = None) -> dict:
    rec = dict(record)
    rec.update(origin="reviewed", stale=False, source_hash=source_hash, guidance_hash=guidance, suggestion=None)
    rec["reviewed_by"] = _added(rec.get("reviewed_by"), [reviewer])
    return rec


def settle(record: dict, english_hash: str | None) -> dict:
    """Stale flag and suggestion against the English as it is now, and every key present."""
    rec = blank(record.get("origin", "edited"), None, None)
    rec.update(record)
    rec["text_hash"] = known_text(rec)
    rec["stale"] = rec["origin"] != "ai" and rec.get("source_hash") != english_hash
    sug = rec.get("suggestion")
    if not rec["stale"] or not isinstance(sug, dict) or sug.get("source_hash") != english_hash:
        rec["suggestion"] = None
    return rec


def _credit(credits: dict[str, set[str]], tag: str, before: dict | None, after: dict) -> None:
    gained = set(after.get("edited_by") or []) - set((before or {}).get("edited_by") or [])
    if gained:
        credits.setdefault(tag, set()).update(gained)


# ---------------------------------------------------------------- markers


def comment_lines(src: fluent.Entry | None, tr: fluent.Entry, record: dict | None) -> list[str]:
    """The comments above a translated message: the English translator
    comment and what the record says, or the comments as written when no
    record describes this text yet."""
    if record is None or not is_current(record, tr.content_hash()):
        return ["# " + c if c else "#" for c in tr.comment]
    words = src.translator_comment if src is not None else tr.translator_comment
    lines = ["# " + c if c else "#" for c in words]
    lines.append("# origin: " + record["origin"] + (" stale" if record.get("stale") else ""))
    sug = record.get("suggestion")
    if record.get("stale") and isinstance(sug, dict) and sug.get("text"):
        lines += [("# suggestion: " + line).rstrip() for line in sug["text"].split("\n")]
    return lines


def render_fluent(source: fluent.Resource, entries: list[fluent.Entry], records: dict) -> str:
    """A translation file in English order, with the markers its records give.
    Messages the English does not have go last, for the check to report."""
    blocks: list[str] = []
    by_id: dict[str, list[fluent.Entry]] = {}
    for e in entries:
        by_id.setdefault(e.id, []).append(e)
    english_ids = set()
    for src in source.entries:
        english_ids.add(src.id)
        for tr in by_id.get(src.id, []):
            rec = records.get(src.id)
            if src.is_term and rec is None and tr.content_hash() == src.content_hash():
                blocks.append(tr.raw)  # a term kept as in English, such as the product name
            else:
                blocks.append("\n".join(comment_lines(src, tr, rec) + [tr.raw]))
    for e in entries:
        if e.id not in english_ids:
            blocks.append("\n".join(comment_lines(None, e, None) + [e.raw]))
    return "\n\n".join(blocks) + "\n" if blocks else ""


def render_page(english_text: str, text: str, record: dict | None, fields) -> str:
    """A page with its front matter rebuilt on the English: the fields it does
    not translate as English has them, and origin as its record says."""
    english, _, _ = markdown.split(english_text)
    mine, _, body = markdown.split(text)
    if record is not None and is_current(record, page_hash(text, fields)):
        origin, stale = record["origin"], bool(record.get("stale"))
    else:
        o, s = mine.get("origin"), mine.get("stale")
        origin = o.value if o is not None else None
        stale = s is not None and s.value == "true"
    return markdown.assemble(markdown.render(english, mine, fields, origin=origin, stale=stale), body)


# ---------------------------------------------------------------- files


def source_rels(repo: Repo, surface: dict) -> list[str]:
    base = repo.root / "source" / surface["id"]
    return [p.relative_to(base).as_posix() for p in repo.source_files(surface)]


def meta_key(repo: Repo, path: str) -> Key | None:
    parts = path.split("/")
    if len(parts) < 4 or parts[0] != "meta" or not path.endswith(".json"):
        return None
    return _key(repo, parts[1], parts[2], "/".join(parts[3:])[: -len(".json")])


def locale_key(repo: Repo, path: str) -> Key | None:
    parts = path.split("/")
    if len(parts) < 4 or parts[0] != "locales":
        return None
    return _key(repo, parts[1], parts[2], "/".join(parts[3:]))


def _key(repo: Repo, tag: str, sid: str, rel: str) -> Key | None:
    surface = repo.surface(sid)
    if surface is None or tag not in {l["tag"] for l in repo.translated_locales}:
        return None
    if not rel.endswith(FORMATS[surface["format"]]):
        return None
    return (tag, sid, rel)


def _json(text: str | None) -> dict:
    try:
        data = json.loads(text) if text else {}
    except ValueError:
        return {}
    return data if isinstance(data, dict) else {}


def load_book(repo: Repo) -> dict:
    """Every file's records, from meta/ in the working tree."""
    book: dict = {}
    for loc in repo.translated_locales:
        for surface in repo.surfaces:
            base = repo.root / "meta" / loc["tag"] / surface["id"]
            if base.is_dir():
                for path in sorted(base.rglob("*.json")):
                    key = _key(repo, loc["tag"], surface["id"], path.relative_to(base).as_posix()[: -len(".json")])
                    if key:
                        book[key] = _json(path.read_text(encoding="utf-8"))
    return book


def load_book_at(repo: Repo, git: Git, rev: str) -> dict:
    """Every file's records as they were at a commit."""
    paths = [p for p in git.files(rev, "meta") if p.endswith(".json") and p != STATE]
    book: dict = {}
    for path, text in git.show_many(rev, paths).items():
        key = meta_key(repo, path)
        if key:
            book[key] = _json(text)
    return book


def _write_if_changed(path: Path, text: str) -> list[Path]:
    if path.is_file() and path.read_text(encoding="utf-8") == text:
        return []
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")
    return [path]


def _remove(path: Path) -> list[Path]:
    if path.is_file():
        path.unlink()
        return [path]
    return []


def write_meta(repo: Repo, key: Key, records: dict) -> list[Path]:
    path = repo.meta_path(*key)
    if not records:
        return _remove(path)
    return _write_if_changed(path, json.dumps(records, ensure_ascii=False, indent=2, sort_keys=True) + "\n")


def write_files(repo: Repo, book: dict, keys: set | None = None) -> list[Path]:
    """Records and markers for the given files, or for every file. Records of
    files that have no English or no translation are removed."""
    written: list[Path] = []
    for loc in repo.translated_locales:
        tag = loc["tag"]
        for surface in repo.surfaces:
            sid = surface["id"]
            rels = source_rels(repo, surface)
            for rel in rels:
                key = (tag, sid, rel)
                if keys is not None and key not in keys:
                    continue
                path = repo.translation_path(tag, sid, rel)
                records = book.get(key, {})
                if not path.is_file():
                    written += write_meta(repo, key, {})
                    continue
                english_text = (repo.root / "source" / sid / rel).read_text(encoding="utf-8")
                text = path.read_text(encoding="utf-8")
                if surface["format"] == "fluent":
                    res = fluent.parse(text)
                    if not res.errors:  # never rewrite a file the check would reject
                        written += _write_if_changed(path, render_fluent(fluent.parse(english_text), res.entries, records))
                else:
                    written += _write_if_changed(path, render_page(english_text, text, records.get("page"), page_fields(surface)))
                written += write_meta(repo, key, records)
            base = repo.root / "meta" / tag / sid
            if base.is_dir():
                for meta in sorted(base.rglob("*.json")):
                    rel = meta.relative_to(base).as_posix()[: -len(".json")]
                    if (keys is None or (tag, sid, rel) in keys) and rel not in rels:
                        written += _remove(meta)
    return written


# ---------------------------------------------------------------- after a merge


def reconcile(repo: Repo, book: dict, authors: list[str], credits: dict, guide: Guide) -> None:
    """Make the records agree with the files in the working tree."""
    for loc in repo.translated_locales:
        tag = loc["tag"]
        for surface in repo.surfaces:
            sid = surface["id"]
            rels = set(source_rels(repo, surface))
            for key in [k for k in book if k[0] == tag and k[1] == sid and k[2] not in rels]:
                del book[key]
            for rel in sorted(rels):
                key = (tag, sid, rel)
                path = repo.translation_path(tag, sid, rel)
                if not path.is_file():
                    book.pop(key, None)
                    continue
                english_text = (repo.root / "source" / sid / rel).read_text(encoding="utf-8")
                current = translated_units(surface, english_text, path.read_text(encoding="utf-8"))
                if current is None:
                    continue  # the check reports it; its records stay as they are
                eng = english_units(surface, english_text)
                words = english_words(surface, english_text)
                recs = dict(book.get(key, {}))
                for unit, h in current.items():
                    rec = recs.get(unit)
                    if rec is None or not is_current(rec, h):
                        new = update(rec, eng[unit], h, authors, guide.hash(tag, words.get(unit, "")))
                        _credit(credits, tag, rec, new)
                        recs[unit] = new
                book[key] = {u: settle(r, eng.get(u)) for u, r in recs.items() if u in current}
                if not book[key]:
                    del book[key]


def run(repo: Repo, authors: list[str]) -> list[Path]:
    """Records for the files as they are, crediting authors with any change."""
    book = load_book(repo)
    credits: dict[str, set[str]] = {}
    reconcile(repo, book, authors, credits, Guide.from_repo(repo))
    written = write_files(repo, book)
    written += status.write(repo)
    written += credit(repo, credits)
    return written


def run_github(repo: Repo, client, git: Git | None = None) -> tuple[list[Path], list[str]]:
    """Replay every merge and /reviewed comment since the last run, then
    record the files as they are. Returns the files written and a log."""
    git = git or Git(repo.root)
    log: list[str] = []
    credits: dict[str, set[str]] = {}
    head = git.rev("HEAD")
    tags = [l["tag"] for l in repo.translated_locales]
    state = _json((repo.root / STATE).read_text(encoding="utf-8")) if (repo.root / STATE).is_file() else None
    base = (state or {}).get("commit")
    last_comment = int((state or {}).get("comment") or 0)
    if not base or not _is_commit(git, base) or not git.is_ancestor(base, head):
        log.append("no earlier run on this branch: recording the files as they are, crediting nobody")
        book = load_book(repo)
        last_comment = max(last_comment, client.latest_comment_id())
    else:
        book = load_book_at(repo, git, git.last_commit_touching(STATE) or base)
        events: list[tuple] = [(git.time(c), 0, n, c) for n, c in enumerate(git.first_parent_range(base, head))]
        comments = [c for c in client.comments_since(git.time(base) - 3600) if int(c["id"]) > last_comment]
        last_comment = max([last_comment] + [int(c["id"]) for c in comments])
        events += [(github.timestamp(c["created_at"]), 1, n, c) for n, c in enumerate(comments)
                   if REVIEWED.match((c.get("body") or "").strip())]
        at = base
        for _, kind, _, item in sorted(events, key=lambda e: e[:3]):
            if kind == 0:
                parent = git.parent(item)
                if parent and not git.changed(parent, item, STATE):  # the record job's own commits replay nothing
                    _merge(repo, git, client, book, parent, item, credits, log, tags)
                at = item
            else:
                _comment(repo, git, book, at, item, log, tags)
    reconcile(repo, book, [], credits, Guide.from_repo(repo))
    written = write_files(repo, book)
    written += status.write(repo)
    written += credit(repo, credits)
    if written or state is None or not base:
        written += _write_if_changed(repo.root / STATE,
                                     json.dumps({"commit": head, "comment": last_comment}, indent=2) + "\n")
    return written, log


def _is_commit(git: Git, rev: str) -> bool:
    try:
        git.rev(rev)
        return True
    except Exception:
        return False


def _people(client, commit: str, log: list[str]) -> tuple[list[str], set[str]]:
    pr = client.pull_for_commit(commit)
    if pr:
        user = pr.get("user") or {}
        authors = [] if github.is_bot(user) else [user["login"]]
        approvers = github.effective_approvers(client.reviews(pr["number"]), (pr.get("head") or {}).get("sha", ""))
        log.append(f"{commit[:9]}: #{pr['number']} by {user.get('login', '?')}"
                   + (f", approved by {', '.join(sorted(approvers))}" if approvers else ""))
        return authors, approvers
    login = client.commit_author(commit)
    authors = [login] if login and not login.endswith("[bot]") else []
    log.append(f"{commit[:9]}: pushed by {login or 'an unknown author'}")
    return authors, set()


def _reviewers(repo: Repo, tag: str) -> set[str]:
    loc = repo.locale(tag) or {}
    return {r.lower() for r in loc.get("reviewers", [])}


def _merge(repo: Repo, git: Git, client, book: dict, parent: str, commit: str, credits: dict,
           log: list[str], tags: list[str]) -> None:
    changed = git.changed(parent, commit, "locales", "meta")
    if not any(locale_key(repo, p) or meta_key(repo, p) for p in changed):
        return
    # Records the tool wrote in this merge describe its own text.
    meta_paths = [p for p in changed if meta_key(repo, p)]
    before, after = git.show_many(parent, meta_paths), git.show_many(commit, meta_paths)
    for p in meta_paths:
        old, new = _json(before[p]), _json(after[p])
        recs = book.setdefault(meta_key(repo, p), {})
        for unit in set(old) | set(new):
            if old.get(unit) != new.get(unit):
                if unit in new:
                    recs[unit] = new[unit]
                else:
                    recs.pop(unit, None)
    texts = [p for p in changed if locale_key(repo, p)]
    if not texts:
        return
    authors, approvers = _people(client, commit, log)
    guide = Guide.from_git(git, commit, tags)
    for p in texts:
        tag, sid, rel = key = locale_key(repo, p)
        surface = repo.surface(sid)
        english_text = git.show(commit, f"source/{sid}/{rel}")
        text = git.show(commit, p)
        if english_text is None or text is None:
            continue  # gone; reconcile drops its records
        now = translated_units(surface, english_text, text)
        if now is None:
            continue
        was = translated_units(surface, english_text, git.show(parent, p) or "") or {}
        eng = english_units(surface, english_text)
        words = english_words(surface, english_text)
        reviewers = sorted(a for a in approvers if a.lower() in _reviewers(repo, tag))
        recs = book.setdefault(key, {})
        for unit, h in now.items():
            rec = recs.get(unit)
            if was.get(unit) == h or (rec is not None and is_current(rec, h)):
                continue  # unchanged, or the tool's own text
            g = guide.hash(tag, words.get(unit, ""))
            new = update(rec, eng[unit], h, authors, g)
            _credit(credits, tag, rec, new)
            for reviewer in reviewers:
                new = reviewed(new, eng[unit], reviewer, g)
            recs[unit] = new
        for unit in set(was) - set(now):
            recs.pop(unit, None)


def parse_target(repo: Repo, target: str, reviewer: str) -> tuple[Key | None, str | None]:
    """A translation file a reviewer may mark: locales/<tag>/<surface>/<file>,
    for a language they review and an English file that exists."""
    parts = target.split("/")
    if len(parts) < 4 or parts[0] != "locales" or "\\" in target or any(p in ("", ".", "..") for p in parts):
        return None, "not a translation file; use locales/<language>/<surface>/<file>"
    tag, sid, rel = parts[1], parts[2], "/".join(parts[3:])
    if tag not in {l["tag"] for l in repo.translated_locales}:
        return None, f"{tag} is not a translated language"
    if reviewer.lower() not in _reviewers(repo, tag):
        return None, f"{reviewer} is not a listed reviewer for {tag}"
    surface = repo.surface(sid)
    if surface is None:
        return None, f"{sid} is not a surface"
    if rel not in source_rels(repo, surface):
        return None, f"there is no English file source/{sid}/{rel}"
    return (tag, sid, rel), None


def _comment(repo: Repo, git: Git, book: dict, at: str, comment: dict, log: list[str], tags: list[str]) -> None:
    m = REVIEWED.match((comment.get("body") or "").strip().split("\n", 1)[0].strip())
    reviewer = (comment.get("user") or {}).get("login", "")
    target = m.group(1) if m else ""
    key, why = parse_target(repo, target, reviewer)
    english_text = text = None
    if key:
        english_text = git.show(at, f"source/{key[1]}/{key[2]}")
        text = git.show(at, target)
        if english_text is None or text is None:
            why = "the file is not on main"
    if why:
        log.append(f"/reviewed {target} by {reviewer}: refused, {why}")
        return
    tag, sid, rel = key
    surface = repo.surface(sid)
    units = translated_units(surface, english_text, text)
    if units is None:
        log.append(f"/reviewed {target} by {reviewer}: refused, the file cannot be read")
        return
    eng, words = english_units(surface, english_text), english_words(surface, english_text)
    guide = Guide.from_git(git, at, tags)
    recs = book.setdefault(key, {})
    for unit, h in units.items():
        g = guide.hash(tag, words.get(unit, ""))
        rec = recs.get(unit)
        if rec is None or not is_current(rec, h):
            rec = update(rec, eng[unit], h, [], g)
        recs[unit] = reviewed(rec, eng[unit], reviewer, g)
    log.append(f"/reviewed {target} by {reviewer}")


def _plain_file(root: Path, target: str) -> bool:
    """A regular file reached without following any link."""
    path = root
    for part in target.split("/"):
        path = path / part
        if path.is_symlink():
            return False
    return path.is_file()


def review(repo: Repo, reviewer: str, targets: list[str]) -> tuple[list[Path], list[str]]:
    """Mark whole files reviewed by a listed reviewer. If any target is
    refused, nothing is written."""
    keys: list[Key] = []
    refused: list[str] = []
    for target in targets:
        key, why = parse_target(repo, target, reviewer)
        if key and not _plain_file(repo.root, target):
            why = "no such translation"
        if why:
            refused.append(f"{target}: {why}")
        else:
            keys.append(key)
    if refused:
        return [], refused
    book = load_book(repo)
    guide = Guide.from_repo(repo)
    marked: dict = {}
    for key in keys:
        tag, sid, rel = key
        surface = repo.surface(sid)
        english_text = (repo.root / "source" / sid / rel).read_text(encoding="utf-8")
        units = translated_units(surface, english_text, repo.translation_path(*key).read_text(encoding="utf-8"))
        if units is None:
            refused.append(f"locales/{tag}/{sid}/{rel}: the file cannot be read")
            continue
        eng, words = english_units(surface, english_text), english_words(surface, english_text)
        recs = dict(book.get(key, {}))
        for unit, h in units.items():
            g = guide.hash(tag, words.get(unit, ""))
            rec = recs.get(unit)
            if rec is None or not is_current(rec, h):
                rec = update(rec, eng[unit], h, [], g)
            recs[unit] = settle(reviewed(rec, eng[unit], reviewer, g), eng[unit])
        marked[key] = {u: r for u, r in recs.items() if u in units}
    if refused:
        return [], refused
    book.update(marked)
    written = write_files(repo, book, set(keys))
    written += status.write(repo)
    return written, []


# ---------------------------------------------------------------- credits


TRANSLATORS_START = "<!-- translators:start (written by the after-merge job) -->"
TRANSLATORS_END = "<!-- translators:end -->"


def credit(repo: Repo, credits: dict[str, set[str]]) -> list[Path]:
    """Add people to TRANSLATORS.md under each language they improved."""
    path = repo.root / "TRANSLATORS.md"
    if not credits or not path.is_file():
        return []
    text = path.read_text(encoding="utf-8")
    start, end = text.find(TRANSLATORS_START), text.find(TRANSLATORS_END)
    if start < 0 or end < start:
        return []
    known: dict[str, set[str]] = {}
    current = None
    for line in text[start + len(TRANSLATORS_START) : end].split("\n"):
        if line.startswith("## "):
            current = line[3:].strip()
            known.setdefault(current, set())
        elif line.startswith("- @") and current:
            known[current].add(line[3:].strip())
    for tag, people in credits.items():
        name = repo.locale(tag)["english"]
        known.setdefault(name, set()).update(people)
    order = [l["english"] for l in repo.translated_locales]
    body = []
    for name in sorted(known, key=lambda n: order.index(n) if n in order else len(order)):
        body.append(f"## {name}\n")
        body += [f"- @{p}" for p in sorted(known[name], key=str.lower)]
        body.append("")
    new = text[: start + len(TRANSLATORS_START)] + "\n\n" + "\n".join(body) + text[end:]
    return _write_if_changed(path, new)

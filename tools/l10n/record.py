"""Where each translation came from: the records in meta/ and the markers.

`l10n record` runs after every merge (F-13). It compares each translation
with its record and turns what people did into state, so a contributor who
edits one line never touches a metadata file:

- Text the tool wrote that no longer matches the tool's output is `edited`.
- Text a person edited after a review is `edited` again.
- A translation with no record was added by a person, so it is `edited`.
- Edited or reviewed text whose English changed since is `stale`, until a
  person changes it again.
- Records of messages that are gone are dropped.

It then rewrites the `# origin:` markers and page front matter to match, and
writes status.json and the README table.

`l10n review` (F-14) marks messages `reviewed`: the ones a listed reviewer's
approval touched, or a whole file on a `/reviewed <path>` comment.
"""

from __future__ import annotations

import hashlib
import json
from pathlib import Path

from . import fluent, markdown, status
from .repo import FORMATS, Repo


def text_hash(text: str) -> str:
    return hashlib.sha256(text.strip().encode("utf-8")).hexdigest()[:12]


def page_hash(text: str) -> str:
    _, _, body = markdown.split_front_matter(text)
    return text_hash(body)


def new_record(source_hash: str, text: str, origin: str, people: list[str], key: str) -> dict:
    return {
        "origin": origin,
        "stale": False,
        "source_hash": source_hash,
        "ai_hash": None,
        "text_hash": text,
        "panel": None,
        "reused_from": None,
        "edited_by": people if key == "edited_by" else [],
        "reviewed_by": people if key == "reviewed_by" else [],
    }


def _add(people: list, who: list[str]) -> None:
    for w in who:
        if w not in people:
            people.append(w)


def update(record: dict | None, source_hash: str, current: str, authors: list[str]) -> dict:
    """The new record for one message or page, given its current text hash."""
    if record is None:
        return new_record(source_hash, current, "edited", list(authors), "edited_by")
    record = dict(record)
    record.setdefault("text_hash", record.get("ai_hash"))
    changed = current != record.get("text_hash")
    if changed:
        if record["origin"] == "ai" and current == record.get("ai_hash"):
            pass  # the tool's own text, written back
        else:
            record["origin"] = "edited"
            record["edited_by"] = list(record.get("edited_by") or [])
            _add(record["edited_by"], authors)
        record["text_hash"] = current
        if record["origin"] != "ai":
            # A person touched it now, against the English as it is now.
            record["source_hash"] = source_hash
    if record["origin"] == "ai":
        record["stale"] = False  # the translate job retranslates AI text instead
    else:
        record["stale"] = record.get("source_hash") != source_hash
    return record


def run(repo: Repo, authors: list[str]) -> list[Path]:
    """Update records and markers everywhere. Returns the files it wrote."""
    written: list[Path] = []
    credits: dict[str, set[str]] = {}
    for loc in repo.translated_locales:
        for surface in repo.surfaces:
            written += _surface(repo, loc["tag"], surface, authors, credits)
    written += status.write(repo)
    written += credit(repo, credits)
    return written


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


def _surface(repo: Repo, tag: str, surface: dict, authors: list[str], credits: dict[str, set[str]]) -> list[Path]:
    written: list[Path] = []
    sid = surface["id"]
    src_base = repo.root / "source" / sid
    for src_path in repo.source_files(surface):
        rel = src_path.relative_to(src_base).as_posix()
        path = repo.translation_path(tag, sid, rel)
        meta_path = repo.meta_path(tag, sid, rel)
        old = repo.read_meta(tag, sid, rel)
        if not path.is_file():
            if meta_path.is_file():
                meta_path.unlink()
                written.append(meta_path)
            continue
        text = path.read_text(encoding="utf-8")
        source_text = src_path.read_text(encoding="utf-8")
        if surface["format"] == "fluent":
            records, new_text = _fluent(source_text, text, old, authors)
        else:
            records, new_text = _page(source_text, text, old, authors)
        for key, rec in records.items():
            before = set((old.get(key) or {}).get("edited_by") or [])
            gained = set(rec.get("edited_by") or []) - before
            if gained:
                credits.setdefault(tag, set()).update(gained)
        written += _write_if_changed(path, new_text)
        written += _write_if_changed(meta_path, json.dumps(records, ensure_ascii=False, indent=2, sort_keys=True) + "\n")
    # Records for files whose English is gone.
    meta_base = repo.root / "meta" / tag / sid
    if meta_base.is_dir():
        ext = FORMATS[surface["format"]]
        for meta in sorted(meta_base.rglob("*" + ext + ".json")):
            rel = meta.relative_to(meta_base).as_posix()[: -len(".json")]
            if not (src_base / rel).is_file():
                meta.unlink()
                written.append(meta)
    return written


def _write_if_changed(path: Path, text: str) -> list[Path]:
    if path.is_file() and path.read_text(encoding="utf-8") == text:
        return []
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")
    return [path]


def _fluent(source_text: str, text: str, old: dict, authors: list[str]) -> tuple[dict, str]:
    source = fluent.parse(source_text)
    translation = fluent.parse(text)
    if translation.errors:
        # Never rewrite a file the check would reject; keep the old records.
        return old, text
    english = source.by_id()
    mine = translation.by_id()
    records: dict = {}
    blocks: list[str] = []
    for entry in source.entries:  # English order
        tr = mine.get(entry.id)
        if tr is None:
            continue
        if entry.is_term and tr.raw.strip() == entry.raw.strip():
            blocks.append(tr.raw)  # a term kept as in English, such as the product name
            continue
        record = update(old.get(entry.id), entry.content_hash(), tr.content_hash(), authors)
        records[entry.id] = record
        comment = [f"# {c}" if c else "#" for c in entry.translator_comment]
        comment.append("# origin: " + record["origin"] + (" stale" if record["stale"] else ""))
        blocks.append("\n".join(comment + [tr.raw]))
    # Translations the English no longer has are left for the check to report.
    for tr in translation.entries:
        if tr.id not in english:
            blocks.append(tr.raw)
    return records, "\n\n".join(blocks) + "\n"


def _page(source_text: str, text: str, old: dict, authors: list[str]) -> tuple[dict, str]:
    record = update(old.get("page"), page_hash(source_text), page_hash(text), authors)
    front, _, body = markdown.split_front_matter(text)
    lines = [f"{k}: {v}" for k, v in front.items() if k not in ("origin", "stale")]
    lines.append("origin: " + record["origin"])
    if record["stale"]:
        lines.append("stale: true")
    return {"page": record}, "---\n" + "\n".join(lines) + "\n---\n" + body


def review(repo: Repo, reviewer: str, targets: dict[str, set[str] | None]) -> tuple[list[Path], list[str]]:
    """Mark messages reviewed. targets maps a translation path (locales/<tag>/<surface>/<file>)
    to the message ids to mark, or None for the whole file. Only a reviewer listed
    for that language may review it."""
    written: list[Path] = []
    refused: list[str] = []
    for target, ids in sorted(targets.items()):
        parts = target.split("/")
        if len(parts) < 4 or parts[0] != "locales":
            refused.append(f"{target}: not a translation file")
            continue
        tag, sid, rel = parts[1], parts[2], "/".join(parts[3:])
        loc = repo.locale(tag)
        if loc is None or reviewer not in loc.get("reviewers", []):
            refused.append(f"{target}: {reviewer} is not a listed reviewer for {tag}")
            continue
        surface = repo.surface(sid)
        path = repo.root / target
        if surface is None or not path.is_file():
            refused.append(f"{target}: no such translation")
            continue
        records = repo.read_meta(tag, sid, rel)
        source_path = repo.root / "source" / sid / rel
        if surface["format"] == "fluent":
            english = fluent.parse(source_path.read_text(encoding="utf-8")).by_id()
            current = fluent.parse(path.read_text(encoding="utf-8")).by_id()
            wanted = set(current) if ids is None else ids & set(current)
            for mid in sorted(wanted):
                if mid not in english or (english[mid].is_term and mid not in records):
                    continue
                rec = update(records.get(mid), english[mid].content_hash(), current[mid].content_hash(), [])
                records[mid] = _reviewed(rec, english[mid].content_hash(), reviewer)
        else:
            src = page_hash(source_path.read_text(encoding="utf-8"))
            rec = update(records.get("page"), src, page_hash(path.read_text(encoding="utf-8")), [])
            records["page"] = _reviewed(rec, src, reviewer)
        meta = repo.meta_path(tag, sid, rel)
        written += _write_if_changed(meta, json.dumps(records, ensure_ascii=False, indent=2, sort_keys=True) + "\n")
    # Markers and status follow the records.
    written += run(repo, [])
    return written, refused


def _reviewed(record: dict, source_hash: str, reviewer: str) -> dict:
    record = dict(record)
    record["origin"] = "reviewed"
    record["stale"] = False
    record["source_hash"] = source_hash
    record["reviewed_by"] = list(record.get("reviewed_by") or [])
    _add(record["reviewed_by"], [reviewer])
    return record


def changed_messages(repo: Repo, base_files: dict[str, str]) -> dict[str, set[str] | None]:
    """The message ids that differ from the base version of each changed file.
    base_files maps a translation path to its text at the base ('' if new)."""
    out: dict[str, set[str] | None] = {}
    for target, before in base_files.items():
        path = repo.root / target
        if not path.is_file():
            continue
        if not target.endswith(".ftl"):
            out[target] = None
            continue
        old = {e.id: e.content_hash() for e in fluent.parse(before).entries}
        new = {e.id: e.content_hash() for e in fluent.parse(path.read_text(encoding="utf-8")).entries}
        out[target] = {mid for mid, h in new.items() if old.get(mid) != h}
    return out

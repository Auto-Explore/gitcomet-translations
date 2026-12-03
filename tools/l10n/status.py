"""status.json and the README table, both computed from the records in meta/."""

from __future__ import annotations

import json
from pathlib import Path

from . import fluent
from .repo import ORIGINS, Repo

TABLE_START = "<!-- status:start (written by tools/l10n status --write) -->"
TABLE_END = "<!-- status:end -->"


def units(repo: Repo, surface: dict) -> dict[str, list[str]]:
    """The translatable units of a surface: message ids per Fluent file, one per page."""
    out: dict[str, list[str]] = {}
    base = repo.root / "source" / surface["id"]
    for path in repo.source_files(surface):
        rel = path.relative_to(base).as_posix()
        if surface["format"] == "fluent":
            res = fluent.parse(path.read_text(encoding="utf-8"))
            out[rel] = [e.id for e in res.entries]
        else:
            out[rel] = ["page"]
    return out


def compute(repo: Repo) -> dict:
    low = repo.models.get("panel", {}).get("low_score", 2)
    result: dict = {}
    for loc in repo.translated_locales:
        tag = loc["tag"]
        totals = _empty()
        per_surface: dict = {}
        for surface in repo.surfaces:
            counts = _empty()
            for rel, ids in units(repo, surface).items():
                records = repo.read_meta(tag, surface["id"], rel)
                for uid in ids:
                    counts["messages"] += 1
                    record = records.get(uid)
                    if not record:
                        counts["missing"] += 1
                        continue
                    origin = record.get("origin")
                    if origin in ORIGINS:
                        counts[origin] += 1
                    if record.get("stale"):
                        counts["stale"] += 1
                    scores = (record.get("panel") or {}).get("scores") or {}
                    if origin == "ai" and scores and min(scores.values()) < low:
                        counts["low_score"] += 1
            if counts["messages"]:
                counts["tier"] = tier(repo, counts)
                per_surface[surface["id"]] = counts
                for k in totals:
                    if k != "tier":
                        totals[k] += counts[k]
        totals["tier"] = tier(repo, totals)
        totals["surfaces"] = per_surface
        result[tag] = totals
    return {"source": repo.source, "locales": result}


def _empty() -> dict:
    return {"tier": "ai", "messages": 0, "ai": 0, "edited": 0, "reviewed": 0, "stale": 0, "low_score": 0, "missing": 0}


def tier(repo: Repo, c: dict) -> str:
    if not c["messages"]:
        return "ai"
    human = (c["edited"] + c["reviewed"]) / c["messages"]
    if c["reviewed"] / c["messages"] >= repo.tiers["reviewed"] and c["stale"] == 0:
        return "reviewed"
    if human >= repo.tiers["tuned"]:
        return "tuned"
    return "ai"


def render_json(status: dict) -> str:
    return json.dumps(status, ensure_ascii=False, indent=2, sort_keys=True) + "\n"


def render_table(repo: Repo, status: dict) -> str:
    rows = [
        "| Language | Tier | Messages | AI only | Edited | Reviewed | Stale | Not yet translated |",
        "|---|---|---:|---:|---:|---:|---:|---:|",
    ]
    for loc in repo.translated_locales:
        c = status["locales"][loc["tag"]]
        rows.append(
            f"| {loc['english']} (`{loc['tag']}`) | {c['tier']} | {c['messages']} | {c['ai']} | "
            f"{c['edited']} | {c['reviewed']} | {c['stale']} | {c['missing']} |"
        )
    return "\n".join([TABLE_START, ""] + rows + ["", TABLE_END])


def readme_with_table(readme: str, table: str) -> str | None:
    start = readme.find(TABLE_START)
    end = readme.find(TABLE_END)
    if start < 0 or end < start:
        return None
    return readme[:start] + table + readme[end + len(TABLE_END) :]


def write(repo: Repo) -> list[Path]:
    status = compute(repo)
    written = []
    path = repo.root / "status.json"
    text = render_json(status)
    if not path.is_file() or path.read_text(encoding="utf-8") != text:
        path.write_text(text, encoding="utf-8")
        written.append(path)
    readme = repo.root / "README.md"
    if readme.is_file():
        current = readme.read_text(encoding="utf-8")
        updated = readme_with_table(current, render_table(repo, status))
        if updated is not None and updated != current:
            readme.write_text(updated, encoding="utf-8")
            written.append(readme)
    return written


"""l10n check: everything a pull request must pass, with no model and no network."""

from __future__ import annotations

import os
import re
import subprocess
from pathlib import Path

from . import fluent, markdown, record, status
from .guidance import ascii_word
from .repo import FORMATS, GENERATED, ORIGINS, RECORD_KEYS, Problem, Repo, load, rel

MESSAGE_ID = re.compile(r"^-?[a-z][a-z0-9]*(-[a-z0-9]+)*$")
ALLOW_GENERATED_ENV = "L10N_ALLOW_GENERATED"


def run(root: Path, base: str | None = None) -> list[Problem]:
    repo, problems = load(root)
    if problems:
        return problems  # Everything below reads the manifests.
    problems += check_layout(repo)
    sources: dict[str, dict[str, object]] = {}
    for surface in repo.surfaces:
        sources[surface["id"]] = check_sources(repo, surface, problems)
    for loc in repo.translated_locales:
        for surface in repo.surfaces:
            check_translations(repo, loc, surface, sources[surface["id"]], problems)
    problems += check_generated(repo)
    if base:
        problems += check_hand_edits(repo, base)
    return problems


def check_layout(repo: Repo) -> list[Problem]:
    out: list[Problem] = []
    surfaces = {s["id"] for s in repo.surfaces}
    translated = {l["tag"] for l in repo.translated_locales}
    known = {l["tag"] for l in repo.locales}

    def children(path: Path) -> list[Path]:
        return sorted(p for p in path.iterdir() if not p.name.startswith(".")) if path.is_dir() else []

    for p in children(repo.root / "source"):
        if p.name not in surfaces:
            out.append(Problem(rel(repo.root, p), 0, "unknown surface: add it to surfaces.json first"))
    for top in ("locales", "meta"):
        for p in children(repo.root / top):
            if p.name not in known:
                out.append(Problem(rel(repo.root, p), 0, "unknown locale: add it to locales.json first"))
            elif p.name not in translated:
                why = "pseudo-languages are generated at build time" if repo.locale(p.name)["status"] == "pseudo" else "English lives in source/"
                out.append(Problem(rel(repo.root, p), 0, f"{p.name} has no folder here: {why}"))
            else:
                for q in children(p):
                    if q.name == "instructions.md" and top == "locales":
                        continue
                    if q.name not in surfaces:
                        out.append(Problem(rel(repo.root, q), 0, "unknown surface: add it to surfaces.json first"))
    for loc in repo.locales:
        if loc["status"] == "launch" and not (repo.root / "locales" / loc["tag"] / "instructions.md").is_file():
            out.append(Problem(f"locales/{loc['tag']}/instructions.md", 0, "every launch language needs its instructions for translators and models"))
    for top in ("source", "locales", "meta"):
        base = repo.root / top
        for dirpath, dirnames, filenames in os.walk(base):
            for name in sorted(dirnames + filenames):
                p = Path(dirpath) / name
                if p.is_symlink():
                    out.append(Problem(rel(repo.root, p), 0, "symbolic links are not allowed here; commit the file itself"))
            dirnames[:] = [d for d in dirnames if not (Path(dirpath) / d).is_symlink()]
    for top in ("source", "locales"):
        base = repo.root / top
        if base.is_dir():
            for p in sorted(base.rglob("*")):
                if p.is_file() and repo.is_never(rel(base, p)):
                    out.append(Problem(rel(repo.root, p), 0, "legal and policy documents stay English and are never a surface"))
    return out


def check_sources(repo: Repo, surface: dict, problems: list[Problem]) -> dict[str, object]:
    """Read the English of one surface. Returns file -> parsed resource or page."""
    out: dict[str, object] = {}
    base = repo.root / "source" / surface["id"]
    seen: dict[str, str] = {}
    files = repo.source_files(surface)
    if "single_file" in surface:
        for path in files:
            if path.name != surface["single_file"] or path.parent != base:
                problems.append(Problem(rel(repo.root, path), 0, f"this surface is one file, {surface['single_file']}"))
    if base.is_dir():
        ext = FORMATS[surface["format"]]
        for path in sorted(base.rglob("*")):
            if path.is_file() and path.suffix != ext and not path.name.startswith("."):
                problems.append(Problem(rel(repo.root, path), 0, f"{surface['id']} holds only {ext} files"))
    for path in files:
        name = rel(repo.root, path)
        text = path.read_text(encoding="utf-8")
        relpath = path.relative_to(base).as_posix()
        if surface["format"] == "markdown":
            out[relpath] = text
            continue
        res = fluent.parse(text)
        for line, msg in res.errors:
            problems.append(Problem(name, line, msg))
        for e in res.entries:
            if not MESSAGE_ID.match(e.id):
                problems.append(Problem(name, e.line, f"{e.id}: ids are lowercase words joined by hyphens, starting with the screen"))
            if e.id in seen:
                problems.append(Problem(name, e.line, f"{e.id}: already defined in {seen[e.id]}"))
            seen[e.id] = name
            if not e.is_term and not any(c.strip() for c in e.translator_comment):
                problems.append(Problem(name, e.line, f"{e.id}: needs a translator comment naming the screen and any placeholder"))
            if e.origin:
                problems.append(Problem(name, e.line, f"{e.id}: English carries no origin marker"))
        out[relpath] = res
    return out


def check_translations(repo: Repo, loc: dict, surface: dict, sources: dict, problems: list[Problem]) -> None:
    tag, sid = loc["tag"], surface["id"]
    base = repo.root / "locales" / tag / sid
    meta_base = repo.root / "meta" / tag / sid
    ext = FORMATS[surface["format"]]
    parsed: dict[str, fluent.Resource] = {}
    if base.is_dir():
        for path in sorted(base.rglob("*")):
            if not path.is_file() or path.is_symlink() or path.name.startswith("."):
                continue
            relpath = path.relative_to(base).as_posix()
            name = rel(repo.root, path)
            if path.suffix != ext:
                problems.append(Problem(name, 0, f"{sid} holds only {ext} files"))
                continue
            if relpath not in sources:
                problems.append(Problem(name, 0, f"no English file source/{sid}/{relpath}"))
                continue
            text = path.read_text(encoding="utf-8")
            try:
                records = repo.read_meta(tag, sid, relpath)
            except ValueError:
                records = {}  # reported below with the records
            if surface["format"] == "fluent":
                parsed[relpath] = check_fluent(repo, loc, name, sources[relpath], text, records, problems)
            else:
                check_page(record.page_fields(surface), name, sources[relpath], text, records, problems)
    if parsed:
        check_references(tag, sid, sources, parsed, problems)
    if meta_base.is_dir():
        for path in sorted(meta_base.rglob("*.json")):
            relpath = path.relative_to(meta_base).as_posix()[: -len(".json")]
            if relpath not in sources:
                problems.append(Problem(rel(repo.root, path), 0, "a record for a file that has no English"))
                continue
            try:
                records = repo.read_meta(tag, sid, relpath)
            except ValueError as e:
                problems.append(Problem(rel(repo.root, path), 0, f"not valid JSON: {e}"))
                continue
            check_records(rel(repo.root, path), records, problems)


def check_records(name: str, records: dict, problems: list[Problem]) -> None:
    if not isinstance(records, dict):
        problems.append(Problem(name, 0, "the records must be an object keyed by message id"))
        return
    for uid, record in records.items():
        if not isinstance(record, dict) or record.get("origin") not in ORIGINS:
            problems.append(Problem(name, 0, f"{uid}: origin must be one of {', '.join(ORIGINS)}"))
            continue
        unknown = record.keys() - RECORD_KEYS
        if unknown:
            problems.append(Problem(name, 0, f"{uid}: unknown key {', '.join(sorted(unknown))}"))


def check_references(tag: str, sid: str, sources: dict, parsed: dict[str, fluent.Resource], problems: list[Problem]) -> None:
    """A term or message a translated message refers to must exist in this
    language's files of the surface, wherever the English has it: products
    look it up in the same language, and a missing one shows as an error."""
    english = {e.id for res in sources.values() for e in res.entries}
    defined = {e.id for res in parsed.values() for e in res.entries}
    for relpath, res in parsed.items():
        for e in res.entries:
            info = e.all_info()
            for ref in sorted({"-" + t for t in info.terms} | info.messages):
                if ref in english and ref not in defined:
                    what = "the term" if ref.startswith("-") else "the message"
                    fix = "copy its English definition into this language" if ref.startswith("-") else "translate it too"
                    problems.append(Problem(f"locales/{tag}/{sid}/{relpath}", e.line,
                                            f"{e.id}: refers to {what} {ref}, which no {tag} file of {sid} has; {fix}"))


def check_fluent(repo: Repo, loc: dict, name: str, source: fluent.Resource, text: str, records: dict,
                 problems: list[Problem]) -> fluent.Resource:
    res = fluent.parse(text)
    for line, msg in res.errors:
        problems.append(Problem(name, line, msg))
    english = source.by_id()
    seen: set[str] = set()
    for e in res.entries:
        if e.id in seen:
            problems.append(Problem(name, e.line, f"{e.id}: translated twice in this file"))
        seen.add(e.id)
        src = english.get(e.id)
        if src is None:
            problems.append(Problem(name, e.line, f"{e.id}: not in the English file, so nothing reads it"))
            continue
        for problem in compare_entry(repo, loc, src, e):
            problems.append(Problem(name, e.line, f"{e.id}: {problem}"))
        record = records.get(e.id)
        origin = e.origin
        if origin and not record:
            problems.append(Problem(name, e.line, f"{e.id}: has an origin marker but no record; markers are written by the tool"))
        elif origin and record and (origin[0] != record.get("origin") or origin[1] != bool(record.get("stale"))):
            problems.append(Problem(name, e.line, f"{e.id}: the origin marker says {_marker(origin)} but its record says {_marker((record.get('origin'), bool(record.get('stale'))))}"))
        elif record and not origin and e.content_hash() == record.get("ai_hash"):
            problems.append(Problem(name, e.line, f"{e.id}: the origin marker was removed; leave the comments the tool writes in place"))
    return res


def _marker(origin: tuple) -> str:
    return origin[0] + (" stale" if origin[1] else "")


def compare_entry(repo: Repo, loc: dict, src: fluent.Entry, tr: fluent.Entry) -> list[str]:
    out: list[str] = []
    if (src.value is None) != (tr.value is None):
        out.append("the English has a value and this does not, or the other way round")
    if set(src.attributes) != set(tr.attributes):
        out.append(f"attributes must match English: {', '.join(sorted('.' + a for a in src.attributes)) or 'none'}")
    pairs = [(src.info, tr.info, "")]
    pairs += [(src.attribute_info[a], tr.attribute_info[a], f".{a} ") for a in src.attributes if a in tr.attributes]
    for s, t, label in pairs:
        missing = s.variables - t.variables
        extra = t.variables - s.variables
        if missing:
            out.append(f"{label}placeholder {', '.join('{ $' + v + ' }' for v in sorted(missing))} is missing")
        if extra:
            out.append(f"{label}placeholder {', '.join('{ $' + v + ' }' for v in sorted(extra))} is not in English")
        if s.terms != t.terms:
            out.append(f"{label}term references must match English: {', '.join('-' + x for x in sorted(s.terms)) or 'none'}")
        if s.messages != t.messages:
            out.append(f"{label}message references must match English: {', '.join(sorted(s.messages)) or 'none'}")
        out += _plural_problems(loc, s, t, label)
        out += _markup_problems(s, t, label)
    out += _word_problems(repo, loc, src, tr)
    return out


def _markup_problems(s: fluent.PatternInfo, t: fluent.PatternInfo, label: str) -> list[str]:
    """HTML and template tags in a message must be the English ones. Plural
    variants may use a tag more or less often, but never a new one."""
    mine, theirs = markdown.markup(s.plain_text), markdown.markup(t.plain_text)
    same = set(mine) == set(theirs) if s.selects else mine == theirs
    if same:
        return []
    extra = sorted(set(theirs) - set(mine))
    detail = f"; not in English: {', '.join(extra[:3])}" if extra else ""
    return [f"{label}HTML and template tags must match English{detail}"]


def _plural_problems(loc: dict, s: fluent.PatternInfo, t: fluent.PatternInfo, label: str) -> list[str]:
    out: list[str] = []
    needed = set(loc["plurals"])
    plural_selectors = {sel.selector for sel in s.selects if set(sel.keys) & fluent.PLURAL_CATEGORIES}
    for sel in t.selects:
        cats = set(sel.keys) & fluent.PLURAL_CATEGORIES
        wrong = cats - needed
        if wrong and sel.selector in plural_selectors:
            out.append(f"{label}plural form [{', '.join(sorted(wrong))}] does not exist in {loc['english']}")
    if len(needed) > 1:
        for selector in plural_selectors:
            mine = [sel for sel in t.selects if sel.selector == selector]
            if not mine:
                out.append(f"{label}needs a plural select on {selector} with {', '.join('[' + c + ']' for c in loc['plurals'])}")
            for sel in mine:
                missing = needed - set(sel.keys)
                if missing:
                    out.append(f"{label}plural select on {selector} is missing {', '.join('[' + c + ']' for c in sorted(missing))}")
    return out


def _word_problems(repo: Repo, loc: dict, src: fluent.Entry, tr: fluent.Entry) -> list[str]:
    out: list[str] = []
    s_text = src.all_info().plain_text
    t_text = tr.all_info().plain_text
    for word in repo.glossary.get("protected", []):
        pattern = ascii_word(word)
        n = len(pattern.findall(s_text))
        if n and len(pattern.findall(t_text)) < n:
            out.append(f"keep {word!r} exactly as written")
    for term in repo.glossary.get("terms", []):
        if not term.get("enforce"):
            continue
        en = re.compile(r"(?<!\w)" + re.escape(term["en"]) + r"(?!\w)", re.I)
        if not en.search(s_text):
            continue
        if loc["tag"] in term.get("keep", []):
            want = term["en"]
        else:
            want = term.get("translations", {}).get(loc["tag"])
        if want and want.lower() not in t_text.lower():
            out.append(f"the glossary translates {term['en']!r} as {want!r}")
    return out


def check_page(fields, name: str, source_text: str, text: str, records: dict, problems: list[Problem]) -> None:
    source = markdown.read(source_text)
    page = markdown.read(text)
    for problem in markdown.compare(source, page):
        problems.append(Problem(name, 0, problem))
    english, _, _ = markdown.split(source_text)
    mine, _, _ = markdown.split(text)
    translated = set(markdown.translatable(english, fields))
    theirs = english.values()
    for key, value in theirs.items():
        own = mine.get(key)
        if key in markdown.GENERATED_KEYS:
            continue
        if own is None:
            problems.append(Problem(name, 1, f"front matter needs {key}, as the English page has"))
        elif key in translated:
            if own.value is None:
                problems.append(Problem(name, 1, f"front matter {key} is one line of text, as in English"))
        elif mine.values()[key] != value:
            problems.append(Problem(name, 1, f"front matter {key} stays as in English: the tool copies it"))
    for f in mine.fields:
        if f.key not in theirs and f.key not in markdown.GENERATED_KEYS:
            problems.append(Problem(name, 1, f"front matter {f.key} is not in the English page"))
    origin_field = mine.get("origin")
    origin = origin_field.value if origin_field else None
    record = records.get("page")
    if origin and origin not in ORIGINS:
        problems.append(Problem(name, 1, f"origin must be one of {', '.join(ORIGINS)}"))
    elif origin and not record:
        problems.append(Problem(name, 1, "has an origin in its front matter but no record; it is written by the tool"))
    elif origin and record:
        stale_field = mine.get("stale")
        stale = stale_field is not None and stale_field.value == "true"
        if origin != record.get("origin") or stale != bool(record.get("stale")):
            problems.append(Problem(name, 1, f"front matter says {origin} but its record says {record.get('origin')}"))


def check_generated(repo: Repo) -> list[Problem]:
    out: list[Problem] = []
    computed = status.compute(repo)
    path = repo.root / "status.json"
    if not path.is_file():
        out.append(Problem("status.json", 0, "missing; run tools/l10n status --write"))
    elif path.read_text(encoding="utf-8") != status.render_json(computed):
        out.append(Problem("status.json", 0, "does not match the records in meta/; it is written only by tools/l10n status --write"))
    readme = repo.root / "README.md"
    if readme.is_file():
        text = readme.read_text(encoding="utf-8")
        updated = status.readme_with_table(text, status.render_table(repo, computed))
        if updated is None:
            out.append(Problem("README.md", 0, "the status table markers are missing"))
        elif updated != text:
            out.append(Problem("README.md", 0, "the status table is out of date; it is written only by tools/l10n status --write"))
    return out


def check_hand_edits(repo: Repo, base: str) -> list[Problem]:
    """Fail when a pull request changes what only the tool writes."""
    if os.environ.get(ALLOW_GENERATED_ENV) == "1":
        return []
    try:
        # -z and no renames: a name with spaces or accents, or a file moved
        # out of meta/, is still seen as the path it was.
        changed = subprocess.run(
            ["git", "-c", "core.quotePath=false", "diff", "--name-only", "--no-renames", "-z", f"{base}...HEAD"],
            cwd=repo.root, check=True, capture_output=True, text=True,
        ).stdout.split("\0")
    except (OSError, subprocess.CalledProcessError) as e:
        return [Problem(".", 0, f"cannot compare with {base}: {e}")]
    out = []
    for path in changed:
        if path.startswith(GENERATED[0]):
            out.append(Problem(path, 0, "written only by the tool after a merge; leave it out of the pull request"))
    return out

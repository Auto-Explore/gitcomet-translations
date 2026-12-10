"""l10n translate: the model panel (F-5).

For each launch language and surface, the work is every English message with
no translation yet, and every message still marked `ai` whose English changed.
Text a person edited or reviewed is never touched.

1. Reuse. A human translation of identical English in the same language is
   copied, and its record says where from. No model runs.
2. Protect. Placeholders, code, URLs and link targets become numbered tokens
   (⟦0⟧, ⟦1⟧, …) before any model sees the text, and are put back afterwards.
3. Propose. Each proposer translates the batch on its own, with the comment,
   the neighbouring messages, the glossary and the language's instructions.
4. Agree early. Where all proposals are identical, that text is the candidate.
5. Argue once. Otherwise each proposer sees the candidates without names and
   keeps one or revises. One round only.
6. Judge. A model that proposed nothing picks or merges, and scores accuracy,
   terminology, fluency and style from 0 to 3.
7. Check. The result must pass the same rules as l10n check. A back-translator
   that sees only the translation turns it into English, the judge compares,
   and a change in meaning sends the message through once more.
8. Record. The winner goes to locales/, the record to meta/, and the full
   exchange to the transcript folder, which the workflow keeps as an artifact.

Which models sit on the panel is models.json alone. The panel size is
panel.proposers, so two and three proposers can be compared without code.
"""

from __future__ import annotations

import json
import re
from dataclasses import dataclass, field
from pathlib import Path
from typing import Callable

from . import check, fluent, markdown, providers, record
from .providers import Model, ProviderError
from .repo import Repo

TOKEN = "⟦{}⟧"
TOKEN_RE = re.compile(r"⟦(\d+)⟧")
SIMPLE_PLACEABLE = re.compile(r"\{[^{}]*\}")
SCORES = ("accuracy", "terminology", "fluency", "style")

Caller = Callable[[Model, str, str], str]


class BudgetExceeded(Exception):
    pass


@dataclass
class Item:
    """One unit of work: a Fluent message, or a block or front-matter field of a page."""

    key: str
    english: str  # protected English sent to the models
    tokens: list[str]  # what each token stands for
    comment: str = ""
    kind: str = "fluent"  # fluent | block | field
    result: str | None = None
    panel: dict = field(default_factory=dict)
    reused_from: str | None = None


@dataclass
class Panel:
    proposers: list[Model]
    judge: Model
    back: Model
    run_cap_usd: float
    low_score: int
    call: Caller = providers.call
    transcript: list[dict] = field(default_factory=list)

    @classmethod
    def from_repo(cls, repo: Repo, call: Caller | None = None, local: bool = False) -> "Panel":
        models = [Model.from_json(m, local) for m in repo.models.get("models", [])]
        settings = repo.models.get("panel", {})
        want = int(settings.get("proposers", 2))
        proposers = [m for m in models if m.role == "proposer"][:want]
        judges = [m for m in models if m.role == "judge"]
        if len(proposers) < want:
            raise ProviderError(f"models.json asks for {want} proposers but lists {len(proposers)}")
        if not judges:
            raise ProviderError("models.json lists no judge")
        if any(j.name in {p.name for p in proposers} for j in judges):
            raise ProviderError("the judge must not also be a proposer")
        if len({p.provider for p in proposers}) < len(proposers):
            raise ProviderError("proposers must come from different providers")
        back = next((m for m in models if m.role == "back-translator"), judges[0])
        cap = float(repo.models.get("budget", {}).get("run_cap_usd", 0) or 0)
        return cls(proposers, judges[0], back, cap, int(settings.get("low_score", 2)), call or providers.call)

    def ask(self, model: Model, step: str, system: str, user: str) -> dict:
        spent = sum(m.cost_usd for m in self.models)
        if self.run_cap_usd and spent >= self.run_cap_usd:
            raise BudgetExceeded(f"the run cap of ${self.run_cap_usd:.2f} is spent (${spent:.2f})")
        reply = self.call(model, system, user)
        self.transcript.append({"step": step, "model": model.name, "user": user, "reply": reply})
        return providers.parse_json(reply)

    @property
    def models(self) -> list[Model]:
        seen: dict[str, Model] = {}
        for m in self.proposers + [self.judge, self.back]:
            seen[m.name] = m
        return list(seen.values())


# ---------------------------------------------------------------- protection


def protect_fluent(raw: str) -> tuple[str, list[str]]:
    """Replace simple placeables in an entry with tokens. Select expressions stay,
    since a translation may need different plural forms from English."""
    tokens: list[str] = []

    def swap(m: re.Match) -> str:
        whole = m.group(0)
        if "->" in whole:
            return whole
        canonical = re.sub(r"\s+", " ", whole)
        if canonical not in tokens:  # the same placeable is the same token
            tokens.append(canonical)
        return TOKEN.format(tokens.index(canonical))

    _, _, body = raw.partition("=")
    previous = None
    text = body
    # Innermost first, so a placeable inside a variant is protected too.
    while previous != text:
        previous = text
        text = SIMPLE_PLACEABLE.sub(swap, text)
    return text.strip("\n").lstrip(" "), tokens


PROTECT_MD = re.compile(
    r"(`+)(.+?)\1"  # inline code
    r"|\]\([^)]*\)"  # link target
    r"|<(?:https?|mailto):[^>\s]+>"  # autolink
    r"|\bhttps?://[^\s)<>\]\"']+"  # bare URL
    r"|\{#[A-Za-z0-9_-]+\}"  # heading id
    r"|<[^>]+>",  # inline HTML
    re.S,
)


def protect_markdown(text: str) -> tuple[str, list[str]]:
    tokens: list[str] = []

    def swap(m: re.Match) -> str:
        whole = m.group(0)
        if whole.startswith("]("):
            tokens.append(whole[1:])
            return "]" + TOKEN.format(len(tokens) - 1)
        tokens.append(whole)
        return TOKEN.format(len(tokens) - 1)

    return PROTECT_MD.sub(swap, text), tokens


def format_entry(key: str, body: str) -> str:
    """A Fluent message from an id and a pattern, however the model laid it out."""
    lines = body.strip("\n").split("\n")
    while lines and not lines[0].strip():
        lines.pop(0)
    first = lines[0].strip() if lines else ""
    rest = ["    " + line.strip() if line.strip() else "" for line in lines[1:]]
    return "\n".join([f"{key} = {first}"] + rest)


def restore(text: str, tokens: list[str]) -> str:
    """Put tokens back. Every token must survive; one may repeat, as a plural
    form often needs its count in more variants than English has."""
    found = {int(n) for n in TOKEN_RE.findall(text)}
    missing = set(range(len(tokens))) - found
    unknown = found - set(range(len(tokens)))
    if missing or unknown:
        raise ValueError(f"tokens changed: missing {sorted(missing)}, unknown {sorted(unknown)}")
    return TOKEN_RE.sub(lambda m: tokens[int(m.group(1))], text)


def split_blocks(body: str) -> list[tuple[str, bool]]:
    """A page body as (text, translatable) blocks, joined back with blank lines.
    Fenced code, HTML blocks and blank-only blocks are kept as they are."""
    out: list[tuple[str, bool]] = []
    current: list[str] = []
    fence: str | None = None

    def flush() -> None:
        if current:
            text = "\n".join(current)
            out.append((text, bool(text.strip()) and not text.lstrip().startswith("<")))
            current.clear()

    for line in body.split("\n"):
        m = markdown.FENCE.match(line)
        if fence is None and m:
            flush()
            fence = m.group(2)[0]
            current.append(line)
            continue
        if fence is not None:
            current.append(line)
            if line.strip() and set(line.strip()) == {fence} and len(line.strip()) >= 3:
                out.append(("\n".join(current), False))
                current.clear()
                fence = None
            continue
        if not line.strip():
            flush()
            out.append(("", False))
            continue
        current.append(line)
    if fence is not None:
        out.append(("\n".join(current), False))
        current.clear()
    flush()
    return out


# ---------------------------------------------------------------- prompts


def system_prompt(repo: Repo, loc: dict, surface: dict) -> str:
    instructions_path = repo.root / "locales" / loc["tag"] / "instructions.md"
    instructions = instructions_path.read_text(encoding="utf-8") if instructions_path.is_file() else ""
    terms = []
    for t in repo.glossary.get("terms", []):
        target = t.get("translations", {}).get(loc["tag"], t["en"])
        note = f" ({t['note']})" if t.get("note") else ""
        terms.append(f"- {t['en']} → {target}{note}")
    protected = ", ".join(repo.glossary.get("protected", []))
    plural = ", ".join(f"[{c}]" for c in loc["plurals"])
    return f"""You translate GitComet, a desktop Git client, from English into {loc['english']} ({loc['tag']}).
Surface: {surface['id']} ({', '.join(surface['consumers'])}).

Rules:
- Tokens such as ⟦0⟧ stand for placeholders, code, links or markup. Keep every token, unchanged, and move it where the grammar needs it. A token may repeat only where extra plural forms need it.
- Fluent messages: return the pattern only (what follows "id ="), keeping Fluent syntax. Attribute lines (".name = …") stay, with the same names.
- Plural selects: {loc['english']} uses the plural forms {plural}. A select on a count must have every one of those variants and exactly one default marked with *. Variant keys stay in English.
- Never translate these words: {protected}.
- Keep Markdown structure (heading marks, list markers, emphasis) as in English.
- Return only a JSON object, with no other text.

Glossary for {loc['english']}:
{chr(10).join(terms) or '(none)'}

Instructions for {loc['english']}:
{instructions}"""


def describe(items: list[Item], context: dict[str, str] | None = None) -> str:
    lines = []
    for it in items:
        entry = {"key": it.key, "english": it.english}
        if it.comment:
            entry["comment"] = it.comment
        if context and it.key in context:
            entry["context"] = context[it.key]
        lines.append(json.dumps(entry, ensure_ascii=False))
    return "\n".join(lines)


def propose(panel: Panel, system: str, items: list[Item], context: dict[str, str]) -> list[dict[str, str]]:
    user = (
        "Translate each item. Reply as {\"translations\": {\"<key>\": \"<translation>\", …}}.\n\n"
        + describe(items, context)
    )
    out = []
    for n, model in enumerate(panel.proposers):
        reply = panel.ask(model, f"propose-{n}", system, user)
        out.append({k: str(v) for k, v in (reply.get("translations") or {}).items()})
    return out


def debate(panel: Panel, system: str, items: list[Item], proposals: list[dict[str, str]]) -> list[dict[str, str]]:
    """Each proposer sees all candidates without names and keeps one or revises."""
    blocks = []
    for it in items:
        cands = {chr(65 + n): p.get(it.key, "") for n, p in enumerate(proposals)}
        blocks.append(json.dumps({"key": it.key, "english": it.english, "candidates": cands}, ensure_ascii=False))
    user = (
        "Translators disagreed on these items. For each, choose the best candidate or write a better one, "
        "and give one short reason. Reply as {\"choices\": {\"<key>\": {\"text\": \"…\", \"reason\": \"…\"}}}.\n\n"
        + "\n".join(blocks)
    )
    out = []
    for n, model in enumerate(panel.proposers):
        reply = panel.ask(model, f"debate-{n}", system, user)
        choices = reply.get("choices") or {}
        out.append({k: str(v.get("text", "")) for k, v in choices.items() if isinstance(v, dict)})
    return out


def judge(panel: Panel, system: str, items: list[Item], candidates: dict[str, list[str]]) -> dict[str, dict]:
    blocks = []
    for it in items:
        cands = {chr(65 + n): c for n, c in enumerate(candidates[it.key])}
        blocks.append(json.dumps({"key": it.key, "english": it.english, "candidates": cands}, ensure_ascii=False))
    user = (
        "You did not write these candidates. For each item, pick the best candidate or merge them into a better "
        "translation, and score the result from 0 to 3 for accuracy, terminology, fluency and style. "
        "Reply as {\"results\": {\"<key>\": {\"text\": \"…\", \"scores\": {\"accuracy\": 3, \"terminology\": 3, "
        "\"fluency\": 3, \"style\": 3}}}}.\n\n" + "\n".join(blocks)
    )
    reply = panel.ask(panel.judge, "judge", system, user)
    return {k: v for k, v in (reply.get("results") or {}).items() if isinstance(v, dict)}


def back_translate(panel: Panel, loc: dict, items: list[Item]) -> dict[str, bool]:
    """True where the back-translation keeps the meaning."""
    system = f"You translate {loc['english']} into English, literally and faithfully. Keep tokens such as ⟦0⟧. Return only JSON."
    user = "Translate each into English. Reply as {\"english\": {\"<key>\": \"…\"}}.\n\n" + "\n".join(
        json.dumps({"key": it.key, "text": it.result}, ensure_ascii=False) for it in items
    )
    back = panel.ask(panel.back, "back-translate", system, user).get("english") or {}
    pairs = "\n".join(
        json.dumps({"key": it.key, "original": it.english, "back_translation": back.get(it.key, "")}, ensure_ascii=False)
        for it in items
    )
    compare = panel.ask(
        panel.judge, "compare", "You compare English texts for meaning. Return only JSON.",
        "For each item, is the back-translation the same in meaning as the original, ignoring wording? "
        "Reply as {\"same\": {\"<key>\": true}}.\n\n" + pairs,
    ).get("same") or {}
    return {it.key: bool(compare.get(it.key, False)) for it in items}


def run_panel(panel: Panel, repo: Repo, loc: dict, surface: dict, items: list[Item],
              context: dict[str, str], validate: Callable[[Item, str], list[str]]) -> list[str]:
    """Translate items in place. Returns the keys it could not translate."""
    system = system_prompt(repo, loc, surface)
    pending = list(items)
    failed: list[str] = []
    for attempt in range(2):
        if not pending:
            break
        proposals = propose(panel, system, pending, context)
        agreed = [it for it in pending if len({p.get(it.key, "").strip() for p in proposals}) == 1 and proposals[0].get(it.key)]
        disputed = [it for it in pending if it not in agreed]
        finals = {it.key: [proposals[0][it.key]] for it in agreed}
        if disputed:
            revised = debate(panel, system, disputed, proposals)
            for it in disputed:
                cands = [r.get(it.key) or p.get(it.key, "") for r, p in zip(revised, proposals)]
                finals[it.key] = [c for c in dict.fromkeys(cands) if c]
        verdicts = judge(panel, system, pending, finals)
        ready: list[Item] = []
        retry: list[Item] = []
        for it in pending:
            verdict = verdicts.get(it.key) or {}
            text = str(verdict.get("text") or (finals[it.key][0] if finals.get(it.key) else ""))
            scores = {k: int(verdict.get("scores", {}).get(k, 0)) for k in SCORES}
            problems = validate(it, text) if text else ["no translation came back"]
            if problems:
                if attempt == 0:
                    retry.append(it)
                else:
                    failed.append(it.key)
                panel.transcript.append({"step": "check", "key": it.key, "problems": problems})
                continue
            it.result = text
            it.panel = {
                "proposers": len(panel.proposers), "agreed": it in agreed, "judge": panel.judge.name,
                "scores": scores,
            }
            ready.append(it)
        if ready:
            same = back_translate(panel, loc, ready)
            for it in ready:
                if not same.get(it.key, False):
                    if attempt == 0:
                        it.result = None
                        retry.append(it)
                    else:
                        it.panel["back_translation"] = "differs"
        pending = retry
    failed += [it.key for it in pending if it.result is None and it.key not in failed]
    return failed


# ---------------------------------------------------------------- work


def human_memory(repo: Repo, tag: str) -> dict[str, tuple[str, str]]:
    """English content hash -> (translated entry body, where) for human-touched Fluent text."""
    memory: dict[str, tuple[str, str]] = {}
    for surface in repo.surfaces:
        if surface["format"] != "fluent":
            continue
        base = repo.root / "source" / surface["id"]
        for src_path in repo.source_files(surface):
            rel = src_path.relative_to(base).as_posix()
            path = repo.translation_path(tag, surface["id"], rel)
            if not path.is_file():
                continue
            records = repo.read_meta(tag, surface["id"], rel)
            english = fluent.parse(src_path.read_text(encoding="utf-8")).by_id()
            for e in fluent.parse(path.read_text(encoding="utf-8")).entries:
                rec = records.get(e.id) or {}
                if rec.get("origin") in ("edited", "reviewed") and not rec.get("stale") and e.id in english:
                    where = f"locales/{tag}/{surface['id']}/{rel}#{e.id}"
                    memory.setdefault(english[e.id].content_hash(), (e.raw.partition("=")[2], where))
    return memory


def translate_fluent(panel: Panel | None, repo: Repo, loc: dict, surface: dict, rel: str, dry_run: bool) -> dict:
    tag, sid = loc["tag"], surface["id"]
    src_path = repo.root / "source" / sid / rel
    path = repo.translation_path(tag, sid, rel)
    source = fluent.parse(src_path.read_text(encoding="utf-8"))
    current = fluent.parse(path.read_text(encoding="utf-8")).by_id() if path.is_file() else {}
    records = repo.read_meta(tag, sid, rel)
    memory = human_memory(repo, tag)
    work: list[tuple[fluent.Entry, Item]] = []
    for e in source.entries:
        rec = records.get(e.id)
        have = e.id in current
        if e.is_term:
            continue  # terms are product names; a person adds one when a language needs it
        if have and (not rec or rec.get("origin") != "ai"):
            continue  # a person's text
        if have and rec and rec.get("source_hash") == e.content_hash():
            continue  # up to date
        english, tokens = protect_fluent(e.raw)
        work.append((e, Item(e.id, english, tokens, comment=" ".join(e.translator_comment))))
    summary = {"file": f"locales/{tag}/{sid}/{rel}", "todo": len(work), "reused": 0, "translated": 0, "failed": []}
    if not work or dry_run:
        return summary
    results: dict[str, str] = {}
    meta: dict[str, dict] = {}
    to_panel: list[Item] = []
    for e, it in work:
        hit = memory.get(e.content_hash())
        if hit:
            results[e.id] = f"{e.id} ={hit[0]}"
            meta[e.id] = {"reused_from": hit[1], "panel": None}
            summary["reused"] += 1
        else:
            to_panel.append(it)
    if to_panel:
        if panel is None:
            raise ProviderError("models.json lists no panel")
        english_by_id = {e.id: e for e, _ in work}
        context = _neighbours(source, {it.key for it in to_panel})

        def validate(it: Item, text: str) -> list[str]:
            try:
                body = restore(text, it.tokens)
            except ValueError as err:
                return [str(err)]
            entry_text = format_entry(it.key, body)
            parsed = fluent.parse(entry_text + "\n")
            if parsed.errors or len(parsed.entries) != 1:
                return [msg for _, msg in parsed.errors] or ["not one Fluent message"]
            return check.compare_entry(repo, loc, english_by_id[it.key], parsed.entries[0])

        summary["failed"] = run_panel(panel, repo, loc, surface, to_panel, context, validate)
        for it in to_panel:
            if it.result is None:
                continue
            body = restore(it.result, it.tokens)
            results[it.key] = format_entry(it.key, body)
            meta[it.key] = {"reused_from": None, "panel": it.panel}
            summary["translated"] += 1
    _write_fluent(repo, tag, sid, rel, source, current, results, records, meta)
    return summary


def _neighbours(source: fluent.Resource, keys: set[str]) -> dict[str, str]:
    out = {}
    entries = source.entries
    for n, e in enumerate(entries):
        if e.id in keys:
            near = [x.raw for x in entries[max(0, n - 2) : n + 3] if x.id != e.id]
            out[e.id] = "\n".join(near)
    return out


def _write_fluent(repo: Repo, tag: str, sid: str, rel: str, source: fluent.Resource,
                  current: dict[str, fluent.Entry], results: dict[str, str], records: dict, meta: dict) -> None:
    blocks = []
    for e in source.entries:
        if e.id in results:
            blocks.append(results[e.id])
        elif e.id in current:
            blocks.append(current[e.id].raw)
    path = repo.translation_path(tag, sid, rel)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n\n".join(blocks) + "\n", encoding="utf-8")
    written = fluent.parse(path.read_text(encoding="utf-8")).by_id()
    english = source.by_id()
    for key, info in meta.items():
        h = written[key].content_hash()
        records[key] = {
            "origin": "ai", "stale": False, "source_hash": english[key].content_hash(),
            "ai_hash": h, "text_hash": h, "panel": info["panel"], "reused_from": info["reused_from"],
            "edited_by": [], "reviewed_by": [],
        }
    mp = repo.meta_path(tag, sid, rel)
    mp.parent.mkdir(parents=True, exist_ok=True)
    mp.write_text(json.dumps(records, ensure_ascii=False, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def translate_page(panel: Panel | None, repo: Repo, loc: dict, surface: dict, rel: str, dry_run: bool) -> dict:
    tag, sid = loc["tag"], surface["id"]
    src_text = (repo.root / "source" / sid / rel).read_text(encoding="utf-8")
    path = repo.translation_path(tag, sid, rel)
    records = repo.read_meta(tag, sid, rel)
    rec = records.get("page")
    summary = {"file": f"locales/{tag}/{sid}/{rel}", "todo": 0, "reused": 0, "translated": 0, "failed": []}
    if path.is_file() and (not rec or rec.get("origin") != "ai"):
        return summary
    if path.is_file() and rec and rec.get("source_hash") == record.page_hash(src_text):
        return summary
    summary["todo"] = 1
    if dry_run:
        return summary
    if panel is None:
        raise ProviderError("models.json lists no panel")
    front, _, body = markdown.split_front_matter(src_text)
    blocks = split_blocks(body)
    items: list[Item] = []
    for n, (text, translatable) in enumerate(blocks):
        if translatable:
            english, tokens = protect_markdown(text)
            items.append(Item(f"block-{n}", english, tokens, kind="block"))
    for key in ("title", "description"):
        if front.get(key):
            english, tokens = protect_markdown(front[key])
            items.append(Item(f"field-{key}", english, tokens, kind="field"))

    def validate(it: Item, text: str) -> list[str]:
        try:
            restored = restore(text, it.tokens)
        except ValueError as err:
            return [str(err)]
        original = restore(it.english, it.tokens)
        return markdown.compare(markdown.read(original), markdown.read(restored))

    failed = run_panel(panel, repo, loc, surface, items, {}, validate)
    if failed:
        summary["failed"] = failed
        return summary  # a page is written whole or not at all
    by_key = {it.key: it for it in items}
    out_blocks = []
    for n, (text, translatable) in enumerate(blocks):
        it = by_key.get(f"block-{n}")
        out_blocks.append(restore(it.result, it.tokens) if it and it.result else text)
    lines = []
    for k, v in front.items():
        it = by_key.get(f"field-{k}")
        lines.append(f"{k}: {restore(it.result, it.tokens) if it and it.result else v}")
    lines.append("origin: ai")
    new_body = "\n".join(out_blocks)
    page = ("---\n" + "\n".join(lines) + "\n---\n" + new_body) if lines else new_body
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(page, encoding="utf-8")
    scores = [it.panel.get("scores", {}) for it in items if it.panel]
    worst = {k: min((s.get(k, 0) for s in scores), default=0) for k in SCORES}
    h = record.page_hash(page)
    records["page"] = {
        "origin": "ai", "stale": False, "source_hash": record.page_hash(src_text), "ai_hash": h, "text_hash": h,
        "panel": {"proposers": len(panel.proposers), "agreed": all(it.panel.get("agreed") for it in items),
                  "judge": panel.judge.name, "scores": worst, "blocks": len(items)},
        "reused_from": None, "edited_by": [], "reviewed_by": [],
    }
    mp = repo.meta_path(tag, sid, rel)
    mp.parent.mkdir(parents=True, exist_ok=True)
    mp.write_text(json.dumps(records, ensure_ascii=False, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    summary["translated"] = 1
    return summary


def run(repo: Repo, locales: list[str] | None, surfaces: list[str] | None, dry_run: bool,
        call: Caller | None = None, transcript_dir: Path | None = None,
        local: bool = False) -> tuple[list[dict], Panel | None]:
    panel = None if dry_run else Panel.from_repo(repo, call, local)
    summaries: list[dict] = []
    try:
        for loc in repo.translated_locales:
            if loc["status"] != "launch" or (locales and loc["tag"] not in locales):
                continue
            for surface in repo.surfaces:
                if surfaces and surface["id"] not in surfaces:
                    continue
                base = repo.root / "source" / surface["id"]
                for src in repo.source_files(surface):
                    rel = src.relative_to(base).as_posix()
                    fn = translate_fluent if surface["format"] == "fluent" else translate_page
                    summaries.append(fn(panel, repo, loc, surface, rel, dry_run))
    finally:
        if not dry_run:
            record.run(repo, [])  # markers and status for what was written
        if panel and transcript_dir:
            transcript_dir.mkdir(parents=True, exist_ok=True)
            (transcript_dir / "transcript.json").write_text(
                json.dumps({"models": [{"name": m.name, "input_tokens": m.usage.input_tokens,
                                        "output_tokens": m.usage.output_tokens, "cost_usd": round(m.cost_usd, 4)}
                                       for m in panel.models],
                            "steps": panel.transcript}, ensure_ascii=False, indent=2),
                encoding="utf-8",
            )
    return summaries, panel

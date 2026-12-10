"""l10n translate: the model panel (F-5).

For each launch language and surface, the work is every English message with
no translation yet, and every message still marked `ai` whose English or
guidance (the glossary, the language's instructions) changed. Text a person
edited or reviewed is never replaced, and neither is text a person changed
that the record job has not seen yet. When the English of a person's message
changes, the panel writes its suggestion beside it instead.

0. Tidy. Legal and policy files under source/ stop the run before any model
   is called. Translations of English that is gone are removed, front matter
   the tool does not translate follows the English, and English terms that
   translated messages refer to are copied in.
1. Reuse. A person's translation of identical English in the same language
   is copied, and its record says where from. No model runs.
2. Protect. Placeholders, code, URLs, link targets, HTML and template tags
   become numbered tokens (⟦0⟧, ⟦1⟧, …), byte for byte, before any model sees
   the text, and are put back afterwards.
3. Propose. Each proposer translates a batch on its own, with the comment,
   the neighbouring messages, the glossary and the language's instructions.
   A batch holds at most panel.batch_items items and panel.batch_chars
   characters of English.
4. Agree early. Where all proposals are identical, that text is the candidate.
5. Argue. Otherwise each proposer sees the candidates without names and keeps
   one or revises, for panel.debate_rounds rounds (0 skips this step).
6. Judge. A model from a provider no proposer uses picks or merges, and scores
   accuracy, terminology, fluency and style from 0 to 3.
7. Check. The result must pass the same rules as l10n check. With
   panel.back_translation, a back-translator that sees only the translation
   turns it into English, and the judge compares meanings. A failure sends the
   item round once more; a second failure means it is not written, and an
   out-of-date AI translation it would have replaced is removed, so the
   product shows English rather than the wrong meaning.
8. Record. The winner goes to locales/, the record to meta/, and the full
   exchange to the transcript folder, which the workflow keeps as an artifact.

Before each call the panel works out the most the call can cost (its prompt
and the model's max_output_tokens at the model's prices), and stops rather
than pass budget.run_cap_usd. Which models sit on the panel is models.json alone.
"""

from __future__ import annotations

import json
import os
import re
from dataclasses import dataclass, field
from pathlib import Path
from typing import Callable

from . import check, fluent, markdown, providers, record, status
from .guidance import Guide
from .providers import Model, ProviderError, ReplyError
from .repo import FORMATS, Repo

TOKEN = "⟦{}⟧"
TOKEN_RE = re.compile(r"⟦(\d+)⟧")
SCORES = ("accuracy", "terminology", "fluency", "style")
LETTER = re.compile(r"[^\W\d_]")

Caller = Callable[[Model, str, str], str]


class BudgetExceeded(Exception):
    pass


class Refused(Exception):
    """The run must not start."""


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
    problems: list[str] = field(default_factory=list)
    done: bool = False  # its batch finished, so a missing result is a failure


@dataclass
class Panel:
    proposers: list[Model]
    judge: Model
    back: Model
    run_cap_usd: float
    low_score: int = 2
    debate_rounds: int = 1
    back_translation: bool = True
    batch_chars: int = 4000
    batch_items: int = 30
    call: Caller = providers.call
    transcript: list[dict] = field(default_factory=list)

    @classmethod
    def from_repo(cls, repo: Repo, call: Caller | None = None, local: bool = False,
                  subscription: Callable[[str], bool] | None = None) -> "Panel":
        settings = repo.models.get("panel", {})
        check_subscription = subscription or providers.subscription
        verified: dict[str, bool] = {}
        models = []
        for entry in repo.models.get("models", []):
            swap = (entry.get("local") or {}).get("provider") if local else None
            if swap and swap not in verified:
                verified[swap] = check_subscription(swap)
            models.append(Model.from_json(entry, local, verified.get(swap, False)))
        want = int(settings.get("proposers", 2))
        proposers = [m for m in models if m.role == "proposer"][:want]
        judges = [m for m in models if m.role == "judge"]
        if len(proposers) < want:
            raise ProviderError(f"models.json asks for {want} proposers but lists {len(proposers)}")
        if not judges:
            raise ProviderError("models.json lists no judge")
        families = [p.family for p in proposers]
        if len(set(families)) < len(families):
            raise ProviderError("proposers must come from different providers")
        judge = judges[0]
        if judge.family in families:
            raise ProviderError(f"the judge must come from a provider no proposer uses; {judge.name} is {judge.family}")
        back = next((m for m in models if m.role == "back-translator"), judge)
        if back.family in families:
            raise ProviderError(f"the back-translator must come from a provider no proposer uses; {back.name} is {back.family}")
        cap = float(repo.models.get("budget", {}).get("run_cap_usd", 0) or 0)
        if cap <= 0:
            raise ProviderError("budget.run_cap_usd in models.json must be more than 0")
        if call is None:
            needed = {m.secret for m in proposers + [judge, back] if m.provider not in providers.LOCAL_PROVIDERS}
            missing = sorted(s for s in needed if not os.environ.get(s))
            if missing:
                raise ProviderError(f"set {', '.join(missing)} first; no model was called")
        return cls(proposers, judge, back, cap, int(settings.get("low_score", 2)),
                   int(settings.get("debate_rounds", 1)), bool(settings.get("back_translation", True)),
                   int(settings.get("batch_chars", 4000)), int(settings.get("batch_items", 30)),
                   call or providers.call)

    def ask(self, model: Model, step: str, system: str, user: str) -> dict:
        spent = sum(m.cost_usd for m in self.models)
        worst = model.worst_case_usd(len(system) + len(user))
        if spent + worst > self.run_cap_usd:
            raise BudgetExceeded(
                f"stopped before the run cap of ${self.run_cap_usd:.2f}: ${spent:.2f} spent, and the next call "
                f"to {model.name} could cost up to ${worst:.2f}"
            )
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
    """The pattern of an entry (what follows `id =`, attributes included),
    with each placeable replaced by a token that stands for it byte for byte.
    Select expressions stay readable, since a language may need other plural
    forms than English; the placeables inside their variants become tokens."""
    _, _, body = raw.partition("=")
    body = body.strip("\n").lstrip(" ")
    tokens: list[str] = []
    return _protect(body, tokens), tokens


def _protect(s: str, tokens: list[str]) -> str:
    out: list[str] = []
    i = 0
    while i < len(s):
        if s[i] != "{":
            out.append(s[i])
            i += 1
            continue
        end, arrow = fluent.placeable_at(s, i)
        if arrow >= 0:
            out.append(s[i : arrow + 2])
            out.append(_protect(s[arrow + 2 : end - 1], tokens))
            out.append("}")
        else:
            whole = s[i:end]
            if whole not in tokens:  # the same placeable is the same token
                tokens.append(whole)
            out.append(TOKEN.format(tokens.index(whole)))
        i = end
    return "".join(out)


PROTECT_MD = re.compile(
    r"(`+).+?\1"  # inline code
    r"|\{\{.*?\}\}|\{%.*?%\}"  # template tags
    r"|\{#[A-Za-z0-9_-]+\}"  # heading id
    r"|\{#.*?#\}"  # template comment
    r"|<!--.*?-->"  # HTML comment
    r"|\]\([^)]*\)"  # link target
    r"|\]\[[^\]]*\]"  # reference link label
    r"|^ {0,3}\[[^\]]+\]:[^\n]*$"  # reference definition
    r"|<(?:https?|mailto):[^>\s]+>"  # autolink
    r"|\bhttps?://[^\s)<>\]\"']+"  # bare URL
    r"|</?[A-Za-z][^<>]*>",  # HTML tag
    re.S | re.M,
)


def protect_markdown(text: str) -> tuple[str, list[str]]:
    tokens: list[str] = []

    def swap(m: re.Match) -> str:
        whole = m.group(0)
        if whole.startswith(("](", "][")):
            tokens.append(whole[1:])
            return "]" + TOKEN.format(len(tokens) - 1)
        tokens.append(whole)
        return TOKEN.format(len(tokens) - 1)

    return PROTECT_MD.sub(swap, text), tokens


def has_prose(protected: str) -> bool:
    """Whether anything is left to translate once the tokens are taken out."""
    return bool(LETTER.search(TOKEN_RE.sub(" ", protected)))


def format_entry(key: str, body: str, has_value: bool = True) -> str:
    """A Fluent entry from an id and a pattern, however the model laid it out.
    A message with only attributes starts them on the next line."""
    lines = body.strip("\n").split("\n")
    while lines and not lines[0].strip():
        lines.pop(0)
    first = lines[0].strip() if lines else ""
    rest = ["    " + line.strip() if line.strip() else "" for line in lines[1:]]
    if not has_value:
        return "\n".join([f"{key} =", "    " + first] + rest)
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
    """A page body as (text, translatable) blocks that join back with "\\n".
    Fenced code, HTML blocks, blank lines and blocks with no words are kept
    as they are."""
    out: list[tuple[str, bool]] = []
    lines = body.split("\n")
    para: list[str] = []

    def flush() -> None:
        if para:
            text = "\n".join(para)
            out.append((text, not markdown.is_html_block(text) and has_prose(protect_markdown(text)[0])))
            para.clear()

    i = 0
    while i < len(lines):
        line = lines[i]
        m = markdown.FENCE.match(line)
        if m and not (m.group(2)[0] == "`" and "`" in m.group(3)):
            flush()
            fence = (m.group(2)[0], len(m.group(2)))
            block = [line]
            i += 1
            while i < len(lines):
                block.append(lines[i])
                i += 1
                if markdown.fence_closes(block[-1], fence):
                    break
            out.append(("\n".join(block), False))
            continue
        end = markdown.html_block_end(line) if not para else None
        if end is not None:
            block = [line]
            i += 1
            while not end.search(block[-1]) and i < len(lines):
                block.append(lines[i])
                i += 1
            out.append(("\n".join(block), False))
            continue
        if not line.strip():
            flush()
            out.append(("", False))
        else:
            para.append(line)
        i += 1
    flush()
    return out


# ---------------------------------------------------------------- prompts


def system_prompt(repo: Repo, guide: Guide, loc: dict, surface: dict) -> str:
    terms = []
    for t in guide.glossary.get("terms", []):
        target = t.get("translations", {}).get(loc["tag"], t["en"])
        note = f" ({t['note']})" if t.get("note") else ""
        terms.append(f"- {t['en']} → {target}{note}")
    protected = ", ".join(guide.glossary.get("protected", []))
    plural = ", ".join(f"[{c}]" for c in loc["plurals"])
    return f"""You translate GitComet, a desktop Git client, from English into {loc['english']} ({loc['tag']}).
Surface: {surface['id']} ({', '.join(surface['consumers'])}).

Rules:
- Tokens such as ⟦0⟧ stand for placeholders, code, links or markup. Keep every token, unchanged, and move it where the grammar needs it. A token may repeat only where extra plural forms need it.
- Fluent messages: return the pattern only (what follows "id ="), keeping Fluent syntax. Attribute lines (".name = …") stay, with the same names.
- Plural selects: {loc['english']} uses the plural forms {plural}. A select on a count must have every one of those variants and exactly one default marked with *. Variant keys stay in English.
- Never translate these words: {protected}.
- Keep Markdown structure (heading marks, list markers, emphasis) and any HTML or template tags exactly as in English.
- Where an item lists last_attempt_problems, an earlier translation of it was rejected for them; avoid them.
- Return only a JSON object, with no other text.

Glossary for {loc['english']}:
{chr(10).join(terms) or '(none)'}

Instructions for {loc['english']}:
{guide.instructions.get(loc['tag'], '')}"""


def describe(items: list[Item], context: dict[str, str] | None = None) -> str:
    lines = []
    for it in items:
        entry: dict = {"key": it.key, "english": it.english}
        if it.comment:
            entry["comment"] = it.comment
        if context and it.key in context:
            entry["context"] = context[it.key]
        if it.problems:
            entry["last_attempt_problems"] = it.problems
        lines.append(json.dumps(entry, ensure_ascii=False))
    return "\n".join(lines)


def _texts(value) -> dict[str, str]:
    return {k: v for k, v in value.items() if isinstance(v, str) and v.strip()} if isinstance(value, dict) else {}


def propose(panel: Panel, system: str, items: list[Item], context: dict[str, str]) -> list[dict[str, str]]:
    user = (
        "Translate each item. Reply as {\"translations\": {\"<key>\": \"<translation>\", …}}.\n\n"
        + describe(items, context)
    )
    return [_texts(panel.ask(model, f"propose-{n}", system, user).get("translations"))
            for n, model in enumerate(panel.proposers)]


def _distinct(texts) -> list[str]:
    return list(dict.fromkeys(t for t in texts if t and t.strip()))


def debate(panel: Panel, system: str, items: list[Item], current: dict[str, list[str]]) -> list[dict[str, str]]:
    """Each proposer sees all candidates without names and keeps one or revises."""
    blocks = []
    for it in items:
        cands = {chr(65 + n): c for n, c in enumerate(_distinct(current[it.key]))}
        blocks.append(json.dumps({"key": it.key, "english": it.english, "candidates": cands}, ensure_ascii=False))
    user = (
        "Translators disagreed on these items. For each, choose the best candidate or write a better one, "
        "and give one short reason. Reply as {\"choices\": {\"<key>\": {\"text\": \"…\", \"reason\": \"…\"}}}.\n\n"
        + "\n".join(blocks)
    )
    out = []
    for n, model in enumerate(panel.proposers):
        choices = panel.ask(model, f"debate-{n}", system, user).get("choices")
        choices = choices if isinstance(choices, dict) else {}
        out.append(_texts({k: v.get("text") for k, v in choices.items() if isinstance(v, dict)}))
    return out


def judge(panel: Panel, system: str, items: list[Item], candidates: dict[str, list[str]]) -> dict:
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
    results = panel.ask(panel.judge, "judge", system, user).get("results")
    return results if isinstance(results, dict) else {}


def verdict(value) -> tuple[str, dict[str, int], list[str]]:
    """The judge's text and scores for one item, or why they cannot be used."""
    if not isinstance(value, dict):
        return "", {}, ["the judge gave no verdict"]
    text = value.get("text")
    if not isinstance(text, str) or not text.strip():
        return "", {}, ["the judge gave no text"]
    raw = value.get("scores")
    if not isinstance(raw, dict):
        return text, {}, ["the judge gave no scores"]
    scores: dict[str, int] = {}
    for k in SCORES:
        s = raw.get(k)
        if isinstance(s, float) and s.is_integer():
            s = int(s)
        if isinstance(s, bool) or not isinstance(s, int) or not 0 <= s <= 3:
            return text, {}, [f"the judge's {k} score is not a whole number from 0 to 3"]
        scores[k] = s
    return text, scores, []


def back_translate(panel: Panel, loc: dict, items: list[Item]) -> dict[str, bool]:
    """True only where the judge says, in so many words, that the meaning is the same."""
    system = f"You translate {loc['english']} into English, literally and faithfully. Keep tokens such as ⟦0⟧. Return only JSON."
    user = "Translate each into English. Reply as {\"english\": {\"<key>\": \"…\"}}.\n\n" + "\n".join(
        json.dumps({"key": it.key, "text": it.result}, ensure_ascii=False) for it in items
    )
    back = _texts(panel.ask(panel.back, "back-translate", system, user).get("english"))
    pairs = "\n".join(
        json.dumps({"key": it.key, "original": it.english, "back_translation": back.get(it.key, "")}, ensure_ascii=False)
        for it in items
    )
    same = panel.ask(
        panel.judge, "compare", "You compare English texts for meaning. Return only JSON.",
        "For each item, is the back-translation the same in meaning as the original, ignoring wording? "
        "Reply as {\"same\": {\"<key>\": true}}.\n\n" + pairs,
    ).get("same")
    same = same if isinstance(same, dict) else {}
    return {it.key: same.get(it.key) is True for it in items}


def batches(items: list[Item], max_chars: int, max_items: int) -> list[list[Item]]:
    out: list[list[Item]] = []
    current: list[Item] = []
    size = 0
    for it in items:
        n = len(it.english) + len(it.comment)
        if current and (size + n > max_chars or len(current) >= max_items):
            out.append(current)
            current, size = [], 0
        current.append(it)
        size += n
    if current:
        out.append(current)
    return out


def run_panel(panel: Panel, system: str, loc: dict, items: list[Item], context: dict[str, str],
              validate: Callable[[Item, str], list[str]]) -> list[str]:
    """Translate items in place, batch by batch. Returns the keys that failed
    twice. BudgetExceeded and ProviderError stop it, keeping finished batches."""
    for batch in batches(items, panel.batch_chars, panel.batch_items):
        _run_batch(panel, system, loc, batch, context, validate)
        for it in batch:
            it.done = True
    return [it.key for it in items if it.done and it.result is None]


def _run_batch(panel: Panel, system: str, loc: dict, items: list[Item], context: dict[str, str],
               validate: Callable[[Item, str], list[str]]) -> None:
    pending = list(items)
    for attempt in range(2):
        if not pending:
            return
        retry: list[Item] = []

        def reject(it: Item, problems: list[str]) -> None:
            it.result = None
            it.problems = problems
            panel.transcript.append({"step": "check", "key": it.key, "attempt": attempt + 1, "problems": problems})
            retry.append(it)

        try:
            proposals = propose(panel, system, pending, context)
            current = {it.key: [p.get(it.key, "") for p in proposals] for it in pending}

            def settled(key: str) -> bool:
                texts = [t.strip() for t in current[key]]
                return all(texts) and len(set(texts)) == 1

            agreed = {it.key for it in pending if settled(it.key)}
            disputed = [it for it in pending if it.key not in agreed]
            for _ in range(panel.debate_rounds):
                if not disputed:
                    break
                for n, revised in enumerate(debate(panel, system, disputed, current)):
                    for it in disputed:
                        if revised.get(it.key):
                            current[it.key][n] = revised[it.key]
                disputed = [it for it in disputed if not settled(it.key)]
            candidates = {it.key: _distinct(current[it.key]) for it in pending}
            judged = [it for it in pending if candidates[it.key]]
            verdicts = judge(panel, system, judged, candidates) if judged else {}
        except ReplyError as e:
            for it in pending:
                reject(it, [f"a model's reply could not be used: {e}"])
            pending = retry
            continue
        ready: list[Item] = []
        for it in pending:
            if not candidates[it.key]:
                reject(it, ["no proposer returned a translation"])
                continue
            text, scores, problems = verdict(verdicts.get(it.key))
            problems = problems or validate(it, text)
            if problems:
                reject(it, problems)
                continue
            it.result = text
            it.problems = []
            it.panel = {"proposers": len(panel.proposers), "agreed": it.key in agreed, "judge": panel.judge.name,
                        "scores": scores}
            ready.append(it)
        if ready and panel.back_translation:
            try:
                same = back_translate(panel, loc, ready)
            except ReplyError as e:
                same = {}
                panel.transcript.append({"step": "back-translate", "problems": [str(e)]})
            for it in ready:
                if same.get(it.key) is True:
                    it.panel["back_translation"] = "same"
                else:
                    reject(it, ["the back-translation does not mean the same as the English"])
        pending = retry


# ---------------------------------------------------------------- work


@dataclass
class Context:
    repo: Repo
    panel: Panel | None
    dry_run: bool
    guide: Guide
    book: dict
    memory: dict[str, dict] = field(default_factory=dict)


@dataclass
class FluentFile:
    rel: str
    source: fluent.Resource
    entries: list[fluent.Entry]
    errors: list
    existed: bool


def summary(name: str) -> dict:
    return {"file": name, "todo": 0, "reused": 0, "translated": 0, "suggested": 0, "failed": [], "removed": [],
            "stale": [], "guidance": [], "pending": [], "notes": [], "skipped": None}


def human_memory(repo: Repo, tag: str, book: dict) -> dict[str, tuple[str, str]]:
    """English content hash -> (pattern, where) for people's Fluent text that
    still says what its record says, and whose English has not changed since."""
    memory: dict[str, tuple[str, str]] = {}
    for surface in repo.surfaces:
        if surface["format"] != "fluent":
            continue
        for rel in record.source_rels(repo, surface):
            path = repo.translation_path(tag, surface["id"], rel)
            records = book.get((tag, surface["id"], rel), {})
            if not path.is_file() or not records:
                continue
            english = fluent.parse((repo.root / "source" / surface["id"] / rel).read_text(encoding="utf-8")).by_id()
            for e in fluent.parse(path.read_text(encoding="utf-8")).entries:
                rec = records.get(e.id) or {}
                if rec.get("origin") not in ("edited", "reviewed") or not rec.get("source_hash"):
                    continue
                if rec.get("text_hash") != e.content_hash() or rec.get("stale"):
                    continue
                src = english.get(e.id)
                if src is not None and rec["source_hash"] != src.content_hash():
                    continue
                memory.setdefault(rec["source_hash"], (e.raw.partition("=")[2], f"locales/{tag}/{surface['id']}/{rel}#{e.id}"))
    return memory


def _neighbours(source: fluent.Resource, keys: set[str]) -> dict[str, str]:
    out = {}
    entries = source.entries
    for n, e in enumerate(entries):
        if e.id in keys:
            near = [x.raw for x in entries[max(0, n - 2) : n + 3] if x.id != e.id]
            out[e.id] = "\n".join(near)
    return out


def translate_fluent(ctx: Context, loc: dict, surface: dict, f: FluentFile, work_on: bool = True) -> dict:
    repo, tag, sid = ctx.repo, loc["tag"], surface["id"]
    key = (tag, sid, f.rel)
    s = summary(f"locales/{tag}/{sid}/{f.rel}")
    if f.errors:
        s["skipped"] = "the translation has syntax errors; l10n check names them"
        return s
    records = dict(ctx.book.get(key, {}))
    english = f.source.by_id()
    # Translations of English that is gone: nothing reads them.
    gone = [e.id for e in f.entries if e.id not in english]
    if gone:
        s["removed"] += gone
        f.entries = [e for e in f.entries if e.id in english]
        for g in gone:
            records.pop(g, None)
    current: dict[str, fluent.Entry] = {}
    for e in f.entries:
        current.setdefault(e.id, e)
    work: list[fluent.Entry] = []
    suggest: list[fluent.Entry] = []
    guidance: dict[str, str] = {}
    for e in f.source.entries:
        if e.is_term:
            continue  # terms are product names; copied from English where a message needs one
        tr, rec = current.get(e.id), records.get(e.id)
        g = guidance[e.id] = ctx.guide.hash(tag, e.all_info().plain_text)
        if tr is None:
            work.append(e)
        elif rec is None:
            continue  # a person's text, recorded after it merges
        elif not record.is_current(rec, tr.content_hash()):
            s["pending"].append(e.id)  # a person changed it since; never touched
        elif rec.get("origin") == "ai":
            if rec.get("source_hash") != e.content_hash() or (rec.get("guidance_hash") and rec["guidance_hash"] != g):
                work.append(e)
        elif rec.get("source_hash") != e.content_hash():
            s["stale"].append(e.id)
            sug = rec.get("suggestion")
            if not (isinstance(sug, dict) and sug.get("source_hash") == e.content_hash()):
                suggest.append(e)
        elif rec.get("guidance_hash") and rec["guidance_hash"] != g:
            s["guidance"].append(e.id)
    if not work_on:  # only tidying this language
        work, suggest = [], []
        s["stale"], s["guidance"], s["pending"] = [], [], []
    s["todo"] = len(work) + len(suggest)
    if ctx.dry_run or not (work or suggest or gone):
        ctx.book[key] = records
        return s
    results: dict[str, fluent.Entry] = {}
    memory = ctx.memory.get(tag, {})
    to_panel: list[fluent.Entry] = []
    for e in work:
        hit = memory.get(e.content_hash())
        parsed = fluent.parse(f"{e.id} ={hit[0]}\n") if hit else None
        if parsed and not parsed.errors and len(parsed.entries) == 1 and \
                not check.compare_entry(repo, loc, e, parsed.entries[0]):
            results[e.id] = parsed.entries[0]
            records[e.id] = record.ai_record(e.content_hash(), parsed.entries[0].content_hash(), guidance[e.id],
                                             None, hit[1])
            s["reused"] += 1
        else:
            to_panel.append(e)
    items = []
    for e in to_panel + suggest:
        try:
            items.append(Item(e.id, *protect_fluent(e.raw), comment=" ".join(e.translator_comment)))
        except fluent.FluentError:
            s["failed"].append(e.id)  # the English cannot be read; l10n check names it

    def validate(it: Item, text: str) -> list[str]:
        try:
            body = restore(text, it.tokens)
        except ValueError as err:
            return [str(err)]
        src = english[it.key]
        parsed = fluent.parse(format_entry(it.key, body, src.value is not None) + "\n")
        if parsed.errors or len(parsed.entries) != 1 or parsed.entries[0].id != it.key:
            return [msg for _, msg in parsed.errors] or ["not one Fluent message"]
        return check.compare_entry(repo, loc, src, parsed.entries[0])

    stop: Exception | None = None
    if items:
        if ctx.panel is None:
            raise ProviderError("models.json lists no panel")
        system = system_prompt(repo, ctx.guide, loc, surface)
        try:
            run_panel(ctx.panel, system, loc, items, _neighbours(f.source, {it.key for it in items}), validate)
        except (BudgetExceeded, ProviderError) as e:
            stop = e  # keep what finished; the caller stops the run
    suggesting = {e.id for e in suggest}
    for it in items:
        src = english[it.key]
        if it.result is None:
            if it.done:
                s["failed"].append(it.key)
            continue
        entry = fluent.parse(format_entry(it.key, restore(it.result, it.tokens), src.value is not None) + "\n").entries[0]
        if it.key in suggesting:
            rec = dict(records[it.key])
            rec["suggestion"] = {"text": entry.raw, "source_hash": src.content_hash()}
            records[it.key] = record.settle(rec, src.content_hash())
            s["suggested"] += 1
        else:
            results[it.key] = entry
            records[it.key] = record.ai_record(src.content_hash(), entry.content_hash(), guidance[it.key], it.panel)
            s["translated"] += 1
    # An out-of-date AI translation that could not be replaced goes, so the product shows English.
    for key_ in s["failed"]:
        if key_ not in suggesting and key_ in current:
            s["removed"].append(key_)
            records.pop(key_, None)
    dropped = set(s["removed"])
    f.entries = [results.get(e.id, e) for e in f.entries if e.id not in dropped or e.id in results]
    f.entries += [results[k] for k in results if k not in current]
    ctx.book[key] = records
    if stop is not None:
        raise stop
    return s


def settle_references(ctx: Context, loc: dict, surface: dict, files: dict[str, FluentFile], notes: dict) -> None:
    """Copy the English terms translated messages refer to, and drop the
    tool's messages that refer to messages this language does not have yet,
    so the product falls back to English for them instead of failing."""
    tag, sid = loc["tag"], surface["id"]
    english_entries = {e.id: (rel, e) for rel, f in files.items() for e in f.source.entries}
    changed = True
    while changed:
        changed = False
        defined = {e.id for f in files.values() for e in f.entries}
        for rel, f in files.items():
            if f.errors:
                continue
            records = ctx.book.get((tag, sid, rel), {})
            keep = []
            for e in f.entries:
                info = e.all_info()
                refs = {"-" + t for t in info.terms} | info.messages
                missing = {r for r in refs if r in english_entries and r not in defined}
                for term in sorted(r for r in missing if r.startswith("-")):
                    home, src = english_entries[term]
                    files[home].entries.append(src)
                    defined.add(term)
                    notes.setdefault(home, []).append(f"copied {term} from English")
                    changed = True
                rec = records.get(e.id)
                if any(not r.startswith("-") for r in missing) and rec and rec.get("origin") == "ai" \
                        and record.is_current(rec, e.content_hash()):
                    records.pop(e.id, None)
                    notes.setdefault(rel, []).append(f"removed {e.id}: it needs messages not translated yet")
                    changed = True
                    continue
                keep.append(e)
            f.entries = keep


def write_fluent(ctx: Context, loc: dict, surface: dict, f: FluentFile) -> None:
    repo, key = ctx.repo, (loc["tag"], surface["id"], f.rel)
    if f.errors:
        return
    path = repo.translation_path(*key)
    ids = {e.id for e in f.entries}
    records = {k: v for k, v in ctx.book.get(key, {}).items() if k in ids}
    ctx.book[key] = records
    text = record.render_fluent(f.source, f.entries, records)
    if not text:
        if path.is_file():
            path.unlink()
    elif not path.is_file() or path.read_text(encoding="utf-8") != text:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding="utf-8")
    record.write_meta(repo, key, records if text else {})


def translate_surface(ctx: Context, loc: dict, surface: dict, work_on: bool = True) -> list[dict]:
    """Translate one language's files of one surface, or with work_on False
    only tidy them: no model is called, but translations of English that is
    gone are removed, front matter follows the English and terms are copied."""
    repo, tag, sid = ctx.repo, loc["tag"], surface["id"]
    rels = record.source_rels(repo, surface)
    summaries: list[dict] = []
    base = repo.root / "locales" / tag / sid
    if base.is_dir():
        for path in sorted(base.rglob("*" + FORMATS[surface["format"]])):
            rel = path.relative_to(base).as_posix()
            if rel not in rels:
                s = summary(f"locales/{tag}/{sid}/{rel}")
                s["removed"].append("the whole file: its English is gone")
                summaries.append(s)
                if not ctx.dry_run:
                    path.unlink()
                    ctx.book.pop((tag, sid, rel), None)
                    record.write_meta(repo, (tag, sid, rel), {})
    if surface["format"] != "fluent":
        for rel in rels:
            summaries.append(translate_page(ctx, loc, surface, rel, work_on))
        return summaries
    files: dict[str, FluentFile] = {}
    for rel in rels:
        source = fluent.parse((repo.root / "source" / sid / rel).read_text(encoding="utf-8"))
        path = repo.translation_path(tag, sid, rel)
        res = fluent.parse(path.read_text(encoding="utf-8")) if path.is_file() else fluent.Resource([], [])
        files[rel] = FluentFile(rel, source, list(res.entries), res.errors, path.is_file())
    try:
        for rel in rels:
            summaries.append(translate_fluent(ctx, loc, surface, files[rel], work_on))
    finally:
        if not ctx.dry_run:
            notes: dict[str, list[str]] = {}
            settle_references(ctx, loc, surface, files, notes)
            for rel in rels:
                write_fluent(ctx, loc, surface, files[rel])
            for s in summaries:
                s["notes"] += notes.get(s["file"].split("/", 3)[3], [])
    return summaries


def translate_page(ctx: Context, loc: dict, surface: dict, rel: str, work_on: bool = True) -> dict:
    repo, tag, sid = ctx.repo, loc["tag"], surface["id"]
    key = (tag, sid, rel)
    fields = record.page_fields(surface)
    src_text = (repo.root / "source" / sid / rel).read_text(encoding="utf-8")
    path = repo.translation_path(tag, sid, rel)
    records = dict(ctx.book.get(key, {}))
    rec = records.get("page")
    src_hash = record.page_hash(src_text, fields)
    g = ctx.guide.hash(tag, src_text)
    s = summary(f"locales/{tag}/{sid}/{rel}")
    if not path.is_file() and not work_on:
        return s
    if path.is_file():
        text = path.read_text(encoding="utf-8")
        synced = record.render_page(src_text, text, rec, fields)
        if synced != text and not ctx.dry_run:
            path.write_text(synced, encoding="utf-8")  # front matter the tool does not translate follows English
            s["notes"].append("front matter follows the English")
        if rec is None or not work_on:
            return s  # a person's page, recorded after it merges
        if not record.is_current(rec, record.page_hash(text, fields)):
            s["pending"].append("page")
            return s
        if rec.get("origin") != "ai":
            if rec.get("source_hash") != src_hash:
                s["stale"].append("page")
            elif rec.get("guidance_hash") and rec["guidance_hash"] != g:
                s["guidance"].append("page")
            return s
        if rec.get("source_hash") == src_hash and not (rec.get("guidance_hash") and rec["guidance_hash"] != g):
            return s
    s["todo"] = 1
    if ctx.dry_run:
        return s
    if ctx.panel is None:
        raise ProviderError("models.json lists no panel")
    english_front, _, body = markdown.split(src_text)
    blocks = split_blocks(body)
    items: list[Item] = []
    for n, (text_, translatable) in enumerate(blocks):
        if translatable:
            english, tokens = protect_markdown(text_)
            items.append(Item(f"block-{n}", english, tokens, kind="block"))
    for k in markdown.translatable(english_front, fields):
        english, tokens = protect_markdown(english_front.get(k).value)
        items.append(Item(f"field-{k}", english, tokens, kind="field"))

    def validate(it: Item, text: str) -> list[str]:
        try:
            restored = restore(text, it.tokens)
        except ValueError as err:
            return [str(err)]
        original = restore(it.english, it.tokens)
        if it.kind == "field" and "\n" in restored.strip():
            return ["a front matter field is one line"]
        if it.kind == "block" and "\n\n" in restored.strip("\n"):
            return ["a block must stay one block, with no blank lines"]
        return markdown.compare(markdown.read(original, front_matter=False), markdown.read(restored, front_matter=False))

    failed = run_panel(ctx.panel, system_prompt(repo, ctx.guide, loc, surface), loc, items, {}, validate)
    if failed:
        s["failed"] = failed
        if path.is_file() and rec is not None and rec.get("origin") == "ai":
            # The page's English changed and no good translation came back: English is better than the old meaning.
            path.unlink()
            records.pop("page", None)
            ctx.book[key] = records
            record.write_meta(repo, key, records)
            s["removed"].append("page")
        return s  # a page is written whole or not at all
    by_key = {it.key: it for it in items}
    out_blocks = []
    for n, (text_, _) in enumerate(blocks):
        it = by_key.get(f"block-{n}")
        out_blocks.append(restore(it.result, it.tokens).strip("\n") if it else text_)
    updates = {k[len("field-"):]: restore(it.result, it.tokens).strip() for k, it in by_key.items() if it.kind == "field"}
    page = markdown.assemble(markdown.render(english_front, None, fields, updates, origin="ai"), "\n".join(out_blocks))
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(page, encoding="utf-8")
    scores = [it.panel.get("scores", {}) for it in items]
    worst = {k: min((sc.get(k, 0) for sc in scores), default=3) for k in SCORES}
    panel_info = {"proposers": len(ctx.panel.proposers), "agreed": all(it.panel.get("agreed") for it in items),
                  "judge": ctx.panel.judge.name, "scores": worst, "blocks": len(items)}
    records["page"] = record.ai_record(src_hash, record.page_hash(page, fields), g, panel_info)
    ctx.book[key] = records
    record.write_meta(repo, key, records)
    s["translated"] = 1
    return s


def never_files(repo: Repo, surfaces: list[dict]) -> list[str]:
    return [f"source/{s['id']}/{rel}" for s in surfaces for rel in record.source_rels(repo, s) if repo.is_never(rel)]


@dataclass
class Result:
    summaries: list[dict]
    panel: Panel | None
    stopped: str | None = None

    @property
    def changed(self) -> bool:
        return any(s["translated"] or s["reused"] or s["suggested"] or s["removed"] or s.get("notes")
                   for s in self.summaries)

    @property
    def failed(self) -> int:
        return sum(len(s["failed"]) for s in self.summaries)


def run(repo: Repo, locales: list[str] | None, surfaces: list[str] | None, dry_run: bool,
        call: Caller | None = None, transcript_dir: Path | None = None, local: bool = False,
        subscription: Callable[[str], bool] | None = None) -> Result:
    selected = [s for s in repo.surfaces if not surfaces or s["id"] in surfaces]
    never = never_files(repo, selected)
    if never:
        raise Refused("legal and policy documents stay English, and none was sent to a model: " + ", ".join(never))
    panel = None if dry_run else Panel.from_repo(repo, call, local, subscription)
    ctx = Context(repo, panel, dry_run, Guide.from_repo(repo), record.load_book(repo))
    result = Result([], panel)
    try:
        for loc in repo.translated_locales:
            chosen = loc["status"] == "launch" and (not locales or loc["tag"] in locales)
            if chosen:
                ctx.memory[loc["tag"]] = human_memory(repo, loc["tag"], ctx.book)
            for surface in repo.surfaces:
                # Every language is tidied, so English that is gone never fails the check elsewhere.
                work_on = chosen and surface in selected
                done = translate_surface(ctx, loc, surface, work_on)
                result.summaries += [s for s in done if work_on or s["removed"] or s["notes"]]
    except (BudgetExceeded, ProviderError) as e:
        result.stopped = str(e)
    finally:
        if not dry_run:
            status.write(repo)
        if panel and transcript_dir:
            transcript_dir.mkdir(parents=True, exist_ok=True)
            (transcript_dir / "transcript.json").write_text(
                json.dumps({"models": [{"name": m.name, "input_tokens": m.usage.input_tokens,
                                        "output_tokens": m.usage.output_tokens, "cost_usd": round(m.cost_usd, 4)}
                                       for m in panel.models],
                            "stopped": result.stopped, "steps": panel.transcript}, ensure_ascii=False, indent=2),
                encoding="utf-8",
            )
    return result

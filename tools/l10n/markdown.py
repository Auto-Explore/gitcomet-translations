"""What must stay byte-identical between an English page and its translation,
and how a page's front matter is read and written.

Prose is free to change. Code blocks, inline code, URLs, link targets,
explicit heading ids, HTML tags and template tags are not, so the check
compares them. Front matter is YAML: the tool reads the scalars it needs and
writes back every line it did not mean to change exactly as it was.
"""

from __future__ import annotations

import json
import re
from dataclasses import dataclass, field

FENCE = re.compile(r"^( {0,3})(`{3,}|~{3,})(.*)$")
INLINE_CODE = re.compile(r"(`+)(.+?)\1", re.S)
LINK_TARGET = re.compile(r"\]\(\s*<?([^)\s>]+)>?(?:\s+\"[^\"]*\")?\s*\)")
REFERENCE_DEF = re.compile(r"^ {0,3}\[[^\]]+\]:\s*<?(\S+?)>?(?:\s+.*)?$", re.M)
AUTOLINK = re.compile(r"<((?:https?|mailto):[^>\s]+)>")
BARE_URL = re.compile(r"(?<![(<\"'=])\bhttps?://[^\s)<>\]\"']+")
HEADING = re.compile(r"^ {0,3}(#{1,6})(?=[ \t]|$)", re.M)
HEADING_ID = re.compile(r"^#{1,6} .*?\{#([A-Za-z0-9_-]+)\}\s*$", re.M)
HTML_ATTR_URL = re.compile(r"\b(?:href|src)=\"([^\"]+)\"")

# Template tags (Nunjucks, as the documentation site uses), which may span lines, and HTML.
TEMPLATE_TAG = re.compile(r"\{\{.*?\}\}|\{%.*?%\}|\{#(?![A-Za-z0-9_-]+\}).*?#\}", re.S)
HTML_COMMENT = re.compile(r"<!--.*?-->", re.S)
HTML_TAG = re.compile(r"</?[A-Za-z][A-Za-z0-9-]*(?:\s(?:[^<>\"']|\"[^\"]*\"|'[^']*')*)?/?>")
HTML_ATTRIBUTE = re.compile(r"([^\s\"'<>/=]+)(?:\s*=\s*(\"[^\"]*\"|'[^']*'|[^\s\"'=<>`]+))?")
# Attributes whose values are words for people, which a translation translates.
TEXT_ATTRIBUTES = {"alt", "title", "aria-label", "aria-description", "placeholder", "label", "summary"}

# CommonMark HTML blocks: a block starting this way is markup, not a paragraph.
HTML_BLOCK_START = re.compile(
    r"^ {0,3}(?:<(?:script|pre|style|textarea)(?:\s|>|$)"
    r"|<!--|<\?|<![A-Za-z]|<!\[CDATA\["
    r"|</?(?:address|article|aside|base|basefont|blockquote|body|caption|center|col|colgroup|dd|details|dialog|"
    r"dir|div|dl|dt|fieldset|figcaption|figure|footer|form|frame|frameset|h[1-6]|head|header|hr|html|iframe|"
    r"legend|li|link|main|menu|menuitem|nav|noframes|ol|optgroup|option|p|param|search|section|summary|table|"
    r"tbody|td|tfoot|th|thead|title|tr|track|ul)(?:\s|/?>|$))",
    re.I,
)
HTML_BLOCK_ENDS = (
    (re.compile(r"^ {0,3}<(?:script|pre|style|textarea)(?:\s|>|$)", re.I), re.compile(r"</(?:script|pre|style|textarea)>", re.I)),
    (re.compile(r"^ {0,3}<!--"), re.compile(r"-->")),
    (re.compile(r"^ {0,3}<\?"), re.compile(r"\?>")),
    (re.compile(r"^ {0,3}<![A-Za-z]"), re.compile(r">")),
    (re.compile(r"^ {0,3}<!\[CDATA\["), re.compile(r"\]\]>")),
)
HTML_BLOCK_TAG_ONLY = re.compile(r"^ {0,3}(?:<[A-Za-z][A-Za-z0-9-]*(?:\s[^<>]*)?/?>|</[A-Za-z][A-Za-z0-9-]*\s*>)\s*$")

KEY_LINE = re.compile(r"^([A-Za-z_][A-Za-z0-9_-]*):(?:[ \t]+(.*?))?[ \t]*$")
GENERATED_KEYS = ("origin", "stale")


@dataclass
class Field:
    key: str
    value: str | None  # the scalar, decoded; None for a list, a mapping or anything else
    lines: list[str]  # the field's lines exactly as written, comments and blank lines after it included


@dataclass
class FrontMatter:
    present: bool = False
    fields: list[Field] = field(default_factory=list)
    prelude: list[str] = field(default_factory=list)  # lines before the first key

    def get(self, key: str) -> Field | None:
        return next((f for f in self.fields if f.key == key), None)

    def values(self) -> dict[str, str]:
        """Every key, with its scalar or, for anything else, its lines as written."""
        return {f.key: f.value if f.value is not None else _raw(f) for f in self.fields}


@dataclass
class Page:
    front_matter: dict[str, str]
    front_matter_lines: int
    body: str
    code_blocks: list[str]
    inline_code: list[str]
    urls: list[str]
    headings: list[str]  # the marks of each heading, such as "##"
    heading_ids: list[str]
    markup: list[str] = field(default_factory=list)


def split(text: str) -> tuple[FrontMatter, int, str]:
    """The front matter, how many lines it takes with its fences, and the body."""
    if not text.startswith("---\n"):
        return FrontMatter(), 0, text
    end = text.find("\n---\n", 3)
    if end < 0:
        if text.endswith("\n---"):
            end = len(text) - 4
        else:
            return FrontMatter(), 0, text
    block = text[4 : end + 1] if end >= 4 else ""
    lines = block.split("\n")[:-1] if block else []
    return _parse_block(lines), len(lines) + 2, text[end + 5 :]


def split_front_matter(text: str) -> tuple[dict[str, str], int, str]:
    front, lines, body = split(text)
    return front.values(), lines, body


def _parse_block(lines: list[str]) -> FrontMatter:
    fm = FrontMatter(present=True)
    current: Field | None = None
    for line in lines:
        m = KEY_LINE.match(line)
        if m:
            current = Field(m.group(1), None, [line])
            fm.fields.append(current)
        elif current is None:
            fm.prelude.append(line)
        else:
            current.lines.append(line)
    for f in fm.fields:
        f.value = _scalar(f.lines)
    return fm


def _raw(f: Field) -> str:
    return "\n".join(line.rstrip() for line in _content_lines(f.lines))


def _content_lines(lines: list[str]) -> list[str]:
    out = list(lines)
    while len(out) > 1 and (not out[-1].strip() or out[-1].lstrip().startswith("#")):
        out.pop()
    return out


def _scalar(lines: list[str]) -> str | None:
    """Decode the YAML scalar a key holds, or None if it holds something else."""
    m = KEY_LINE.match(lines[0])
    first = (m.group(2) or "") if m else ""
    rest = _content_lines(lines)[1:]
    if first[:1] in ("|", ">"):
        if not re.fullmatch(r"[|>][+-]?[0-9]?[+-]?(?:\s+#.*)?", first):
            return None
        body = [l for l in rest]
        indents = [len(l) - len(l.lstrip(" ")) for l in body if l.strip()]
        cut = min(indents) if indents else 0
        text = [l[cut:] if l.strip() else "" for l in body]
        if first[0] == "|":
            value = "\n".join(text)
        else:
            paragraphs, para = [], []
            for l in text:
                if l:
                    para.append(l)
                else:
                    paragraphs.append(" ".join(para))
                    para = []
            paragraphs.append(" ".join(para))
            value = "\n".join(paragraphs)
        return value.strip("\n") if "-" in first else value.rstrip("\n")
    if first.startswith('"'):
        joined = " ".join([first] + [l.strip() for l in rest])
        end = _closing_quote(joined)
        if end < 0:
            return None
        try:
            return json.loads(joined[: end + 1])
        except json.JSONDecodeError:
            return joined[1:end].replace('\\"', '"').replace("\\\\", "\\")
    if first.startswith("'"):
        joined = " ".join([first] + [l.strip() for l in rest])
        m2 = re.match(r"'((?:[^']|'')*)'", joined)
        return m2.group(1).replace("''", "'") if m2 else None
    if not first:
        return None if any(l.strip() for l in rest) else ""
    if first[0] in "[{&*!|%@`":
        return None
    if rest and any(l.lstrip().startswith(("- ", "-\t")) or l.strip() == "-" for l in rest):
        return None
    value = " ".join([first] + [l.strip() for l in rest if l.strip()])
    hash_at = re.search(r"\s#", value)
    return value[: hash_at.start()].rstrip() if hash_at else value


def _closing_quote(s: str) -> int:
    i = 1
    while i < len(s):
        if s[i] == "\\":
            i += 2
            continue
        if s[i] == '"':
            return i
        i += 1
    return -1


def quote(value: str) -> str:
    """A YAML double-quoted scalar. JSON strings are valid YAML."""
    return json.dumps(value, ensure_ascii=False)


def translatable(english: FrontMatter, fields) -> list[str]:
    """The keys of the English front matter a translation translates: the
    surface's fields that hold one line of text in English."""
    return [f.key for f in english.fields if f.key in fields and f.value]


def render(english: FrontMatter, translation: FrontMatter | None, fields, updates: dict[str, str] | None = None,
           origin: str | None = None, stale: bool = False) -> list[str]:
    """A translation's front matter lines, built on the English: the English
    order, every field the translation does not translate exactly as English
    writes it, each translated field as the translation writes it (or from
    updates), then origin and stale, which follow the arguments."""
    updates = updates or {}
    keys = set(translatable(english, fields))
    lines = list(english.prelude)
    for f in english.fields:
        if f.key in GENERATED_KEYS:
            continue
        mine = translation.get(f.key) if translation else None
        trailing = f.lines[len(_content_lines(f.lines)) :]
        if f.key in keys and f.key in updates:
            lines.append(f"{f.key}: {quote(updates[f.key])}")
            lines += trailing
        elif f.key in keys and mine is not None and mine.value is not None:
            lines += _content_lines(mine.lines) + trailing
        else:
            lines += f.lines
    while lines and not lines[-1].strip():
        lines.pop()
    if origin:
        lines.append(f"origin: {origin}")
        if stale:
            lines.append("stale: true")
    return lines


def assemble(lines: list[str], body: str) -> str:
    return ("---\n" + "\n".join(lines) + "\n---\n" + body) if lines else body


def markup(text: str) -> list[str]:
    """HTML tags and template tags in some text, sorted, with the values of
    attributes people read (alt, title, aria-label…) masked, since those are
    translated. Everything else in a tag must match English exactly."""
    out = [m.group(0) for m in TEMPLATE_TAG.finditer(text)]
    out += [m.group(0) for m in HTML_COMMENT.finditer(text)]
    for m in HTML_TAG.finditer(HTML_COMMENT.sub(" ", text)):
        out.append(_normalise_tag(m.group(0)))
    return sorted(out)


def _normalise_tag(tag: str) -> str:
    closing = tag.startswith("</")
    inner = tag[2:-1] if closing else tag[1:-1]
    self_closing = inner.rstrip().endswith("/")
    if self_closing:
        inner = inner.rstrip()[:-1]
    m = re.match(r"\s*([A-Za-z][A-Za-z0-9-]*)(.*)", inner, re.S)
    name, rest = (m.group(1), m.group(2)) if m else (inner.strip(), "")
    attrs = []
    for a in HTML_ATTRIBUTE.finditer(rest):
        key = a.group(1).lower()
        value = a.group(2)
        if value is not None and key in TEXT_ATTRIBUTES:
            value = "…"
        elif value is not None and value[:1] in "\"'":
            value = value[1:-1]
        attrs.append(key if value is None else f'{key}="{value}"')
    return "<" + ("/" if closing else "") + " ".join([name.lower()] + sorted(attrs)) + ("/" if self_closing else "") + ">"


def html_block_end(line: str) -> re.Pattern | None:
    """For a line that opens a CommonMark HTML block of types 1 to 5, the
    marker that ends it, which may be lines away, past blank lines."""
    for start, end in HTML_BLOCK_ENDS:
        if start.match(line):
            return end
    return None


def is_html_block(text: str) -> bool:
    first = text.lstrip("\n").split("\n", 1)[0]
    return bool(HTML_BLOCK_START.match(first) or HTML_BLOCK_TAG_ONLY.match(first))


def fence_closes(line: str, fence: tuple[str, int]) -> bool:
    """Whether a line closes a fence opened with fence[1] of fence[0]."""
    stripped = line.strip()
    return (
        len(line) - len(line.lstrip(" ")) <= 3
        and bool(stripped)
        and set(stripped) == {fence[0]}
        and len(stripped) >= fence[1]
    )


def read(text: str, front_matter: bool = True) -> Page:
    """A page, or with front_matter=False a piece of a page body."""
    front, lines, body = split_front_matter(text) if front_matter else ({}, 0, text)
    code_blocks: list[str] = []
    prose: list[str] = []
    fence: tuple[str, int] | None = None
    current: list[str] = []
    for line in body.split("\n"):
        m = FENCE.match(line)
        if fence is None and m and not (m.group(2)[0] == "`" and "`" in m.group(3)):
            fence = (m.group(2)[0], len(m.group(2)))
            current = [line]
            continue
        if fence is not None:
            current.append(line)
            if fence_closes(line, fence):
                code_blocks.append("\n".join(current))
                fence = None
            continue
        prose.append(line)
    if fence is not None:
        code_blocks.append("\n".join(current))
    text_only = "\n".join(prose)
    inline = [m.group(2) for m in INLINE_CODE.finditer(text_only)]
    without_code = INLINE_CODE.sub(" ", text_only)
    urls = (
        LINK_TARGET.findall(without_code)
        + REFERENCE_DEF.findall(without_code)
        + AUTOLINK.findall(without_code)
        + BARE_URL.findall(without_code)
        + HTML_ATTR_URL.findall(without_code)
    )
    return Page(front, lines, body, code_blocks, inline, urls, HEADING.findall(text_only),
                HEADING_ID.findall(text_only), markup(without_code))


def compare(source: Page, translation: Page) -> list[str]:
    problems: list[str] = []
    if source.code_blocks != translation.code_blocks:
        problems.append(_diff("code blocks", source.code_blocks, translation.code_blocks))
    if sorted(source.inline_code) != sorted(translation.inline_code):
        problems.append(_diff("inline code", sorted(source.inline_code), sorted(translation.inline_code)))
    if sorted(source.urls) != sorted(translation.urls):
        problems.append(_diff("URLs and link targets", sorted(source.urls), sorted(translation.urls)))
    if source.headings != translation.headings:
        problems.append("headings must match English in number, order and level: "
                        f"{len(source.headings)} in English, {len(translation.headings)} here")
    if source.heading_ids != translation.heading_ids:
        problems.append(_diff("heading ids", source.heading_ids, translation.heading_ids))
    if source.markup != translation.markup:
        problems.append(_diff("HTML and template tags", source.markup, translation.markup))
    return problems


def _diff(what: str, expected: list[str], actual: list[str]) -> str:
    missing = [x for x in expected if x not in actual]
    extra = [x for x in actual if x not in expected]
    detail = []
    if missing:
        detail.append("missing or changed " + _show(missing))
    if extra:
        detail.append("not in English " + _show(extra))
    if not detail:
        detail.append("the order or count differs from English")
    return f"{what} must match English byte for byte: " + "; ".join(detail)


def _show(items: list[str]) -> str:
    shown = [repr(x if len(x) < 50 else x[:47] + "...") for x in items[:3]]
    more = f" and {len(items) - 3} more" if len(items) > 3 else ""
    return ", ".join(shown) + more

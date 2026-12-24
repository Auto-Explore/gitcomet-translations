"""A small reader for Fluent (.ftl) files.

It covers the part of the Fluent syntax the catalogs here use: messages,
terms, attributes, comments, placeables, variable, term and message
references, function calls, string and number literals and select
expressions. It reports what the check needs (ids, comments, variables,
references, select keys and the visible text) and a syntax error for anything
it cannot read. It is not a full Fluent implementation, and the products'
Fluent runtimes stay the final judge of what they accept.
"""

from __future__ import annotations

import hashlib
import re
from dataclasses import dataclass, field

IDENT = re.compile(r"[a-zA-Z][a-zA-Z0-9_-]*")
ENTRY_START = re.compile(r"^(-?[a-zA-Z][a-zA-Z0-9_-]*)[ \t]*=(.*)$")
ATTRIBUTE_START = re.compile(r"^[ \t]+\.([a-zA-Z][a-zA-Z0-9_-]*)[ \t]*=(.*)$")
NUMBER = re.compile(r"-?[0-9]+(\.[0-9]+)?")
ORIGIN = re.compile(r"^origin:\s*(ai|edited|reviewed)(\s+stale)?\s*$")
# The tool's suggested update for stale text a person wrote, one comment line per line.
SUGGESTION = re.compile(r"^suggestion:(?: (.*))?$")
PLURAL_CATEGORIES = {"zero", "one", "two", "few", "many", "other"}


class FluentError(Exception):
    def __init__(self, message: str, offset: int = 0):
        super().__init__(message)
        self.offset = offset


@dataclass
class Select:
    selector: str
    keys: list[str]
    default: str


@dataclass
class PatternInfo:
    variables: set[str] = field(default_factory=set)
    terms: set[str] = field(default_factory=set)
    messages: set[str] = field(default_factory=set)
    selects: list[Select] = field(default_factory=list)
    text: list[str] = field(default_factory=list)

    def merge(self, other: "PatternInfo") -> None:
        self.variables |= other.variables
        self.terms |= other.terms
        self.messages |= other.messages
        self.selects += other.selects
        self.text += other.text

    @property
    def plain_text(self) -> str:
        return "".join(self.text)


@dataclass
class Entry:
    id: str
    line: int
    comment: list[str]
    value: str | None
    attributes: dict[str, str]
    info: PatternInfo
    attribute_info: dict[str, PatternInfo]
    raw: str

    @property
    def is_term(self) -> bool:
        return self.id.startswith("-")

    @property
    def translator_comment(self) -> list[str]:
        """The comment for translators: what the tool writes is left out."""
        return [c for c in self.comment if not ORIGIN.match(c) and not SUGGESTION.match(c)]

    @property
    def suggestion(self) -> str | None:
        lines = [SUGGESTION.match(c) for c in self.comment]
        found = [m.group(1) or "" for m in lines if m]
        return "\n".join(found) if found else None

    @property
    def origin(self) -> tuple[str, bool] | None:
        for c in self.comment:
            m = ORIGIN.match(c)
            if m:
                return m.group(1), bool(m.group(2))
        return None

    def content_hash(self) -> str:
        """Hash of the value and attributes, ignoring comments and layout."""
        parts = [normalise(self.value or "")]
        for name in sorted(self.attributes):
            parts.append("." + name + "=" + normalise(self.attributes[name]))
        return hashlib.sha256("\n".join(parts).encode("utf-8")).hexdigest()[:12]

    def all_info(self) -> PatternInfo:
        out = PatternInfo()
        out.merge(self.info)
        for info in self.attribute_info.values():
            out.text.append("\n")  # The last word of one pattern does not join the first of the next.
            out.merge(info)
        return out


@dataclass
class Resource:
    entries: list[Entry]
    errors: list[tuple[int, str]]

    def by_id(self) -> dict[str, Entry]:
        return {e.id: e for e in self.entries}


def normalise(pattern: str) -> str:
    lines = [line.strip() for line in pattern.strip().split("\n")]
    return "\n".join(lines)


def parse(text: str) -> Resource:
    """Split a resource into entries and read each one's pattern."""
    entries: list[Entry] = []
    errors: list[tuple[int, str]] = []
    lines = text.split("\n")
    comment: list[str] = []
    i = 0
    while i < len(lines):
        line = lines[i].rstrip("\r")
        if line.strip() == "":
            comment = []
            i += 1
            continue
        if line.startswith("#"):
            m = re.match(r"^(#{1,3})(?: (.*))?$", line)
            if not m:
                errors.append((i + 1, "a comment needs a space after #"))
            elif len(m.group(1)) == 1:
                comment.append(m.group(2) or "")
            else:
                comment = []  # group and resource comments attach to nothing
            i += 1
            continue
        m = ENTRY_START.match(line)
        if not m:
            errors.append((i + 1, f"cannot read this line: {line.strip()[:60]!r}"))
            comment = []
            i += 1
            continue
        start = i
        ident = m.group(1)
        body = [m.group(2)]
        i += 1
        while i < len(lines):
            nxt = lines[i].rstrip("\r")
            if nxt.startswith((" ", "\t", "}")) or (nxt.strip() == "" and _continues(lines, i)):
                body.append(nxt)
                i += 1
            else:
                break
        raw = "\n".join([line] + body[1:])
        try:
            value, attributes = _split_attributes(body)
            info = read_pattern(value) if value is not None else PatternInfo()
            attribute_info = {k: read_pattern(v) for k, v in attributes.items()}
            if value is None and not attributes:
                raise FluentError("the entry has no value")
            if ident.startswith("-") and value is None:
                raise FluentError("a term needs a value")
            entries.append(Entry(ident, start + 1, comment, value, attributes, info, attribute_info, raw))
        except FluentError as e:
            errors.append((start + 1, f"{ident}: {e}"))
        comment = []
    return Resource(entries, errors)


def _continues(lines: list[str], i: int) -> bool:
    """A blank line belongs to an entry if an indented line follows it."""
    j = i
    while j < len(lines) and lines[j].strip() == "":
        j += 1
    return j < len(lines) and lines[j].startswith((" ", "\t", "}"))


def _split_attributes(body: list[str]) -> tuple[str | None, dict[str, str]]:
    value_lines: list[str] = []
    attributes: dict[str, list[str]] = {}
    current: list[str] = value_lines
    depth = 0
    for n, line in enumerate(body):
        m = ATTRIBUTE_START.match(line) if n > 0 else None
        if m and depth == 0:
            if m.group(1) in attributes:
                raise FluentError(f"attribute .{m.group(1)} appears twice")
            current = attributes.setdefault(m.group(1), [])
            current.append(m.group(2))
        else:
            current.append(line)
        depth += _brace_delta(line)
    value = _dedent(value_lines)
    return (value if value.strip() else None), {k: _dedent(v) for k, v in attributes.items()}


def _brace_delta(line: str) -> int:
    delta, in_string, escaped = 0, False, False
    for ch in line:
        if in_string:
            if escaped:
                escaped = False
            elif ch == "\\":
                escaped = True
            elif ch == '"':
                in_string = False
        elif ch == '"' and delta > 0:
            in_string = True
        elif ch == "{":
            delta += 1
        elif ch == "}":
            delta -= 1
    return delta


def _dedent(lines: list[str]) -> str:
    first = lines[0].strip() if lines else ""
    rest = lines[1:]
    indents = [len(l) - len(l.lstrip(" ")) for l in rest if l.strip()]
    cut = min(indents) if indents else 0
    out = [first] + [l[cut:] if l.strip() else "" for l in rest]
    while out and out[-1] == "":
        out.pop()
    while out and out[0] == "":
        out.pop(0)
    return "\n".join(out)


def placeable_at(s: str, i: int) -> tuple[int, int]:
    """For a placeable whose "{" is at s[i]: the index just past its closing
    "}", and the index of its "->" if it is a select expression, else -1.
    Raises FluentError if it cannot be read."""
    k = _ws(s, i + 1)
    _, k = _inline(s, k, PatternInfo())
    k = _ws(s, k)
    arrow = k if s.startswith("->", k) else -1
    return _placeable(s, i + 1, PatternInfo()), arrow


def read_pattern(pattern: str) -> PatternInfo:
    info = PatternInfo()
    pos = _pattern(pattern, 0, info, in_variant=False)
    if pos != len(pattern):
        raise FluentError("unexpected '}'", pos)
    return info


def _pattern(s: str, i: int, info: PatternInfo, in_variant: bool) -> int:
    text: list[str] = []
    while i < len(s):
        ch = s[i]
        if ch == "{":
            info.text.append("".join(text))
            text = []
            i = _placeable(s, i + 1, info)
            continue
        if ch == "}":
            if in_variant:
                break
            raise FluentError("unexpected '}'", i)
        if ch == "\n" and in_variant:
            j = i + 1
            while j < len(s) and s[j] in " \t\n":
                j += 1
            if j < len(s) and s[j] in "[*}":
                break
        text.append(ch)
        i += 1
    info.text.append("".join(text))
    return i


def _ws(s: str, i: int) -> int:
    while i < len(s) and s[i] in " \t\n":
        i += 1
    return i


def _placeable(s: str, i: int, info: PatternInfo) -> int:
    i = _ws(s, i)
    selector, i = _inline(s, i, info)
    i = _ws(s, i)
    if s.startswith("->", i):
        i = _variants(s, i + 2, info, selector)
    i = _ws(s, i)
    if i >= len(s) or s[i] != "}":
        raise FluentError("a placeable is not closed with '}'", i)
    return i + 1


def _inline(s: str, i: int, info: PatternInfo) -> tuple[str, int]:
    if i >= len(s):
        raise FluentError("a placeable is empty", i)
    ch = s[i]
    if ch == '"':
        j = i + 1
        while j < len(s) and s[j] != '"':
            if s[j] == "\n":
                raise FluentError("a string literal runs past the end of the line", j)
            j += 2 if s[j] == "\\" else 1
        if j >= len(s):
            raise FluentError("a string literal is not closed", i)
        return s[i : j + 1], j + 1
    m = NUMBER.match(s, i)
    if m:
        return m.group(0), m.end()
    if ch == "$":
        m = IDENT.match(s, i + 1)
        if not m:
            raise FluentError("a variable needs a name after '$'", i)
        info.variables.add(m.group(0))
        return "$" + m.group(0), m.end()
    if ch == "{":
        j = _placeable(s, i + 1, info)
        return s[i:j], j
    term = ch == "-"
    m = IDENT.match(s, i + 1 if term else i)
    if not m:
        raise FluentError(f"cannot read the expression starting {s[i:i+12]!r}", i)
    name = m.group(0)
    j = m.end()
    if s.startswith(".", j):
        a = IDENT.match(s, j + 1)
        if not a:
            raise FluentError("an attribute reference needs a name after '.'", j)
        j = a.end()
    k = _ws(s, j)
    if k < len(s) and s[k] == "(":
        j = _arguments(s, k + 1, info)
        if not term and not re.fullmatch(r"[A-Z][A-Z0-9_-]*", name):
            raise FluentError(f"function names are upper case: {name}", i)
    elif term:
        pass
    elif re.fullmatch(r"[A-Z][A-Z0-9_-]*", name):
        raise FluentError(f"{name} looks like a function but has no arguments", i)
    if term:
        info.terms.add(name)
    elif not s.startswith("(", _ws(s, m.end())):
        info.messages.add(name)
    return s[i:j], j


def _arguments(s: str, i: int, info: PatternInfo) -> int:
    while True:
        i = _ws(s, i)
        if i < len(s) and s[i] == ")":
            return i + 1
        named = IDENT.match(s, i)
        if named and s.startswith(":", _ws(s, named.end())):
            i = _ws(s, _ws(s, named.end()) + 1)
        _, i = _inline(s, i, info)
        i = _ws(s, i)
        if i < len(s) and s[i] == ",":
            i += 1
        elif i >= len(s) or s[i] != ")":
            raise FluentError("a call's arguments are not closed with ')'", i)


def _variants(s: str, i: int, info: PatternInfo, selector: str) -> int:
    keys: list[str] = []
    default = None
    while True:
        i = _ws(s, i)
        if i >= len(s):
            raise FluentError("a select expression is not closed", i)
        if s[i] == "}":
            break
        is_default = s[i] == "*"
        if is_default:
            i += 1
        if i >= len(s) or s[i] != "[":
            raise FluentError("expected a variant key in '[...]'", i)
        j = s.find("]", i)
        if j < 0:
            raise FluentError("a variant key is not closed with ']'", i)
        key = s[i + 1 : j].strip()
        if not (IDENT.fullmatch(key) or NUMBER.fullmatch(key)):
            raise FluentError(f"invalid variant key [{key}]", i)
        if key in keys:
            raise FluentError(f"variant [{key}] appears twice", i)
        keys.append(key)
        if is_default:
            if default is not None:
                raise FluentError("a select expression has two default variants", i)
            default = key
        k = j + 1
        while k < len(s) and s[k] in " \t":
            k += 1
        i = _pattern(s, k, info, in_variant=True)
    if not keys:
        raise FluentError("a select expression has no variants", i)
    if default is None:
        raise FluentError("a select expression needs one default variant marked with '*'", i)
    info.selects.append(Select(selector, keys, default))
    return i

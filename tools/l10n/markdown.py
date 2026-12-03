"""What must stay byte-identical between an English page and its translation.

Prose is free to change. Code blocks, inline code, URLs, link targets and
explicit heading ids are not, so the check compares them in order.
"""

from __future__ import annotations

import re
from dataclasses import dataclass

FENCE = re.compile(r"^( {0,3})(`{3,}|~{3,})(.*)$")
INLINE_CODE = re.compile(r"(`+)(.+?)\1", re.S)
LINK_TARGET = re.compile(r"\]\(\s*<?([^)\s>]+)>?(?:\s+\"[^\"]*\")?\s*\)")
REFERENCE_DEF = re.compile(r"^ {0,3}\[[^\]]+\]:\s*<?(\S+?)>?(?:\s+.*)?$", re.M)
AUTOLINK = re.compile(r"<((?:https?|mailto):[^>\s]+)>")
BARE_URL = re.compile(r"(?<![(<\"'=])\bhttps?://[^\s)<>\]\"']+")
HEADING_ID = re.compile(r"^#{1,6} .*?\{#([A-Za-z0-9_-]+)\}\s*$", re.M)
HTML_ATTR_URL = re.compile(r"\b(?:href|src)=\"([^\"]+)\"")
ORIGIN_KEY = re.compile(r"^origin:\s*(ai|edited|reviewed)\s*$")


@dataclass
class Page:
    front_matter: dict[str, str]
    front_matter_lines: int
    body: str
    code_blocks: list[str]
    inline_code: list[str]
    urls: list[str]
    heading_ids: list[str]


def split_front_matter(text: str) -> tuple[dict[str, str], int, str]:
    if not text.startswith("---\n"):
        return {}, 0, text
    end = text.find("\n---\n", 4)
    if end < 0:
        if text.endswith("\n---"):
            end = len(text) - 4
        else:
            return {}, 0, text
    block = text[4:end]
    data: dict[str, str] = {}
    for line in block.split("\n"):
        m = re.match(r"^([A-Za-z_][A-Za-z0-9_-]*):\s*(.*)$", line)
        if m:
            data[m.group(1)] = m.group(2).strip()
    body = text[end + 5 :]
    return data, block.count("\n") + 3, body


def read(text: str) -> Page:
    front, lines, body = split_front_matter(text)
    code_blocks: list[str] = []
    prose: list[str] = []
    fence: tuple[str, int] | None = None
    current: list[str] = []
    for line in body.split("\n"):
        m = FENCE.match(line)
        if fence is None and m:
            fence = (m.group(2)[0], len(m.group(2)))
            current = [line]
            continue
        if fence is not None:
            current.append(line)
            stripped = line.strip()
            if stripped and set(stripped) == {fence[0]} and len(stripped) >= fence[1]:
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
    return Page(front, lines, body, code_blocks, inline, urls, HEADING_ID.findall(text_only))


def compare(source: Page, translation: Page) -> list[str]:
    problems: list[str] = []
    if source.code_blocks != translation.code_blocks:
        problems.append(_diff("code blocks", source.code_blocks, translation.code_blocks))
    if sorted(source.inline_code) != sorted(translation.inline_code):
        problems.append(_diff("inline code", sorted(source.inline_code), sorted(translation.inline_code)))
    if sorted(source.urls) != sorted(translation.urls):
        problems.append(_diff("URLs and link targets", sorted(source.urls), sorted(translation.urls)))
    if source.heading_ids != translation.heading_ids:
        problems.append(_diff("heading ids", source.heading_ids, translation.heading_ids))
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
        detail.append("the order differs from English")
    return f"{what} must match English byte for byte: " + "; ".join(detail)


def _show(items: list[str]) -> str:
    shown = [repr(x if len(x) < 50 else x[:47] + "...") for x in items[:3]]
    more = f" and {len(items) - 3} more" if len(items) > 3 else ""
    return ", ".join(shown) + more

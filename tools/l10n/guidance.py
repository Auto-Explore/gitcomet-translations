"""What guides a translation: the language's instructions and the glossary.

The panel reads locales/<tag>/instructions.md and glossary/terms.json. Each
record keeps a hash of the guidance that applied to its message when it was
written. When a glossary term or a language's instructions change, the hash
changes too, so the tool retranslates text still marked `ai` and lists text
a person wrote before the change, even when the English did not change.
"""

from __future__ import annotations

import hashlib
import json
import re
from dataclasses import dataclass, field

# Bump when the panel's own prompts change in a way that should retranslate AI text.
PROMPT_VERSION = "1"


def ascii_word(word: str) -> re.Pattern:
    """A whole word in English, where only ASCII letters, digits, hyphens and
    underscores join onto it, so Japanese or Chinese right next to it is fine."""
    return re.compile(r"(?<![A-Za-z0-9_-])" + re.escape(word) + r"(?![A-Za-z0-9_-])")


@dataclass
class Guide:
    glossary: dict
    instructions: dict[str, str] = field(default_factory=dict)  # tag -> instructions.md
    _terms: dict = field(default_factory=dict, repr=False)

    @classmethod
    def from_repo(cls, repo) -> "Guide":
        texts = {}
        for loc in repo.locales:
            path = repo.root / "locales" / loc["tag"] / "instructions.md"
            if path.is_file():
                texts[loc["tag"]] = path.read_text(encoding="utf-8")
        return cls(repo.glossary, texts)

    @classmethod
    def from_git(cls, git, rev: str, tags: list[str]) -> "Guide":
        """The guidance as it was at a commit."""
        glossary = git.show(rev, "glossary/terms.json")
        try:
            data = json.loads(glossary) if glossary else {}
        except json.JSONDecodeError:
            data = {}
        texts = {}
        for tag in tags:
            text = git.show(rev, f"locales/{tag}/instructions.md")
            if text is not None:
                texts[tag] = text
        return cls(data if isinstance(data, dict) else {}, texts)

    def terms_in(self, english: str) -> list[dict]:
        """Glossary terms whose English appears in the text, as whole words, any case."""
        out = []
        for term in self.glossary.get("terms", []):
            pattern = self._terms.get(term["en"])
            if pattern is None:
                pattern = self._terms[term["en"]] = re.compile(ascii_word(term["en"]).pattern, re.I)
            if pattern.search(english):
                out.append(term)
        return out

    def protected_in(self, english: str) -> list[str]:
        return [w for w in self.glossary.get("protected", []) if ascii_word(w).search(english)]

    def hash(self, tag: str, english: str) -> str:
        """The guidance hash for one message or page of English in one language."""
        terms = [
            {"en": t["en"], "to": t.get("translations", {}).get(tag), "keep": tag in t.get("keep", []),
             "note": t.get("note", ""), "enforce": bool(t.get("enforce"))}
            for t in self.terms_in(english)
        ]
        payload = json.dumps(
            {"v": PROMPT_VERSION, "instructions": self.instructions.get(tag, ""), "terms": terms,
             "protected": self.protected_in(english)},
            ensure_ascii=False, sort_keys=True,
        )
        return hashlib.sha256(payload.encode("utf-8")).hexdigest()[:12]

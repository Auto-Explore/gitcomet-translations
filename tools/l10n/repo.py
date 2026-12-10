"""The repository: its manifests, where each kind of file lives, and the records."""

from __future__ import annotations

import fnmatch
import json
import re
from dataclasses import dataclass, field
from pathlib import Path

TAG = re.compile(r"^[a-z]{2,3}(-[A-Z][a-z]{3})?(-[A-Z]{2}|-[0-9]{3})?$")
SURFACE_ID = re.compile(r"^[a-z][a-z0-9]*(-[a-z0-9]+)*$")
STATUSES = {"source", "launch", "planned", "pseudo"}
FORMATS = {"fluent": ".ftl", "markdown": ".md"}
PACKAGES = {"rust", "npm"}
ORIGINS = ("ai", "edited", "reviewed")
LOCALE_KEYS = {"tag", "name", "english", "dir", "status", "fallback", "os", "plurals", "reviewers", "stripe", "cjk"}
REQUIRED_LOCALE_KEYS = LOCALE_KEYS - {"cjk"}
SURFACE_KEYS = {"id", "format", "owner", "path", "consumers", "packages", "single_file", "fields"}
REQUIRED_SURFACE_KEYS = SURFACE_KEYS - {"single_file", "fields"}
RECORD_KEYS = {"origin", "stale", "source_hash", "ai_hash", "text_hash", "guidance_hash", "panel", "reused_from",
               "edited_by", "reviewed_by", "suggestion"}
API_PROVIDERS = ("anthropic", "openai", "deepseek", "google")
LOCAL_PROVIDERS = ("claude-code", "codex")
SECRET_NAME = re.compile(r"^[A-Z][A-Z0-9_]*_API_KEY$")
GENERATED = ("meta/", "status.json")


@dataclass
class Problem:
    path: str
    line: int
    message: str

    def __str__(self) -> str:
        where = f"{self.path}:{self.line}" if self.line else self.path
        return f"{where}: {self.message}"


@dataclass
class Repo:
    root: Path
    source: str = "en"
    tiers: dict[str, float] = field(default_factory=dict)
    locales: list[dict] = field(default_factory=list)
    surfaces: list[dict] = field(default_factory=list)
    never: list[str] = field(default_factory=list)
    glossary: dict = field(default_factory=dict)
    models: dict = field(default_factory=dict)

    @property
    def translated_locales(self) -> list[dict]:
        """Languages that have folders under locales/: not English, not pseudo."""
        return [l for l in self.locales if l["status"] in ("launch", "planned")]

    def locale(self, tag: str) -> dict | None:
        return next((l for l in self.locales if l["tag"] == tag), None)

    def surface(self, sid: str) -> dict | None:
        return next((s for s in self.surfaces if s["id"] == sid), None)

    def source_files(self, surface: dict) -> list[Path]:
        base = self.root / "source" / surface["id"]
        ext = FORMATS[surface["format"]]
        return sorted(p for p in base.rglob("*" + ext) if p.is_file()) if base.is_dir() else []

    def translation_path(self, locale: str, surface: str, rel: str) -> Path:
        return self.root / "locales" / locale / surface / rel

    def meta_path(self, locale: str, surface: str, rel: str) -> Path:
        return self.root / "meta" / locale / surface / (rel + ".json")

    def is_never(self, rel: str) -> bool:
        name = rel.rsplit("/", 1)[-1]
        return any(fnmatch.fnmatch(rel, p) or fnmatch.fnmatch(name, p) for p in self.never)

    def read_meta(self, locale: str, surface: str, rel: str) -> dict:
        path = self.meta_path(locale, surface, rel)
        if not path.is_file():
            return {}
        return json.loads(path.read_text(encoding="utf-8"))


def rel(root: Path, path: Path) -> str:
    return path.relative_to(root).as_posix()


def load(root: Path) -> tuple[Repo, list[Problem]]:
    """Read and validate the four manifests."""
    problems: list[Problem] = []
    repo = Repo(root)

    def read_json(name: str) -> dict:
        try:
            data = json.loads((root / name).read_text(encoding="utf-8"))
        except FileNotFoundError:
            problems.append(Problem(name, 0, "the file is missing"))
            return {}
        except json.JSONDecodeError as e:
            problems.append(Problem(name, e.lineno, f"not valid JSON: {e.msg}"))
            return {}
        if not isinstance(data, dict):
            problems.append(Problem(name, 0, "the top level must be an object"))
            return {}
        return data

    locales = read_json("locales.json")
    surfaces = read_json("surfaces.json")
    repo.glossary = read_json("glossary/terms.json")
    repo.models = read_json("models.json")

    repo.source = locales.get("source", "en")
    repo.tiers = locales.get("tiers", {})
    if set(repo.tiers) != {"tuned", "reviewed"} or not all(
        isinstance(v, (int, float)) and 0 < v <= 1 for v in repo.tiers.values()
    ):
        problems.append(Problem("locales.json", 0, "tiers needs tuned and reviewed, each a share between 0 and 1"))
    elif repo.tiers["tuned"] >= repo.tiers["reviewed"]:
        problems.append(Problem("locales.json", 0, "the tuned threshold must be below the reviewed threshold"))

    seen: set[str] = set()
    for n, loc in enumerate(locales.get("locales", [])):
        where = f"locales[{n}]"
        if not isinstance(loc, dict):
            problems.append(Problem("locales.json", 0, f"{where} must be an object"))
            continue
        tag = loc.get("tag", "?")
        missing = REQUIRED_LOCALE_KEYS - loc.keys()
        unknown = loc.keys() - LOCALE_KEYS
        if missing:
            problems.append(Problem("locales.json", 0, f"{tag}: missing {', '.join(sorted(missing))}"))
        if unknown:
            problems.append(Problem("locales.json", 0, f"{tag}: unknown key {', '.join(sorted(unknown))}"))
        if not TAG.match(str(tag)):
            problems.append(Problem("locales.json", 0, f"{tag}: not a BCP 47 tag of the form ll, ll-Ssss or ll-RR"))
        if tag in seen:
            problems.append(Problem("locales.json", 0, f"{tag}: listed twice"))
        seen.add(tag)
        if loc.get("dir") not in ("ltr", "rtl"):
            problems.append(Problem("locales.json", 0, f"{tag}: dir must be ltr or rtl"))
        if loc.get("status") not in STATUSES:
            problems.append(Problem("locales.json", 0, f"{tag}: status must be one of {', '.join(sorted(STATUSES))}"))
        plurals = loc.get("plurals", [])
        if not plurals or "other" not in plurals or not set(plurals) <= {"zero", "one", "two", "few", "many", "other"}:
            problems.append(Problem("locales.json", 0, f"{tag}: plurals must be CLDR categories and include other"))
        stripe = loc.get("stripe", {})
        if not isinstance(stripe, dict) or not {"checkout", "portal", "customer"} <= stripe.keys():
            problems.append(Problem("locales.json", 0, f"{tag}: stripe needs checkout, portal and customer"))
        repo.locales.append(loc)
    sources = [l for l in repo.locales if l.get("status") == "source"]
    if len(sources) != 1 or sources[0].get("tag") != repo.source:
        problems.append(Problem("locales.json", 0, f"exactly one locale must have status source, and it must be {repo.source}"))
    for loc in repo.locales:
        for fb in loc.get("fallback", []):
            if fb not in seen:
                problems.append(Problem("locales.json", 0, f"{loc.get('tag')}: unknown fallback {fb}"))
        if loc.get("status") in ("launch", "planned") and loc.get("fallback") != [repo.source]:
            # Simplified and Traditional Chinese never fall back to each other.
            problems.append(Problem("locales.json", 0, f"{loc.get('tag')}: fallback must be [\"{repo.source}\"]"))

    surface_ids: set[str] = set()
    for n, s in enumerate(surfaces.get("surfaces", [])):
        sid = s.get("id", f"surfaces[{n}]")
        missing = REQUIRED_SURFACE_KEYS - s.keys()
        unknown = s.keys() - SURFACE_KEYS
        if missing:
            problems.append(Problem("surfaces.json", 0, f"{sid}: missing {', '.join(sorted(missing))}"))
        if unknown:
            problems.append(Problem("surfaces.json", 0, f"{sid}: unknown key {', '.join(sorted(unknown))}"))
        if not SURFACE_ID.match(str(sid)):
            problems.append(Problem("surfaces.json", 0, f"{sid}: ids are lowercase words joined by hyphens"))
        if sid in surface_ids:
            problems.append(Problem("surfaces.json", 0, f"{sid}: listed twice"))
        surface_ids.add(sid)
        if s.get("format") not in FORMATS:
            problems.append(Problem("surfaces.json", 0, f"{sid}: format must be one of {', '.join(FORMATS)}"))
        if not set(s.get("packages", [])) <= PACKAGES:
            problems.append(Problem("surfaces.json", 0, f"{sid}: packages may only list rust and npm"))
        if "single_file" in s and s.get("format") != "fluent":
            problems.append(Problem("surfaces.json", 0, f"{sid}: single_file is for Fluent surfaces"))
        if "fields" in s and (s.get("format") != "markdown" or not isinstance(s["fields"], list)
                              or not all(isinstance(f, str) and f for f in s["fields"])
                              or {"origin", "stale"} & set(s["fields"])):
            problems.append(Problem("surfaces.json", 0, f"{sid}: fields lists the front matter keys a Markdown surface translates"))
        repo.surfaces.append(s)
    repo.never = surfaces.get("never", [])

    problems += _check_glossary(repo)
    problems += _check_models(repo)
    return repo, problems


def _check_glossary(repo: Repo) -> list[Problem]:
    out: list[Problem] = []
    g = repo.glossary
    if not g:
        return out
    if not isinstance(g.get("protected"), list) or not all(isinstance(w, str) and w for w in g["protected"]):
        out.append(Problem("glossary/terms.json", 0, "protected must be a list of words"))
    unknown_top = g.keys() - {"about", "protected", "terms"}
    if unknown_top:
        out.append(Problem("glossary/terms.json", 0, f"unknown key {', '.join(sorted(unknown_top))}"))
    tags = {l["tag"] for l in repo.translated_locales}
    for n, term in enumerate(g.get("terms", [])):
        name = term.get("en", f"terms[{n}]") if isinstance(term, dict) else f"terms[{n}]"
        if not isinstance(term, dict) or not isinstance(term.get("en"), str):
            out.append(Problem("glossary/terms.json", 0, f"{name}: each term needs its English as en"))
            continue
        unknown = term.keys() - {"en", "note", "translations", "keep", "enforce"}
        if unknown:
            out.append(Problem("glossary/terms.json", 0, f"{name}: unknown key {', '.join(sorted(unknown))}"))
        for tag in list(term.get("translations", {})) + list(term.get("keep", [])):
            if tag not in tags:
                out.append(Problem("glossary/terms.json", 0, f"{name}: unknown locale {tag}"))
    return out


def _check_models(repo: Repo) -> list[Problem]:
    out: list[Problem] = []
    m = repo.models
    if not m:
        return out

    def bad(message: str) -> None:
        out.append(Problem("models.json", 0, message))

    def whole(value, low: int, high: int | None = None) -> bool:
        return isinstance(value, int) and not isinstance(value, bool) and value >= low and (high is None or value <= high)

    def price(value) -> bool:
        return isinstance(value, (int, float)) and not isinstance(value, bool) and value > 0

    panel = m.get("panel", {})
    if not whole(panel.get("proposers"), 1):
        bad("panel.proposers must be a whole number of at least 1")
    if not whole(panel.get("debate_rounds", 1), 0, 3):
        bad("panel.debate_rounds must be a whole number from 0 to 3")
    if not isinstance(panel.get("back_translation", True), bool):
        bad("panel.back_translation must be true or false")
    if not whole(panel.get("low_score", 2), 0, 3):
        bad("panel.low_score must be a whole number from 0 to 3")
    if not whole(panel.get("batch_chars", 4000), 200):
        bad("panel.batch_chars must be a whole number of at least 200")
    if not whole(panel.get("batch_items", 30), 1):
        bad("panel.batch_items must be a whole number of at least 1")
    if not price(m.get("budget", {}).get("run_cap_usd")):
        bad("budget.run_cap_usd must be more than 0: the most one run may spend, in US dollars")
    names: set[str] = set()
    for n, model in enumerate(m.get("models", [])):
        name = model.get("name", f"models[{n}]")
        missing = {"name", "provider", "model", "role", "secret"} - model.keys()
        if missing:
            bad(f"{name}: missing {', '.join(sorted(missing))}")
        if model.get("provider") not in API_PROVIDERS:
            bad(f"{name}: provider must be {', '.join(API_PROVIDERS[:-1])} or {API_PROVIDERS[-1]}")
        if not SECRET_NAME.match(str(model.get("secret", ""))):
            bad(f"{name}: secret must be the name of an environment variable ending in _API_KEY")
        if not (price(model.get("input_usd_per_mtok")) and price(model.get("output_usd_per_mtok"))):
            bad(f"{name}: input_usd_per_mtok and output_usd_per_mtok must be its API prices, so the run cap holds")
        if "max_output_tokens" in model and not whole(model["max_output_tokens"], 1000):
            bad(f"{name}: max_output_tokens must be a whole number of at least 1000")
        local = model.get("local")
        if local is not None and (not isinstance(local, dict) or local.get("provider") not in LOCAL_PROVIDERS):
            bad(f"{name}: local.provider must be claude-code or codex")
        if model.get("role") not in ("proposer", "judge", "back-translator"):
            bad(f"{name}: role must be proposer, judge or back-translator")
        if name in names:
            bad(f"{name}: listed twice")
        names.add(name)
    return out

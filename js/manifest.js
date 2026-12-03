// The language list, from locales.json and status.json. Safe in a browser.
import manifest from "../locales.json" with { type: "json" };
import status from "../status.json" with { type: "json" };

/** English, then every launch language, with its tier from status.json. */
export const locales = manifest.locales
  .filter((l) => l.status === "source" || l.status === "launch")
  .map((l) => Object.freeze({
    tag: l.tag,
    name: l.name,
    english: l.english,
    dir: l.dir,
    status: l.status,
    tier: l.status === "source" ? "source" : (status.locales[l.tag]?.tier ?? "ai"),
    cjk: l.cjk ?? null,
    os: l.os,
    stripe: l.stripe,
  }));

export const source = manifest.source;

/** A language by exact tag, or undefined. */
export function locale(tag) {
  return locales.find((l) => l.tag === tag);
}

/**
 * Picks a language for a list of browser or OS locales in preference order,
 * such as navigator.languages. Falls back to English.
 */
export function negotiate(preferred) {
  for (const raw of preferred) {
    const want = String(raw).replace(/_/g, "-").split(/[.@]/)[0];
    for (const l of locales) {
      if (l.os.some((p) => matches(p, want))) return l;
    }
  }
  return locale(source);
}

function matches(pattern, value) {
  if (pattern.endsWith("*")) {
    const prefix = pattern.slice(0, -1);
    return value.slice(0, prefix.length).toLowerCase() === prefix.toLowerCase();
  }
  return pattern.toLowerCase() === value.toLowerCase();
}

/** The languages to load for per-message fallback: the chosen one, then English. */
export function fallbackChain(tag) {
  const chain = [];
  const l = locale(tag);
  if (l) chain.push(l);
  if (tag !== source) chain.push(locale(source));
  return chain;
}

// The account portal's text. Browser code, for webpack.
//
// English and each language are separate chunks: with a rule that loads .ftl
// files as source text ({ test: /\.ftl$/, type: "asset/source" }), webpack
// emits one file per language and load() fetches only the chosen one.
export { locales, locale, negotiate, fallbackChain, source } from "./manifest.js";
import { locale, source } from "./manifest.js";

/** The portal's Fluent text for a language, or null if it has none yet. */
export async function load(tag) {
  if (!locale(tag)) return null;
  try {
    const mod = tag === source
      ? await import("../source/portal/portal.ftl")
      : await import(`../locales/${tag}/portal/portal.ftl`);
    return mod.default;
  } catch {
    return null; // not translated yet: every message falls back to English
  }
}

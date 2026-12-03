// The documentation pages, for the Eleventy build in Node.
export { locales, locale, negotiate, fallbackChain, source } from "./manifest.js";
import { readSurface } from "./files.js";

/** Every translated page in one language: [{ path, text }]. English for "en". */
export function pages(tag) {
  return readSurface("docs", tag, ".md");
}

/** One page, or null when it is not translated yet. */
export function page(tag, path) {
  return pages(tag).find((p) => p.path === path) ?? null;
}

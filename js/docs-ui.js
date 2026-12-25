// The documentation site's own text (menus, search, notes), for the Eleventy build in Node.
export { locales, locale, negotiate, fallbackChain, source } from "./manifest.js";
import { readSurface } from "./files.js";

/** The documentation site's Fluent files in one language: [{ path, text }]. */
export function files(tag) {
  return readSurface("docs-ui", tag, ".ftl");
}

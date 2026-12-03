// The website's text, for the Eleventy build in Node.
export { locales, locale, negotiate, fallbackChain, source } from "./manifest.js";
import { readSurface } from "./files.js";

/** The website's Fluent files in one language: [{ path, text }]. */
export function files(tag) {
  return readSurface("website", tag, ".ftl");
}

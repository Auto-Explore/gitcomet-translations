// Reading a surface's files from disk, for Node builds (the website and docs).
import { readdirSync, readFileSync, statSync } from "node:fs";
import { join, relative, sep } from "node:path";
import { fileURLToPath } from "node:url";
import { locale, source } from "./manifest.js";

const root = fileURLToPath(new URL("..", import.meta.url));

export function surfaceDir(surface, tag) {
  return tag === source ? join(root, "source", surface) : join(root, "locales", tag, surface);
}

/** Every file of one surface in one language: [{ path, text }], in path order. */
export function readSurface(surface, tag, extension) {
  if (!locale(tag)) throw new Error(`unknown or unlaunched language: ${tag}`);
  const dir = surfaceDir(surface, tag);
  return walk(dir)
    .filter((p) => p.endsWith(extension))
    .map((p) => ({ path: relative(dir, p).split(sep).join("/"), text: readFileSync(p, "utf8") }));
}

function walk(dir) {
  let names;
  try {
    names = readdirSync(dir).sort();
  } catch {
    return [];
  }
  return names
    .filter((n) => !n.startsWith("."))
    .flatMap((n) => {
      const p = join(dir, n);
      return statSync(p).isDirectory() ? walk(p) : [p];
    });
}

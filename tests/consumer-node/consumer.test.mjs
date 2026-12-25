// A Node product reading the test catalog through the npm package, installed
// the way a product installs it. Run: node --test tests/consumer-node/
import { test, before, after } from "node:test";
import assert from "node:assert/strict";
import { execFileSync } from "node:child_process";
import { cpSync, mkdirSync, mkdtempSync, readdirSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { register } from "node:module";

const repo = fileURLToPath(new URL("../..", import.meta.url));
const fixture = join(repo, "tests/fixtures/catalog");
let app;

// Webpack loads .ftl files as text in the portal; this does the same in Node.
register("data:text/javascript," + encodeURIComponent(`
  import { readFile } from "node:fs/promises";
  import { fileURLToPath } from "node:url";
  export async function load(url, context, next) {
    if (url.endsWith(".ftl")) {
      const text = await readFile(fileURLToPath(url), "utf8");
      return { format: "module", shortCircuit: true, source: "export default " + JSON.stringify(text) };
    }
    return next(url, context);
  }
`));

before(() => {
  app = mkdtempSync(join(tmpdir(), "consumer-node-"));
  const pkg = join(app, "node_modules", "gitcomet-translations");
  mkdirSync(pkg, { recursive: true });
  cpSync(join(repo, "package.json"), join(pkg, "package.json"));
  cpSync(join(repo, "js"), join(pkg, "js"), { recursive: true });
  for (const name of ["locales.json", "status.json", "source", "locales"]) {
    cpSync(join(fixture, name), join(pkg, name), { recursive: true });
  }
  writeFileSync(join(app, "package.json"), JSON.stringify({ name: "app", type: "module" }));
});

after(() => rmSync(app, { recursive: true, force: true }));

// Imports resolve from inside the app, so the package's exports map applies.
async function load(specifier) {
  const file = join(app, `probe-${Math.random().toString(36).slice(2)}.mjs`);
  writeFileSync(file, `export * as m from ${JSON.stringify(specifier)};`);
  return (await import(pathToFileURL(file).href)).m;
}

test("the docs export lists only docs pages", async () => {
  const docs = await load("gitcomet-translations/docs");
  assert.deepEqual(docs.pages("ar").map((p) => p.path), ["getting-started/index.md"]);
  assert.match(docs.page("ar", "getting-started/index.md").text, /origin: ai/);
  assert.equal(docs.page("ja", "getting-started/index.md"), null);
  assert.equal(typeof docs.files, "undefined");
});

test("the docs-ui export reads only the documentation site's own text", async () => {
  const ui = await load("gitcomet-translations/docs-ui");
  assert.deepEqual(ui.files("en").map((f) => f.path), ["ui.ftl"]);
  assert.deepEqual(ui.files("ar"), []);
});

test("the website export reads only website text", async () => {
  const website = await load("gitcomet-translations/website");
  assert.deepEqual(website.files("en").map((f) => f.path), ["home.ftl"]);
  assert.deepEqual(website.files("ar"), []);
});

test("the portal loads one language at a time and falls back to null", async () => {
  const portal = await load("gitcomet-translations/portal");
  assert.match(await portal.load("ja"), /portal-billing-title = 請求/);
  assert.match(await portal.load("en"), /portal-billing-title = Billing/);
  assert.equal(await portal.load("ar"), null);
  assert.equal(await portal.load("fr"), null);
});

test("the manifest carries direction, tier and Stripe codes", async () => {
  const t = await load("gitcomet-translations");
  assert.equal(t.locale("ar").dir, "rtl");
  assert.equal(t.locale("ar").tier, "ai");
  assert.equal(t.locale("zh-Hant").stripe.portal, "zh-Hant-TW");
  assert.equal(t.negotiate(["zh-HK", "en"]).tag, "zh-Hant");
  assert.equal(t.negotiate(["fr"]).tag, "en");
  assert.deepEqual(t.fallbackChain("zh-Hans").map((l) => l.tag), ["zh-Hans", "en"]);
  assert.ok(!t.locales.some((l) => l.tag === "en-XA"), "pseudo-languages are not in the npm list");
});

// The other tests copy the files, so only this one sees which files npm would install.
test("the installed package has every translated text of the web surfaces, and only those", () => {
  const [{ files }] = JSON.parse(execFileSync("npm", ["pack", "--dry-run", "--json"], { cwd: repo, encoding: "utf8" }));
  const installed = files.map((f) => f.path).filter((path) => path.startsWith("locales/")).sort();
  const web = /^[^/]+\/(portal|website|docs|docs-ui)\/.+\.(ftl|md)$/;
  const translated = readdirSync(join(repo, "locales"), { recursive: true }).filter((path) => web.test(path));
  assert.ok(translated.length > 0);
  assert.deepEqual(installed, translated.map((path) => `locales/${path}`).sort());
});

test("internal files are not exported", async () => {
  await assert.rejects(load("gitcomet-translations/js/files.js"), /not defined by "exports"/);
});

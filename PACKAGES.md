# Reading translations from a product

Products only read this repository. Each pins one commit, through a Rust crate or an npm package, and no product copies translation files into its own repository. A merged correction reaches a product when its pin moves.

## Rust

```toml
[dependencies]
gitcomet-translations = { git = "https://github.com/Auto-Explore/gitcomet-translations", rev = "<commit>", features = ["desktop"] }
```

| Feature | Embeds | Used by |
|---|---|---|
| `desktop` | `source/desktop/` and `locales/*/desktop/` | Community desktop, Pro desktop |
| `desktop-pro` | `desktop-pro` | Pro desktop |
| `mail` | `mail` | The worker that sends email |
| `pseudo` | `en-XA` and `ar-XB`, generated from English | Development builds only |

The build script embeds only the enabled surfaces, and only English and languages whose `status` in `locales.json` is `launch`. Every file is compressed in the binary and decompressed the first time it is asked for. The `pseudo` feature has no effect in a release build, so a pseudo-language can never ship; enable it from a development-only feature of the product.

```rust
use gitcomet_translations as t;

let chosen = t::negotiate(&sys_locale::get_locales().collect::<Vec<_>>());
for locale in t::fallback_chain(chosen.tag) {          // chosen, then English
    for file in t::files("desktop", locale.tag) {
        // add file.text() to a Fluent bundle for `locale`
    }
}
let rtl = chosen.dir == t::Direction::Rtl;
let tier = chosen.tier;                                 // Ai, Tuned or Reviewed, for the disclosure
let pinned = t::revision();                             // for the report link
```

The crate hands out Fluent text; the product owns its Fluent runtime. Simplified and Traditional Chinese never fall back to each other.

## npm

```json
"dependencies": { "gitcomet-translations": "github:Auto-Explore/gitcomet-translations#<commit>" }
```

| Export | What it gives | Used by |
|---|---|---|
| `gitcomet-translations` | `locales`, `locale()`, `negotiate()`, `fallbackChain()` | Any |
| `gitcomet-translations/portal` | `load(tag)`, resolving to the portal's Fluent text or `null` | The account portal (webpack) |
| `gitcomet-translations/website` | `files(tag)`, the website's Fluent files | The website build (Node) |
| `gitcomet-translations/docs` | `pages(tag)` and `page(tag, path)` | The docs build (Node) |
| `gitcomet-translations/docs-ui` | `files(tag)`, the Fluent files with the documentation site's own text | The docs build (Node) |
| `gitcomet-translations/locales.json`, `/status.json` | The manifests as they are | Any |

The installed package holds only the portal, website, docs and docs-ui surfaces. For the portal, add `{ test: /\.ftl$/, type: "asset/source" }` to webpack's rules: each language then becomes its own chunk, and `load()` fetches only the one chosen.

## Testing

`tests/fixtures/catalog` is a small catalog laid out like this repository. `tests/consumer-rust` is a desktop-only product built against it (`cargo test`, with and without `--features pseudo`), and `tests/consumer-node` installs the npm package into a temporary app and reads it (`npm test`). `GITCOMET_TRANSLATIONS_ROOT` points the crate's build at another catalog and is for these tests only.

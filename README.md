# GitComet translations

Every translation of GitComet lives here: the desktop app, GitComet Pro, the account portal, the emails, the website and the documentation. Most of it was translated from English by AI. People make it better one line at a time, and this page shows how far each language has come.

## Fix a translation in three steps

1. **Find the file.** Every product's **Report a translation issue** and **Edit on GitHub** links open the right place. Otherwise, search this repository for the English you saw, or for the wrong translation. Translations are in `locales/<language>/<surface>/`, for example `locales/ja/desktop/`.
2. **Change the text.** Edit only the words after `=` (or the prose of a page). Leave the comments starting with `#`, the `{ ... }` placeholders, code and links exactly as they are.
3. **Open a pull request.** One check runs in about a minute. A maintainer or a reviewer for that language approves it, and everything else happens on its own: the change is marked as edited by a person, the status table below updates, and each product picks it up.

Not comfortable with a pull request? [Report a translation issue](https://github.com/Auto-Explore/gitcomet-translations/issues/new?template=translation.yml) instead. It needs no sign-up beyond a GitHub account.

## Where everything is

```text
locales.json                      the languages, and the codes each product sends to Stripe
surfaces.json                     the surfaces, and which repository owns each one's English
glossary/terms.json               Git terms and words that are never translated
source/<surface>/                 English, mirrored from the repository that owns it
locales/<language>/<surface>/     the translations: .ftl for interface text, .md for pages
locales/<language>/instructions.md  tone, formality and punctuation for that language
meta/<language>/<surface>/        where each translation came from (written by the tool)
status.json                       the roll-up behind the table below (written by the tool)
tools/l10n                        the check and the translation tool
```

The **surfaces** are:

| Surface | What it is | English is owned by |
|---|---|---|
| `desktop` | The GitComet desktop app | [GitComet](https://github.com/Auto-Explore/GitComet) |
| `desktop-pro` | What GitComet Pro adds to the desktop app | GitComet Pro |
| `portal` | The GitComet Pro account portal | GitComet Pro |
| `mail` | Emails from GitComet Pro | GitComet Pro |
| `website` | gitcomet.dev | The website |
| `docs` | The pages of docs.gitcomet.dev | The documentation |
| `docs-ui` | The menus, search and notes around those pages | The documentation |
| `readme` | The GitComet README | [GitComet](https://github.com/Auto-Explore/GitComet) |

A file keeps its name across languages: `source/desktop/history.ftl` is translated in `locales/ar/desktop/history.ftl`, and `source/docs/getting-started/index.md` in `locales/ar/docs/getting-started/index.md`.

## How interface text is written

Interface text uses [Fluent](https://projectfluent.org/). Each message has an id, a comment for translators, and its text:

```ftl
# Screen: Settings, General. Label of the language selector.
# origin: ai
settings-general-language-label = اللغة

# Screen: Changes. { $count } is the number of changed files.
# origin: edited
changes-file-count = { $count ->
    [zero] لا توجد ملفات
    [one] ملف واحد
    [two] ملفان
    [few] { $count } ملفات
    [many] { $count } ملفًا
   *[other] { $count } ملف
}
```

- **The id** names the screen first, then the element, in lowercase words joined by hyphens. It never changes when the English wording changes. When the meaning changes, the message gets a new id.
- **The translator comment** says where the text appears and what each placeholder holds. Every English message has one, because translators see the text without the app around it.
- **The origin line** says whether the text is `ai`, `edited` by a person, or `reviewed` by a listed reviewer, and `stale` when the English changed after a person touched it. The tool writes it after each merge; please leave it alone.
- **Placeholders** such as `{ $count }` must stay, spelled exactly the same. Plural forms follow the language's own rules, so Arabic has six and Japanese one.

Pages are Markdown. Code blocks, commands, inline code, links and heading ids stay byte-for-byte as in English, and a page has the same headings in the same order; only the prose is translated.

## What stays English

Licences, contributor agreements, policies and legal pages (terms, privacy, EULA) are never translated, so the tool never sees them. Product names such as GitComet and GitHub stay as they are in every language; the list is in `glossary/terms.json`.

## How text gets here

English lives with the code. When English changes in one of the owning repositories, that repository opens a pull request here with the new English. A panel of AI models then translates it: two models propose, argue once where they disagree, and a third judges and scores the result. Text a person has edited or reviewed is never overwritten. If its English changes, it is flagged `stale` for a person to decide: interface text gets the suggested update beside it as a comment, and a stale page is listed in the pull request.

The products only read this repository. Each one pins a commit and reads the text through a Rust crate or an npm package, so a merged fix reaches them through an ordinary dependency update.

## Status

<!-- status:start (written by tools/l10n status --write) -->

| Language | Tier | Messages | AI only | Edited | Reviewed | Stale | Not yet translated |
|---|---|---:|---:|---:|---:|---:|---:|
| Chinese (Simplified) (`zh-Hans`) | ai | 963 | 963 | 0 | 0 | 0 | 0 |
| Chinese (Traditional) (`zh-Hant`) | ai | 963 | 963 | 0 | 0 | 0 | 0 |
| Spanish (`es`) | ai | 963 | 963 | 0 | 0 | 0 | 0 |
| Japanese (`ja`) | ai | 963 | 963 | 0 | 0 | 0 | 0 |
| Korean (`ko`) | ai | 963 | 963 | 0 | 0 | 0 | 0 |
| Russian (`ru`) | ai | 963 | 963 | 0 | 0 | 0 | 0 |
| Arabic (`ar`) | ai | 963 | 963 | 0 | 0 | 0 | 0 |
| Hindi (`hi`) | ai | 963 | 963 | 0 | 0 | 0 | 0 |

<!-- status:end -->

A language is `ai` until a quarter of its text has been edited or reviewed by people, then `tuned`, and `reviewed` once 95% is reviewed with nothing stale. The thresholds are in `locales.json`.

## For product developers

The Rust crate has one Cargo feature per surface and embeds only the surfaces you enable and only languages with status `launch`:

```toml
[dependencies]
gitcomet-translations = { git = "https://github.com/Auto-Explore/gitcomet-translations", rev = "<commit>", features = ["desktop"] }
```

The npm package has one export per surface:

```json
"dependencies": { "gitcomet-translations": "github:Auto-Explore/gitcomet-translations#<commit>" }
```

Both are described in [PACKAGES.md](PACKAGES.md).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) and the [translations policy](TRANSLATIONS_POLICY.md). Everyone who has improved a translation is listed in [TRANSLATORS.md](TRANSLATORS.md).

The content of this repository is licensed under the [GNU Affero General Public License v3.0](LICENSE-AGPL-3.0), like GitComet itself.

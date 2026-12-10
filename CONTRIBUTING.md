# Contributing to GitComet translations

Thank you for helping. The quickest way to fix a translation is in the [README](README.md#fix-a-translation-in-three-steps). This page covers the rest.

## Two ways to help

- **Report it.** [Report a translation issue](https://github.com/Auto-Explore/gitcomet-translations/issues/new?template=translation.yml) with the wording you saw and what it should say. You do not need to sign anything, and a maintainer or reviewer turns it into a fix.
- **Fix it.** Edit the file under `locales/<language>/` and open a pull request. One check runs in about a minute.

## What a pull request may change

- The translated text in `locales/<language>/<surface>/`.
- `glossary/terms.json`, when a term is wrong everywhere. Settle a disputed term here first; the tool then reapplies it to AI text and flags human text that uses the old term.
- `locales/<language>/instructions.md`, when the same mistake of tone or style keeps coming back. A change here needs approval from that language's reviewer or another native speaker.

Please leave alone:

- `source/`. English is fixed in the repository that owns it, and copied here automatically. If the English is wrong or unclear, open an issue there, or here and we will move it.
- `meta/`, `status.json`, the `# origin:` lines and the `origin` front matter. A job rewrites them after each merge. The check rejects a pull request that edits them.
- Placeholders such as `{ $count }`, terms such as `{ -brand-name }`, code, commands, links and heading ids. The check rejects a translation that changes them.

## Running the check yourself

You need Python 3.10 or later and nothing else:

```sh
python3 tools/l10n check
python3 -m unittest discover -s tests
```

## Reviewers

A reviewer is a volunteer who reads one language regularly. Reviewers are listed in `locales.json` and in `.github/CODEOWNERS`, so pull requests to their language ask them automatically. A reviewer's approval marks the messages it touched as `reviewed`. To confirm that a whole file is right without changing it, a reviewer comments `/reviewed locales/<language>/<surface>/<file>` on any pull request or issue. To become a reviewer, open an issue saying which language you would like to look after.

<!-- gitcomet-cla:start -->
## Contributor License Agreement

This repository is licensed under AGPL-3.0-only, like GitComet. Its text also ships in GitComet Pro, a paid proprietary edition, which is why pull requests here need the same Contributor License Agreement (CLA) as GitComet. Contributors retain ownership of their work. The full agreement governs; this paragraph is a summary.

Read the [Individual CLA](https://github.com/Auto-Explore/GitComet/blob/dev/CLA.md). Company-owned contributions use the separate [Entity CLA](https://github.com/Auto-Explore/GitComet/blob/dev/CLA-ENTITY.md).

After opening a pull request, follow the CLA Assistant comment to read and accept the Individual CLA using your GitHub account. If you have already signed it for GitComet and the agreement has not changed, you do not need to sign again.

Reports through the issue form need no signature. Questions about contribution permissions or signing records: info@gitcomet.dev. Do not include private signing details in public issue comments.
<!-- gitcomet-cla:end -->

## Code of the tool

`tools/l10n` uses the Python standard library only, and its tests use `unittest`. The Rust crate and the npm package are described in [PACKAGES.md](PACKAGES.md). Code changes here follow the [GitComet AI policy](https://github.com/Auto-Explore/GitComet/blob/dev/AI_POLICY.md).

### The model panel

`python3 tools/l10n translate` runs the panel on whatever is missing or out of date. Add `--dry-run` to list the work without calling a model. `models.json` names each model:

```json
{ "name": "proposer-a", "provider": "anthropic", "model": "<model id>", "role": "proposer",
  "secret": "ANTHROPIC_API_KEY", "effort": "medium", "input_usd_per_mtok": 4, "output_usd_per_mtok": 20 }
```

`role` is `proposer`, `judge` or `back-translator`. The back-translator is optional, and the judge does the back-translation when there is none. `panel.proposers` sets how many proposers take part, and they must come from different providers. `budget.run_cap_usd` stops a run once it has spent that much. `provider` is `anthropic`, `openai` (Responses API), `deepseek` or `google`. A new provider needs an adapter in `tools/l10n/providers.py`. `secret` is the name of the repository secret that holds the key.

### Running the panel on your own machine

A maintainer can run the whole pipeline locally, with no model keys or GitHub App in the repository:

```sh
scripts/local.sh doctor                 # what is installed and signed in
scripts/local.sh translate --locale ar  # run the panel and open a pull request
scripts/local.sh record                 # after a merge: records, status and credits
scripts/local.sh protect                # require the check on main (once)
```

`translate` passes `--local`, so a model whose entry has a `"local"` block runs through that command-line tool: `claude-code` is Claude Code signed in with a Claude subscription, and `codex` is the Codex CLI signed in with ChatGPT. Those calls use the subscription's limits and count nothing against `run_cap_usd`. A model with no `"local"` block still uses its API key, read from the environment or from `.env.local`, which git ignores. The pull request comes from an `l10n/local-*` branch of this repository, which the check allows to carry `meta/` and `status.json`.

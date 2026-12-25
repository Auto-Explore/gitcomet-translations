# Contributing to GitComet translations

Thank you for helping. The quickest way to fix a translation is in the [README](README.md#fix-a-translation-in-three-steps). This page covers the rest.

## Two ways to help

- **Report it.** [Report a translation issue](https://github.com/Auto-Explore/gitcomet-translations/issues/new?template=translation.yml) with the wording you saw and what it should say. You do not need to sign anything, and a maintainer or reviewer turns it into a fix.
- **Fix it.** Edit the file under `locales/<language>/` and open a pull request. One check runs in about a minute.

## What a pull request may change

- The translated text in `locales/<language>/<surface>/`.
- `glossary/terms.json`, when a term is wrong everywhere. Settle a disputed term here first. On its next run the tool retranslates the AI text whose English uses the term, and lists the text people wrote that uses it, for a person to update. A change to `instructions.md` does the same for the whole language.
- `locales/<language>/instructions.md`, when the same mistake of tone or style keeps coming back. A change here needs approval from that language's reviewer or another native speaker.

Please leave alone:

- `source/`. English is fixed in the repository that owns it, and copied here automatically. If the English is wrong or unclear, open an issue there, or here and we will move it.
- `meta/`, `status.json`, the `# origin:` lines and the `origin` front matter. A job rewrites them after each merge. The check rejects a pull request that edits `meta/` or leaves `status.json` out of step with the records.
- Placeholders such as `{ $count }`, terms such as `{ -brand-name }`, code, commands, links and heading ids, and the headings of a page: the same number, in the same order. The check rejects a translation that changes them.

## Running the check yourself

You need Python 3.10 or later and nothing else:

```sh
python3 tools/l10n check
python3 -m unittest discover -s tests
```

## Reviewers

A reviewer is a volunteer who reads one language regularly. Reviewers are listed in `locales.json` and in `.github/CODEOWNERS`, so pull requests to their language ask them automatically. When a reviewer approves the last commit of a pull request that merges, the messages that pull request changed in their language become `reviewed`. An approval of an earlier commit, or one followed by a request for changes, does not count. To confirm that a whole file is right without changing it, a reviewer comments `/reviewed locales/<language>/<surface>/<file>` on any pull request or issue. It applies to the file as it is on `main` at that moment, once, and only for a reviewer listed for that language. To become a reviewer, open an issue saying which language you would like to look after.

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

`python3 tools/l10n translate` runs the panel on whatever is missing or out of date. Add `--dry-run` to list the work without calling a model. It exits 0 when everything was done, 2 when it published part of the work (some messages failed, or the run stopped at the cap) and 1 when nothing could run. `models.json` names each model:

```json
{ "name": "proposer-a", "provider": "anthropic", "model": "<model id>", "role": "proposer",
  "secret": "ANTHROPIC_API_KEY", "effort": "medium", "input_usd_per_mtok": 4, "output_usd_per_mtok": 20,
  "max_output_tokens": 32000 }
```

- `role` is `proposer`, `judge` or `back-translator`. The back-translator is optional, and the judge does the back-translation when there is none. Proposers must come from different companies, and the judge and back-translator from one no proposer uses. A command-line tool counts as its company's, so Claude Code is Anthropic's.
- `provider` is `anthropic`, `openai` (Responses API), `deepseek` or `google`. A new provider needs an adapter in `tools/l10n/providers.py`.
- `secret` names the environment variable that holds the key, and always ends in `_API_KEY`. The translate workflow passes each key by name, so a model with a new key also needs a line in the Translate step of `.github/workflows/translate.yml`.
- `input_usd_per_mtok` and `output_usd_per_mtok` are required: they are the API prices in US dollars per million tokens, and the cap is worked out from them. `max_output_tokens` (default 32000) bounds each answer, and with the prompt's length it gives the most one call can cost.

`panel` sets how the panel works: `proposers` (how many take part), `debate_rounds` (0 to 3; 0 skips the argument), `back_translation` (true or false), `low_score` (scores at or below it are listed for people to look at first), and `batch_chars` and `batch_items`, which split a large file into requests of at most that many characters of English and that many messages. `budget.run_cap_usd` caps one run: before each call the tool adds the most that call could cost to what the run has spent, and stops rather than go over. The cap is per run; set a monthly limit in each provider's console.

### Running the panel on your own machine

A maintainer can run the whole pipeline locally, with no model keys or GitHub App in the repository:

```sh
scripts/local.sh doctor                 # what is installed, and how each CLI is signed in
scripts/local.sh translate --locale ar  # run the panel and open a pull request
scripts/local.sh translate --from origin/some-branch  # with English that is not merged yet
scripts/local.sh translate --pr 12      # add the translations to pull request 12
scripts/local.sh record                 # after merges: records, status and credits
scripts/local.sh protect                # rules for main, once, and again after the App exists
```

`translate` passes `--local`, so a model whose entry has a `"local"` block runs through that command-line tool: `claude-code` is Claude Code and `codex` is the Codex CLI. The tool asks each one how it is signed in before the run. Claude Code signed in with a Claude subscription, and Codex signed in with ChatGPT, count nothing against `run_cap_usd`. Claude Code signed in with an API key is billed, so its calls count at the API prices, and Codex is only ever run with a ChatGPT sign-in. The command-line tools run with no tools of their own, in an empty folder, and with none of your keys or tokens in their environment. A model with no `"local"` block still uses its API key, read from the environment or from `.env.local`, which git ignores. As in CI, the tool and `models.json` always come from `main`.

`record` replays every merge and `/reviewed` comment since the last run, which `meta/.recorded.json` names, reading pull requests and reviews with your `gh` sign-in. It puts the result on one pull request from `local/records`, and each run replaces it.

The pull requests these commands open change `meta/`. The check allows that only when a maintainer named in the `L10N_MAINTAINERS` repository variable opened them, and `protect` sets the variable. `protect` also requires one approval on `main` from someone other than the last pusher, so another maintainer approves a local run, or a repository admin merges it past the rule. Once the translations App exists, run `protect` again: it lets the App push records to `main` and merge its own generated pull requests, and keeps `l10n/` branches for the App alone.

A pull request that changes English, which is rare here, also brings `status.json` up to date: run `python3 tools/l10n status --write` and commit what it writes.

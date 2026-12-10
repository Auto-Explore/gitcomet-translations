# Translations policy

This policy covers this repository only. The [GitComet AI policy](https://github.com/Auto-Explore/GitComet/blob/dev/AI_POLICY.md) still governs code everywhere, and it is unchanged: a human reviews every code change before it merges. Translations work differently because eight languages of text cannot be read line by line before every release, and because every translated surface tells its readers that the text came from AI.

## Machine translations

- **The translation tool may write translations.** `tools/l10n translate` produces translations with the panel of models named in `models.json`: two proposers from different providers and an independent judge.
- **They merge when the check passes.** A pull request that contains only English mirrored from an owning repository, where a maintainer already approved it, and the tool's output for it merges once `l10n check` passes. The translations GitHub App merges it, pinned to the commit that passed, and leaves anything else in it for a maintainer. Nobody has to read every translated line first.
- **They are always marked.** Every message the tool writes carries `origin: ai` until a person edits or reviews it, and the record behind it keeps the judge's scores. Low scores are listed in each language's pinned issue so people look there first.
- **They never overwrite people.** Text a person has edited or reviewed is kept, and so is a person's change the records have not caught up with yet. When its English changes, it is flagged `stale` for a person to decide: in interface text the tool writes its suggestion beside it as a comment, and a stale page is listed in the tool's pull request.

## Human changes

- **A person's change needs a person's approval.** A pull request that changes a translation, the glossary or a language's `instructions.md` merges only after a maintainer or a reviewer listed for that language in `locales.json` approves its last commit. The approval marks as `reviewed` only what that pull request changed.
- **AI help is allowed, and still yours.** You may use any tool to help you write a correction. You are responsible for it as if you had typed it, and the [Contributor License Agreement](CONTRIBUTING.md#contributor-license-agreement) applies to it unchanged. Say in the pull request if a tool wrote most of it.
- **Metadata is the tool's job.** People never edit `meta/`, `status.json` or the `origin` lines. The check rejects a pull request that edits `meta/`, unless the translations App or a maintainer named in the `L10N_MAINTAINERS` variable opened it, and one whose `status.json` does not match the records.

## Disclosure

Every translated surface says that its text was translated from English using AI and may contain mistakes, and links to the English original, to the report form and to the file here. Once people have tuned or reviewed a language, the wording follows its tier in `status.json`, and it always still says that the text came from AI.

## What is never translated

Licences, contributor agreements, policies and legal documents stay in English. They are not a surface in `surfaces.json`, so the tool never sees them, and the check fails if one appears under `source/` or `locales/`.

## Model keys and cost

Model keys are secrets of this repository only; no product repository holds one. The translate workflow starts only from a sync pull request opened by an owning repository or from a maintainer, never from a community pull request, and gives the tool the model keys it names and nothing else.

`budget.run_cap_usd` in `models.json` caps each run, not each month: before every call the tool adds the most that call could cost to what the run has spent, and stops rather than go over. Nothing in this repository adds runs up, so the monthly limit is the one set in each provider's console, and every provider whose key is here must have one. Runs on a maintainer's own Claude or ChatGPT subscription count nothing against the cap, and only once the tool has checked that the command-line tool is signed in with that subscription and not with an API key.

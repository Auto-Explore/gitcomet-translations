# Translations policy

This policy covers this repository only. The [GitComet AI policy](https://github.com/Auto-Explore/GitComet/blob/dev/AI_POLICY.md) still governs code everywhere, and it is unchanged: a human reviews every code change before it merges. Translations work differently because eight languages of text cannot be read line by line before every release, and because every translated surface tells its readers that the text came from AI.

## Machine translations

- **The translation tool may write translations.** `tools/l10n translate` produces translations with the panel of models named in `models.json`: two proposers from different providers and an independent judge.
- **They merge when the check passes.** A pull request that contains only English mirrored from an owning repository and the tool's translations of it may merge once `l10n check` passes and a maintainer has approved the English. Nobody has to read every translated line first.
- **They are always marked.** Every message the tool writes carries `origin: ai` until a person edits or reviews it, and the record behind it keeps the judge's scores. Low scores are listed in each language's pinned issue so people look there first.
- **They never overwrite people.** Text a person has edited or reviewed is kept. When its English changes, it is flagged `stale` and the tool's suggestion is shown beside it, for a person to decide.

## Human changes

- **A person's change needs a person's approval.** A pull request that changes a translation, the glossary or a language's `instructions.md` merges only after a maintainer or a reviewer listed for that language in `locales.json` approves it.
- **AI help is allowed, and still yours.** You may use any tool to help you write a correction. You are responsible for it as if you had typed it, and the [Contributor License Agreement](CONTRIBUTING.md#contributor-license-agreement) applies to it unchanged. Say in the pull request if a tool wrote most of it.
- **Metadata is the tool's job.** People never edit `meta/`, `status.json` or the `origin` lines. The check rejects a pull request that does.

## Disclosure

Every translated surface says that its text was translated from English using AI and may contain mistakes, and links to the English original, to the report form and to the file here. Once people have tuned or reviewed a language, the wording follows its tier in `status.json`, and it always still says that the text came from AI.

## What is never translated

Licences, contributor agreements, policies and legal documents stay in English. They are not a surface in `surfaces.json`, so the tool never sees them, and the check fails if one appears under `source/` or `locales/`.

## Model keys and cost

Model keys are secrets of this repository only; no product repository holds one. The translate workflow starts only from a sync pull request opened by an owning repository or from a maintainer, never from a community pull request, and stops at the monthly cap set in `models.json`.

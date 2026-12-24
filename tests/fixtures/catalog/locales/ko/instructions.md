# Korean (ko): instructions for translators and models

These notes apply to every surface. A change here needs approval from a Korean reviewer or another native speaker. Text still marked `ai` is retranslated afterwards.

- **Politeness.** Write sentences in the formal polite style (합니다체): 저장했습니다, 확인하십시오. Labels, buttons and menu items are short noun phrases: 저장, 변경 사항 푸시.
- **Git words.** Follow `glossary/terms.json`, which uses Git's own Korean translation: 커밋, 브랜치, 병합, 리베이스, 스태시, 저장소, 작업 폴더. Where the glossary has no entry, keep the English word.
- **Spacing.** Follow standard Korean word spacing. Put a space between Korean and Latin words where Korean spacing would.
- **Particles.** A particle after a placeholder or an English word must not depend on how the word ends. Use forms that work either way, such as (으)로 and 을(를), or rephrase.
- **Punctuation.** Use ASCII punctuation. No full stop on labels and buttons.
- **Names in the apps.** GitComet's menus, buttons and settings are in English until the apps are translated. Pages keep these names in English, in the same bold type.
- **Worktrees.** 작업 폴더 is the working tree. The linked worktrees of `git worktree` stay `worktree`, in Latin script.

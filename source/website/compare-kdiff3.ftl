### KDiff3 comparison: https://gitcomet.dev/compare/kdiff3/

# KDiff3 comparison: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
compare-kdiff3-page = KDiff3 alternative for git mergetool | GitComet
    .description = GitComet accepts KDiff3's own command-line arguments, so it can replace it as your git mergetool and difftool without changing any scripts or Git config.
    .og-title = GitComet vs KDiff3
    .og-description = Manual line alignment, three-way merging and assisted resolution — with KDiff3-compatible arguments, so existing setups keep working.
    .breadcrumb = GitComet vs KDiff3

# KDiff3 comparison: the small label above the heading.
compare-kdiff3-kicker = Compare

# KDiff3 comparison: the page heading.
compare-kdiff3-heading = GitComet vs KDiff3

# KDiff3 comparison: the introduction under the heading.
compare-kdiff3-intro = KDiff3 has been the dependable three-way merge tool for twenty years, and its manual line alignment is still the feature other tools quietly lack. GitComet keeps that, accepts KDiff3's own arguments, and resolves the obvious conflicts before you arrive.

# KDiff3 comparison: text.
compare-kdiff3-swap = Swap it in

# KDiff3 comparison: text.
compare-kdiff3-how-resolution-works = How resolution works

## Swap

# KDiff3 comparison, Swap section: the small label above the section heading.
compare-kdiff3-swap-kicker = Swap

# KDiff3 comparison, Swap section: the section heading.
compare-kdiff3-swap-title = Nothing else has to change

# KDiff3 comparison, Swap section: the introduction.
compare-kdiff3-swap-lead = GitComet accepts the KDiff3 and Meld invocation forms — the <code>--L1</code>, <code>--L2</code> and <code>--L3</code> label flags, <code>-o</code> and <code>--output</code>, and positional paths. Scripts and Git configuration that call KDiff3 keep working when GitComet is the binary behind them.

# KDiff3 comparison, Swap section: the title above a block of commands, and what its Copy button copies.
compare-kdiff3-swap-register-git = Register with Git
    .copy = mergetool setup command

# KDiff3 comparison, Swap section: a note.
compare-kdiff3-swap-note = This writes both a headless and a graphical entry with <code>guiDefault</code> set to <code>auto</code>, so Git opens the window when you have a display and falls back to the algorithm when you do not. It is idempotent, it backs up any value it replaces, and <code>gitcomet uninstall</code> puts your previous configuration back.

## Kept

# KDiff3 comparison, Kept section: the small label above the section heading.
compare-kdiff3-kept-kicker = Kept

# KDiff3 comparison, Kept section: the section heading.
compare-kdiff3-kept-title = What carries over from KDiff3

# KDiff3 comparison, Kept section: a link.
compare-kdiff3-kept-watch-gitcomet-resolve-merge = Watch GitComet resolve a merge, with a written walkthrough.

# KDiff3 comparison, Kept section: a card, its title and its text.
compare-kdiff3-kept-manual-line-alignment = Manual line alignment
    .body = <kbd>Ctrl</kbd>+<kbd>Y</kbd> aligns the lines you select, for when automatic alignment misreads a large move. <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd> clears them. This is KDiff3's manual diff help, and it is the reason people still reach for KDiff3.

# KDiff3 comparison, Kept section: a card, its title and its text.
compare-kdiff3-kept-three-columns-overview = Three columns and an overview
    .body = Base, local and remote side by side with an overview column down the edge showing where the unresolved work is — the layout KDiff3 established.

# KDiff3 comparison, Kept section: a card, its title and its text.
compare-kdiff3-kept-split-join-conflicts = Split and join conflicts
    .body = Break one conflict into two where unrelated edits were grouped, or join neighbours that should be decided together.

## Added

# KDiff3 comparison, Added section: the small label above the section heading.
compare-kdiff3-added-kicker = Added

# KDiff3 comparison, Added section: the section heading.
compare-kdiff3-added-title = What is different

# KDiff3 comparison, Added section: a card, its title and its text.
compare-kdiff3-added-starts-partly-done = It starts partly done
    .body = Identical sides, changes on only one side, and whitespace-only differences are resolved when the file opens. A large conflict can also be split into line-level pieces that then merge cleanly. Everything else is left for you.

# KDiff3 comparison, Added section: a card, its title and its text.
compare-kdiff3-added-syntax-highlighting = Syntax highlighting
    .body = Programming, configuration and markup languages, in all three source columns and in the editable resolved output.

# KDiff3 comparison, Added section: a card, its title and its text.
compare-kdiff3-added-undo-across-session = Undo across the session
    .body = The whole resolution has an undo and redo history, not just the text field you are in.

# KDiff3 comparison, Added section: a card, its title and its text.
compare-kdiff3-added-not-just-text-conflicts = Not just text conflicts
    .body = Binary conflicts, keep-or-delete conflicts and add/add conflicts with no common ancestor each get a view built for that decision.

# KDiff3 comparison, Added section: a card, its title and its text.
compare-kdiff3-added-full-git-client-behind = A full Git client behind it
    .body = It is also a complete Git GUI — history, staging, rebase, blame — if you want one. <a href="/features/">What else it does</a>.

# KDiff3 comparison, Added section: a card, its title and its text.
compare-kdiff3-added-tested-against-libgit2 = Tested against libgit2
    .body = The merge engine runs against 212 distinct merge cases, largely ported from libgit2's own corpus, plus parity jobs against Git's merge test suites on every change.

# KDiff3 comparison, Added section: a note.
compare-kdiff3-added-note = KDiff3 remains free software, is packaged everywhere, and has two decades of proven behaviour behind it. If it works for you, there is no urgent reason to change.

## FAQ

# KDiff3 comparison, FAQ section: the section heading.
compare-kdiff3-faq-title = Questions about replacing KDiff3

# KDiff3 comparison: the section heading.
compare-kdiff3-try-title = Point Git at it and see.

# KDiff3 comparison: text.
compare-kdiff3-try-gitcomet-uninstall-puts-everything = <code>gitcomet uninstall</code> puts everything back exactly as it was.

## Questions

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
compare-kdiff3-question-can-gitcomet-replace-kdiff3 = Can GitComet replace KDiff3 as my git mergetool?
    .answer = Yes. Running gitcomet setup registers it as both your mergetool and difftool, in graphical and headless variants, choosing between them based on whether a display is available. It also accepts KDiff3 invocation forms including the L1, L2 and L3 label flags and the output flags, so existing scripts and Git configuration keep working unchanged.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
compare-kdiff3-question-does-gitcomet-have-kdiff3 = Does GitComet have KDiff3 manual alignment?
    .answer = Yes. Select the lines that belong together and press Ctrl-Y to align them by hand, the same manual diff help KDiff3 provides. Ctrl-Shift-Y clears all manual alignments.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
compare-kdiff3-question-what-does-gitcomet-add = What does GitComet add over KDiff3?
    .answer = It resolves the unambiguous conflicts when the file opens rather than presenting every one of them, has syntax highlighting for programming, configuration and markup languages, an editable resolved-output pane, and undo and redo across the whole resolution session.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
compare-kdiff3-question-can-gitcomet-merge-without = Can GitComet merge without a graphical session?
    .answer = Yes. gitcomet mergetool with the --auto flag resolves what it safely can and exits 0 when the file came out clean and 1 when conflict markers remain, which makes it usable from scripts and CI.

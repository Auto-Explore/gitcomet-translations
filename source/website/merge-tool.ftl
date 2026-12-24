### Merge tool page: https://gitcomet.dev/merge-tool/

# Merge tool page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
merge-tool-page = Git merge tool and difftool | GitComet
    .description = A three-way merge tool that resolves the obvious conflicts for you, and a drop-in replacement for KDiff3 and Meld as your git mergetool and git difftool.
    .og-title = The GitComet merge tool
    .og-description = Assisted three-way conflict resolution, manual line alignment, and a drop-in git mergetool and difftool that also runs headless in CI.
    .breadcrumb = Merge tool

# Merge tool page: the page heading.
merge-tool-heading = A Git merge tool for the conflicts that need you

# Merge tool page: the introduction under the heading.
merge-tool-intro = Whitespace moved. One side changed and the other did not. The same edit arrived twice. GitComet resolves those the moment the file opens, and leaves you the ones that actually need a decision.

# Merge tool page: text.
merge-tool-use-as-mergetool = Use it as your mergetool

# Merge tool page: text.
merge-tool-how-resolution-works = How resolution works

# Merge tool page: a name for screen readers.
merge-tool-shot-merge-conflict-demonstration-label = Merge conflict demonstration

## Resolution

# Merge tool page, Resolution section: the small label above the section heading.
merge-tool-resolver-kicker = Resolution

# Merge tool page, Resolution section: the section heading.
merge-tool-resolver-title = Assisted, not automatic

# Merge tool page, Resolution section: the introduction.
merge-tool-resolver-lead = When a conflicted file opens, GitComet applies a small set of rules to it. Each one only fires where the outcome is unambiguous, so the resolutions it makes are the ones you would have made yourself.

# Merge tool page, Resolution section: a card, its title and its text.
merge-tool-resolver-identical-sides = Identical sides
    .body = Both branches made the same change. There is nothing to choose between.

# Merge tool page, Resolution section: a card, its title and its text.
merge-tool-resolver-only-one-side-changed = Only one side changed
    .body = One branch still matches the common ancestor and the other moved. The change is the answer, whichever side it came from.

# Merge tool page, Resolution section: a card, its title and its text.
merge-tool-resolver-split-into-smaller-chunks = Split into smaller chunks
    .body = A large conflict is broken into line-level pieces, and the pieces that no longer conflict are merged.

# Merge tool page, Resolution section: a note.
merge-tool-resolver-note = Everything else stays open and waiting for you.

## Controls

# Merge tool page, Controls section: the small label above the section heading.
merge-tool-controls-kicker = Controls

# Merge tool page, Controls section: the section heading.
merge-tool-controls-title = Then you decide the rest

# Merge tool page, Controls section: a card, its title and its text.
merge-tool-controls-three-columns-output = Three columns and an output
    .body = Base, local, and remote side by side, with the resolved result in an editable pane below. The rows line up, so you are comparing the same line across all three. A two-way view is one toggle away.

# Merge tool page, Controls section: a card, its title and its text.
merge-tool-controls-pick-side-both = Pick a side, or both
    .body = <kbd>A</kbd>, <kbd>B</kbd>, <kbd>C</kbd>, and <kbd>D</kbd> take the base, ours, theirs, or both. Apply one choice to every remaining conflict at once, or undo a single decision with the session's own undo history.

# Merge tool page, Controls section: a card, its title and its text.
merge-tool-controls-jump-what-unresolved = Jump to what is unresolved
    .body = <kbd>Shift</kbd>+<kbd>F2</kbd> and <kbd>Shift</kbd>+<kbd>F3</kbd> skip past everything already settled. An overview column down the side shows where the remaining work is.

# Merge tool page, Controls section: a card, its title and its text.
merge-tool-controls-align-lines-by-hand = Align lines by hand
    .body = When the automatic alignment misreads a large move, select the lines that belong together and press <kbd>Ctrl</kbd>+<kbd>Y</kbd> — the same manual diff help KDiff3 offers. Clear all alignments with <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd>.

# Merge tool page, Controls section: a card, its title and its text.
merge-tool-controls-split-join-conflicts = Split and join conflicts
    .body = Break one conflict into two where the tool grouped unrelated edits together, or join a conflict with its neighbour when they should be decided as one.

# Merge tool page, Controls section: a card, its title and its text.
merge-tool-controls-not-just-text = Not just text
    .body = Binary conflicts, keep-or-delete conflicts, and add/add conflicts with no common ancestor each get a view built for that decision rather than a wall of markers.

## Setup

# Merge tool page, Setup section: the small label above the section heading.
merge-tool-setup-kicker = Setup

# Merge tool page, Setup section: the section heading.
merge-tool-setup-title = Drop-in for KDiff3 and Meld

# Merge tool page, Setup section: the introduction.
merge-tool-setup-lead = One command registers GitComet as both your <code>git mergetool</code> and your <code>git difftool</code>. It writes a headless entry and a graphical entry, and sets <code>guiDefault</code> to <code>auto</code>, so Git picks the window when you have a display and the algorithm when you do not.

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
merge-tool-setup-configure-git = Configure Git
    .copy = mergetool setup command

# Merge tool page, Setup section: a note.
merge-tool-setup-note = Add <code>--local</code> to configure only the current repository, or <code>--dry-run</code> to print the commands without applying them. Setup is idempotent, and it backs up any values it replaces.

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
merge-tool-setup-undo = Undo it
    .copy = mergetool uninstall command

# Merge tool page, Setup section: a note.
merge-tool-setup-note-2 = Uninstall restores your previous configuration, and leaves any setting you changed yourself alone.

# Merge tool page, Setup section: a card, its title and its text.
merge-tool-setup-existing-scripts-keep-working = Existing scripts keep working
    .body = GitComet accepts the KDiff3 and Meld argument forms — the <code>--L1</code>, <code>--L2</code>, and <code>--L3</code> label flags, <code>-o</code> and <code>--output</code>, and positional paths.

# Merge tool page, Setup section: a card, its title and its text.
merge-tool-setup-works-without-display = Works without a display
    .body = <code>gitcomet mergetool --auto</code> resolves what it safely can and exits 0 when the file came out clean, 1 when markers remain. Usable from a script or a CI job.

# Merge tool page, Setup section: a card, its title and its text.
merge-tool-setup-configurable-match-team = Configurable to match your team
    .body = Conflict markers in <code>merge</code>, <code>diff3</code>, or <code>zdiff3</code> style, Myers or histogram diffing, and a marker size of your choosing.

## Correctness

# Merge tool page, Correctness section: the small label above the section heading.
merge-tool-correctness-kicker = Correctness

# Merge tool page, Correctness section: the section heading.
merge-tool-correctness-title = A merge tool has to be right

# Merge tool page, Correctness section: the introduction.
merge-tool-correctness-lead = Assisted resolution is only worth having if you can trust it. GitComet's merge engine is tested against 212 distinct merge cases, largely ported from <a class="feature-inline-link" href="https://github.com/libgit2/libgit2" target="_blank" rel="noreferrer noopener">libgit2</a>'s own merge test corpus.

# Merge tool page, Correctness section: a card, its title and its text.
merge-tool-correctness-parity-git = Parity with Git
    .body = Continuous integration runs GitComet's merge output against Git's own merge test suites on every change.

# Merge tool page, Correctness section: a card, its title and its text.
merge-tool-correctness-end-end-tool-tests = End-to-end tool tests
    .body = A separate job drives GitComet through real <code>git mergetool</code> and <code>git difftool</code> invocations.

# Merge tool page, Correctness section: a card, its title and its text.
merge-tool-correctness-regression-corpus = Regression corpus
    .body = The fixture suite runs on every pull request, so a resolution that was correct yesterday stays correct.

## FAQ

# Merge tool page, FAQ section: the section heading.
merge-tool-faq-title = Questions about using it as your merge tool

# Merge tool page: the section heading.
merge-tool-try-title = Set it as your mergetool.

# Merge tool page: text.
merge-tool-try-then-find-out-next = Then find out on the next conflict how many of them you never needed to look at.

## Questions

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
merge-tool-question-can-i-use-gitcomet = Can I use GitComet as my git mergetool?
    .answer = Yes. Running gitcomet setup registers GitComet as both a headless and a GUI mergetool and difftool, with guiDefault set to auto so Git picks the graphical version when a display is available and the headless one otherwise. The command is idempotent and gitcomet uninstall restores your previous configuration.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
merge-tool-question-gitcomet-drop-replacement-kdiff3 = Is GitComet a drop-in replacement for KDiff3 or Meld?
    .answer = Yes. GitComet accepts the KDiff3 and Meld invocation forms, including the L1, L2, and L3 label flags, the output flags, and positional arguments, so existing scripts and Git configurations keep working.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
merge-tool-question-does-merge-tool-resolve = Does the merge tool resolve conflicts automatically?
    .answer = GitComet applies a small set of conservative rules when a conflicted file opens — both sides identical, a change on only one side relative to the common ancestor, and whitespace-only differences — and it can also split a large conflict into smaller line-level chunks that then merge cleanly. Anything it is not confident about is left open for you to decide.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
merge-tool-question-can-gitcomet-merge-without = Can GitComet merge without a graphical session?
    .answer = Yes. The mergetool command has an --auto mode that resolves what it can and exits with status 0 when the file is fully resolved and 1 when conflict markers remain, which makes it usable in scripts and CI.

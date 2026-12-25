### Sourcetree comparison: https://gitcomet.dev/compare/sourcetree/

# Sourcetree comparison: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
compare-sourcetree-page = GitComet vs Sourcetree | Git GUI comparison
    .description = How GitComet compares to Atlassian Sourcetree — Linux support, licensing, staging granularity, and what Sourcetree still does better.
    .og-title = GitComet vs Sourcetree
    .og-description = A free, open source Git GUI that runs on Linux as well as macOS and Windows — compared honestly with Sourcetree.
    .breadcrumb = GitComet vs Sourcetree

# Sourcetree comparison: the small label above the heading.
compare-sourcetree-kicker = Compare

# Sourcetree comparison: the page heading.
compare-sourcetree-heading = GitComet vs Sourcetree

# Sourcetree comparison: the introduction under the heading.
compare-sourcetree-intro = Sourcetree is free, familiar and widely used. It also does not run on Linux, has not changed much in years, and belongs to Atlassian. GitComet is open source, cross-platform and considerably younger.

## Platforms

# Sourcetree comparison, Platforms section: the small label above the section heading.
compare-sourcetree-platforms-kicker = Platforms

# Sourcetree comparison, Platforms section: the section heading.
compare-sourcetree-platforms-title = The difference most people arrive for

# Sourcetree comparison, Platforms section: the introduction.
compare-sourcetree-platforms-lead = Sourcetree runs on macOS and Windows. There has never been a Linux build, and that is the single most common reason developers go looking for something else.

# Sourcetree comparison, Platforms section: a card, its title and its text.
compare-sourcetree-platforms-linux = Linux
    .body = GitComet ships apt, AUR, Gentoo GURU, Nixpkgs, Homebrew, AppImage, .deb and Fedora RPM packages, on x86-64 and ARM64. Wayland with automatic X11 fallback, and WSLg.

# Sourcetree comparison, Platforms section: a card, its title and its text.
compare-sourcetree-platforms-macos = macOS
    .body = A notarized disk image on Apple silicon and Intel, or <code>brew install --cask gitcomet</code>.

# Sourcetree comparison, Platforms section: a card, its title and its text.
compare-sourcetree-platforms-windows = Windows
    .body = A signed MSI and a portable build, on x86-64 and ARM64, plus the Microsoft Store.

## Differences

# Sourcetree comparison, Differences section: the small label above the section heading.
compare-sourcetree-differences-kicker = Differences

# Sourcetree comparison, Differences section: the section heading.
compare-sourcetree-differences-title = Beyond which operating systems they run on

# Sourcetree comparison, Differences section: text.
compare-sourcetree-differences-see-clients-we-did = See the clients we did measure

# Sourcetree comparison, Differences section: a link.
compare-sourcetree-differences-watch-selected-lines-become = Watch selected lines become focused commits.

# Sourcetree comparison, Differences section: a card, its title and its text.
compare-sourcetree-differences-open-source = Open source
    .body = GitComet is AGPL-3.0 and developed in the open, so you can read exactly what it does with your repository. Sourcetree is proprietary.

# Sourcetree comparison, Differences section: a card, its title and its text.
compare-sourcetree-differences-no-account = No account
    .body = GitComet has no sign-in. Sourcetree asks you to authenticate with an Atlassian account on first run.

# Sourcetree comparison, Differences section: a card, its title and its text.
compare-sourcetree-differences-staging-granularity = Staging granularity
    .body = GitComet stages by file, by hunk, or by individual line straight from the diff gutter, which is the part of the workflow most people spend their time in.

# Sourcetree comparison, Differences section: a card, its title and its text.
compare-sourcetree-differences-assisted-conflict-resolution = Assisted conflict resolution
    .body = GitComet resolves the unambiguous conflicts when a file opens and leaves the rest, with a three-way view and manual line alignment. <a href="/merge-tool/">How that works</a>.

# Sourcetree comparison, Differences section: a card, its title and its text.
compare-sourcetree-differences-doubles-as-mergetool = Doubles as your mergetool
    .body = One command registers GitComet as <code>git mergetool</code> and <code>git difftool</code>, in a graphical or a headless mode, so it works from the terminal too.

# Sourcetree comparison, Differences section: a card, its title and its text.
compare-sourcetree-differences-maturity = Maturity
    .body = Sourcetree has years of polish and a large body of documentation and tutorials behind it. GitComet is under active development, and its interface changes between releases.

# Sourcetree comparison, Differences section: a note.
compare-sourcetree-differences-note = <strong>No benchmark comparison is offered here.</strong> The measurements published on this site were taken on Linux, where Sourcetree does not run, so there is no like-for-like number to quote. Anyone claiming one has not measured it.

## FAQ

# Sourcetree comparison, FAQ section: the section heading.
compare-sourcetree-faq-title = Questions about switching from Sourcetree

# Sourcetree comparison: the section heading.
compare-sourcetree-try-title = Especially if you have moved to Linux.

# Sourcetree comparison: text.
compare-sourcetree-try-migration-gitcomet-most-often = That is the migration GitComet is most often the answer to.

## Questions

# Sourcetree comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
compare-sourcetree-question-there-sourcetree-linux = Is there a Sourcetree for Linux?
    .answer = No. Atlassian has never shipped a Linux build of Sourcetree; it runs on macOS and Windows only. GitComet runs on Linux, macOS and Windows, on both x86-64 and ARM64, which is the most common reason people look for a Sourcetree alternative.

# Sourcetree comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
compare-sourcetree-question-gitcomet-free-replacement-sourcetree = Is GitComet a free replacement for Sourcetree?
    .answer = The GitComet open source edition is free for personal and commercial use under the AGPL-3.0. Sourcetree is free to download but proprietary and tied to an Atlassian account. GitComet requires no account.

# Sourcetree comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
compare-sourcetree-question-has-gitcomet-been-benchmarked = Has GitComet been benchmarked against Sourcetree?
    .answer = No. The published benchmark was run on Linux, and Sourcetree has no Linux build, so there is no comparable measurement. The benchmark on this site covers ten clients that do run on Linux.

# Sourcetree comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
compare-sourcetree-question-can-gitcomet-do-interactive = Can GitComet do interactive rebase like Sourcetree?
    .answer = Yes. GitComet has an interactive rebase editor where commits are reordered by dragging, with pick, reword, squash, fixup and drop, plus git-style autosquash of fixup and squash commits.

### Git GUIs on Linux page: https://gitcomet.dev/best-git-gui-for-linux/

# Git GUIs on Linux page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
linux-page = Best Git GUI for Linux in 2026, measured | GitComet
    .description = Which is the best Git GUI for Linux? Ten clients timed opening the Chromium repository: which finished, which crashed, and the memory each used.
    .og-title = The best Git GUI for Linux, measured
    .og-description = Ten Git GUI clients timed opening the Chromium repository on Linux. Three did not finish.
    .breadcrumb = Git GUIs on Linux

# Git GUIs on Linux page: the page heading.
linux-heading = The best Git GUI for Linux, measured

# Git GUIs on Linux page: the introduction under the heading.
linux-intro = In April 2026 GitComet and GitFiend tied for the shortest time to browsable history on our Chromium checkout. For the current GitComet test, <a class="feature-inline-link" href="/compare/#benchmark">see the measured runs and repeat the benchmark</a>.

## Results

# Git GUIs on Linux page, Results section: the small label above the section heading.
linux-results-kicker = Results

# Git GUIs on Linux page, Results section: the section heading.
linux-results-title = Ten clients, one repository

# Git GUIs on Linux page, Results section: the introduction.
linux-results-lead = Every client was given the same local clone on the same machine and timed from launch until history could be browsed. Peak memory was recorded over the same window.

# Git GUIs on Linux page, Results section: a note.
linux-results-note = These timings apply to the versions shown. Test the work you do most often, including switching branches and <a class="feature-inline-link" href="/git-gui-for-large-repositories/">reviewing large diffs</a>.

## Reading it

# Git GUIs on Linux page, Reading it section: the small label above the section heading.
linux-reading-kicker = Reading it

# Git GUIs on Linux page, Reading it section: the section heading.
linux-reading-title = Choosing a Linux client for your workflow

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
linux-reading-repository-size = Repository size
    .body = A million-commit repository tests history browsing. A checkout with many untracked files can make status updates the slower part of a daily workflow.

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
linux-reading-memory = Memory
    .body = Megit peaked at 14.4 GB and SmartGit at 4.8 GB in this test. Check how much memory is left with your editor, build tools and browser open.

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
linux-reading-incomplete-runs = Incomplete runs
    .body = gitg, ungit and guitar crashed in this test. We have no timing for these versions on a smaller checkout.

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
linux-reading-pull-requests-issues = Pull requests and issues
    .body = The free GitComet edition covers local Git work. <a href="/pro/#review">GitComet Pro</a> adds review on six forges and issue workflows on GitHub, GitLab, Gitea and Forgejo. <a href="/compare/gitkraken/">Compare GitKraken’s Jira integration</a>.

## Why

# Git GUIs on Linux page, Why section: the small label above the section heading.
linux-why-fast-kicker = Why

# Git GUIs on Linux page, Why section: the section heading.
linux-why-fast-title = Where GitComet's numbers come from

# Git GUIs on Linux page, Why section: a card, its title and its text.
linux-why-fast-reads-git-directly = It reads Git directly
    .body = Repositories are read with <a class="feature-inline-link" href="https://github.com/GitoxideLabs/gitoxide" target="_blank" rel="noreferrer noopener">gitoxide</a> in Rust. GitComet also uses the Git executable installed on your system.

# Git GUIs on Linux page, Why section: a card, its title and its text.
linux-why-fast-renders-gpu = It renders on the GPU
    .body = The GPU draws the interface. GitComet renders the visible rows of the history list as you scroll.

# Git GUIs on Linux page, Why section: a card, its title and its text.
linux-why-fast-streams = It streams
    .body = History loads in pages and renders while the walk is still running, so the window is usable before the repository has been fully read.

## FAQ

# Git GUIs on Linux page, FAQ section: the section heading.
linux-faq-title = Questions about Git GUIs on Linux

# Git GUIs on Linux page: the section heading.
linux-try-title = apt, RPM, AUR, GURU, Nix, Homebrew or AppImage.

# Git GUIs on Linux page: text.
linux-try-x86-64-arm64-under = On x86-64 and ARM64, under Wayland or X11.

## Questions

# Git GUIs on Linux page, Questions section: a question and its answer. Plain text, because search engines read it too.
linux-question-which-git-gui-clients = Which Git GUI clients actually run on Linux?
    .answer = More than most roundups suggest. The ten measured here all have Linux builds: GitComet, GitFiend, SourceGit, SmartGit, GitKraken, Megit, Gittyup, gitg, ungit and guitar. Sourcetree and Fork do not have Linux builds at all.

# Git GUIs on Linux page, Questions section: a question and its answer. Plain text, because search engines read it too.
linux-question-which-git-guis-opened = Which Git GUIs opened Chromium fastest in your Linux comparison?
    .answer = In the April 2026 Linux test GitComet v0.1.6 and GitFiend v0.45.3 both opened the Chromium repository in about a second. SourceGit took about three and a half seconds. SmartGit, GitKraken, Megit and Gittyup took eighteen seconds or more, and gitg, ungit and guitar did not finish.

# Git GUIs on Linux page, Questions section: a question and its answer. Plain text, because search engines read it too.
linux-question-how-do-i-install = How do I install a Git GUI on Linux?
    .answer = GitComet is packaged for apt on Debian and Ubuntu, the AUR on Arch, Gentoo GURU, Nixpkgs, Homebrew, and as an AppImage, .deb or Fedora RPM, on both x86-64 and ARM64. It runs under Wayland with an automatic X11 fallback, and under WSLg.

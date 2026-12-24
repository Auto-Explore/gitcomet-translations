### Download page: https://gitcomet.dev/download/

# Download page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
download-page = Download GitComet for Linux, macOS and Windows
    .description = Install GitComet from the Microsoft Store, Homebrew, apt, AUR, Gentoo GURU, Nix, AppImage, Fedora RPM or a signed installer — on x86-64 and ARM64.
    .og-title = Download GitComet
    .og-description = Signed Windows installers, a notarized macOS disk image, and apt, AUR, GURU, Nix, Homebrew, AppImage and Fedora RPM packages for Linux.
    .breadcrumb = Download

## Requirements

# Download page, Requirements section: the small label above the section heading.
download-requirements-kicker = Requirements

# Download page, Requirements section: the section heading.
download-requirements-title = What you need before installing

# Download page, Requirements section: a card, its title and its text.
download-requirements-git-2-53-newer = Git 2.53 or newer
    .body = GitComet uses your existing Git installation. Global Settings → Executables shows the detected version and path. Older Git versions show an update notice and disable features such as repository maintenance.

# Download page, Requirements section: a card, its title and its text.
download-requirements-desktop-session = A desktop session
    .body = GitComet is a desktop application. On Linux it prefers Wayland and falls back to X11 automatically, and it runs under WSLg.

# Download page, Requirements section: a card, its title and its text.
download-requirements-no-account-required = No account required
    .body = The desktop workflow runs locally. Git LFS and git-annex commands need their respective executables. Manual Linux downloads may need <a class="feature-inline-link" href="https://docs.gitcomet.dev/installation/linux/">GUI runtime libraries</a>.

# Download page, Requirements section: a note.
download-requirements-note = Windows installers are signed with Azure Trusted Signing; the macOS disk image is notarized. Every release is built and published from CI — see the <a class="feature-inline-link" href="/changelog/">changelog</a> for what is in each one.

## FAQ

# Download page, FAQ section: the section heading.
download-faq-title = Questions about installing

# Download page: the section heading.
download-try-title = Open a repository you already use.

# Download page: text.
download-try-follow-first-commit-guide = Follow the <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/">first commit guide</a> or <a class="feature-inline-link" href="/compare/github-desktop/">switch from GitHub Desktop</a> without cloning again.

# Download page: text.
download-try-use-as-mergetool = Use it as your mergetool

## Questions

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
download-question-gitcomet-free-download = Is GitComet free to download?
    .answer = Yes. The open source edition is free for personal and commercial use under the AGPL-3.0. There is no account to create and no restriction on private repositories.

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
download-question-which-architectures-supported = Which architectures are supported?
    .answer = Both x86-64 and ARM64 on all three operating systems. That includes Apple silicon, Windows on ARM, and ARM64 Linux.

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
download-question-do-i-need-git = Do I need Git installed as well?
    .answer = Yes. GitComet requires a local Git installation of version 2.53 or newer. Global Settings → Executables shows the detected version and lets you choose a specific Git executable. Older Git versions show an update notice and disable features that need newer Git.

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
download-question-downloads-signed = Are the downloads signed?
    .answer = Yes. Windows installers are signed with Azure Trusted Signing and verified in CI, and the macOS disk image is notarized by Apple.

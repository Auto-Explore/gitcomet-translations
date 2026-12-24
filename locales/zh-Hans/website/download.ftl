# Download page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
download-page = 下载适用于 Linux、macOS 和 Windows 的 GitComet
    .description = 从 Microsoft Store、Homebrew、apt、AUR、Gentoo GURU、Nix、AppImage、Fedora RPM 或经过签名的安装程序安装 GitComet，支持 x86-64 和 ARM64。
    .og-title = 下载 GitComet
    .og-description = 经过签名的 Windows 安装程序、经过公证的 macOS 磁盘映像，以及适用于 Linux 的 apt、AUR、GURU、Nix、Homebrew、AppImage 和 Fedora RPM 软件包。
    .breadcrumb = 下载

# Download page, Requirements section: the small label above the section heading.
# origin: ai
download-requirements-kicker = 系统要求

# Download page, Requirements section: the section heading.
# origin: ai
download-requirements-title = 安装前需要准备什么

# Download page, Requirements section: a card, its title and its text.
# origin: ai
download-requirements-git-2-53-newer = Git 2.53 或更高版本
    .body = GitComet 使用你已安装的 Git。Global Settings → Executables 会显示检测到的版本和路径。较旧的 Git 版本会显示更新提示，并停用仓库维护等功能。

# Download page, Requirements section: a card, its title and its text.
# origin: ai
download-requirements-desktop-session = 桌面会话
    .body = GitComet 是桌面应用程序。在 Linux 上，它优先使用 Wayland，并在需要时自动改用 X11，也可以在 WSLg 中运行。

# Download page, Requirements section: a card, its title and its text.
# origin: ai
download-requirements-no-account-required = 无需账户
    .body = 桌面工作流在本地运行。Git LFS 和 git-annex 命令需要各自的可执行文件。手动下载 Linux 版时，可能需要安装<a class="feature-inline-link" href="https://docs.gitcomet.dev/installation/linux/">图形界面运行库</a>。

# Download page, Requirements section: a note.
# origin: ai
download-requirements-note = Windows 安装程序使用 Azure Trusted Signing 签名，macOS 磁盘映像经过公证。每个版本都由 CI 构建和发布，各版本的内容请参阅<a class="feature-inline-link" href="/changelog/">更新日志</a>。

# Download page, FAQ section: the section heading.
# origin: ai
download-faq-title = 关于安装的问题

# Download page: the section heading.
# origin: ai
download-try-title = 打开一个你已经在用的仓库。

# Download page: text.
# origin: ai
download-try-follow-first-commit-guide = 按照<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/">第一次提交指南</a>操作，或者<a class="feature-inline-link" href="/compare/github-desktop/">从 GitHub Desktop 切换过来</a>，都不必重新克隆。

# Download page: text.
# origin: ai
download-try-use-as-mergetool = 把它用作你的 mergetool

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
download-question-gitcomet-free-download = GitComet 可以免费下载吗？
    .answer = 可以。开源版采用 AGPL-3.0 许可证，个人和商业用途均免费。无需创建账户，对私有仓库也没有限制。

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
download-question-which-architectures-supported = 支持哪些处理器架构？
    .answer = 三种操作系统都支持 x86-64 和 ARM64，包括 Apple 芯片、Windows on ARM 和 ARM64 Linux。

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
download-question-do-i-need-git = 我还需要安装 Git 吗？
    .answer = 需要。GitComet 要求本地安装 Git 2.53 或更高版本。Global Settings → Executables 会显示检测到的版本，你也可以在那里选择特定的 Git 可执行文件。较旧的 Git 版本会显示更新提示，并停用需要新版 Git 的功能。

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
download-question-downloads-signed = 下载的文件有签名吗？
    .answer = 有。Windows 安装程序使用 Azure Trusted Signing 签名并在 CI 中验证，macOS 磁盘映像经过 Apple 公证。

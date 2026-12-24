# Git GUIs on Linux page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
linux-page = 2026 年 Linux 上最好的 Git GUI（实测） | GitComet
    .description = 哪款是 Linux 上最好的 Git GUI？我们测量了十款客户端打开 Chromium 仓库的时间：哪些完成了，哪些崩溃了，各用了多少内存。
    .og-title = Linux 上最好的 Git GUI（实测）
    .og-description = 十款 Git GUI 客户端在 Linux 上打开 Chromium 仓库的计时结果，其中三款没有完成。
    .breadcrumb = Linux 上的 Git GUI

# Git GUIs on Linux page: the page heading.
# origin: ai
linux-heading = Linux 上最好的 Git GUI（实测）

# Git GUIs on Linux page: the introduction under the heading.
# origin: ai
linux-intro = 2026 年 4 月，在我们的 Chromium 仓库上，GitComet 和 GitFiend 并列用时最短，最快显示可浏览的历史。关于最新的 GitComet 测试，请<a class="feature-inline-link" href="/compare/#benchmark">查看测量结果并自行重复基准测试</a>。

# Git GUIs on Linux page, Results section: the small label above the section heading.
# origin: ai
linux-results-kicker = 结果

# Git GUIs on Linux page, Results section: the section heading.
# origin: ai
linux-results-title = 十款客户端，同一个仓库

# Git GUIs on Linux page, Results section: the introduction.
# origin: ai
linux-results-lead = 每款客户端都在同一台电脑上打开同一个本地克隆，从启动计时到可以浏览历史为止，并在同一时段记录内存峰值。

# Git GUIs on Linux page, Results section: a note.
# origin: ai
linux-results-note = 这些时间仅适用于表中所列版本。请测试你最常做的工作，包括切换分支和<a class="feature-inline-link" href="/git-gui-for-large-repositories/">评审大型差异</a>。

# Git GUIs on Linux page, Reading it section: the small label above the section heading.
# origin: ai
linux-reading-kicker = 如何解读

# Git GUIs on Linux page, Reading it section: the section heading.
# origin: ai
linux-reading-title = 根据你的工作流选择 Linux 客户端

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
# origin: ai
linux-reading-repository-size = 仓库大小
    .body = 百万级提交的仓库考验的是历史浏览。如果本地仓库中有大量未跟踪的文件，日常工作流中较慢的部分可能是状态更新。

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
# origin: ai
linux-reading-memory = 内存
    .body = 在这次测试中，Megit 的内存峰值为 14.4 GB，SmartGit 为 4.8 GB。请看看在编辑器、构建工具和浏览器都打开时，还剩多少内存。

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
# origin: ai
linux-reading-incomplete-runs = 未完成的运行
    .body = gitg、ungit 和 guitar 在这次测试中崩溃。我们没有这些版本在较小仓库上的计时。

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
# origin: ai
linux-reading-pull-requests-issues = 拉取请求和议题
    .body = 免费的 GitComet 版本涵盖本地 Git 工作。<a href="/pro/#review">GitComet Pro</a> 增加了六个代码托管平台上的评审，以及 GitHub、GitLab、Gitea 和 Forgejo 上的议题工作流。<a href="/compare/gitkraken/">对比 GitKraken 的 Jira 集成</a>。

# Git GUIs on Linux page, Why section: the small label above the section heading.
# origin: ai
linux-why-fast-kicker = 原因

# Git GUIs on Linux page, Why section: the section heading.
# origin: ai
linux-why-fast-title = GitComet 的数字从何而来

# Git GUIs on Linux page, Why section: a card, its title and its text.
# origin: ai
linux-why-fast-reads-git-directly = 直接读取 Git 数据
    .body = 仓库由 Rust 编写的 <a class="feature-inline-link" href="https://github.com/GitoxideLabs/gitoxide" target="_blank" rel="noreferrer noopener">gitoxide</a> 读取。GitComet 也会使用你系统中安装的 Git 可执行文件。

# Git GUIs on Linux page, Why section: a card, its title and its text.
# origin: ai
linux-why-fast-renders-gpu = 用 GPU 渲染
    .body = 界面由 GPU 绘制。滚动时，GitComet 只渲染历史列表中可见的行。

# Git GUIs on Linux page, Why section: a card, its title and its text.
# origin: ai
linux-why-fast-streams = 流式加载
    .body = 历史分页加载，并在遍历仍在进行时就开始渲染，因此在整个仓库读完之前，窗口就已经可以使用。

# Git GUIs on Linux page, FAQ section: the section heading.
# origin: ai
linux-faq-title = 关于 Linux 上 Git GUI 的问题

# Git GUIs on Linux page: the section heading.
# origin: ai
linux-try-title = apt、RPM、AUR、GURU、Nix、Homebrew 或 AppImage。

# Git GUIs on Linux page: text.
# origin: ai
linux-try-x86-64-arm64-under = 支持 x86-64 和 ARM64，可在 Wayland 或 X11 下运行。

# Git GUIs on Linux page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
linux-question-which-git-gui-clients = 哪些 Git GUI 客户端真的能在 Linux 上运行？
    .answer = 比大多数盘点文章说的要多。这里测量的十款都有 Linux 版本：GitComet、GitFiend、SourceGit、SmartGit、GitKraken、Megit、Gittyup、gitg、ungit 和 guitar。Sourcetree 和 Fork 则完全没有 Linux 版本。

# Git GUIs on Linux page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
linux-question-which-git-guis-opened = 在你们的 Linux 对比中，哪些 Git GUI 打开 Chromium 最快？
    .answer = 在 2026 年 4 月的 Linux 测试中，GitComet v0.1.6 和 GitFiend v0.45.3 都在大约一秒内打开了 Chromium 仓库。SourceGit 用了大约三秒半。SmartGit、GitKraken、Megit 和 Gittyup 用了十八秒或更久，gitg、ungit 和 guitar 没有完成。

# Git GUIs on Linux page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
linux-question-how-do-i-install = 如何在 Linux 上安装 Git GUI？
    .answer = GitComet 提供适用于 Debian 和 Ubuntu 的 apt 软件包、Arch 的 AUR、Gentoo GURU、Nixpkgs 和 Homebrew，以及 AppImage、.deb 和 Fedora RPM，均支持 x86-64 和 ARM64。它在 Wayland 下运行，需要时自动改用 X11，也支持 WSLg。

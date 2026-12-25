# GitKraken comparison: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-gitkraken-page = GitComet 与 GitKraken 对比 | 开源 Git GUI 对比
    .description = 对比 GitComet 免费版和 Pro 与 GitKraken Desktop 在私有仓库、拉取请求评审、Jira、合并工具和 Linux 性能方面的表现。
    .og-title = GitComet 与 GitKraken
    .og-description = 在 Chromium 仓库上测得的打开时间和内存占用，以及两者在许可证、价格和平台支持方面的差别。
    .breadcrumb = GitComet 与 GitKraken

# GitKraken comparison: the small label above the heading.
# origin: ai
compare-gitkraken-kicker = 对比

# GitKraken comparison: the page heading.
# origin: ai
compare-gitkraken-heading = GitComet 与 GitKraken 对比

# GitKraken comparison: the introduction under the heading.
# origin: ai
compare-gitkraken-intro = 在私有仓库上做本地工作，请选择免费的 GitComet 客户端；要在六种代码托管平台上评审，请选择 GitComet Pro。如果你在处理提交的同时管理 Jira 议题，请在下方对比 GitKraken 的集成。

# GitKraken comparison, Measured section: the small label above the section heading.
# origin: ai
compare-gitkraken-speed-kicker = 实测

# GitKraken comparison, Measured section: the section heading.
# origin: ai
compare-gitkraken-speed-title = GitComet 和 GitKraken 在 Chromium 仓库上的表现

# GitKraken comparison, Measured section: the introduction.
# origin: ai
compare-gitkraken-speed-lead = 在我们 2026 年 4 月的 Linux 测试中，GitComet v0.1.6 大约一秒后即可浏览 Chromium 历史，GitKraken v11.10.0 则需要 25 秒。GitFiend 也在大约一秒内打开。

# GitKraken comparison, Measured section: a note.
# $version: a version, such as v0.3.4.
# origin: ai
compare-gitkraken-speed-note = 这些是存档的结果。我们<a class="feature-inline-link" href="/compare/#benchmark">对 GitComet { $version } 的新测试</a>测量的是加载历史和工作区状态的时间，并附有全部样本和一个脚本。

# GitKraken comparison, Differences section: the small label above the section heading.
# origin: ai
compare-gitkraken-differences-kicker = 差别

# GitKraken comparison, Differences section: the section heading.
# origin: ai
compare-gitkraken-differences-title = 两者在构建方式上有何不同

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-licensing = 许可证
    .body = GitComet 的开源版采用 AGPL-3.0 许可证，个人和商业使用均免费，无需账户。GitKraken 是专有软件，提供免费版和付费套餐。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-local-git-connected-features = 本地 Git 与联网功能
    .body = GitComet 的免费版使用你的本地仓库和 Git 远程仓库。<a href="/pro/">GitComet Pro</a> 增加了与代码托管平台的直接连接，用于拉取请求、议题和工作流运行。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-implementation = 实现
    .body = GitComet 使用 Rust、gitoxide 和 GPU 渲染的界面。要评估性能，请<a href="/git-gui-for-large-repositories/">在你自己的仓库上查看历史、状态和差异</a>。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-as-merge-tool = 作为合并工具
    .body = 只需一条命令，GitComet 就能注册为你的 <code>git mergetool</code> 和 <code>git difftool</code>，并接受 KDiff3 和 Meld 的参数，因此在它自己的窗口之外也能使用。<a href="/merge-tool/">了解其工作原理</a>。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-platforms = 平台
    .body = 两者都支持 Linux、macOS 和 Windows。GitComet 还为这三个平台提供原生 ARM64 构建，安装方式包括 apt、AUR、Gentoo GURU、Nixpkgs、Homebrew、AppImage、Fedora RPM 和 Microsoft Store。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-release-history = 发布历史
    .body = 查看<a href="/changelog/">免费版更新日志</a>和 <a href="/pro/changelog/">Pro 更新日志</a>，了解哪个版本包含你需要的功能。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-large-files = 大文件
    .body = GitComet 支持 Git LFS 的下载、锁定和跟踪，以及 git-annex 的内容传输和特殊远程仓库。这些属于开源版的功能，使用你已安装的 <code>git-lfs</code> 或 <code>git-annex</code>。<a href="/features/#repository">查看仓库功能</a>。

# GitKraken comparison, Connected workflows section: the small label above the section heading.
# origin: ai
compare-gitkraken-choose-kicker = 联网工作流

# GitKraken comparison, Connected workflows section: the section heading.
# origin: ai
compare-gitkraken-choose-title = 哪款客户端适合你的评审和议题工作流？

# GitKraken comparison, Connected workflows section: a card, its title and its text.
# origin: ai
compare-gitkraken-choose-review-pull-requests = 评审拉取请求
    .body = <a href="https://help.gitkraken.com/gitkraken-desktop/pull-requests/">GitKraken Desktop</a> 和 <a href="/pro/#review">GitComet Pro</a> 都支持拉取请求。GitComet Pro 可连接 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 和 Forgejo。各服务器的具体限制请查看<a href="/pro/self-hosted-pull-request-review/">自托管评审指南</a>。

# GitKraken comparison, Connected workflows section: a card, its title and its text.
# origin: ai
compare-gitkraken-choose-work-issues = 处理议题
    .body = GitKraken 提供 <a href="https://help.gitkraken.com/gitkraken-desktop/jira/">Jira 集成</a>。在 GitComet Pro 中，你可以通过 <a href="https://docs.gitcomet.dev/gitcomet-pro/explore/#issues">Explore</a> 在 GitHub、GitLab、Gitea 和 Forgejo 上创建、评论和更新议题。

# GitKraken comparison, Connected workflows section: a note.
# origin: ai
compare-gitkraken-choose-note = <a class="feature-inline-link" href="/pro/#pricing">对比 GitComet Pro 许可证</a>或<a class="feature-inline-link" href="/download/">下载免费的本地客户端</a>。

# GitKraken comparison, FAQ section: the section heading.
# origin: ai
compare-gitkraken-faq-title = 关于从 GitKraken 切换的问题

# GitKraken comparison: the section heading.
# origin: ai
compare-gitkraken-try-title = 在那个很慢的仓库上试试它。

# GitKraken comparison: text.
# origin: ai
compare-gitkraken-try-installing-takes-minute-does = 安装只需一分钟，而且除非你要求，否则不会改动你的 Git 配置。

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-gitcomet-free-alternative-gitkraken = GitComet 是 GitKraken 的免费替代品吗？
    .answer = 是的。GitComet 开源版采用 AGPL-3.0 许可证，个人和商业使用均免费，无需账户，对私有仓库也没有限制。付费的 GitComet Pro 增加了拉取请求评审和代码托管平台集成，但核心客户端是免费的。

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-gitcomet-faster-than-gitkraken = GitComet 比 GitKraken 快吗？
    .answer = 在我们 2026 年 4 月的 Linux 对比中，GitComet v0.1.6 大约一秒即可浏览 Chromium 历史，GitKraken v11.10.0 则需要 25 秒。该结果只适用于这些版本和那个本地仓库。

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-can-i-review-pull = 我可以在 GitComet 中评审拉取请求和处理议题吗？
    .answer = 可以，在 GitComet Pro 中。它可连接 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 和 Forgejo 进行评审。Pro 还支持 GitHub、GitLab、Gitea 和 Forgejo 上的仓库议题。免费版负责本地 Git 工作。

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-does-gitcomet-run-same = GitComet 能在与 GitKraken 相同的平台上运行吗？
    .answer = 两者都能在 Linux、macOS 和 Windows 上运行。GitComet 还为这三个平台提供原生 ARM64 构建，并通过 apt、AUR、Gentoo GURU、Nixpkgs、Homebrew、AppImage、Fedora RPM 软件包、Microsoft Store 和 GitHub Releases 分发。

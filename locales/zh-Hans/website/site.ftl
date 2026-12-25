# The browser title and the description for search engines of a page that has none of its own.
# origin: ai
site-page = GitComet | 适用于 Linux、macOS 和 Windows 的快速开源 Git GUI
    .description = GitComet 是一款用 Rust 编写的快速开源 Git GUI，提供强大的差异对比和合并工具，适用于 Linux、macOS 和 Windows。

# The description of the picture shown when a page is shared, and of the one for GitComet Pro. The words in the picture are English.
# origin: ai
site-social-image =
    .free = GitComet 0.3.0 的提交历史，旁边是英文标语“Every change. In clear view.”
    .pro = GitComet Pro 的拉取请求评审界面，旁边是英文标语“Review every pull request from your desktop”和金色的 PRO 徽章。

# For search engines: what GitComet needs.
# origin: ai
site-requirements = Git 2.53 或更高版本

# A note at the top of every translated page. English pages do not show it.
# origin: ai
site-translated = 本页由 AI 从英文翻译而来，可能存在错误。

# In that note: a link to the same page in English.
# origin: ai
site-translated-original = 英文原文

# In that note: a link to a form for reporting a mistake.
# origin: ai
site-translated-report = 报告翻译问题

# In that note: a link to the text of this page on GitHub, where anyone can suggest a better translation.
# origin: ai
site-translated-edit = 在 GitHub 上编辑

# In that note: its name for screen readers.
# origin: ai
site-translated-label = 关于本翻译

# After a link to a page that exists only in English.
# origin: ai
site-in-english = 英文

# The name of the language menu for screen readers.
# origin: ai
site-languages = 语言

# A link for keyboard users, before everything else on the page.
# origin: ai
site-skip = 跳到正文

# The name of the logo link for screen readers.
# origin: ai
site-brand = GitComet 首页
    .logo = GitComet 徽标

# The name of the main menu for screen readers.
# origin: ai
site-menu = 主菜单

# Main menu and footer.
# origin: ai
site-features = 功能

# Main menu and footer.
# origin: ai
site-videos = 视频

# Main menu and footer: the page about resolving merge conflicts.
# origin: ai
site-merge-tool = 合并工具

# Main menu and footer: the page that compares GitComet with other Git clients.
# origin: ai
site-compare = 对比

# Main menu on phones: the installers for computers.
# origin: ai
site-desktop-downloads = 桌面版下载

# Main menu and footer.
# origin: ai
site-changelog = 更新日志

# Main menu: the documentation.
# origin: ai
site-docs = 文档

# Main menu: the account pages for GitComet Pro.
# origin: ai
site-pro-portal = Pro 门户

# A small label before the headline.
# origin: ai
banner-badge = 新

# The headline.
# origin: ai
banner-headline = GitComet Pro 现已发布

# The link after the headline, and its short form on phones.
# origin: ai
banner-link = 了解 GitComet Pro
    .short = 了解

# The breadcrumb's name for screen readers.
# origin: ai
site-breadcrumb = 面包屑导航

# The first step of a breadcrumb: the home page.
# origin: ai
site-home = 首页

# The small label above a list of questions.
# origin: ai
site-faq = 常见问题

# A button: get the installer.
# origin: ai
site-download = 下载

# A button and a page heading: get the installer.
# origin: ai
site-download-gitcomet = 下载 GitComet

# The same button once the site knows the reader's operating system.
# origin: ai
site-download-for =
    .windows = 下载 Windows 版
    .linux = 下载 Linux 版
    .macos = 下载 macOS 版

# A button.
# origin: ai
site-view-on-github = 在 GitHub 上查看

# A button.
# origin: ai
site-see-all-features = 查看全部功能

# A button to the page that compares GitComet with other Git clients.
# origin: ai
site-all-comparisons = 全部对比

# A button to the prices.
# origin: ai
site-get-pro = 获取 GitComet Pro

# A button.
# origin: ai
site-see-merge-tool = 了解合并工具

# A button to the page about Git clients on Linux.
# origin: ai
site-linux-clients = Linux 上的 Git GUI 客户端

# A link to a video.
# origin: ai
site-watch-on-youtube = 在 YouTube 上观看 ↗

# In place of a video, in a browser that cannot play it.
# $url: the address of the video file.
# origin: ai
player-unsupported = 你的浏览器不支持嵌入式视频。<a href="{ $url }">下载这段 GitComet 功能视频</a>。

# The button that starts a video.
# origin: ai
player-watch = 观看视频

# The same button for screen readers.
# $name: the name of the video.
# origin: ai
player-watch-label = 观看视频：{ $name }

# A link under a video, to its own page.
# origin: ai
player-walkthrough = 观看视频和图文步骤

# The title of the written steps under a video.
# origin: ai
player-steps = 视频中的步骤

# The name of a row of pictures for screen readers.
# $label: what the pictures show.
# $count: how many pictures there are.
# origin: ai
pictures-label = { $label }，共 { $count } 张图片

# The block's name for screen readers.
# $what: what the block is, such as “Homebrew install command”.
# origin: ai
commands-label = GitComet：{ $what }

# What the block is, when it has only a title.
# $title: the block's title, such as “Fedora RPM · x64”.
# origin: ai
commands-default = { $title } 命令

# The button.
# origin: ai
commands-copy = 复制

# The button's name for screen readers.
# $what: what it copies, such as “Homebrew install command”.
# origin: ai
commands-copy-label = 复制 { $what }

# The table's name for screen readers.
# origin: ai
benchmark-label = 基准测试结果，可滚动

# The table's caption.
# $repository: the name of a repository, such as Chromium.
# $platform: an operating system and its version.
# $hardware: a processor and an amount of memory.
# $date: a year and month, such as 2026-04.
# origin: ai
benchmark-caption = 在 { $platform }（{ $hardware }）上打开 { $repository } 仓库所用的时间和内存峰值。于 { $date } 使用表中所列版本测得。

# A column heading: the name of a Git client.
# origin: ai
benchmark-client = 客户端

# A column heading.
# origin: ai
benchmark-version = 版本

# A column heading.
# origin: ai
benchmark-time = 打开用时

# A column heading.
# origin: ai
benchmark-memory = 内存

# In the table, in place of a time or an amount of memory: the program crashed.
# origin: ai
benchmark-crashed = 崩溃

# In the table: a program that needs a second program, which builds an index.
# $memory: an amount of memory, such as 2.5GB.
# $indexer: an amount of memory, such as 1.5GB.
# origin: ai
benchmark-with-indexer = { $memory } + 索引器 { $indexer }

# The small label above the section heading.
# origin: ai
newsletter-kicker = 新闻简报

# The section heading.
# origin: ai
newsletter-title = 随时了解 GitComet 动态

# The introduction.
# origin: ai
newsletter-lead = 在邮箱中接收 GitComet 新闻简报、产品更新和偶尔的活动信息。

# The form's name for screen readers.
# origin: ai
newsletter-gitcomet-newsletter-label = GitComet 新闻简报

# The label of a field.
# origin: ai
newsletter-email-address = 电子邮箱地址

# An example inside that field while it is empty.
# origin: ai
newsletter-example-com = you@example.com

# The button.
# origin: ai
newsletter-subscribe = 订阅

# The label of a second field, shown after someone subscribed.
# origin: ai
newsletter-comments-feedback-questions-optional = 评论、反馈或问题（可选）

# The button beside that second field.
# origin: ai
newsletter-send-feedback = 发送反馈

# Under the form. AutoExplore Oy is the company's name.
# origin: ai
newsletter-by-subscribing-agree-receive = 订阅即表示你同意接收 AutoExplore Oy 发送的这些邮件。你可以随时<a class="feature-inline-link" href="mailto:gitcomet@gitcomet.dev?subject=Unsubscribe%20from%20GitComet%20emails">发邮件给我们</a>退订。<a class="feature-inline-link" href="/privacy/#email-updates-and-support">隐私政策</a>。

# In place of the form's answer when the browser runs no scripts.
# origin: ai
newsletter-enable-javascript-subscribe-using = 请启用 JavaScript 以使用此表单订阅。

# The prompt's name for screen readers.
# origin: ai
cookies-label = Cookie 偏好设置

# The question.
# origin: ai
cookies-question = 允许使用分析 Cookie 吗？

# A link after the question, to the part of the privacy policy about cookies.
# origin: ai
cookies-policy = Cookie 政策

# A button.
# origin: ai
cookies-reject = 拒绝

# A button.
# origin: ai
cookies-accept = 接受

# A button that closes the prompt without an answer.
# origin: ai
cookies-close = 关闭

# The name of the footer's links for screen readers.
# origin: ai
footer-links = 页脚链接

# Who makes GitComet.
# origin: ai
footer-about = GitComet 由 AutoExplore 开发。这家公司致力于打造工具，帮助软件团队更快地交付高质量软件。

# Beside a Finnish flag.
# origin: ai
footer-made-in = 芬兰制造

# Under the company's name.
# origin: ai
footer-copyright = Copyright &copy; 2026 AutoExplore Oy。<br />保留所有权利。

# The Microsoft Store badge, and its link for screen readers. The badge itself is English.
# origin: ai
footer-store = 从 Microsoft Store 获取 GitComet
    .badge = 从 Microsoft Store 获取

# A column of links.
# origin: ai
footer-product = 产品

# A column of links.
# origin: ai
footer-community = 社区

# A column of links.
# origin: ai
footer-legal = 法律信息

# A link to the page about Git clients on Linux.
# origin: ai
footer-linux = Linux 上的 Git GUI

# A link to the changelog of GitComet Pro.
# origin: ai
footer-pro-changelog = Pro 更新日志

# A link to the account pages for GitComet Pro.
# origin: ai
footer-pro-portal = GitComet Pro 门户

# A link to the performance measurements.
# origin: ai
footer-benchmarks = 基准测试

# A link to the newsletter form.
# origin: ai
footer-newsletter = 新闻简报

# A link to the video channel.
# origin: ai
footer-youtube = YouTube 视频

# A link to the discussions on GitHub.
# origin: ai
footer-discussions = 讨论

# A link to the page where people support the open source edition with money.
# origin: ai
footer-sponsor = 赞助开源版

# A link to the page about the launch of GitComet Pro.
# origin: ai
footer-pro-launch = GitComet Pro 发布

# A link to a discount page.
# origin: ai
footer-pro-holidays = Pro 节日优惠

# A link to pictures and texts for journalists.
# origin: ai
footer-press = 媒体资料包

# A link to a legal document.
# origin: ai
footer-terms = 服务条款

# A link to a legal document.
# origin: ai
footer-privacy = 隐私政策

# A link to a legal document.
# origin: ai
footer-security = 安全

# A link to a legal document: the companies that process data for us.
# origin: ai
footer-subprocessors = 子处理方

# A link to a legal document.
# origin: ai
footer-accessibility = 无障碍

# A link to the licence of the open source edition.
# origin: ai
footer-licence = 许可证

# The bottom row.
# origin: ai
footer-cookies = 我们使用 Cookie 分析网站流量。<a href="/privacy/" class="site-footer-link">阅读我们的隐私政策</a>

# A button in the bottom row.
# origin: ai
footer-cookie-settings = Cookie 设置

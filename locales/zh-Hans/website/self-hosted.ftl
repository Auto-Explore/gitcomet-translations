# Self-hosted review page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
self-hosted-page = 自托管拉取请求评审 | GitComet Pro
    .description = 在桌面上评审 GitHub Enterprise Server、GitLab Self-Managed、Azure DevOps Server、Bitbucket Data Center、Gitea 和 Forgejo 上的拉取请求。
    .breadcrumb = 自托管评审

# Self-hosted review page: the page heading.
# origin: ai
self-hosted-heading = 在你自己的 Git 服务器上评审拉取请求

# Self-hosted review page: the introduction under the heading.
# origin: ai
self-hosted-intro = GitComet Pro 让你的电脑直接连接六种自托管 Git 平台。阅读差异、在某一行上评论并提交评审。在 GitLab 上，可以在同一个工作空间中打开合并请求。

# Self-hosted review page: a button.
# origin: ai
self-hosted-watch-review = 观看评审过程

# Self-hosted review page: a button.
# origin: ai
self-hosted-compare-pro-licences = 对比 Pro 许可证

# Self-hosted review page, Compatibility section: the small label above the section heading.
# origin: ai
self-hosted-hosts-kicker = 兼容性

# Self-hosted review page, Compatibility section: the section heading.
# origin: ai
self-hosted-hosts-title = 可以连接哪些自托管服务？

# Self-hosted review page, Compatibility section: the introduction.
# origin: ai
self-hosted-hosts-lead = 请在<a class="feature-inline-link" href="https://docs.gitcomet.dev/gitcomet-pro/forge-support-matrix/">代码托管平台支持矩阵</a>中查看你的服务器版本、项目设置和权限。可用的评审结论、草稿处理方式和合并控件因平台而异。

# Self-hosted review page, Setup section: the small label above the section heading.
# origin: ai
self-hosted-connect-kicker = 设置

# Self-hosted review page, Setup section: the section heading.
# origin: ai
self-hosted-connect-title = 从现有的克隆到第一次评审

# Self-hosted review page, Setup section: the introduction.
# origin: ai
self-hosted-connect-lead = <a class="feature-inline-link" href="/pro/#get-started">安装并激活单独的 Pro 客户端</a>。在能够访问服务器的电脑上打开你平时使用的本地仓库。

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-connect-host = 1. 连接代码托管平台
    .body = 在 Global Settings 中打开 Forge connections，选择 Create connection。选择平台类型，选择 Use a token，然后按照适用于你的服务的<a href="https://docs.gitcomet.dev/gitcomet-pro/forge-connections/">令牌和服务器网址指南</a>操作。

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-approve-one-repository = 2. 批准一个仓库
    .body = 打开该连接的 Repository access 并选择项目。在 <a href="https://docs.gitcomet.dev/gitcomet-pro/explore/">Explore</a> 中打开它的拉取请求。如果列表为空，请检查项目是否已批准以及筛选条件。

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-submit-review = 3. 提交评审
    .body = 打开一个请求并选择 Review。边看边标记文件，添加评论，然后选择 Finish review。<a href="https://docs.gitcomet.dev/gitcomet-pro/review/">提交可用的评审结论</a>。合并是单独的一步，合并前请检查流水线和分支规则。

# Self-hosted review page, Setup section: a note.
# origin: ai
self-hosted-connect-note = 如果缺少某个操作，请检查<a class="feature-inline-link" href="/pro/changelog/">你的客户端版本</a>、令牌权限和服务器支持情况。了解 <a class="feature-inline-link" href="/pro/#privacy">Pro 如何处理评审数据</a>。

# Self-hosted review page, Questions section: the heading above the questions.
# origin: ai
self-hosted-questions-title = 关于自托管评审的问题

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-my-self-hosted = 我自托管的 Git 服务必须能从公网访问吗？
    .answer = 不必。GitComet Pro 直接从你的电脑向代码托管平台发送请求，你的电脑只需能访问该服务器，例如通过 VPN。单独的 GitComet 账户服务负责许可证激活和定期检查。

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-connecting-forge-give = 连接代码托管平台后，GitComet Pro 就能访问每个仓库吗？
    .answer = 不能。你需要在每台设备上逐个批准仓库。代码托管平台仍会应用账户权限、令牌范围和项目规则。Git 获取和推送继续使用你现有的 Git 身份验证方式。

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-where-do-forge-tokens = 代码托管平台的令牌和评审评论会去哪里？
    .answer = 代码托管平台的凭据保存在操作系统的钥匙串中。已发布的评论、批准和合并操作直接发送到代码托管平台。启用可选的 AI 功能后，AI 请求会发送给你选择的服务商。

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-gitcomet-pro-licence-required = 评审需要 GitComet Pro 许可证吗？
    .answer = 需要。要在 GitComet 中评审和提交拉取请求，需要该许可证。免费桌面版可以浏览本地分支、比较更改并解决合并冲突。

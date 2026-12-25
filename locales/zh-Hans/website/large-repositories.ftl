# Large repositories page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
large-repositories-page = 适用于大型仓库和 monorepo 的 Git GUI | GitComet
    .description = 看看 GitComet 如何加载 Chromium 历史、筛选提交和评审大型差异。在你自己的 monorepo 上比较启动、状态刷新和内存占用。
    .breadcrumb = 大型仓库

# Large repositories page: the page heading.
# origin: ai
large-repositories-heading = 适用于大型仓库和 monorepo 的 Git GUI

# Large repositories page: the introduction under the heading.
# origin: ai
large-repositories-intro = GitComet 分页加载历史，因此在后台工作继续进行时，你就可以开始浏览最新的提交。把提交图筛选到某个分支、作者或文件，只评审你需要的更改。

# Large repositories page: a button.
# origin: ai
large-repositories-watch-history-search = 观看历史搜索

# Large repositories page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
large-repositories-chromium-kicker = Chromium · { $date }

# Large repositories page: the section heading.
# $seconds: a measured time in seconds, such as 1.05.
# origin: ai
large-repositories-chromium-title = 在 Linux 上 { $seconds } 秒即可显示历史和状态

# Large repositories page: the introduction.
# $version: a version, such as v0.3.4.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# $count: how many runs were measured.
# $seconds: a measured time in seconds, such as 1.05.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
large-repositories-chromium-lead = GitComet { $version } 打开了一个包含 { $commits } 个提交和 { $files } 个已跟踪条目的 Chromium 本地仓库。在 { $count } 次热缓存启动中，时间中位数为 { $seconds } 秒，就绪时常驻内存的中位数为 { $residentGiB } GiB。<a class="feature-inline-link" href="/compare/#benchmark">查看硬件、原始样本和基准测试脚本</a>。

# Large repositories page: the caption of a screenshot.
# origin: ai
large-repositories-chromium-filtering-commit-graph-caption = 在示例仓库中按作者筛选提交图。

# Large repositories page, On your machine section: the small label above the section heading.
# origin: ai
large-repositories-evaluate-kicker = 在你的电脑上

# Large repositories page, On your machine section: the section heading.
# origin: ai
large-repositories-evaluate-title = 测试工作流中真正耗时的部分

# Large repositories page, On your machine section: the introduction.
# origin: ai
large-repositories-evaluate-lead = 在每个 Git 客户端中使用同一个本地仓库和分支。先从干净的工作区开始，然后带上你平时的本地更改再测一次。首次启动和重复启动请分开记录。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-find-older-commit = 查找较早的提交
    .body = 选一处你记得的更改，按提交标题或 SHA 前缀搜索。然后<a href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history">按文件筛选历史</a>，一路追溯到它的作者。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-refresh-working-tree = 刷新工作区
    .body = 编辑一个已跟踪的文件，然后回到客户端，看看它什么时候显示为已修改。在一次典型的构建之后重复测试，让生成的文件和未跟踪的路径也成为测试的一部分。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-review-large-diff = 评审大型差异
    .body = 在每个客户端中选择同一个涉及多个文件的提交，打开其中最大的文本文件，在文件之间切换，并比较各自的<a href="/features/#review">差异视图</a>。第一页历史加载得快，并不能说明这一步的表现。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-separate-work-progress = 分开正在进行的工作
    .body = 在<a href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees">链接的工作区</a>中打开第二个分支进行评审，未完成的编辑仍留在第一个工作区中。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-check-memory-over-time = 观察内存随时间的变化
    .body = 分别记录历史首次出现时、后台工作结束后以及打开几个大型差异后的进程内存。在两个客户端中使用相同的内存指标。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-include-large-assets = 把大文件也算进去
    .body = 如果你的仓库使用 <a href="/features/#repository">Git LFS 或 git-annex</a>，请确认哪些文件已经在本地。首次远程传输的时间应与查看本地副本的时间分开测量。

# Large repositories page, Questions section: the heading above the questions.
# origin: ai
large-repositories-questions-title = 关于大型 Git 仓库的问题

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-gitcomet-need-entire = GitComet 需要加载完整历史后我才能开始浏览吗？
    .answer = 不需要。GitComet 分页加载历史，第一页准备好时，后台工作可能仍在进行。查找较早的提交或打开大型差异是另外的操作。

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-can-i-narrow-monorepo = 我可以把 monorepo 的范围缩小到只看自己团队的更改吗？
    .answer = 可以按分支、作者或文件筛选历史，也可以搜索提交标题或 SHA 前缀。筛选只改变视图，不会改动你的工作区和分支历史。

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-free-client-support = 免费客户端支持 Git LFS 和 git-annex 吗？
    .answer = 支持。安装相应的命令行工具后，即可在免费客户端中使用 Git LFS 的下载、锁定和跟踪功能，或 git-annex 的传输和特殊远程仓库。

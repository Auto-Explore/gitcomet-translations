# Comparison page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-page = GitComet 与其他 Git GUI 客户端的对比
    .description = 将 GitComet 与 GitHub Desktop、GitKraken、Sourcetree 和 KDiff3 进行对比。查看 Linux 基准测试，并在你自己的电脑上重复 Chromium 测试。
    .og-title = GitComet 与其他 Git 客户端
    .og-description = 对比支持的工作流、评审工具，以及在大型 Git 仓库上测得的性能。
    .breadcrumb = 对比

# Comparison page: the page heading.
# origin: ai
compare-heading = GitComet 与其他 Git 客户端并排对比

# Comparison page: the introduction under the heading.
# origin: ai
compare-intro = 对比桌面平台、Git 工作流和拉取请求工具。了解我们如何用 Chromium 测量 GitComet，以及如何重复这项测试。

# Comparison page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-kicker = Chromium 基准测试 · { $date }

# Comparison page: the section heading.
# origin: ai
compare-benchmark-title = GitComet 打开 Chromium 需要多长时间？

# Comparison page: the introduction.
# $version: a version, such as v0.3.4.
# $seconds: a measured time in seconds, such as 1.05.
# $count: how many runs were measured.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# origin: ai
compare-benchmark-lead = 在 Linux 上的 { $count } 次启动中，GitComet { $version } 加载历史和工作区状态的时间中位数为 <strong>{ $seconds } 秒</strong>。该本地仓库包含 { $commits } 个提交和 { $files } 个已跟踪条目。

# Comparison page: a card, its title and its text.
# origin: ai
compare-benchmark-what-we-timed = 测量了哪段时间
    .body = 从启动 GitComet 进程到它发出 active_repo_ready 信号为止。此时仓库已打开，状态和第一页历史已就绪，前台操作已完成。后台索引可能仍在进行。

# Comparison page: a card, its title and its text.
# $range: the shortest and longest time with its unit.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
compare-benchmark-what-we-measured = 测量结果
    .body = 启动时间为 { $range }。就绪时常驻内存的中位数为 { $residentGiB } GiB。这个 Linux RSS 读数包含常驻的文件映射和共享页面。内存峰值和私有内存可能有所不同。

# Comparison page: a card, its title and its text.
# $cpu: the name of a processor.
# $memoryGiB: a number, such as 125.7.
# $kernel: a version number.
# $git: a version number.
# origin: ai
compare-benchmark-test-machine = 测试机器
    .body = { $cpu }，{ $memoryGiB } GiB 可见内存，Linux { $kernel }，Git { $git }。我们使用 1600 × 1000 的 Xvfb 显示，每次启动都使用全新的 GitComet 配置。

# Comparison page: a note.
# origin: ai
compare-benchmark-note = 我们进行了两批测试，每批启动五次，每批之前都有一次不计入结果的预热。操作系统的文件缓存保持温热。重启后的首次启动、不同的 GPU 或繁忙的工作区都可能改变结果。参阅<a class="feature-inline-link" href="/git-gui-for-large-repositories/">如何评估你自己的仓库</a>。

# Comparison page: text.
# $count: how many runs were measured.
# origin: ai
compare-benchmark-repeat-benchmark-inspect-all = 重复基准测试并查看全部 { $count } 次运行

# Comparison page: text.
# $commit: the full id of a commit, in an address.
# $short: the first characters of that id.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-start-full-local-clone = 先准备一个完整的 <a href="https://chromium.googlesource.com/chromium/src/+/{ $commit }">Chromium 本地克隆（{ $short }）</a>。在 Linux 上安装 GitComet { $version }、Git、Node.js 和 Xvfb。将 <a href="/benchmarks/benchmark-chromium.mjs" download>benchmark-chromium.mjs</a> 下载到一个空的工作目录。把第一条命令中的路径替换为你的本地克隆路径。测试用的检出会共享该克隆的 Git 对象，因此在此期间请保持它完好。

# Comparison page: text.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-run-last-command-twice = 把最后一条命令运行两次。脚本会启动正式发布的桌面客户端（关闭更新检查），并读取它的<a href="https://github.com/Auto-Explore/GitComet/blob/{ $version }/crates/gitcomet-ui-gpui/src/startup_probe.rs">启动探针</a>。活动仓库就绪后，每次运行即退出。我们取十次用时的中位数，并单独取十次 RSS 读数的中位数。

# Comparison page: a name for screen readers.
# origin: ai
compare-benchmark-chromium-launch-measurements-label = Chromium 启动测量结果

# Comparison page: the caption of a table of measurements.
# $version: a version, such as v0.3.4.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-caption = GitComet { $version }，{ $date }

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-batch = 批次

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-run = 运行

# Comparison page: a column heading.
# origin: ai
compare-benchmark-ready-ms = 就绪 (ms)

# Comparison page: a column heading. RSS is resident set size, a measure of memory.
# origin: ai
compare-benchmark-rss-kib = RSS (KiB)

# Comparison page: the small label above the section heading.
# $date: a year and month, such as 2026-04.
# origin: ai
compare-archive-kicker = 存档 · { $date }

# Comparison page: the section heading.
# origin: ai
compare-archive-title = 早前对十款 Linux Git 客户端的测试

# Comparison page: the introduction.
# origin: ai
compare-archive-lead = 2026 年 4 月，我们为每个客户端测量了在同一个 Chromium 克隆上多久可以浏览历史。GitComet 和 GitFiend 并列，约为一秒。三款客户端崩溃了。这些测量使用的版本、终点和内存指标都与上面的测试不同。

# Comparison page, Side by side section: the small label above the section heading.
# origin: ai
compare-per-client-kicker = 逐一对比

# Comparison page, Side by side section: the section heading.
# origin: ai
compare-per-client-title = 与特定客户端的对比

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-github-desktop = GitComet 与 GitHub Desktop
    .body = 在 Linux、部分提交、检出拉取请求以及跨代码托管平台评审方面，应该用哪个应用。

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-gitkraken = GitComet 与 GitKraken
    .body = 最知名的跨平台 Git GUI。两者在速度、许可证以及免费版涵盖内容上的差别。

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-sourcetree = GitComet 与 Sourcetree
    .body = Atlassian 历史悠久的免费客户端，也是从未有过 Linux 版本的那一款。

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-kdiff3 = GitComet 与 KDiff3
    .body = 专门对比合并工具。GitComet 接受 KDiff3 自己的参数，因此无需更改脚本就能取代它。

# Comparison page: the section heading.
# origin: ai
compare-try-title = 自己动手测一测。

# Comparison page: text.
# origin: ai
compare-try-point-at-largest-repository = 用你手头最大的仓库来测试。对你来说，那才是唯一重要的基准测试。

# Comparison page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-page = GitComet 與其他 Git GUI 用戶端的比較
    .description = 將 GitComet 與 GitHub Desktop、GitKraken、Sourcetree 和 KDiff3 進行比較。查看 Linux 效能測試，並在你自己的電腦上重複 Chromium 測試。
    .og-title = GitComet 與其他 Git 用戶端
    .og-description = 比較支援的工作流程、審查工具，以及在大型 Git 版本庫上測得的效能。
    .breadcrumb = 比較

# Comparison page: the page heading.
# origin: ai
compare-heading = GitComet 與其他 Git 用戶端並列比較

# Comparison page: the introduction under the heading.
# origin: ai
compare-intro = 比較桌面平台、Git 工作流程和 pull request 工具。瞭解我們如何用 Chromium 測量 GitComet，以及如何重複這項測試。

# Comparison page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-kicker = Chromium 效能測試 · { $date }

# Comparison page: the section heading.
# origin: ai
compare-benchmark-title = GitComet 開啟 Chromium 需要多長時間？

# Comparison page: the introduction.
# $version: a version, such as v0.3.4.
# $seconds: a measured time in seconds, such as 1.05.
# $count: how many runs were measured.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# origin: ai
compare-benchmark-lead = 在 Linux 上的 { $count } 次啟動中，GitComet { $version } 載入歷史和工作區狀態的時間中位數為 <strong>{ $seconds } 秒</strong>。該本機版本庫包含 { $commits } 個提交和 { $files } 個已追蹤項目。

# Comparison page: a card, its title and its text.
# origin: ai
compare-benchmark-what-we-timed = 測量了哪段時間
    .body = 從啟動 GitComet 處理程序到它發出 active_repo_ready 訊號為止。此時版本庫已開啟，狀態和第一頁歷史已就緒，前景操作已完成。背景索引可能仍在進行。

# Comparison page: a card, its title and its text.
# $range: the shortest and longest time with its unit.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
compare-benchmark-what-we-measured = 測量結果
    .body = 啟動時間為 { $range }。就緒時常駐記憶體的中位數為 { $residentGiB } GiB。這個 Linux RSS 讀數包含常駐的檔案對應和共用頁面。記憶體峰值和私有記憶體可能有所不同。

# Comparison page: a card, its title and its text.
# $cpu: the name of a processor.
# $memoryGiB: a number, such as 125.7.
# $kernel: a version number.
# $git: a version number.
# origin: ai
compare-benchmark-test-machine = 測試機器
    .body = { $cpu }，{ $memoryGiB } GiB 可見記憶體，Linux { $kernel }，Git { $git }。我們使用 1600 × 1000 的 Xvfb 顯示，每次啟動都使用全新的 GitComet 設定檔。

# Comparison page: a note.
# origin: ai
compare-benchmark-note = 我們進行了兩批測試，每批啟動五次，每批之前都有一次不計入結果的暖機。作業系統的檔案快取保持溫熱。重新開機後的首次啟動、不同的 GPU 或繁忙的工作區都可能改變結果。請參閱<a class="feature-inline-link" href="/git-gui-for-large-repositories/">如何評估你自己的版本庫</a>。

# Comparison page: text.
# $count: how many runs were measured.
# origin: ai
compare-benchmark-repeat-benchmark-inspect-all = 重複效能測試並查看全部 { $count } 次執行

# Comparison page: text.
# $commit: the full id of a commit, in an address.
# $short: the first characters of that id.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-start-full-local-clone = 先準備一個完整的 <a href="https://chromium.googlesource.com/chromium/src/+/{ $commit }">Chromium 本機拓製版本庫（{ $short }）</a>。在 Linux 上安裝 GitComet { $version }、Git、Node.js 和 Xvfb。將 <a href="/benchmarks/benchmark-chromium.mjs" download>benchmark-chromium.mjs</a> 下載到一個空的工作目錄。把第一條命令中的路徑換成你的本機拓製版本庫路徑。測試用的簽出會共用該版本庫的 Git 物件，因此在此期間請保持它完好。

# Comparison page: text.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-run-last-command-twice = 把最後一條命令執行兩次。指令碼會啟動正式發布的桌面用戶端（關閉更新檢查），並讀取它的<a href="https://github.com/Auto-Explore/GitComet/blob/{ $version }/crates/gitcomet-ui-gpui/src/startup_probe.rs">啟動探針</a>。作用中的版本庫就緒後，每次執行即結束。我們取十次用時的中位數，並單獨取十次 RSS 讀數的中位數。

# Comparison page: a name for screen readers.
# origin: ai
compare-benchmark-chromium-launch-measurements-label = Chromium 啟動測量結果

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
compare-benchmark-run = 執行

# Comparison page: a column heading.
# origin: ai
compare-benchmark-ready-ms = 就緒 (ms)

# Comparison page: a column heading. RSS is resident set size, a measure of memory.
# origin: ai
compare-benchmark-rss-kib = RSS (KiB)

# Comparison page: the small label above the section heading.
# $date: a year and month, such as 2026-04.
# origin: ai
compare-archive-kicker = 封存 · { $date }

# Comparison page: the section heading.
# origin: ai
compare-archive-title = 早前對十款 Linux Git 用戶端的測試

# Comparison page: the introduction.
# origin: ai
compare-archive-lead = 2026 年 4 月，我們為每個用戶端測量了在同一個 Chromium 拓製版本庫上多久可以瀏覽歷史。GitComet 和 GitFiend 並列，約為一秒。三款用戶端當機了。這些測量使用的版本、終點和記憶體指標都與上面的測試不同。

# Comparison page, Side by side section: the small label above the section heading.
# origin: ai
compare-per-client-kicker = 逐一比較

# Comparison page, Side by side section: the section heading.
# origin: ai
compare-per-client-title = 與特定用戶端的比較

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-github-desktop = GitComet 與 GitHub Desktop
    .body = 在 Linux、部分提交、簽出 pull request 以及跨程式碼託管平台審查方面，應該用哪個應用程式。

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-gitkraken = GitComet 與 GitKraken
    .body = 最知名的跨平台 Git GUI。兩者在速度、授權以及免費版涵蓋內容上的差別。

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-sourcetree = GitComet 與 Sourcetree
    .body = Atlassian 歷史悠久的免費用戶端，也是從未有過 Linux 版本的那一款。

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-kdiff3 = GitComet 與 KDiff3
    .body = 專門比較合併工具。GitComet 接受 KDiff3 自己的參數，因此不必變更指令碼就能取代它。

# Comparison page: the section heading.
# origin: ai
compare-try-title = 自己動手測一測。

# Comparison page: text.
# origin: ai
compare-try-point-at-largest-repository = 用你手邊最大的版本庫來測試。對你來說，那才是唯一重要的效能測試。

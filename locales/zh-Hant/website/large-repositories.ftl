# Large repositories page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
large-repositories-page = 適用於大型版本庫和 monorepo 的 Git GUI | GitComet
    .description = 看看 GitComet 如何載入 Chromium 歷史、篩選提交和審查大型差異。在你自己的 monorepo 上比較啟動、狀態更新和記憶體用量。
    .breadcrumb = 大型版本庫

# Large repositories page: the page heading.
# origin: ai
large-repositories-heading = 適用於大型版本庫和 monorepo 的 Git GUI

# Large repositories page: the introduction under the heading.
# origin: ai
large-repositories-intro = GitComet 分頁載入歷史，因此在背景工作繼續進行時，你就可以開始瀏覽最新的提交。把提交圖篩選到某個分支、作者或檔案，只審查你需要的變更。

# Large repositories page: a button.
# origin: ai
large-repositories-watch-history-search = 觀看歷史搜尋

# Large repositories page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
large-repositories-chromium-kicker = Chromium · { $date }

# Large repositories page: the section heading.
# $seconds: a measured time in seconds, such as 1.05.
# origin: ai
large-repositories-chromium-title = 在 Linux 上 { $seconds } 秒即可顯示歷史和狀態

# Large repositories page: the introduction.
# $version: a version, such as v0.3.4.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# $count: how many runs were measured.
# $seconds: a measured time in seconds, such as 1.05.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
large-repositories-chromium-lead = GitComet { $version } 開啟了一個包含 { $commits } 個提交和 { $files } 個已追蹤項目的 Chromium 本機版本庫。在 { $count } 次熱快取啟動中，時間中位數為 { $seconds } 秒，就緒時常駐記憶體的中位數為 { $residentGiB } GiB。<a class="feature-inline-link" href="/compare/#benchmark">查看硬體、原始樣本和效能測試指令碼</a>。

# Large repositories page: the caption of a screenshot.
# origin: ai
large-repositories-chromium-filtering-commit-graph-caption = 在範例版本庫中依作者篩選提交圖。

# Large repositories page, On your machine section: the small label above the section heading.
# origin: ai
large-repositories-evaluate-kicker = 在你的電腦上

# Large repositories page, On your machine section: the section heading.
# origin: ai
large-repositories-evaluate-title = 測試工作流程中真正耗時的部分

# Large repositories page, On your machine section: the introduction.
# origin: ai
large-repositories-evaluate-lead = 在每個 Git 用戶端中使用同一個本機版本庫和分支。先從乾淨的工作區開始，然後帶上你平時的本機變更再測一次。首次啟動和重複啟動請分開記錄。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-find-older-commit = 尋找較早的提交
    .body = 選一處你記得的變更，依提交標題或 SHA 前綴搜尋。然後<a href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history">依檔案篩選歷史</a>，一路追溯到它的作者。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-refresh-working-tree = 重新整理工作區
    .body = 編輯一個已追蹤的檔案，然後回到用戶端，看看它什麼時候顯示為已修改。在一次典型的建置之後重複測試，讓產生的檔案和未追蹤的路徑也成為測試的一部分。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-review-large-diff = 審查大型差異
    .body = 在每個用戶端中選擇同一個涉及多個檔案的提交，開啟其中最大的文字檔案，在檔案之間切換，並比較各自的<a href="/features/#review">差異檢視</a>。第一頁歷史載入得快，並不能說明這一步的表現。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-separate-work-progress = 分開進行中的工作
    .body = 在<a href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees">連結的工作區</a>中開啟第二個分支進行審查，未完成的編輯仍留在第一個工作區中。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-check-memory-over-time = 觀察記憶體隨時間的變化
    .body = 分別記錄歷史首次出現時、背景工作結束後以及開啟幾個大型差異後的處理程序記憶體。在兩個用戶端中使用相同的記憶體指標。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-include-large-assets = 把大型檔案也算進去
    .body = 如果你的版本庫使用 <a href="/features/#repository">Git LFS 或 git-annex</a>，請確認哪些檔案已經在本機。首次遠端傳輸的時間應與檢視本機副本的時間分開測量。

# Large repositories page, Questions section: the heading above the questions.
# origin: ai
large-repositories-questions-title = 關於大型 Git 版本庫的問題

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-gitcomet-need-entire = GitComet 需要載入完整歷史後我才能開始瀏覽嗎？
    .answer = 不需要。GitComet 分頁載入歷史，第一頁準備好時，背景工作可能仍在進行。尋找較早的提交或開啟大型差異是另外的操作。

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-can-i-narrow-monorepo = 我可以把 monorepo 的範圍縮小到只看自己團隊的變更嗎？
    .answer = 可以依分支、作者或檔案篩選歷史，也可以搜尋提交標題或 SHA 前綴。篩選只改變檢視，不會更動你的工作區和分支歷史。

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-free-client-support = 免費用戶端支援 Git LFS 和 git-annex 嗎？
    .answer = 支援。安裝相應的命令列工具後，即可在免費用戶端中使用 Git LFS 的下載、鎖定和追蹤功能，或 git-annex 的傳輸和特殊遠端。

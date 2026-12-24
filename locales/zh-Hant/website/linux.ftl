# Git GUIs on Linux page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
linux-page = 2026 年 Linux 上最好的 Git GUI（實測） | GitComet
    .description = 哪款是 Linux 上最好的 Git GUI？我們測量了十款用戶端開啟 Chromium 版本庫的時間：哪些完成了，哪些當機了，各用了多少記憶體。
    .og-title = Linux 上最好的 Git GUI（實測）
    .og-description = 十款 Git GUI 用戶端在 Linux 上開啟 Chromium 版本庫的計時結果，其中三款沒有完成。
    .breadcrumb = Linux 上的 Git GUI

# Git GUIs on Linux page: the page heading.
# origin: ai
linux-heading = Linux 上最好的 Git GUI（實測）

# Git GUIs on Linux page: the introduction under the heading.
# origin: ai
linux-intro = 2026 年 4 月，在我們的 Chromium 版本庫上，GitComet 和 GitFiend 並列用時最短，最快顯示可瀏覽的歷史。關於最新的 GitComet 測試，請<a class="feature-inline-link" href="/compare/#benchmark">查看測量結果並自行重複效能測試</a>。

# Git GUIs on Linux page, Results section: the small label above the section heading.
# origin: ai
linux-results-kicker = 結果

# Git GUIs on Linux page, Results section: the section heading.
# origin: ai
linux-results-title = 十款用戶端，同一個版本庫

# Git GUIs on Linux page, Results section: the introduction.
# origin: ai
linux-results-lead = 每款用戶端都在同一台電腦上開啟同一個本機拓製版本庫，從啟動計時到可以瀏覽歷史為止，並在同一時段記錄記憶體峰值。

# Git GUIs on Linux page, Results section: a note.
# origin: ai
linux-results-note = 這些時間僅適用於表中所列版本。請測試你最常做的工作，包括切換分支和<a class="feature-inline-link" href="/git-gui-for-large-repositories/">審查大型差異</a>。

# Git GUIs on Linux page, Reading it section: the small label above the section heading.
# origin: ai
linux-reading-kicker = 如何解讀

# Git GUIs on Linux page, Reading it section: the section heading.
# origin: ai
linux-reading-title = 依你的工作流程選擇 Linux 用戶端

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
# origin: ai
linux-reading-repository-size = 版本庫大小
    .body = 百萬級提交的版本庫考驗的是歷史瀏覽。如果本機版本庫中有大量未追蹤的檔案，日常工作流程中較慢的部分可能是狀態更新。

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
# origin: ai
linux-reading-memory = 記憶體
    .body = 在這次測試中，Megit 的記憶體峰值為 14.4 GB，SmartGit 為 4.8 GB。請看看在編輯器、建置工具和瀏覽器都開啟時，還剩多少記憶體。

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
# origin: ai
linux-reading-incomplete-runs = 未完成的執行
    .body = gitg、ungit 和 guitar 在這次測試中當機。我們沒有這些版本在較小版本庫上的計時。

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
# origin: ai
linux-reading-pull-requests-issues = Pull request 和議題
    .body = 免費的 GitComet 版本涵蓋本機 Git 工作。<a href="/pro/#review">GitComet Pro</a> 增加了六個程式碼託管平台上的審查，以及 GitHub、GitLab、Gitea 和 Forgejo 上的議題工作流程。<a href="/compare/gitkraken/">比較 GitKraken 的 Jira 整合</a>。

# Git GUIs on Linux page, Why section: the small label above the section heading.
# origin: ai
linux-why-fast-kicker = 原因

# Git GUIs on Linux page, Why section: the section heading.
# origin: ai
linux-why-fast-title = GitComet 的數字從何而來

# Git GUIs on Linux page, Why section: a card, its title and its text.
# origin: ai
linux-why-fast-reads-git-directly = 直接讀取 Git 資料
    .body = 版本庫由 Rust 撰寫的 <a class="feature-inline-link" href="https://github.com/GitoxideLabs/gitoxide" target="_blank" rel="noreferrer noopener">gitoxide</a> 讀取。GitComet 也會使用你系統中安裝的 Git 執行檔。

# Git GUIs on Linux page, Why section: a card, its title and its text.
# origin: ai
linux-why-fast-renders-gpu = 用 GPU 繪製
    .body = 介面由 GPU 繪製。捲動時，GitComet 只繪製歷史清單中可見的列。

# Git GUIs on Linux page, Why section: a card, its title and its text.
# origin: ai
linux-why-fast-streams = 串流載入
    .body = 歷史分頁載入，並在走訪仍在進行時就開始顯示，因此在整個版本庫讀完之前，視窗就已經可以使用。

# Git GUIs on Linux page, FAQ section: the section heading.
# origin: ai
linux-faq-title = 關於 Linux 上 Git GUI 的問題

# Git GUIs on Linux page: the section heading.
# origin: ai
linux-try-title = apt、RPM、AUR、GURU、Nix、Homebrew 或 AppImage。

# Git GUIs on Linux page: text.
# origin: ai
linux-try-x86-64-arm64-under = 支援 x86-64 和 ARM64，可在 Wayland 或 X11 下執行。

# Git GUIs on Linux page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
linux-question-which-git-gui-clients = 哪些 Git GUI 用戶端真的能在 Linux 上執行？
    .answer = 比大多數盤點文章說的要多。這裡測量的十款都有 Linux 版本：GitComet、GitFiend、SourceGit、SmartGit、GitKraken、Megit、Gittyup、gitg、ungit 和 guitar。Sourcetree 和 Fork 則完全沒有 Linux 版本。

# Git GUIs on Linux page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
linux-question-which-git-guis-opened = 在你們的 Linux 比較中，哪些 Git GUI 開啟 Chromium 最快？
    .answer = 在 2026 年 4 月的 Linux 測試中，GitComet v0.1.6 和 GitFiend v0.45.3 都在大約一秒內開啟了 Chromium 版本庫。SourceGit 用了大約三秒半。SmartGit、GitKraken、Megit 和 Gittyup 用了十八秒或更久，gitg、ungit 和 guitar 沒有完成。

# Git GUIs on Linux page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
linux-question-how-do-i-install = 如何在 Linux 上安裝 Git GUI？
    .answer = GitComet 提供適用於 Debian 和 Ubuntu 的 apt 套件、Arch 的 AUR、Gentoo GURU、Nixpkgs 和 Homebrew，以及 AppImage、.deb 和 Fedora RPM，皆支援 x86-64 和 ARM64。它在 Wayland 下執行，必要時自動改用 X11，也支援 WSLg。

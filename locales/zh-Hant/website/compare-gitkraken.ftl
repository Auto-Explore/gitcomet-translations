# GitKraken comparison: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-gitkraken-page = GitComet 與 GitKraken 比較 | 開源 Git GUI 比較
    .description = 比較 GitComet 免費版和 Pro 與 GitKraken Desktop 在私有版本庫、pull request 審查、Jira、合併工具和 Linux 效能方面的表現。
    .og-title = GitComet 與 GitKraken
    .og-description = 在 Chromium 版本庫上測得的開啟時間和記憶體用量，以及兩者在授權、價格和平台支援方面的差別。
    .breadcrumb = GitComet 與 GitKraken

# GitKraken comparison: the small label above the heading.
# origin: ai
compare-gitkraken-kicker = 比較

# GitKraken comparison: the page heading.
# origin: ai
compare-gitkraken-heading = GitComet 與 GitKraken 比較

# GitKraken comparison: the introduction under the heading.
# origin: ai
compare-gitkraken-intro = 在私有版本庫上做本機工作，請選擇免費的 GitComet 用戶端；要在六種程式碼託管平台上審查，請選擇 GitComet Pro。如果你在處理提交的同時管理 Jira 議題，請在下方比較 GitKraken 的整合。

# GitKraken comparison, Measured section: the small label above the section heading.
# origin: ai
compare-gitkraken-speed-kicker = 實測

# GitKraken comparison, Measured section: the section heading.
# origin: ai
compare-gitkraken-speed-title = GitComet 和 GitKraken 在 Chromium 版本庫上的表現

# GitKraken comparison, Measured section: the introduction.
# origin: ai
compare-gitkraken-speed-lead = 在我們 2026 年 4 月的 Linux 測試中，GitComet v0.1.6 大約一秒後即可瀏覽 Chromium 歷史，GitKraken v11.10.0 則需要 25 秒。GitFiend 也在大約一秒內開啟。

# GitKraken comparison, Measured section: a note.
# $version: a version, such as v0.3.4.
# origin: ai
compare-gitkraken-speed-note = 這些是封存的結果。我們<a class="feature-inline-link" href="/compare/#benchmark">對 GitComet { $version } 的新測試</a>測量的是載入歷史和工作區狀態的時間，並附有全部樣本和一個指令碼。

# GitKraken comparison, Differences section: the small label above the section heading.
# origin: ai
compare-gitkraken-differences-kicker = 差別

# GitKraken comparison, Differences section: the section heading.
# origin: ai
compare-gitkraken-differences-title = 兩者在建構方式上有何不同

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-licensing = 授權
    .body = GitComet 的開源版採用 AGPL-3.0 授權，個人和商業使用均免費，不需要帳號。GitKraken 是專有軟體，提供免費版和付費方案。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-local-git-connected-features = 本機 Git 與連線功能
    .body = GitComet 的免費版使用你的本機版本庫和 Git 遠端。<a href="/pro/">GitComet Pro</a> 增加了與程式碼託管平台的直接連線，用於 pull request、議題和工作流程執行。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-implementation = 實作
    .body = GitComet 使用 Rust、gitoxide 和 GPU 算繪的介面。要評估效能，請<a href="/git-gui-for-large-repositories/">在你自己的版本庫上查看歷史、狀態和差異</a>。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-as-merge-tool = 作為合併工具
    .body = 只需一條命令，GitComet 就能註冊為你的 <code>git mergetool</code> 和 <code>git difftool</code>，並接受 KDiff3 和 Meld 的參數，因此在它自己的視窗之外也能使用。<a href="/merge-tool/">瞭解其運作方式</a>。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-platforms = 平台
    .body = 兩者都支援 Linux、macOS 和 Windows。GitComet 還為這三個平台提供原生 ARM64 版本，安裝方式包括 apt、AUR、Gentoo GURU、Nixpkgs、Homebrew、AppImage、Fedora RPM 和 Microsoft Store。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-release-history = 發行歷史
    .body = 查看<a href="/changelog/">免費版更新日誌</a>和 <a href="/pro/changelog/">Pro 更新日誌</a>，瞭解哪個版本包含你需要的功能。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-large-files = 大型檔案
    .body = GitComet 支援 Git LFS 的下載、鎖定和追蹤，以及 git-annex 的內容傳輸和特殊遠端。這些屬於開源版的功能，使用你已安裝的 <code>git-lfs</code> 或 <code>git-annex</code>。<a href="/features/#repository">查看版本庫功能</a>。

# GitKraken comparison, Connected workflows section: the small label above the section heading.
# origin: ai
compare-gitkraken-choose-kicker = 連線工作流程

# GitKraken comparison, Connected workflows section: the section heading.
# origin: ai
compare-gitkraken-choose-title = 哪款用戶端適合你的審查和議題工作流程？

# GitKraken comparison, Connected workflows section: a card, its title and its text.
# origin: ai
compare-gitkraken-choose-review-pull-requests = 審查 pull request
    .body = <a href="https://help.gitkraken.com/gitkraken-desktop/pull-requests/">GitKraken Desktop</a> 和 <a href="/pro/#review">GitComet Pro</a> 都支援 pull request。GitComet Pro 可連接 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 和 Forgejo。各伺服器的具體限制請查看<a href="/pro/self-hosted-pull-request-review/">自架審查指南</a>。

# GitKraken comparison, Connected workflows section: a card, its title and its text.
# origin: ai
compare-gitkraken-choose-work-issues = 處理議題
    .body = GitKraken 提供 <a href="https://help.gitkraken.com/gitkraken-desktop/jira/">Jira 整合</a>。在 GitComet Pro 中，你可以透過 <a href="https://docs.gitcomet.dev/gitcomet-pro/explore/#issues">Explore</a> 在 GitHub、GitLab、Gitea 和 Forgejo 上建立、評論和更新議題。

# GitKraken comparison, Connected workflows section: a note.
# origin: ai
compare-gitkraken-choose-note = <a class="feature-inline-link" href="/pro/#pricing">比較 GitComet Pro 授權</a>或<a class="feature-inline-link" href="/download/">下載免費的本機用戶端</a>。

# GitKraken comparison, FAQ section: the section heading.
# origin: ai
compare-gitkraken-faq-title = 關於從 GitKraken 切換的問題

# GitKraken comparison: the section heading.
# origin: ai
compare-gitkraken-try-title = 在那個很慢的版本庫上試試它。

# GitKraken comparison: text.
# origin: ai
compare-gitkraken-try-installing-takes-minute-does = 安裝只需一分鐘，而且除非你要求，否則不會更動你的 Git 設定。

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-gitcomet-free-alternative-gitkraken = GitComet 是 GitKraken 的免費替代品嗎？
    .answer = 是的。GitComet 開源版採用 AGPL-3.0 授權，個人和商業使用均免費，不需要帳號，對私有版本庫也沒有限制。付費的 GitComet Pro 增加了 pull request 審查和程式碼託管平台整合，但核心用戶端是免費的。

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-gitcomet-faster-than-gitkraken = GitComet 比 GitKraken 快嗎？
    .answer = 在我們 2026 年 4 月的 Linux 比較中，GitComet v0.1.6 大約一秒即可瀏覽 Chromium 歷史，GitKraken v11.10.0 則需要 25 秒。該結果只適用於這些版本和那個本機版本庫。

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-can-i-review-pull = 我可以在 GitComet 中審查 pull request 和處理議題嗎？
    .answer = 可以，在 GitComet Pro 中。它可連接 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 和 Forgejo 進行審查。Pro 還支援 GitHub、GitLab、Gitea 和 Forgejo 上的版本庫議題。免費版負責本機 Git 工作。

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-does-gitcomet-run-same = GitComet 能在與 GitKraken 相同的平台上執行嗎？
    .answer = 兩者都能在 Linux、macOS 和 Windows 上執行。GitComet 還為這三個平台提供原生 ARM64 版本，並透過 apt、AUR、Gentoo GURU、Nixpkgs、Homebrew、AppImage、Fedora RPM 套件、Microsoft Store 和 GitHub Releases 發布。

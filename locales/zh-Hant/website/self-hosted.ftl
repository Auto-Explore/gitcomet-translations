# Self-hosted review page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
self-hosted-page = 自架 pull request 審查 | GitComet Pro
    .description = 在桌面上審查 GitHub Enterprise Server、GitLab Self-Managed、Azure DevOps Server、Bitbucket Data Center、Gitea 和 Forgejo 上的 pull request。
    .breadcrumb = 自架審查

# Self-hosted review page: the page heading.
# origin: ai
self-hosted-heading = 在你自己的 Git 伺服器上審查 pull request

# Self-hosted review page: the introduction under the heading.
# origin: ai
self-hosted-intro = GitComet Pro 讓你的電腦直接連線到六種自架 Git 平台。閱讀差異、在某一行上評論並送出審查。在 GitLab 上，可以在同一個工作空間中開啟合併請求。

# Self-hosted review page: a button.
# origin: ai
self-hosted-watch-review = 觀看審查過程

# Self-hosted review page: a button.
# origin: ai
self-hosted-compare-pro-licences = 比較 Pro 授權

# Self-hosted review page, Compatibility section: the small label above the section heading.
# origin: ai
self-hosted-hosts-kicker = 相容性

# Self-hosted review page, Compatibility section: the section heading.
# origin: ai
self-hosted-hosts-title = 可以連接哪些自架服務？

# Self-hosted review page, Compatibility section: the introduction.
# origin: ai
self-hosted-hosts-lead = 請在<a class="feature-inline-link" href="https://docs.gitcomet.dev/gitcomet-pro/forge-support-matrix/">程式碼託管平台支援矩陣</a>中查看你的伺服器版本、專案設定和權限。可用的審查結論、草稿處理方式和合併控制項因平台而異。

# Self-hosted review page, Setup section: the small label above the section heading.
# origin: ai
self-hosted-connect-kicker = 設定

# Self-hosted review page, Setup section: the section heading.
# origin: ai
self-hosted-connect-title = 從現有的拓製版本庫到第一次審查

# Self-hosted review page, Setup section: the introduction.
# origin: ai
self-hosted-connect-lead = <a class="feature-inline-link" href="/pro/#get-started">安裝並啟用獨立的 Pro 用戶端</a>。在能夠存取伺服器的電腦上開啟你平時使用的本機版本庫。

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-connect-host = 1. 連接程式碼託管平台
    .body = 在 Global Settings 中開啟 Forge connections，選擇 Create connection。選擇平台類型，選擇 Use a token，然後依照適用於你的服務的<a href="https://docs.gitcomet.dev/gitcomet-pro/forge-connections/">權杖和伺服器網址指南</a>操作。

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-approve-one-repository = 2. 核准一個版本庫
    .body = 開啟該連線的 Repository access 並選擇專案。在 <a href="https://docs.gitcomet.dev/gitcomet-pro/explore/">Explore</a> 中開啟它的 pull request。如果清單是空的，請檢查專案是否已核准以及篩選條件。

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-submit-review = 3. 送出審查
    .body = 開啟一個請求並選擇 Review。邊看邊標記檔案，加入評論，然後選擇 Finish review。<a href="https://docs.gitcomet.dev/gitcomet-pro/review/">送出可用的審查結論</a>。合併是另外的一步，合併前請檢查管線和分支規則。

# Self-hosted review page, Setup section: a note.
# origin: ai
self-hosted-connect-note = 如果缺少某個動作，請檢查<a class="feature-inline-link" href="/pro/changelog/">你的用戶端版本</a>、權杖權限和伺服器支援情況。瞭解 <a class="feature-inline-link" href="/pro/#privacy">Pro 如何處理審查資料</a>。

# Self-hosted review page, Questions section: the heading above the questions.
# origin: ai
self-hosted-questions-title = 關於自架審查的問題

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-my-self-hosted = 我自架的 Git 服務必須能從公用網路存取嗎？
    .answer = 不必。GitComet Pro 直接從你的電腦向程式碼託管平台傳送請求，你的電腦只需能存取該伺服器，例如透過 VPN。獨立的 GitComet 帳號服務負責授權啟用和定期檢查。

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-connecting-forge-give = 連接程式碼託管平台後，GitComet Pro 就能存取每個版本庫嗎？
    .answer = 不能。你需要在每台裝置上逐一核准版本庫。程式碼託管平台仍會套用帳號權限、權杖範圍和專案規則。Git 抓取和推送繼續使用你現有的 Git 身分驗證方式。

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-where-do-forge-tokens = 程式碼託管平台的權杖和審查評論會去哪裡？
    .answer = 程式碼託管平台的憑證保存在作業系統的鑰匙圈中。已發布的評論、核准和合併動作直接傳送到程式碼託管平台。啟用選用的 AI 功能後，AI 請求會傳送給你選擇的供應商。

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-gitcomet-pro-licence-required = 審查需要 GitComet Pro 授權嗎？
    .answer = 需要。要在 GitComet 中審查和送出 pull request，需要該授權。免費桌面版可以瀏覽本機分支、比較變更並解決合併衝突。

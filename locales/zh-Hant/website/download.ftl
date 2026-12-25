# Download page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
download-page = 下載適用於 Linux、macOS 和 Windows 的 GitComet
    .description = 從 Microsoft Store、Homebrew、apt、AUR、Gentoo GURU、Nix、AppImage、Fedora RPM 或已簽署的安裝程式安裝 GitComet，支援 x86-64 和 ARM64。
    .og-title = 下載 GitComet
    .og-description = 已簽署的 Windows 安裝程式、經過公證的 macOS 磁碟映像檔，以及適用於 Linux 的 apt、AUR、GURU、Nix、Homebrew、AppImage 和 Fedora RPM 套件。
    .breadcrumb = 下載

# Download page, Requirements section: the small label above the section heading.
# origin: ai
download-requirements-kicker = 系統需求

# Download page, Requirements section: the section heading.
# origin: ai
download-requirements-title = 安裝前需要準備什麼

# Download page, Requirements section: a card, its title and its text.
# origin: ai
download-requirements-git-2-53-newer = Git 2.53 或更新版本
    .body = GitComet 使用你已安裝的 Git。Global Settings → Executables 會顯示偵測到的版本和路徑。較舊的 Git 版本會顯示更新通知，並停用版本庫維護等功能。

# Download page, Requirements section: a card, its title and its text.
# origin: ai
download-requirements-desktop-session = 桌面工作階段
    .body = GitComet 是桌面應用程式。在 Linux 上，它優先使用 Wayland，必要時自動改用 X11，也可以在 WSLg 中執行。

# Download page, Requirements section: a card, its title and its text.
# origin: ai
download-requirements-no-account-required = 不需要帳號
    .body = 桌面工作流程在本機執行。Git LFS 和 git-annex 命令需要各自的執行檔。手動下載 Linux 版時，可能需要安裝<a class="feature-inline-link" href="https://docs.gitcomet.dev/installation/linux/">圖形介面執行階段程式庫</a>。

# Download page, Requirements section: a note.
# origin: ai
download-requirements-note = Windows 安裝程式使用 Azure Trusted Signing 簽署，macOS 磁碟映像檔經過公證。每個版本都由 CI 建置和發布，各版本的內容請參閱<a class="feature-inline-link" href="/changelog/">更新日誌</a>。

# Download page, FAQ section: the section heading.
# origin: ai
download-faq-title = 關於安裝的問題

# Download page: the section heading.
# origin: ai
download-try-title = 開啟一個你已經在用的版本庫。

# Download page: text.
# origin: ai
download-try-follow-first-commit-guide = 依照<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/">第一次提交指南</a>操作，或者<a class="feature-inline-link" href="/compare/github-desktop/">從 GitHub Desktop 切換過來</a>，都不必重新拓製。

# Download page: text.
# origin: ai
download-try-use-as-mergetool = 把它當成你的 mergetool

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
download-question-gitcomet-free-download = GitComet 可以免費下載嗎？
    .answer = 可以。開源版採用 AGPL-3.0 授權，個人和商業用途皆免費。不需要建立帳號，對私有版本庫也沒有限制。

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
download-question-which-architectures-supported = 支援哪些處理器架構？
    .answer = 三種作業系統都支援 x86-64 和 ARM64，包括 Apple 晶片、Windows on ARM 和 ARM64 Linux。

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
download-question-do-i-need-git = 我還需要安裝 Git 嗎？
    .answer = 需要。GitComet 需要在本機安裝 Git 2.53 或更新版本。Global Settings → Executables 會顯示偵測到的版本，你也可以在那裡選擇特定的 Git 執行檔。較舊的 Git 版本會顯示更新通知，並停用需要新版 Git 的功能。

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
download-question-downloads-signed = 下載的檔案有簽署嗎？
    .answer = 有。Windows 安裝程式使用 Azure Trusted Signing 簽署並在 CI 中驗證，macOS 磁碟映像檔經過 Apple 公證。

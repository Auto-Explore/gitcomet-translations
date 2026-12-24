# Download page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
download-page = Linux、macOS、Windows向けGitCometのダウンロード
    .description = GitCometは、Microsoft Store、Homebrew、apt、AUR、Gentoo GURU、Nix、AppImage、Fedora RPM、または署名済みインストーラーからインストールできます。x86-64とARM64に対応しています。
    .og-title = GitCometをダウンロード
    .og-description = 署名済みのWindowsインストーラー、公証済みのmacOSディスクイメージ、Linux向けのapt、AUR、GURU、Nix、Homebrew、AppImage、Fedora RPMパッケージ。
    .breadcrumb = ダウンロード

# Download page, Requirements section: the small label above the section heading.
# origin: ai
download-requirements-kicker = 動作要件

# Download page, Requirements section: the section heading.
# origin: ai
download-requirements-title = インストール前に必要なもの

# Download page, Requirements section: a card, its title and its text.
# origin: ai
download-requirements-git-2-53-newer = Git 2.53以降
    .body = GitCometはインストール済みのGitを使います。検出されたバージョンとパスはGlobal Settings → Executablesに表示されます。古いバージョンのGitでは更新のお知らせが表示され、リポジトリのメンテナンスなどの機能が無効になります。

# Download page, Requirements section: a card, its title and its text.
# origin: ai
download-requirements-desktop-session = デスクトップセッション
    .body = GitCometはデスクトップアプリケーションです。LinuxではWaylandを優先し、使えない場合は自動的にX11に切り替わります。WSLgでも動作します。

# Download page, Requirements section: a card, its title and its text.
# origin: ai
download-requirements-no-account-required = アカウント不要
    .body = デスクトップのワークフローはローカルで動作します。Git LFSとgit-annexのコマンドには、それぞれの実行ファイルが必要です。Linux版を手動でダウンロードした場合は、<a class="feature-inline-link" href="https://docs.gitcomet.dev/installation/linux/">GUIのランタイムライブラリ</a>が必要になることがあります。

# Download page, Requirements section: a note.
# origin: ai
download-requirements-note = WindowsインストーラーはAzure Trusted Signingで署名され、macOSのディスクイメージは公証済みです。すべてのリリースはCIでビルドして公開しています。各リリースの内容は<a class="feature-inline-link" href="/changelog/">更新履歴</a>をご覧ください。

# Download page, FAQ section: the section heading.
# origin: ai
download-faq-title = インストールに関する質問

# Download page: the section heading.
# origin: ai
download-try-title = いま使っているリポジトリを開いてみましょう。

# Download page: text.
# origin: ai
download-try-follow-first-commit-guide = <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/">はじめてのcommitガイド</a>に沿って進めるか、<a class="feature-inline-link" href="/compare/github-desktop/">GitHub Desktopから乗り換え</a>てください。cloneし直す必要はありません。

# Download page: text.
# origin: ai
download-try-use-as-mergetool = mergetoolとして使う

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
download-question-gitcomet-free-download = GitCometは無料でダウンロードできますか？
    .answer = はい。オープンソース版はAGPL-3.0で提供され、個人利用も商用利用も無料です。アカウントの作成は不要で、プライベートリポジトリの制限もありません。

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
download-question-which-architectures-supported = どのアーキテクチャに対応していますか？
    .answer = 3つのOSすべてでx86-64とARM64に対応しています。Appleシリコン、Windows on ARM、ARM64版Linuxも含まれます。

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
download-question-do-i-need-git = Gitも別にインストールする必要がありますか？
    .answer = はい。GitCometには、ローカルにインストールされたGit 2.53以降が必要です。Global Settings → Executablesで検出されたバージョンを確認でき、使用するGitの実行ファイルを選ぶこともできます。古いバージョンのGitでは更新のお知らせが表示され、新しいGitが必要な機能は無効になります。

# Download page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
download-question-downloads-signed = ダウンロードファイルは署名されていますか？
    .answer = はい。WindowsインストーラーはAzure Trusted Signingで署名し、CIで検証しています。macOSのディスクイメージはAppleの公証を受けています。

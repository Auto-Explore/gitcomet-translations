# The browser title and the description for search engines of a page that has none of its own.
# origin: ai
site-page = GitComet | Linux、macOS、Windows向けの高速なオープンソースGit GUI
    .description = GitCometは、Rustで書かれた高速なオープンソースのGit GUIです。強力な差分ツールとmergeツールを備え、Linux、macOS、Windowsで動作します。

# The description of the picture shown when a page is shared, and of the one for GitComet Pro. The words in the picture are English.
# origin: ai
site-social-image =
    .free = GitComet 0.3.0のcommit履歴と、「Every change. In clear view.」という英語のコピー
    .pro = GitComet Proのプルリクエストレビュー画面と、「Review every pull request from your desktop」という英語のコピー、金色のPROバッジ

# For search engines: what GitComet needs.
# origin: ai
site-requirements = Git 2.53以降

# A note at the top of every translated page. English pages do not show it.
# origin: ai
site-translated = このページは英語からAIで翻訳されており、誤りが含まれている可能性があります。

# In that note: a link to the same page in English.
# origin: ai
site-translated-original = 英語の原文

# In that note: a link to a form for reporting a mistake.
# origin: ai
site-translated-report = 翻訳の問題を報告

# In that note: a link to the text of this page on GitHub, where anyone can suggest a better translation.
# origin: ai
site-translated-edit = GitHubで編集

# In that note: its name for screen readers.
# origin: ai
site-translated-label = この翻訳について

# After a link to a page that exists only in English.
# origin: ai
site-in-english = 英語

# The name of the language menu for screen readers.
# origin: ai
site-languages = 言語

# A link for keyboard users, before everything else on the page.
# origin: ai
site-skip = 本文へスキップ

# The name of the logo link for screen readers.
# origin: ai
site-brand = GitCometのホーム
    .logo = GitCometのロゴ

# The name of the main menu for screen readers.
# origin: ai
site-menu = メインメニュー

# Main menu and footer.
# origin: ai
site-features = 機能

# Main menu and footer.
# origin: ai
site-videos = 動画

# Main menu and footer: the page about resolving merge conflicts.
# origin: ai
site-merge-tool = mergeツール

# Main menu and footer: the page that compares GitComet with other Git clients.
# origin: ai
site-compare = 比較

# Main menu on phones: the installers for computers.
# origin: ai
site-desktop-downloads = デスクトップ版のダウンロード

# Main menu and footer.
# origin: ai
site-changelog = 更新履歴

# Main menu: the documentation.
# origin: ai
site-docs = ドキュメント

# Main menu: the account pages for GitComet Pro.
# origin: ai
site-pro-portal = Proポータル

# A small label before the headline.
# origin: ai
banner-badge = 新着

# The headline.
# origin: ai
banner-headline = GitComet Proを提供開始

# The link after the headline, and its short form on phones.
# origin: ai
banner-link = GitComet Proを見る
    .short = 見る

# The breadcrumb's name for screen readers.
# origin: ai
site-breadcrumb = パンくずリスト

# The first step of a breadcrumb: the home page.
# origin: ai
site-home = ホーム

# The small label above a list of questions.
# origin: ai
site-faq = よくある質問

# A button: get the installer.
# origin: ai
site-download = ダウンロード

# A button and a page heading: get the installer.
# origin: ai
site-download-gitcomet = GitCometをダウンロード

# The same button once the site knows the reader's operating system.
# origin: ai
site-download-for =
    .windows = Windows版をダウンロード
    .linux = Linux版をダウンロード
    .macos = macOS版をダウンロード

# A button.
# origin: ai
site-view-on-github = GitHubで見る

# A button.
# origin: ai
site-see-all-features = すべての機能を見る

# A button to the page that compares GitComet with other Git clients.
# origin: ai
site-all-comparisons = すべての比較

# A button to the prices.
# origin: ai
site-get-pro = GitComet Proを入手

# A button.
# origin: ai
site-see-merge-tool = mergeツールを見る

# A button to the page about Git clients on Linux.
# origin: ai
site-linux-clients = Linux向けGit GUIクライアント

# A link to a video.
# origin: ai
site-watch-on-youtube = YouTubeで見る ↗

# In place of a video, in a browser that cannot play it.
# $url: the address of the video file.
# origin: ai
player-unsupported = お使いのブラウザーは埋め込み動画に対応していません。<a href="{ $url }">このGitCometの機能紹介動画をダウンロード</a>してください。

# The button that starts a video.
# origin: ai
player-watch = 動画を見る

# The same button for screen readers.
# $name: the name of the video.
# origin: ai
player-watch-label = 動画を見る: { $name }

# A link under a video, to its own page.
# origin: ai
player-walkthrough = 手順の解説とあわせて見る

# The title of the written steps under a video.
# origin: ai
player-steps = 動画で紹介している手順

# The name of a row of pictures for screen readers.
# $label: what the pictures show.
# $count: how many pictures there are.
# origin: ai
pictures-label = { $label }、画像{ $count }枚

# The block's name for screen readers.
# $what: what the block is, such as “Homebrew install command”.
# origin: ai
commands-label = GitCometの{ $what }

# What the block is, when it has only a title.
# $title: the block's title, such as “Fedora RPM · x64”.
# origin: ai
commands-default = { $title }のコマンド

# The button.
# origin: ai
commands-copy = コピー

# The button's name for screen readers.
# $what: what it copies, such as “Homebrew install command”.
# origin: ai
commands-copy-label = { $what }をコピー

# The table's name for screen readers.
# origin: ai
benchmark-label = ベンチマーク結果（スクロール可能）

# The table's caption.
# $repository: the name of a repository, such as Chromium.
# $platform: an operating system and its version.
# $hardware: a processor and an amount of memory.
# $date: a year and month, such as 2026-04.
# origin: ai
benchmark-caption = { $platform }（{ $hardware }）で{ $repository }のリポジトリを開くのにかかった時間と最大メモリ使用量。{ $date }に、表に示したバージョンで測定。

# A column heading: the name of a Git client.
# origin: ai
benchmark-client = クライアント

# A column heading.
# origin: ai
benchmark-version = バージョン

# A column heading.
# origin: ai
benchmark-time = 開くまでの時間

# A column heading.
# origin: ai
benchmark-memory = メモリ

# In the table, in place of a time or an amount of memory: the program crashed.
# origin: ai
benchmark-crashed = クラッシュ

# In the table: a program that needs a second program, which builds an index.
# $memory: an amount of memory, such as 2.5GB.
# $indexer: an amount of memory, such as 1.5GB.
# origin: ai
benchmark-with-indexer = { $memory } + インデクサー{ $indexer }

# The small label above the section heading.
# origin: ai
newsletter-kicker = ニュースレター

# The section heading.
# origin: ai
newsletter-title = GitCometの最新情報を受け取る

# The introduction.
# origin: ai
newsletter-lead = GitCometのニュースレター、製品の更新情報、ときどきのキャンペーン情報をメールでお届けします。

# The form's name for screen readers.
# origin: ai
newsletter-gitcomet-newsletter-label = GitCometニュースレター

# The label of a field.
# origin: ai
newsletter-email-address = メールアドレス

# An example inside that field while it is empty.
# origin: ai
newsletter-example-com = you@example.com

# The button.
# origin: ai
newsletter-subscribe = 登録

# The label of a second field, shown after someone subscribed.
# origin: ai
newsletter-comments-feedback-questions-optional = コメント、ご意見、ご質問（任意）

# The button beside that second field.
# origin: ai
newsletter-send-feedback = ご意見を送信

# Under the form. AutoExplore Oy is the company's name.
# origin: ai
newsletter-by-subscribing-agree-receive = 登録すると、AutoExplore Oyからこれらのメールを受け取ることに同意したものとみなされます。配信はいつでも<a class="feature-inline-link" href="mailto:gitcomet@gitcomet.dev?subject=Unsubscribe%20from%20GitComet%20emails">メールでのご連絡</a>により停止できます。<a class="feature-inline-link" href="/privacy/#email-updates-and-support">プライバシーポリシー</a>。

# In place of the form's answer when the browser runs no scripts.
# origin: ai
newsletter-enable-javascript-subscribe-using = このフォームで登録するには、JavaScriptを有効にしてください。

# The prompt's name for screen readers.
# origin: ai
cookies-label = Cookieの設定

# The question.
# origin: ai
cookies-question = 分析用Cookieを許可しますか？

# A link after the question, to the part of the privacy policy about cookies.
# origin: ai
cookies-policy = Cookieポリシー

# A button.
# origin: ai
cookies-reject = 拒否

# A button.
# origin: ai
cookies-accept = 許可

# A button that closes the prompt without an answer.
# origin: ai
cookies-close = 閉じる

# The name of the footer's links for screen readers.
# origin: ai
footer-links = フッターのリンク

# Who makes GitComet.
# origin: ai
footer-about = GitCometを開発しているのは、ソフトウェアチームが高品質なソフトウェアをより速く届けられるツールづくりに取り組む企業、AutoExploreです。

# Beside a Finnish flag.
# origin: ai
footer-made-in = フィンランド製

# Under the company's name.
# origin: ai
footer-copyright = Copyright &copy; 2026 AutoExplore Oy.<br />All rights reserved.

# The Microsoft Store badge, and its link for screen readers. The badge itself is English.
# origin: ai
footer-store = Microsoft StoreからGitCometを入手
    .badge = Microsoft Storeから入手

# A column of links.
# origin: ai
footer-product = 製品

# A column of links.
# origin: ai
footer-community = コミュニティ

# A column of links.
# origin: ai
footer-legal = 法的情報

# A link to the page about Git clients on Linux.
# origin: ai
footer-linux = Linux向けGit GUI

# A link to the changelog of GitComet Pro.
# origin: ai
footer-pro-changelog = Proの更新履歴

# A link to the account pages for GitComet Pro.
# origin: ai
footer-pro-portal = GitComet Proポータル

# A link to the performance measurements.
# origin: ai
footer-benchmarks = ベンチマーク

# A link to the newsletter form.
# origin: ai
footer-newsletter = ニュースレター

# A link to the video channel.
# origin: ai
footer-youtube = YouTube動画

# A link to the discussions on GitHub.
# origin: ai
footer-discussions = ディスカッション

# A link to the page where people support the open source edition with money.
# origin: ai
footer-sponsor = オープンソース版を支援

# A link to the page about the launch of GitComet Pro.
# origin: ai
footer-pro-launch = GitComet Pro提供開始

# A link to a discount page.
# origin: ai
footer-pro-holidays = Proのホリデーセール

# A link to pictures and texts for journalists.
# origin: ai
footer-press = プレスキット

# A link to a legal document.
# origin: ai
footer-terms = 利用規約

# A link to a legal document.
# origin: ai
footer-privacy = プライバシーポリシー

# A link to a legal document.
# origin: ai
footer-security = セキュリティ

# A link to a legal document: the companies that process data for us.
# origin: ai
footer-subprocessors = 再委託先

# A link to a legal document.
# origin: ai
footer-accessibility = アクセシビリティ

# A link to the licence of the open source edition.
# origin: ai
footer-licence = ライセンス

# The bottom row.
# origin: ai
footer-cookies = サイトのアクセス状況を分析するためにCookieを使用しています。<a href="/privacy/" class="site-footer-link">プライバシーポリシーを読む</a>

# A button in the bottom row.
# origin: ai
footer-cookie-settings = Cookieの設定

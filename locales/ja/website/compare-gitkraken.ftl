# GitKraken comparison: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-gitkraken-page = GitCometとGitKrakenの比較 | オープンソースのGit GUIの比較
    .description = 非公開リポジトリ、プルリクエストのレビュー、Jira、mergeツール、Linuxでの性能について、GitCometの無料版とProをGitKraken Desktopと比較します。
    .og-title = GitCometとGitKrakenの比較
    .og-description = Chromiumのリポジトリで計測した起動時間とメモリ、そしてライセンス、価格、対応OSの違い。
    .breadcrumb = GitCometとGitKraken

# GitKraken comparison: the small label above the heading.
# origin: ai
compare-gitkraken-kicker = 比較

# GitKraken comparison: the page heading.
# origin: ai
compare-gitkraken-heading = GitCometとGitKrakenの比較

# GitKraken comparison: the introduction under the heading.
# origin: ai
compare-gitkraken-intro = 非公開リポジトリでのローカル作業には無料のGitComet、6つのホスティングサービスでのレビューにはGitComet Proをお選びください。commitと並行してJiraのissueを管理する場合は、下でGitKrakenの連携機能を比較できます。

# GitKraken comparison, Measured section: the small label above the section heading.
# origin: ai
compare-gitkraken-speed-kicker = 計測結果

# GitKraken comparison, Measured section: the section heading.
# origin: ai
compare-gitkraken-speed-title = ChromiumのリポジトリでのGitCometとGitKraken

# GitKraken comparison, Measured section: the introduction.
# origin: ai
compare-gitkraken-speed-lead = 2026年4月のLinuxでのテストでは、Chromiumの履歴を閲覧できるようになるまで、GitComet v0.1.6で約1秒、GitKraken v11.10.0で25秒かかりました。GitFiendも約1秒で開きました。

# GitKraken comparison, Measured section: a note.
# $version: a version, such as v0.3.4.
# origin: ai
compare-gitkraken-speed-note = これは過去の記録です。<a class="feature-inline-link" href="/compare/#benchmark">GitComet { $version }の新しいテスト</a>では、履歴と作業ツリーのステータスが表示されるまでの時間を計測し、すべての計測値とスクリプトを公開しています。

# GitKraken comparison, Differences section: the small label above the section heading.
# origin: ai
compare-gitkraken-differences-kicker = 違い

# GitKraken comparison, Differences section: the section heading.
# origin: ai
compare-gitkraken-differences-title = 作りの違い

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-licensing = ライセンス
    .body = GitCometのオープンソース版はAGPL-3.0で、個人でも商用でも、アカウントなしで無料で使えます。GitKrakenは、無料プランと有料プランのあるプロプライエタリなソフトウェアです。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-local-git-connected-features = ローカルのGitと接続機能
    .body = GitCometの無料版は、ローカルリポジトリとGitのリモートを使います。<a href="/pro/">GitComet Pro</a>では、プルリクエスト、issue、ワークフローの実行を扱うために、ホスティングサービスへの直接接続が加わります。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-implementation = 実装
    .body = GitCometは、Rust、gitoxide、GPUで描画するインターフェースを使っています。性能を確かめるには、<a href="/git-gui-for-large-repositories/">ご自身のリポジトリで履歴、ステータス、差分</a>を試してください。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-as-merge-tool = mergeツールとして
    .body = GitCometは、コマンド1つで<code>git mergetool</code>と<code>git difftool</code>に登録でき、KDiff3とMeldの引数も受け付けるので、GitComet自身のウィンドウの外でも使えます。<a href="/merge-tool/">仕組みを見る</a>。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-platforms = 対応OS
    .body = どちらもLinux、macOS、Windowsに対応しています。GitCometはさらに3つすべてでARM64ネイティブ版を提供し、apt、AUR、Gentoo GURU、Nixpkgs、Homebrew、AppImage、Fedora RPM、Microsoft Storeなどからインストールできます。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-release-history = リリース履歴
    .body = 必要な機能がどのバージョンにあるかは、<a href="/changelog/">無料版の変更履歴</a>と<a href="/pro/changelog/">Proの変更履歴</a>で確認できます。

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-large-files = 大きなファイル
    .body = GitCometは、Git LFSのダウンロード、ロック、追跡に加え、git-annexのコンテンツ転送とspecial remoteに対応しています。これらはオープンソース版の機能で、インストール済みの<code>git-lfs</code>または<code>git-annex</code>を使います。<a href="/features/#repository">リポジトリ機能を見る</a>。

# GitKraken comparison, Connected workflows section: the small label above the section heading.
# origin: ai
compare-gitkraken-choose-kicker = サービスとつながるワークフロー

# GitKraken comparison, Connected workflows section: the section heading.
# origin: ai
compare-gitkraken-choose-title = レビューとissueの進め方に合うクライアントはどちらですか？

# GitKraken comparison, Connected workflows section: a card, its title and its text.
# origin: ai
compare-gitkraken-choose-review-pull-requests = プルリクエストのレビュー
    .body = <a href="https://help.gitkraken.com/gitkraken-desktop/pull-requests/">GitKraken Desktop</a>と<a href="/pro/#review">GitComet Pro</a>は、どちらもプルリクエストに対応しています。GitComet Proは、GitHub、GitLab、Azure DevOps、Bitbucket、Gitea、Forgejoに接続します。サーバーごとの制限は、<a href="/pro/self-hosted-pull-request-review/">セルフホスト環境のレビューガイド</a>をご確認ください。

# GitKraken comparison, Connected workflows section: a card, its title and its text.
# origin: ai
compare-gitkraken-choose-work-issues = issueの作業
    .body = GitKrakenには<a href="https://help.gitkraken.com/gitkraken-desktop/jira/">Jira連携</a>があります。GitComet Proでは、<a href="https://docs.gitcomet.dev/gitcomet-pro/explore/#issues">Explore</a>でGitHub、GitLab、Gitea、Forgejoのissueを作成、コメント、更新できます。

# GitKraken comparison, Connected workflows section: a note.
# origin: ai
compare-gitkraken-choose-note = <a class="feature-inline-link" href="/pro/#pricing">GitComet Proのライセンスを比較</a>するか、<a class="feature-inline-link" href="/download/">無料のローカルクライアントをダウンロード</a>してください。

# GitKraken comparison, FAQ section: the section heading.
# origin: ai
compare-gitkraken-faq-title = GitKrakenからの乗り換えに関する質問

# GitKraken comparison: the section heading.
# origin: ai
compare-gitkraken-try-title = 動作が重いリポジトリで試してみてください。

# GitKraken comparison: text.
# origin: ai
compare-gitkraken-try-installing-takes-minute-does = インストールは1分ほどで終わり、指示しない限りGitの設定には触れません。

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-gitcomet-free-alternative-gitkraken = GitCometは、GitKrakenの代わりに無料で使えますか？
    .answer = はい。GitCometのオープンソース版はAGPL-3.0で、個人でも商用でも無料です。アカウントは不要で、非公開リポジトリの制限もありません。有料のGitComet Proではプルリクエストのレビューとホスティングサービスとの連携が加わりますが、中心となるクライアントは無料です。

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-gitcomet-faster-than-gitkraken = GitCometはGitKrakenより速いですか？
    .answer = 2026年4月のLinuxでの比較では、Chromiumの履歴を閲覧できるようになるまで、GitComet v0.1.6で約1秒、GitKraken v11.10.0で25秒でした。この結果は、これらのバージョンとそのリポジトリでのものです。

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-can-i-review-pull = GitCometでプルリクエストのレビューやissueの作業はできますか？
    .answer = はい、GitComet Proでできます。レビューのために、GitHub、GitLab、Azure DevOps、Bitbucket、Gitea、Forgejoに接続します。Proは、GitHub、GitLab、Gitea、Forgejoのリポジトリのissueにも対応しています。無料版はローカルのGit作業を担います。

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-does-gitcomet-run-same = GitCometは、GitKrakenと同じOSで動きますか？
    .answer = どちらもLinux、macOS、Windowsで動きます。GitCometはさらに3つすべてでARM64ネイティブ版を提供し、apt、AUR、Gentoo GURU、Nixpkgs、Homebrew、AppImage、FedoraのRPMパッケージ、Microsoft Store、GitHub Releasesで配布しています。

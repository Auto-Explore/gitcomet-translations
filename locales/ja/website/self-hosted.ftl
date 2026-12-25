# Self-hosted review page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
self-hosted-page = セルフホスト環境のプルリクエストレビュー | GitComet Pro
    .description = GitHub Enterprise Server、GitLab Self-Managed、Azure DevOps Server、Bitbucket Data Center、Gitea、Forgejoのプルリクエストをデスクトップでレビューできます。
    .breadcrumb = セルフホストのレビュー

# Self-hosted review page: the page heading.
# origin: ai
self-hosted-heading = 自分のGitサーバーのプルリクエストをレビュー

# Self-hosted review page: the introduction under the heading.
# origin: ai
self-hosted-intro = GitComet Proは、デスクトップを6つのセルフホスト型Gitプラットフォームに直接つなぎます。差分を読み、行にコメントし、レビューを送信できます。GitLabでは、同じワークスペースでマージリクエストを開けます。

# Self-hosted review page: a button.
# origin: ai
self-hosted-watch-review = レビューの動画を見る

# Self-hosted review page: a button.
# origin: ai
self-hosted-compare-pro-licences = Proのライセンスを比較

# Self-hosted review page, Compatibility section: the small label above the section heading.
# origin: ai
self-hosted-hosts-kicker = 対応状況

# Self-hosted review page, Compatibility section: the section heading.
# origin: ai
self-hosted-hosts-title = どのセルフホストサービスに接続できますか？

# Self-hosted review page, Compatibility section: the introduction.
# origin: ai
self-hosted-hosts-lead = サーバーのバージョン、プロジェクトの設定、権限は、<a class="feature-inline-link" href="https://docs.gitcomet.dev/gitcomet-pro/forge-support-matrix/">ホスティングサービス対応表</a>で確認してください。使える判定、下書きの扱い、mergeの操作はサービスによって異なります。

# Self-hosted review page, Setup section: the small label above the section heading.
# origin: ai
self-hosted-connect-kicker = 設定

# Self-hosted review page, Setup section: the section heading.
# origin: ai
self-hosted-connect-title = 既存のcloneから最初のレビューまで

# Self-hosted review page, Setup section: the introduction.
# origin: ai
self-hosted-connect-lead = <a class="feature-inline-link" href="/pro/#get-started">専用のProクライアントをインストールして有効化</a>します。サーバーに接続できるコンピューターで、いつものリポジトリを開きます。

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-connect-host = 1. ホスティングサービスを接続する
    .body = Global SettingsでForge connectionsを開き、Create connectionを選びます。サービスの種類を選び、Use a tokenを選んで、お使いのサービスの<a href="https://docs.gitcomet.dev/gitcomet-pro/forge-connections/">トークンとサーバーURLのガイド</a>に従ってください。

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-approve-one-repository = 2. リポジトリを1つ承認する
    .body = 接続のRepository accessを開き、プロジェクトを選びます。<a href="https://docs.gitcomet.dev/gitcomet-pro/explore/">Explore</a>でそのプルリクエストを開きます。一覧が空の場合は、プロジェクトの承認と絞り込み条件を確認してください。

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-submit-review = 3. レビューを送信する
    .body = リクエストを開いてReviewを選びます。読みながらファイルに印を付け、コメントを追加し、Finish reviewを選びます。<a href="https://docs.gitcomet.dev/gitcomet-pro/review/">使える判定を送信</a>します。mergeは別の操作です。その前にパイプラインとbranchの規則を確認してください。

# Self-hosted review page, Setup section: a note.
# origin: ai
self-hosted-connect-note = 操作が見つからない場合は、<a class="feature-inline-link" href="/pro/changelog/">クライアントのバージョン</a>、トークンの権限、サーバーの対応状況を確認してください。<a class="feature-inline-link" href="/pro/#privacy">Proによるレビューデータの扱い</a>もご覧ください。

# Self-hosted review page, Questions section: the heading above the questions.
# origin: ai
self-hosted-questions-title = セルフホストのレビューに関する質問

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-my-self-hosted = セルフホストのGitサービスは、公開されている必要がありますか？
    .answer = いいえ。GitComet Proは、ホスティングサービスへのリクエストをデスクトップから直接送ります。必要なのは、VPN経由などでコンピューターからサーバーに接続できることだけです。ライセンスの有効化と定期的な確認は、別のGitCometアカウントサービスが行います。

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-connecting-forge-give = ホスティングサービスを接続すると、GitComet Proはすべてのリポジトリにアクセスできますか？
    .answer = いいえ。リポジトリは、デバイスごとに1つずつ承認します。アカウントの権限、トークンのスコープ、プロジェクトの規則は、引き続きホスティングサービス側で適用されます。Gitのfetchとpushには、これまでどおりのGitの認証が使われます。

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-where-do-forge-tokens = トークンとレビューコメントはどこに送られますか？
    .answer = ホスティングサービスの認証情報は、OSのキーチェーンに保存されます。公開したコメント、承認、mergeは、ホスティングサービスに直接送られます。任意のAI機能を有効にした場合、そのリクエストは選んだプロバイダーに送られます。

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-gitcomet-pro-licence-required = レビューにはGitComet Proのライセンスが必要ですか？
    .answer = はい。GitCometからプルリクエストをレビューして送信するには必要です。無料のデスクトップ版では、ローカルbranchの閲覧、変更の比較、merge conflictの解決ができます。

# Large repositories page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
large-repositories-page = 大規模なリポジトリとモノレポのためのGit GUI | GitComet
    .description = GitCometがChromiumの履歴を読み込み、commitを絞り込み、大きな差分を表示する様子をご覧ください。起動、ステータス、メモリを自分のモノレポで比べられます。
    .breadcrumb = 大規模なリポジトリ

# Large repositories page: the page heading.
# origin: ai
large-repositories-heading = 大規模なリポジトリとモノレポのためのGit GUI

# Large repositories page: the introduction under the heading.
# origin: ai
large-repositories-intro = GitCometは履歴をページごとに読み込むため、バックグラウンドの処理が続いている間も最新のcommitを見始められます。グラフを1つのbranch、作成者、ファイルに絞り込み、必要な変更だけをレビューできます。

# Large repositories page: a button.
# origin: ai
large-repositories-watch-history-search = 履歴検索の動画を見る

# Large repositories page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
large-repositories-chromium-kicker = Chromium · { $date }

# Large repositories page: the section heading.
# $seconds: a measured time in seconds, such as 1.05.
# origin: ai
large-repositories-chromium-title = Linuxで履歴とステータスの表示まで{ $seconds }秒

# Large repositories page: the introduction.
# $version: a version, such as v0.3.4.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# $count: how many runs were measured.
# $seconds: a measured time in seconds, such as 1.05.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
large-repositories-chromium-lead = GitComet { $version }で、{ $commits }件のcommitと{ $files }件の追跡対象エントリを持つChromiumのリポジトリを開きました。ウォームキャッシュでの{ $count }回の起動の中央値は{ $seconds }秒、準備完了時の常駐メモリの中央値は{ $residentGiB } GiBでした。<a class="feature-inline-link" href="/compare/#benchmark">ハードウェア、生データ、ベンチマークスクリプトを見る</a>。

# Large repositories page: the caption of a screenshot.
# origin: ai
large-repositories-chromium-filtering-commit-graph-caption = サンプルリポジトリでcommitグラフを作成者で絞り込んだところ。

# Large repositories page, On your machine section: the small label above the section heading.
# origin: ai
large-repositories-evaluate-kicker = お使いのコンピューターで

# Large repositories page, On your machine section: the section heading.
# origin: ai
large-repositories-evaluate-title = ワークフローの中で時間のかかる部分を試す

# Large repositories page, On your machine section: the introduction.
# origin: ai
large-repositories-evaluate-lead = どのGitクライアントでも同じリポジトリとbranchを使います。まず変更のない作業ツリーで始め、次に普段のローカルの変更がある状態で繰り返します。初回の起動は、2回目以降の起動と分けて記録してください。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-find-older-commit = 古いcommitを探す
    .body = 覚えている変更を1つ選び、件名またはSHAの先頭部分で検索します。それから<a href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history">履歴をファイルで絞り込み</a>、その変更の作成者までたどります。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-refresh-working-tree = 作業ツリーを更新する
    .body = 追跡対象のファイルを1つ編集してクライアントに戻り、変更済みとして表示されるまでの時間を確かめます。普段のビルドの後でも繰り返し、生成されたファイルや追跡対象外のパスもテストに含めてください。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-review-large-diff = 大きな差分をレビューする
    .body = どのクライアントでも、複数のファイルを変更した同じcommitを選びます。その中で一番大きなテキストファイルを開き、ファイルを切り替えて<a href="/features/#review">差分表示</a>を比べます。履歴の最初のページが速くても、この作業の速さはわかりません。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-separate-work-progress = 作業中の変更を分ける
    .body = レビュー用に、2つ目のbranchを<a href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees">リンクされたworktree</a>で開きます。途中の編集は最初の作業ツリーに残ります。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-check-memory-over-time = 時間とともに変わるメモリを確認する
    .body = 履歴が最初に表示されたとき、バックグラウンドの処理が落ち着いた後、大きな差分をいくつか開いた後の、プロセスのメモリを記録します。両方のクライアントで同じ指標を使ってください。

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-include-large-assets = 大きなファイルも含める
    .body = リポジトリで<a href="/features/#repository">Git LFSまたはgit-annex</a>を使っている場合は、どのファイルがすでにローカルにあるかを確認します。最初のリモートからの転送は、ローカルのコピーの表示とは分けて計測してください。

# Large repositories page, Questions section: the heading above the questions.
# origin: ai
large-repositories-questions-title = 大規模なGitリポジトリに関する質問

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-gitcomet-need-entire = 閲覧を始める前に、GitCometが履歴全体を読み込む必要はありますか？
    .answer = いいえ。GitCometは履歴をページごとに読み込みます。バックグラウンドの処理が続いている間に、最初のページが表示されることもあります。古いcommitを探したり、大きな差分を開いたりするのは別の操作です。

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-can-i-narrow-monorepo = モノレポを自分のチームの変更だけに絞り込めますか？
    .answer = 履歴をbranch、作成者、ファイルで絞り込むか、件名またはSHAの先頭部分で検索できます。絞り込みは表示を変えるだけで、作業ツリーやbranchの履歴には影響しません。

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-free-client-support = 無料のクライアントはGit LFSとgit-annexに対応していますか？
    .answer = はい。それぞれのコマンドラインツールをインストールすると、無料のクライアントでGit LFSのダウンロード、ロック、追跡や、git-annexの転送とspecial remoteを使えます。

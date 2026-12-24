# Comparison page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-page = GitCometとほかのGit GUIクライアントの比較
    .description = GitCometをGitHub Desktop、GitKraken、Sourcetree、KDiff3と比較します。Linuxでのベンチマークを確認し、お使いのマシンでChromiumのテストを再現できます。
    .og-title = GitCometとほかのGitクライアント
    .og-description = 対応するワークフロー、レビューツール、大規模なGitリポジトリで計測した性能を比較します。
    .breadcrumb = 比較

# Comparison page: the page heading.
# origin: ai
compare-heading = GitCometとほかのGitクライアントを並べて比較

# Comparison page: the introduction under the heading.
# origin: ai
compare-intro = 対応OS、Gitのワークフロー、プルリクエストのツールを比較します。ChromiumでのGitCometの計測方法と、テストの再現方法もご覧いただけます。

# Comparison page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-kicker = Chromiumベンチマーク · { $date }

# Comparison page: the section heading.
# origin: ai
compare-benchmark-title = GitCometがChromiumを開くのにかかる時間は？

# Comparison page: the introduction.
# $version: a version, such as v0.3.4.
# $seconds: a measured time in seconds, such as 1.05.
# $count: how many runs were measured.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# origin: ai
compare-benchmark-lead = Linuxでの{ $count }回の起動で、GitComet { $version }が履歴と作業ツリーのステータスを読み込む時間の中央値は<strong>{ $seconds }秒</strong>でした。リポジトリには{ $commits }件のcommitと{ $files }件の追跡対象エントリがあります。

# Comparison page: a card, its title and its text.
# origin: ai
compare-benchmark-what-we-timed = 計測した区間
    .body = GitCometのプロセスを開始してから、active_repo_readyのシグナルが出るまでです。リポジトリが開き、ステータスと履歴の最初のページの準備ができ、フォアグラウンドの処理が終わった時点です。バックグラウンドの索引作成は続いていることがあります。

# Comparison page: a card, its title and its text.
# $range: the shortest and longest time with its unit.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
compare-benchmark-what-we-measured = 計測した内容
    .body = 起動時間は{ $range }でした。準備完了時の常駐メモリの中央値は{ $residentGiB } GiBです。このLinuxのRSSの値には、常駐しているファイルマッピングと共有ページが含まれます。最大メモリや専有メモリの値は異なることがあります。

# Comparison page: a card, its title and its text.
# $cpu: the name of a processor.
# $memoryGiB: a number, such as 125.7.
# $kernel: a version number.
# $git: a version number.
# origin: ai
compare-benchmark-test-machine = テストに使ったマシン
    .body = { $cpu }、認識されているメモリ{ $memoryGiB } GiB、Linux { $kernel }、Git { $git }。1600 × 1000のXvfbディスプレイを使い、起動のたびに新しいGitCometのプロファイルを使いました。

# Comparison page: a note.
# origin: ai
compare-benchmark-note = それぞれ計測対象外のウォームアップを1回行った後に、5回の起動を2セット実行しました。OSのファイルキャッシュは温まった状態です。再起動後の最初の起動、別のGPU、変更の多い作業ツリーでは結果が変わることがあります。<a class="feature-inline-link" href="/git-gui-for-large-repositories/">自分のリポジトリで評価する方法</a>をご覧ください。

# Comparison page: text.
# $count: how many runs were measured.
# origin: ai
compare-benchmark-repeat-benchmark-inspect-all = ベンチマークを再現し、{ $count }回すべての結果を見る

# Comparison page: text.
# $commit: the full id of a commit, in an address.
# $short: the first characters of that id.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-start-full-local-clone = <a href="https://chromium.googlesource.com/chromium/src/+/{ $commit }">{ $short }時点のChromium</a>の完全なローカルcloneを用意します。LinuxにGitComet { $version }、Git、Node.js、Xvfbをインストールします。<a href="/benchmarks/benchmark-chromium.mjs" download>benchmark-chromium.mjs</a>を空の作業ディレクトリにダウンロードします。最初のコマンドのパスは、手元のcloneのパスに置き換えてください。テスト用のcheckoutはそのcloneのGitオブジェクトを共有するため、テスト中はcloneをそのまま残しておいてください。

# Comparison page: text.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-run-last-command-twice = 最後のコマンドを2回実行します。スクリプトは、更新の確認を無効にした状態でリリース版のデスクトップクライアントを起動し、<a href="https://github.com/Auto-Explore/GitComet/blob/{ $version }/crates/gitcomet-ui-gpui/src/startup_probe.rs">起動プローブ</a>を読み取ります。アクティブなリポジトリの準備ができると、その回は終了します。10回の経過時間の中央値と、それとは別に10回のRSSの中央値を取っています。

# Comparison page: a name for screen readers.
# origin: ai
compare-benchmark-chromium-launch-measurements-label = Chromiumの起動時間の計測結果

# Comparison page: the caption of a table of measurements.
# $version: a version, such as v0.3.4.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-caption = GitComet { $version }、{ $date }

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-batch = セット

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-run = 回

# Comparison page: a column heading.
# origin: ai
compare-benchmark-ready-ms = 準備完了（ms）

# Comparison page: a column heading. RSS is resident set size, a measure of memory.
# origin: ai
compare-benchmark-rss-kib = RSS（KiB）

# Comparison page: the small label above the section heading.
# $date: a year and month, such as 2026-04.
# origin: ai
compare-archive-kicker = 過去の記録 · { $date }

# Comparison page: the section heading.
# origin: ai
compare-archive-title = 以前に行った10のLinux向けGitクライアントのテスト

# Comparison page: the introduction.
# origin: ai
compare-archive-lead = 2026年4月に、同じChromiumのcloneで履歴を閲覧できるようになるまでの時間をクライアントごとに計測しました。GitCometとGitFiendが約1秒で並びました。3つのクライアントはクラッシュしました。この計測では、バージョン、終了時点、メモリの指標が上のテストと異なります。

# Comparison page, Side by side section: the small label above the section heading.
# origin: ai
compare-per-client-kicker = 個別の比較

# Comparison page, Side by side section: the section heading.
# origin: ai
compare-per-client-title = クライアントごとの比較

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-github-desktop = GitCometとGitHub Desktop
    .body = Linux、部分的なcommit、プルリクエストのcheckout、複数のホスティングサービスでのレビューには、どちらを使えばよいか。

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-gitkraken = GitCometとGitKraken
    .body = 最もよく知られたクロスプラットフォームのGit GUI。速度、ライセンス、無料プランの範囲の違い。

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-sourcetree = GitCometとSourcetree
    .body = Atlassianの歴史ある無料クライアント。Linux版が一度も提供されていないクライアントでもあります。

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-kdiff3 = GitCometとKDiff3
    .body = mergeツールに絞った比較。GitCometはKDiff3の引数をそのまま受け付けるので、スクリプトを変えずに置き換えられます。

# Comparison page: the section heading.
# origin: ai
compare-try-title = ご自身で試してみてください。

# Comparison page: text.
# origin: ai
compare-try-point-at-largest-repository = 手元で一番大きなリポジトリで試してください。あなたにとって意味のあるベンチマークは、それだけです。

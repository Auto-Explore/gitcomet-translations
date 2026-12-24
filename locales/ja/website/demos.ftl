# Video “GitComet in 44 Seconds”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-intro = 44秒でわかるGitComet
    .search-title = 44秒でわかるGitComet：高速なGit GUIのツアー
    .search-description = 高速でオープンソースのGit GUI、GitCometを44秒で紹介します。リポジトリをタブで開き、commitを探し、差分を確認して、目的のはっきりしたcommitを作ります。
    .description = リポジトリとworktreeをタブで開き、commitを探し、変更を確認して、目的のはっきりしたcommitを作ります。この短いツアーでは、GitCometでの日常的なGitの作業の流れを紹介します。
    .feature = GitCometの機能を見る
    .step-1 = Ctrl+Nで新しいウィンドウを開きます。複数のリポジトリのフォルダーをようこそ画面にドロップすると、タブとして開きます。
    .step-2 = サイドバーから、リポジトリとリンクされたworktreeを開きます。タブの切り替えはCtrl+Tabです。
    .step-3 = Ctrl+Fでログ内のcommitを探し、commitを選択して変更を確認します。
    .step-4 = Alt+Downで次の変更へ、F4で次のファイルへ移動します。
    .step-5 = Spaceでファイルをstageして次へ進みます。commitメッセージを書き、Ctrl+Enterでstage済みの変更をcommitします。

# Video “Worktrees, Files and Branches”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-worktrees = worktree、ファイル、branch
    .search-title = Git GUIで扱うGitのworktree、ファイル、branch
    .search-description = 別のGit worktreeのcommitしていない変更をログから確認し、ファイルを複製して名前を変え、GitCometから離れずにbranchを作成します。
    .description = 別のworktreeのcommitしていない変更をログから確認し、サイドバーでファイルを複製して名前を変え、GitCometから離れずにbranchを作成してcheckoutします。
    .feature = 日常のワークフローを見る
    .step-1 = ログでWorktree changesを選ぶと、別のタブを開かずに、リンクされたworktreeのcommitしていないファイルを確認できます。
    .step-2 = Alt+Downで差分の変更を順に見ていきます。
    .step-3 = Filesサイドバーを開き、ファイルを選択してCtrl+Dで複製します。コピーの名前はその場で変更できます。
    .step-4 = Ctrl+Pでコマンドパレットを開き、branchを作成するコマンドを選びます。
    .step-5 = Checkoutを選択した状態で新しいbranchの名前を入力し、Enterを押すと、branchが作成されて切り替わります。

# Video “Travel Through Your History”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-history = 履歴をさかのぼる
    .search-title = Gitのmergeをrevertし、履歴を視覚的に閲覧
    .search-description = GitCometでGitの履歴表示を切り替え、履歴を残したまま誤ったmergeをrevertし、以前のリリースからhotfix branchを作成します。
    .description = 履歴の表示を選び、履歴を残したまま誤ったmergeをrevertし、以前のリリースからhotfix branchを作成します。GitCometは、別のworktreeの変更もログに直接表示します。
    .feature = 履歴と比較の機能を見る
    .step-1 = 履歴モードをFirst-parentにすると本線をたどり、Merges onlyにするとmergeだけを確認し、All branchesにするとグラフ全体を見られます。
    .step-2 = 誤ったmergeを選択し、Rでrevertします。残す本線として、mainに属する親を選びます。
    .step-3 = revertを確定します。GitCometは、それまでの履歴をそのまま残し、mergeの変更を打ち消す新しいcommitを作成します。
    .step-4 = 以前のリリースのcommitを右クリックし、Create branch from this commitを選びます。hotfix branchに名前を付けてcheckoutします。
    .step-5 = ログで別のworktreeの変更を選択すると、タブを切り替えずに作業中の内容を確認できます。

# Video “Merge Conflicts, Solved”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-merge = merge conflictをすっきり解決
    .search-title = Gitのmerge conflictを視覚的に解決
    .search-description = 結果が明らかなGitのmerge conflictはGitCometが解決します。残りはどちらか一方を選ぶか両方を残し、その後にcommitします。
    .description = conflictのあるファイルが2つあるGitのmergeを解決します。結果が明らかなconflictはGitCometが処理し、残りはどちらか一方を選ぶか両方の変更を残して、結果をcommitします。
    .feature = mergeツールを見る
    .step-1 = 機能branchをmainにmergeします。まだconflictが残っているファイルがGitCometに表示されます。
    .step-2 = 最初のファイルを開きます。明らかなconflictはすでに解決されています。結果を確認し、保存してstageします。
    .step-3 = conflictが残っているファイルを開きます。base、local、remoteの各バージョンを、解決した結果と並べて確認します。
    .step-4 = Cを押すと、現在のconflictでremote側を採用します。Shift+F3で次のconflictに移動し、Dで両側を残します。
    .step-5 = まとめた結果を確認し、ファイルを保存してstageし、mergeをcommitします。

# Video “Rewrite History, Cleanly”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-rebase = 履歴をきれいに書き換える
    .search-title = Gitの対話的なrebase：squash、並べ替え、reword
    .search-description = GitCometの対話的なrebaseでbranchを整理します。fixup commitを自動でまとめ、commitをドラッグして並べ替え、わかりにくいメッセージを書き直します。
    .description = GitCometの対話的なrebaseエディターでbranchを整理します。fixup commitを対象のcommitにまとめ、残りのcommitを並べ替え、わかりにくいcommitメッセージを書き直してから、rebaseを完了します。
    .feature = 履歴の書き換えを見る
    .step-1 = commitの操作メニューから、機能branchの対話的なrebaseを開きます。
    .step-2 = autosquashで、fixup commitを修正対象のcommitにまとめます。できあがった順序をエディターで確認します。
    .step-3 = branchの履歴に並べたい順序になるよう、commitをドラッグします。
    .step-4 = あいまいなcommitメッセージにはRewordを選び、rebaseを続行します。入力を求められたら、わかりやすいメッセージを入力して保存します。
    .step-5 = 完成したbranchの履歴を確認し、commitの順序と名前が意図したとおりになっていることを確かめます。

# Video “Stage Only What Matters”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-staging = 必要なものだけをstage
    .search-title = Gitで行単位のstage（部分的なstage）
    .search-description = GitCometで、ファイルの中の必要な行だけをstageし、デバッグ用の行を破棄し、誤字をその場で直してから、変更ごとに分けてcommitします。
    .description = 1つのファイルの複数の編集を、目的のはっきりしたcommitに分けます。修正だけを選んでstageし、デバッグ用の行を破棄し、残った誤字をGitCometの中で直してから、残りをcommitします。
    .feature = 行単位のstageを見る
    .step-1 = 差分で修正に含まれる変更行を選択し、その行だけをstageします。
    .step-2 = ほかの必要な編集を残したまま、消し忘れたデバッグ用の行を破棄します。
    .step-3 = stageした修正のメッセージを書き、Ctrl+Enterでそれだけをcommitします。
    .step-4 = Alt+Eを押して、残った誤字をその場で直します。Ctrl+Sでファイルを保存し、差分に戻ります。
    .step-5 = Spaceで残りの変更をstageし、別にcommitします。これで、履歴に目的のはっきりしたcommitが2つできました。

# Video “Pick the Fix, Leave the Rest”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-cherry-pick = 修正だけを取り込み、残りは置いておく
    .search-title = GUIで行うGitのcherry-pickとsquash
    .search-description = GitCometで、機能branchの修正を1つだけmainにcherry-pickし、まだpushしていない2つのcommitをpushの前に1つにsquashします。
    .description = branchの残りをmergeせずに、機能branchの修正を1つだけmainに取り込みます。その後、まだpushしていない2つのcommitを、pushの前に1つのcommitにsquashします。
    .feature = cherry-pickとsquashを見る
    .step-1 = mainに比較用の印を付け、機能branchと比較して、必要な修正を見つけます。
    .step-2 = mainをcheckoutした状態で、修正のcommitを右クリックし、Cherry-pickを選びます。そのcommitの変更だけがmainに入ります。
    .step-3 = mainにある新しいcommitと、まだpushしていないもう1つのcommitを確認します。
    .step-4 = Shiftを押しながら2つのcommitを選択し、操作メニューを開いてSquash 2 commitsを選びます。
    .step-5 = まとめたメッセージを確認し、squashを完了します。選んだ変更が1つのcommitになり、pushできる状態になりました。

# Video “Make It Yours”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-themes = 自分好みに
    .search-title = Git GUIのテーマ、文字サイズ、ワークスペース
    .search-description = 文字サイズを変え、31種類の組み込みテーマを切り替え、GitCometのワークスペースごとに見た目を変えられます。変更は作業中にその場で反映されます。
    .description = 文字サイズを調整し、GitCometの組み込みテーマを切り替え、独自の見た目を持つ別のワークスペースを開きます。テーマの変更は作業中にすぐ反映されます。
    .feature = テーマとカスタマイズを見る
    .step-1 = Ctrl+,でSettingsを開き、Appearanceを選びます。
    .step-2 = アプリが読みやすくなるように、インターフェースの文字サイズを調整します。
    .step-3 = この録画に出てくる31種類の組み込みテーマから選びます。テーマを選択すると、アプリの表示が変わります。
    .step-4 = Ctrl+Shift+Rでリポジトリとワークスペースの切り替え画面を開き、別のワークスペースを選びます。
    .step-5 = ワークスペースごとにテーマが保たれるので、2つの作業環境を見分けやすくなります。

# Video “Borrow Changes, Commit Later”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-apply-changes = 変更を借りて、commitは後で
    .search-title = 別のGit branchからcommitせずにファイルをコピー
    .search-description = 別のGit branchから、commitは取り込まずに選んだファイルだけを持ってきます。GitCometがstageするので、commitの前に確認できます。
    .description = 別のbranchのcommitを取り込まずに、選んだファイルだけを適用します。GitCometが現在のbranchで選んだ変更をstageするので、commitを作る前に確認できます。
    .feature = リポジトリの操作を見る
    .step-1 = mainをcheckoutした状態で、機能branchをmainと比較し、違いのあるファイルを確認します。
    .step-2 = 取り込みたい変更ファイルをCtrlキーを押しながらクリックし、ほかのファイルは選択しないでおきます。
    .step-3 = Apply changesを選びます。適用した変更をcommitするかどうか尋ねられたら、Noを選びます。
    .step-4 = 作業ツリーに戻ります。選んだ変更はmainでstageされていて、新しいcommitは作られていません。
    .step-5 = stage済みの差分を確認し、必要なら変更を調整して、準備ができたらcommitします。

# Video “Diffs You Can Actually Read”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-diffs = 本当に読める差分
    .search-title = GitでのMarkdown、Mermaid、画像の差分
    .search-description = 表示用に描画されたMarkdown、Mermaidの図、表、画像の変更をGitCometで左右に並べて確認できます。元のテキストにも切り替えられます。
    .description = 表示用に描画されたMarkdown、Mermaidの図、表、画像の変更をGitCometで確認します。変更前と変更後を左右に並べて比べ、正確な編集内容が必要なときは元のテキストに切り替えます。
    .feature = 差分とプレビューの機能を見る
    .step-1 = 変更されたMarkdown文書を差分で開きます。プレビューでは、表やMermaidの図も含めて文書が描画されます。
    .step-2 = Alt+Sを押すと、描画した変更前と変更後を左右に並べて比較できます。
    .step-3 = 元のテキストに切り替えて、Markdownと図の構文のどこが変わったかを正確に確認します。
    .step-4 = 変更されたSVG画像を開き、2つのバージョンを左右に並べて見比べます。

# Video “Diff the Code, Not the Lines”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-difftastic = 行ではなくコードを比較
    .search-title = Git GUIに組み込まれたDifftasticの構造的な差分
    .search-description = GitCometにはDifftasticの構造的な差分が組み込まれています。行ではなく変わったトークンが見え、書式だけの変更も見分けられます。追加のインストールは不要です。
    .description = GitComet 0.3.1に組み込まれたDifftasticで、コードの構造を比較します。別の要素で囲まれたコンポーネントの変更されたトークンを確認し、整形し直したHTMLの中の編集を見つけ、書式だけの変更を見分けます。分割表示とインライン表示の両方で使え、追加のインストールは不要です。
    .feature = GitCometのDifftasticを見る
    .step-1 = 変更されたTSXコンポーネントを行単位の差分で開きます。新しい囲みとインデントの変化により、コンポーネントの大部分が変更として表示されます。
    .step-2 = 差分ビューアーの歯車を開き、Diff engineでDifftasticを選びます。変わったトークンだけが強調され、変わっていないコードは読みやすいままです。
    .step-3 = 整形し直したHTMLファイルを開きます。Difftasticは、行の折り返しに紛れた、パスワードの最小文字数の8から12への変更を強調します。
    .step-4 = 整形し直した価格表示の関数を開きます。GitCometは「No syntactic changes; text differs」と表示し、Show line changesでテキストの編集を確認できます。
    .step-5 = Ctrl+,でSettingsを開き、Diffを選び、Diff engineでDifftasticを選ぶと、既定になります。分割表示でもインライン表示でも使えます。

# Video “Don’t Miss What’s New, Fetch Automatically”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-auto-fetch = 新しい変更を見逃さない自動fetch
    .search-title = 開いているすべてのリポジトリを自動でgit fetch
    .search-description = 自動fetchを有効にすると、GitCometが開いているすべてのリポジトリをバックグラウンドでfetchし、新しいcommitが各タブに表示されます。
    .description = 自動fetchを有効にすると、GitCometが開いているすべてのリポジトリをバックグラウンドでfetchし、新しいcommitが各タブに表示されます。GitComet 0.3.3では、以前のcommitメッセージの修正、リモートの非表示、特定のbranchに絞った履歴の表示、branchをworktreeで開くこともできます。
    .feature = リポジトリの操作を見る
    .step-1 = Ctrl+,でSettingsを開き、Remotesを選び、Automatically fetch repositoriesを有効にします。fetchの間隔を分単位で設定します。
    .step-2 = GitCometは、開いているすべてのリポジトリをバックグラウンドでfetchします。pullはしません。各リポジトリのタブには取り込み待ちのcommit数が、サイドバーにはmainがどれだけ遅れ、どれだけ進んでいるかが表示されます。
    .step-3 = 3つ前のcommitを選択し、Commit detailsの鉛筆をクリックします。メッセージの誤字を直し、Ctrl+Enterでcommitを更新します。
    .step-4 = サイドバーでリモートを右クリックし、Hide from history graphを選びます。そのbranchは履歴に表示されなくなります。
    .step-5 = branchを右クリックしてFocusを選ぶと、その履歴だけが表示されます。Stop focusでグラフ全体に戻ります。
    .step-6 = branchを右クリックしてOpen in new worktreeを選び、Enterで追加します。すでにworktreeにcheckoutされているbranchなら、Open worktreeを選ぶとそのタブに直接移動できます。

# Video “Keep Your Hands on the Keyboard”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-keyboard = キーボードから手を離さずに
    .search-title = Gitのキーボードショートカット：確認、stage、push
    .search-description = GitComet 0.3.4では、キーボードショートカットでcommitを確認し、変更をブロックごとにstageし、commitしてpushできます。ショートカットは検索できる早見表で見つかります。
    .description = GitComet 0.3.4では、マウスに触れずにcommitを確認し、作業をブロックごとにstageしてpushできます。検索できる早見表で操作やキーからショートカットを探し、消し忘れたデバッグ用の行を破棄し、commitとpushを一度に行います。
    .feature = キーボードでのワークフローを見る
    .step-1 = Ctrl+/でキーボードショートカットの早見表を開きます。操作またはキーで検索し、Escで閉じます。
    .step-2 = グラフでcommitを選択し、Enterでそのファイルを開きます。もう一度Enterを押すと差分が開き、Downで変更を順に見ていけます。
    .step-3 = Escでグラフに戻ります。UpでUncommitted changesを選択し、Enterで作業中の変更を開きます。
    .step-4 = Sを押して、枠で囲まれた変更ブロックをstageします。残りのブロックを移動しながら、commitしたい変更をstageします。
    .step-5 = Uを押して、消し忘れたデバッグ用の行を破棄します。次のファイルが自動で開くので、不要な変更も破棄します。
    .step-6 = commitメッセージを書き、Ctrl+Shift+Enterでcommitとpushを一度に行います。グラフに戻ると、commitがoriginと同期していることがわかります。

# Video “Review Pull Requests Without a Browser”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-pro-review = ブラウザーなしでプルリクエストをレビュー
    .search-title = Git GUIからプルリクエストをレビューしてmerge
    .search-description = GitComet Proでプルリクエストをレビューします。ファイルをレビュー済みにし、行にコメントし、承認とmergeまでブラウザーなしで行い、コーディングエージェントも確認できます。
    .description = GitComet Proでプルリクエストを選び、GitCometの差分で読み、行にコメントし、ブラウザーを開かずに承認してmergeします。その後、Historyでコーディングエージェントを確認し、自分のAIでcommitメッセージを書きます。
    .feature = GitComet Proのレビューを見る
    .step-1 = Exploreを開いてPull requestsを選びます。レビューを待っているプルリクエストが一覧に並びます。1つ選んで説明とやり取りを読み、Reviewを選びます。
    .step-2 = プルリクエストの変更ファイルがGitCometの差分で開きます。読みながらRを押して、ファイルをレビュー済みにします。ファイル一覧に、いくつ終わったかが表示されます。
    .step-3 = 行を選択し、Cでコメントします。Save as draftを選ぶと、レビューを終えるまでコメントが端末に保存されます。Commentを選ぶと、すぐに投稿されます。
    .step-4 = Finish reviewを選びます。すべてのファイルがレビュー済みで下書きが1件残っている状態で、Approve and finishを選びます。判定と下書きは一緒にホスティングサービスへ送られます。レビューを終えてもmergeされることはありません。
    .step-5 = プルリクエストのChecksタブを開いてチェックが通ったことを確認し、GitCometから直接mergeします。
    .step-6 = Historyでは、コーディングエージェントのセッションが、関係するcommitの横に状態とともに表示されます。セッションを右クリックすると、前面に表示したり、再開コマンドをコピーしたり、その場所でターミナルを開いたりできます。
    .step-7 = 変更をstageし、commitメッセージ欄のきらめきのアイコンを使います。ツールチップに、何を送信し、どのプロバイダーが答えるかが表示されます。AIは、有効にするまでオフのままです。

# How long a video is.
# $seconds: a whole number, such as 44.
# origin: ai
video-length = { $seconds }秒

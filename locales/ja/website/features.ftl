# Features page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
features-page = 機能 | Linux、macOS、Windows向けGit GUI、GitComet
    .description = 行単位のstage、commitグラフ、対話的rebase、Git Flow、conflict解決の支援、blame、組み込みエディターを、ローカルファーストのGit GUIにまとめました。
    .og-title = GitCometの機能
    .og-description = 行単位のstage、対話的rebase、conflict解決の支援、blame、パーマリンク、組み込みのターミナルとエディターを、ローカルファーストのGit GUIにまとめました。
    .breadcrumb = 機能

# Features page: the page heading.
# origin: ai
features-heading = Gitのワークフローのすべてを1か所に

# Features page: the introduction under the heading.
# origin: ai
features-intro = GitCometは、Rustで書かれたデスクトップ向けGitクライアントです。<a class="feature-inline-link" href="https://github.com/GitoxideLabs/gitoxide" target="_blank" rel="noreferrer noopener">gitoxide</a>でリポジトリを直接読み、GPUで描画し、リポジトリの閲覧と編集はすべてお使いのマシン上で行います。fetch、pull、pushには、設定済みのremoteを使います。

# Features page: a note.
# origin: ai
features-note = 目の前の変更からそのまま作業できます。commitを右クリックしてcherry-pick、branchを右クリックして比較、選択した差分の行を右クリックしてstage。ファイル、stash、worktreeにもそれぞれの操作があります。

# Features page: a button shown on phones instead of the download button.
# origin: ai
features-watch-demos = デモを見る

# Features page, Review section: the small label above the section heading.
# origin: ai
features-review-kicker = レビュー

# Features page, Review section: the section heading.
# origin: ai
features-review-title = 本当に読める差分

# Features page, Review section: the introduction.
# origin: ai
features-review-lead = Gitクライアントで過ごす時間のほとんどは、変更を読む時間です。GitCometは差分をプレビュー欄ではなく、メインの表示として扱います。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-inline-side-by-side = インラインと左右に並べた表示
    .body = <kbd>Alt</kbd>+<kbd>I</kbd>と<kbd>Alt</kbd>+<kbd>S</kbd>でレイアウトを切り替え、矢印キーで変更されたファイルを順に見られます。スクロールの同期は、縦、横、両方、オフから選べます。ほとんど変わっていないファイルでは、変更行だけの表示に折りたためます。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-every-file-one-view = すべてのファイルを1つの表示で
    .body = Scroll through all filesをオンにすると、ファイルを1つずつ開かずに、commitや比較の全体を1つのスクロール表示で読めます。レイアウトと前後の行の表示は、ファイルごとに変えられます。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-diff-beside-history = 履歴の隣に差分を
    .body = 差分は、commitグラフの上、下、横、ウィンドウのどちらの端にも、2台目のディスプレイの専用ウィンドウにも置けます。ワークスペースごとにレイアウトが記憶されます。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-syntax-highlighting = 構文の色分け
    .body = 差分とエディターの表示で、プログラミング言語、設定ファイル、マークアップ言語を色分けします。お好みでコメントを斜体にできます。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-more-than-plain-text = プレーンテキスト以上のもの
    .body = 一般的なHTMLとオフラインのMermaid図を含むMarkdownを整形して表示します。画像の2つのバージョンは、左右に並べて、スワイプで、または透過で比較できます。git-cryptやtranscryptで暗号化されたファイルも、<code>git diff</code>と同じように読める差分で表示します。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-find-place-long-diff = 長い差分でも迷わない
    .body = 差分の横のマーカーマップで、ファイル全体のどこに変更があるかがわかり、クリックするとその場所に移動します。差分の検索では、大文字と小文字の区別、単語単位、正規表現を使えます。大文字と小文字だけの変更を無視することもできます。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-own-diff-tool = いつもの差分ツールで
    .body = ファイルを右クリックすると、MeldやKDiff3など、Gitの設定にある外部ツールで差分やconflictを開けます。GitCometは一時的なコピーを比較するので、作業ツリーはそのままです。

# Features page, Review section: the caption of a screenshot.
# origin: ai
features-review-side-by-side-caption = 構文の色分けと単語単位の強調表示が付いた、左右に並べた差分。

# Features page, Staging section: the small label above the section heading.
# origin: ai
features-staging-kicker = stage

# Features page, Staging section: the section heading.
# origin: ai
features-staging-title = 意図したものだけをcommit

# Features page, Staging section: the introduction.
# origin: ai
features-staging-lead = 1つのcommitに1つの内容だけが入っていると、レビューが楽になります。GitCometなら、ファイルを書き直さずに作業を分けられます。

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-file-hunk-single-line = ファイル、hunk、1行単位
    .body = 修正をほかの編集と分けておけます。変更行や選択範囲を右クリックしてその行だけをstageまたはunstageするか、hunk全体を選びます。差分の余白からも操作できます。<kbd>Space</kbd>を押すと、現在のファイルをstageして次のファイルに移動します。

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-discard-care = 慎重に破棄
    .body = ファイル全体ではなく1つのhunkだけを破棄したり、直前のcommitをamendしたりできます。conflictマーカーが残っているファイルをstageする前には警告が表示されます。

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-commit-message-fits = きちんと収まるcommitメッセージ
    .body = 件名と説明は別々の欄に書きます。行が長すぎると桁数の表示と色で知らせ、説明は入力中に72桁で折り返されます。Authorの行には、そのcommitにGitが記録する作成者が表示されます。

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-ignore-without-leaving = その場でignore
    .body = 生成されたファイルをcommitに含めないようにできます。追跡対象外のファイルを右クリックして、正確な名前、フォルダー、拡張子を<code>.gitignore</code>に追加します。

# Features page, History section: the small label above the section heading.
# origin: ai
features-history-kicker = 履歴

# Features page, History section: the section heading.
# origin: ai
features-history-title = リポジトリが大きくても速い履歴

# Features page, History section: the introduction.
# origin: ai
features-history-lead = GitCometは、グラフの読み込みを続けながら履歴の最初のページを表示します。<a class="feature-inline-link" href="/git-gui-for-large-repositories/">大規模なリポジトリでの使い方</a>と<a class="feature-inline-link" href="/compare/#benchmark">Chromiumのベンチマークの再現方法</a>をご覧ください。

# Features page, History section: a card, its title and its text.
# origin: ai
features-history-rendered-commit-graph = commitグラフ
    .body = 独自のキャンバスに描くグラフで、数万件のcommitを持つリポジトリ向けに調整されています。まだpushしていないcommitは、破線と白抜きの点で表示されます。表示する列を選び、選択したcommitのつながりを強調表示できます。

# Features page, History section: a card, its title and its text.
# origin: ai
features-history-filter-down-change-want = 探している変更まで絞り込む
    .body = 件名、作成者、SHAの先頭部分で履歴全体を検索でき、大文字と小文字の区別、単語単位、正規表現も使えます。選んだbranchやremoteだけに絞ったり、グラフからremoteを隠したり、作成者やファイルで絞り込んだりできます。ツール用や管理用のrefは標準では非表示で、Settingsで変更できます。<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history" target="_blank" rel="noreferrer noopener">履歴の絞り込み方</a>をご覧ください。

# Features page, History section: a card, its title and its text.
# origin: ai
features-history-compare-anything = 何でも比較
    .body = commit、branch、tagを右クリックして作業ツリーと比較したり、別のリビジョンと比較するために印を付けたりできます。作業ツリーとの比較は、編集に合わせて更新されます。任意のcommit時点のリポジトリ全体も閲覧できます。

# Features page, Rewriting section: the small label above the section heading.
# origin: ai
features-rewriting-kicker = 履歴の書き換え

# Features page, Rewriting section: the section heading.
# origin: ai
features-rewriting-title = rebaseのtodoを手で書かずにbranchを整理

# Features page, Rewriting section: the introduction.
# origin: ai
features-rewriting-lead = 履歴の書き換えこそ、GUIの出番です。操作は言葉にすれば簡単ですが、ターミナルでは間違えやすいものです。

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-interactive-rebase = 対話的rebase
    .body = commitの右クリックメニューから対話的rebaseを開始します。ドラッグでcommitを並べ替え、pick、reword、squash、fixup、dropを選びます。Autosquashは、Gitと同じように<code>fixup!</code>と<code>squash!</code>のcommitをまとめます。

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-edit-commit-message = commitメッセージの編集
    .body = commitの詳細にある鉛筆アイコンをクリックしてメッセージを編集し、Update commitを選びます。そのcommitがすでにupstreamにある場合、GitCometは確認を求めます。<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/reviewing-changes/#edit-a-commit-message" target="_blank" rel="noreferrer noopener">commitメッセージの編集方法</a>と、書き換えができる条件をご覧ください。

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-cherry-pick-squash = cherry-pickとsquash
    .body = branch全体をmergeせずに、1つの変更だけを現在のbranchに取り込めます。commitを右クリックしてCherry-pickを選んでください。複数のcommitを選んで対話的にcherry-pickしたり、メッセージをその場で確認しながら連続するcommitをsquashしたりできます。

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-get-back-out-again = いつでも元に戻れる
    .body = soft、mixed、hardのresetや、進行中のmerge、rebase、cherry-pickの中止ができます。GitCometは、リポジトリがどの操作の途中にあるかも表示します。

# Features page, Repository section: the small label above the section heading.
# origin: ai
features-repository-kicker = リポジトリ

# Features page, Repository section: the section heading.
# origin: ai
features-repository-title = 描きやすい部分だけでなく、Gitのすべてを

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-branches-remotes-tags = branch、remote、tag
    .body = 作業に取り込む前に、branchを比較できます。サイドバーで右クリックして、比較、merge、squash、rebaseを選びます。checkoutせずにbranchをfast-forwardしたりpushしたりもできます。upstreamとremoteのURLの管理、merge済みbranchの整理、軽量tagや注釈付きtagの作成にも対応しています。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-git-flow = Git Flow
    .body = feature、release、hotfixの各branchの開始、完了、更新ができます。インストールするものはありません。GitCometは、git-flow AVH、git-flow-next、Sourcetreeで設定されたリポジトリに対応し、コマンドの実行前にconflictをプレビューし、完了後にはUndoを使えます。<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/branch/#git-flow" target="_blank" rel="noreferrer noopener">Git Flowガイド</a>をご覧ください。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-worktrees = worktree
    .body = コンテキストメニューから、branchを新しいworktreeで直接開けます。同じリポジトリの開いているworktreeは1つのタブグループにまとまり、サイドバーでは更新順、branch順、フォルダー順に並べ替えられます。worktreeを削除しても、branchは削除を選ばない限り残ります。<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees" target="_blank" rel="noreferrer noopener">リンクされたworktreeのガイド</a>をご覧ください。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-submodules = submodule
    .body = submoduleには差分の概要とインライン差分が表示され、submoduleのコマンドは実行前に信頼するかどうかを確認します。checkout、pull、mergeの後、各submoduleは親が記録しているcommitに移動します。submoduleのremoteにないcommitを公開してしまうpushは止まります。GitCometが<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/submodules/#keep-submodules-in-step-with-the-parent" target="_blank" rel="noreferrer noopener">submoduleを同期させる仕組み</a>をご覧ください。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-stashes-patches = stashとパッチ
    .body = 途中の作業を脇に置いておけます。すべてでも、選んだファイル、hunk、行だけでもかまいません。保存したstashを右クリックして、apply、pop、dropができます。1つまたは一連のcommitをパッチファイルとして書き出したり、パッチをindexや作業ツリーに適用したりもできます。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-push-pull-way-want = pushもpullも思いどおりに
    .body = pullは、merge、rebase、fast-forwardのみ、可能ならfast-forwardから選べ、upstreamからでも別のリモートbranchからでも行えます。Push up to hereでbranchの一部だけをpushしたり、force-with-leaseで強制pushしたりでき、upstreamよりどれだけ進んでいるか、遅れているかもわかります。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-commit-amend-skip-hooks = commit、amend、フックのスキップ
    .body = メッセージ欄からCommitまたはCommit &amp; Pushを選びます。Amendにチェックを入れると直前のcommitを置き換え、Skip hooksにチェックを入れるとそのウィンドウで<code>pre-commit</code>、<code>commit-msg</code>、<code>pre-push</code>を省きます。Git LFSの内容は、その場合でもpushの前にアップロードされます。<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/#amend-and-skip-hooks" target="_blank" rel="noreferrer noopener">amendとフックのスキップ</a>についてご覧ください。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-automatic-fetch = 自動fetch
    .body = Global Settings → Remotesでバックグラウンドのfetchを有効にすると、開いているリポジトリが最新に保たれます。各タブにはpullまたはpush待ちのcommit数が、Pullメニューにはfetchの状態が表示されます。変更をいつ取り込むかはご自身で決められます。<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/fetch-pull-and-push/#automatic-fetch" target="_blank" rel="noreferrer noopener">自動fetchの設定と状態</a>をご覧ください。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-bare-repositories = bareリポジトリ
    .body = bareリポジトリで、commit済みのファイルと履歴の閲覧、fetchとpush、リンクされたworktreeの管理ができます。Git Bareバッジは、作業ツリーが必要な操作を説明します。<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/repository/#bare-repositories" target="_blank" rel="noreferrer noopener">bareリポジトリへの対応と変換</a>についてご覧ください。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-clone-progress-can-cancel = 進み具合が見えて、中止もできるclone
    .body = cloneの進み具合をリアルタイムで表示し、途中で中止できます。認証情報、SSHのパスフレーズ、ホストの確認は、隠れたターミナルではなくアプリ内に表示されます。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-git-lfs-git-annex = Git LFSとgit-annex
    .body = 大きなファイルの状態と内容を差分で確認できます。LFSのファイルのダウンロード、追跡、ロックや、リポジトリとspecial remoteの間でのgit-annexの内容の取得、コピー、移動ができます。コマンドを使うには、<code>git-lfs</code>または<code>git-annex</code>をインストールしてください。<a class="feature-inline-link" href="https://github.com/Auto-Explore/GitComet/blob/main/docs/git-lfs.md" target="_blank" rel="noreferrer noopener">LFSガイド</a>と<a class="feature-inline-link" href="https://github.com/Auto-Explore/GitComet/blob/main/docs/git-annex.md" target="_blank" rel="noreferrer noopener">git-annexガイド</a>をご覧ください。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-blame-reads-like-history = 履歴のように読めるblame
    .body = 任意のリビジョンの任意のファイルに、各行の由来を付けて表示します。行は新しさに応じて色分けされ、commitしていない行にはstage済みかどうかが示され、どの行からもその行を加えたcommitに移動できます。

# Features page, Repository section: the caption of a screenshot.
# origin: ai
features-repository-blame-shaded-by-caption = 各行が最後に変わった時期で色分けしたblame。

# Features page, Workflow section: the small label above the section heading.
# origin: ai
features-workflow-kicker = ワークフロー

# Features page, Workflow section: the section heading.
# origin: ai
features-workflow-title = ウィンドウを離れる理由を減らす

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-edit-files-place = その場でファイルを編集
    .body = 構文の色分けと自動保存（任意）を備えた組み込みエディターです。<kbd>Alt</kbd>+<kbd>E</kbd>を押し、差分で見つけた誤字を直し、保存してstageします。

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-embedded-terminal = 組み込みターミナル
    .body = パネルの中に本物のシェルがあり、GUIが置き換えるべきではないコマンドを実行できます。外部のターミナルやコードエディターも、ショートカット1つで開けます。

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-command-palette = コマンドパレット
    .body = <kbd>Ctrl</kbd>+<kbd>P</kbd>で、100以上のコマンドを名前で呼び出せます。「戻る」と「進む」は、リポジトリのタブと表示をまたいで、ウィンドウごとに1つの時間軸をたどります。リポジトリのピン留めと最近使ったリポジトリ、起動時のセッション復元にも対応しています。

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-keyboard-first = キーボード中心
    .body = fetch、push、pull、すべてのstage、branchの切り替え、サイドバーやターミナルの表示切り替えをマウスなしで行い、<kbd>F6</kbd>でグラフ、ファイル一覧、差分の間を移動できます。<kbd>Ctrl</kbd>+<kbd>/</kbd>を押すと、すべてのショートカットの一覧が表示されます。<a class="feature-inline-link" href="https://docs.gitcomet.dev/keyboard-shortcuts/" target="_blank" rel="noreferrer noopener">キーボードショートカットの一覧</a>もご覧ください。

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-workspaces-windows = ワークスペースとウィンドウ
    .body = リポジトリを保存済みのワークスペースにまとめ、ウィンドウ間でリポジトリのタブを移動し、ワークスペースごとにテーマを設定できます。フォルダー名を変えずに、リポジトリに表示名を付けられます。リポジトリの設定は、リンクされたworktree間で同期されます。

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-files-documents = ファイルとドキュメント
    .body = Filesサイドバーでファイルやフォルダーを右クリックすると、名前の変更、コピー、移動ができます。クリップボードと、元に戻す・やり直しにも対応しています。その場でファイルを作成できるほか、Documentsボタンから最近使ったドキュメントを開いたり、リポジトリの外のファイルを編集したりできます。

# Features page, Workflow section: the caption of a screenshot.
# origin: ai
features-workflow-two-saved-workspaces-caption = 保存済みの2つのワークスペース。それぞれに専用のウィンドウとテーマがあります。

# Features page, Customization section: the small label above the section heading.
# origin: ai
features-customization-kicker = カスタマイズ

# Features page, Customization section: the section heading.
# origin: ai
features-customization-title = 見た目も動作も思いどおりに

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-themes-including-own = 自作も使えるテーマ
    .body = ダークとライトの組み込みテーマに加え、OSに合わせて即座に切り替わる自動モードがあります。テーマはGlobal Settings → Appearanceで選び、ワークスペースごとに変えることもできます。自作のテーマはJSONのバンドルとして追加します。<a class="feature-inline-link" href="https://docs.gitcomet.dev/themes/" target="_blank" rel="noreferrer noopener">テーマガイド</a>をご覧ください。

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-typography-scale = フォントと拡大率
    .body = システムにインストールされたフォントから、画面用とエディター用のフォントを別々に選べます。合字のオンとオフや、ディスプレイの設定を変えずに画面全体の拡大縮小もできます。

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-sidebar-order = 自分の順番に並べるサイドバー
    .body = Global Settings → Sidebarで、サイドバーのセクションの表示、非表示、並べ替えができます。行をクリックすると詳細と操作が表示され、使わないセクションは折りたためます。

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-links-back-forge = ホスティングサービスへのリンク
    .body = GitHub、GitLab、Bitbucket、Azure DevOps、Gitea、Codeberg、Forgejo、AWS CodeCommitのcommitやファイルへのパーマリンクをコピーできます。commitメッセージの中のcommitハッシュとURLはクリックできます。

# Features page, Customization section: the name of an image carousel for screen readers and its caption.
# origin: ai
features-customization-gitcomet-theme-examples = GitCometのテーマの例
    .caption = 同じ画面を4つの組み込みテーマで表示しています。GitComet Dark、GitComet Light、Tokyo Night、Sunset Veilです。どれも原寸に拡大できます。

# Features page, Platform section: the small label above the section heading.
# origin: ai
features-platform-kicker = プラットフォーム

# Features page, Platform section: the section heading.
# origin: ai
features-platform-title = ARMを含む3つのOSでネイティブに動作

# Features page, Platform section: a card, its title and its text.
# origin: ai
features-platform-windows = Windows
    .body = 署名済みのMSIインストーラーとポータブル版。x86-64とARM64に対応し、Microsoft Storeからも入手できます。

# Features page, Platform section: a card, its title and its text.
# origin: ai
features-platform-macos = macOS
    .body = AppleシリコンとIntel向けの公証済みディスクイメージ、または<code>brew install --cask gitcomet</code>。

# Features page, Platform section: a card, its title and its text.
# origin: ai
features-platform-linux = Linux
    .body = apt、AUR、Gentoo GURU、Nixpkgs、Homebrew、AppImage、.deb、Fedora RPMのパッケージを、x86-64とARM64で提供しています。Wayland（自動でX11に切り替え）とWSLgで動作します。

# Features page, Platform section: a note.
# origin: ai
features-platform-note = GitCometには、ローカルにインストールされたGit 2.53以降が必要です。ライセンスはAGPL-3.0で、ソースコード全体で<code>unsafe</code>なRustコードを禁止しています。

# Features page: the section heading.
# origin: ai
features-try-title = 一番大きなリポジトリで試してみてください。

# Features page: text.
# origin: ai
features-try-one-tells-whether-git = 使い続ける価値のあるGitクライアントかどうかは、それでわかります。

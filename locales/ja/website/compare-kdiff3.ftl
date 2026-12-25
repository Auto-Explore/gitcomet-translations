# KDiff3 comparison: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-kdiff3-page = git mergetoolで使えるKDiff3の代替 | GitComet
    .description = GitCometはKDiff3のコマンドライン引数をそのまま受け付けるので、スクリプトやGitの設定を変えずに、git mergetoolとdifftoolとして置き換えられます。
    .og-title = GitCometとKDiff3の比較
    .og-description = 手動での行の位置合わせ、3-way merge、解決の支援。KDiff3と互換性のある引数で、既存の設定がそのまま使えます。
    .breadcrumb = GitCometとKDiff3

# KDiff3 comparison: the small label above the heading.
# origin: ai
compare-kdiff3-kicker = 比較

# KDiff3 comparison: the page heading.
# origin: ai
compare-kdiff3-heading = GitCometとKDiff3の比較

# KDiff3 comparison: the introduction under the heading.
# origin: ai
compare-kdiff3-intro = KDiff3は20年にわたって頼りになる3-way mergeツールであり続けてきました。行を手動でそろえる機能は、今でも多くのツールに欠けています。GitCometはその機能を受け継ぎ、KDiff3の引数をそのまま受け付け、明らかなconflictは先に解決しておきます。

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-swap = 置き換える

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-how-resolution-works = 解決の仕組み

# KDiff3 comparison, Swap section: the small label above the section heading.
# origin: ai
compare-kdiff3-swap-kicker = 置き換え

# KDiff3 comparison, Swap section: the section heading.
# origin: ai
compare-kdiff3-swap-title = ほかに変える必要はありません

# KDiff3 comparison, Swap section: the introduction.
# origin: ai
compare-kdiff3-swap-lead = GitCometは、KDiff3とMeldの呼び出し形式を受け付けます。ラベル用の<code>--L1</code>、<code>--L2</code>、<code>--L3</code>、出力用の<code>-o</code>と<code>--output</code>、位置で指定するパスです。KDiff3を呼び出すスクリプトやGitの設定は、実体がGitCometになってもそのまま動きます。

# KDiff3 comparison, Swap section: the title above a block of commands, and what its Copy button copies.
# origin: ai
compare-kdiff3-swap-register-git = Gitに登録する
    .copy = mergetoolの設定コマンド

# KDiff3 comparison, Swap section: a note.
# origin: ai
compare-kdiff3-swap-note = 画面なしと画面ありの両方の設定を書き込み、<code>guiDefault</code>を<code>auto</code>にします。ディスプレイがあればGitがウィンドウを開き、なければアルゴリズムに切り替わります。何度実行しても結果は同じで、置き換える値はすべてバックアップされ、<code>gitcomet uninstall</code>で以前の設定に戻せます。

# KDiff3 comparison, Kept section: the small label above the section heading.
# origin: ai
compare-kdiff3-kept-kicker = 引き継ぐもの

# KDiff3 comparison, Kept section: the section heading.
# origin: ai
compare-kdiff3-kept-title = KDiff3から引き継ぐ機能

# KDiff3 comparison, Kept section: a link.
# origin: ai
compare-kdiff3-kept-watch-gitcomet-resolve-merge = GitCometでmergeを解決する様子を、文章の解説付きでご覧ください。

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-manual-line-alignment = 行の手動での位置合わせ
    .body = <kbd>Ctrl</kbd>+<kbd>Y</kbd>で、選択した行をそろえます。自動の位置合わせが大きな移動を読み違えたときに使います。<kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd>で解除します。これはKDiff3の手動の位置合わせであり、今でもKDiff3が選ばれる理由です。

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-three-columns-overview = 3つの列と概要
    .body = base、local、remoteが左右に並び、端の概要列で未解決の作業がどこにあるかがわかります。KDiff3が確立したレイアウトです。

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-split-join-conflicts = conflictの分割と結合
    .body = 関係のない編集がまとめられているときは1つのconflictを2つに分け、一緒に判断すべき隣同士は結合できます。

# KDiff3 comparison, Added section: the small label above the section heading.
# origin: ai
compare-kdiff3-added-kicker = 加わるもの

# KDiff3 comparison, Added section: the section heading.
# origin: ai
compare-kdiff3-added-title = 違うところ

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-starts-partly-done = 開いた時点で一部が終わっている
    .body = 両側が同じもの、片側だけの変更、空白だけの違いは、ファイルを開いたときに解決されます。大きなconflictを行単位の部分に分け、きれいにmergeできるようにすることもできます。それ以外はすべて判断を待ちます。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-syntax-highlighting = 構文の色分け
    .body = プログラミング言語、設定、マークアップに対応し、3つの元の列でも、編集できる解決結果でも表示されます。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-undo-across-session = セッション全体での元に戻す
    .body = 今いる入力欄だけでなく、解決作業全体に、元に戻す・やり直すの履歴があります。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-not-just-text-conflicts = テキストのconflictだけではない
    .body = バイナリのconflict、残すか削除するかのconflict、共通の祖先がないadd/add conflictには、それぞれの判断のための専用の表示があります。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-full-git-client-behind = 背後にある本格的なGitクライアント
    .body = 必要なら、履歴、stage、rebase、blameまでそろったGit GUIとしても使えます。<a href="/features/">ほかにできること</a>。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-tested-against-libgit2 = libgit2のケースでテスト済み
    .body = mergeエンジンは212通りのmergeケースでテストされています。その多くはlibgit2自身のテスト集から移植したものです。さらに変更のたびに、Gitのmergeテストスイートと結果が一致することを確認しています。

# KDiff3 comparison, Added section: a note.
# origin: ai
compare-kdiff3-added-note = KDiff3は今も自由ソフトウェアで、あらゆる環境向けにパッケージがあり、20年の実績に裏付けられています。問題なく使えているなら、急いで変える理由はありません。

# KDiff3 comparison, FAQ section: the section heading.
# origin: ai
compare-kdiff3-faq-title = KDiff3の置き換えに関する質問

# KDiff3 comparison: the section heading.
# origin: ai
compare-kdiff3-try-title = Gitの設定をGitCometに向けて試してください。

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-try-gitcomet-uninstall-puts-everything = <code>gitcomet uninstall</code>で、すべてが完全に元どおりになります。

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-can-gitcomet-replace-kdiff3 = GitCometは、git mergetoolとしてKDiff3を置き換えられますか？
    .answer = はい。gitcomet setupを実行すると、mergetoolとdifftoolの両方として、画面ありと画面なしの2種類が登録され、ディスプレイがあるかどうかで使い分けられます。ラベル用のL1、L2、L3と出力用のフラグを含むKDiff3の呼び出し形式も受け付けるので、既存のスクリプトとGitの設定を変えずに使えます。

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-does-gitcomet-have-kdiff3 = GitCometにはKDiff3の手動の位置合わせがありますか？
    .answer = はい。対応する行を選択してCtrl-Yを押すと、手動でそろえられます。KDiff3の手動の位置合わせと同じ機能です。Ctrl-Shift-Yですべての手動の位置合わせを解除します。

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-what-does-gitcomet-add = GitCometでは、KDiff3に比べて何が加わりますか？
    .answer = すべてのconflictを並べるのではなく、結果が明らかなものはファイルを開いたときに解決します。プログラミング言語、設定、マークアップの構文の色分け、編集できる解決結果の欄、そして解決作業全体の元に戻す・やり直すがあります。

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-can-gitcomet-merge-without = グラフィカルなセッションがなくても、GitCometでmergeできますか？
    .answer = はい。gitcomet mergetoolに--autoを付けると、安全に解決できるものを解決し、ファイルがきれいになれば0、conflictマーカーが残れば1で終了します。そのため、スクリプトやCIから使えます。

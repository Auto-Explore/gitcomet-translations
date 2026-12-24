# Merge tool page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
merge-tool-page = Gitのmergeツールとdifftool | GitComet
    .description = 明らかなconflictは自動で解決する3-way mergeツールです。git mergetoolとgit difftoolとして、KDiff3やMeldをそのまま置き換えられます。
    .og-title = GitCometのmergeツール
    .og-description = 3-way conflictの解決支援、手動での行の位置合わせ、そしてCIでは画面なしでも動く、置き換えに最適なgit mergetoolとdifftool。
    .breadcrumb = mergeツール

# Merge tool page: the page heading.
# origin: ai
merge-tool-heading = あなたの判断が必要なconflictのためのGit mergeツール

# Merge tool page: the introduction under the heading.
# origin: ai
merge-tool-intro = 空白がずれただけ。片方だけが変わり、もう片方はそのまま。同じ編集が両方にある。GitCometは、ファイルを開いた瞬間にこうしたconflictを解決し、本当に判断が必要なものだけを残します。

# Merge tool page: text.
# origin: ai
merge-tool-use-as-mergetool = mergetoolとして使う

# Merge tool page: text.
# origin: ai
merge-tool-how-resolution-works = 解決の仕組み

# Merge tool page: a name for screen readers.
# origin: ai
merge-tool-shot-merge-conflict-demonstration-label = merge conflictのデモ

# Merge tool page, Resolution section: the small label above the section heading.
# origin: ai
merge-tool-resolver-kicker = 解決

# Merge tool page, Resolution section: the section heading.
# origin: ai
merge-tool-resolver-title = 全自動ではなく、支援

# Merge tool page, Resolution section: the introduction.
# origin: ai
merge-tool-resolver-lead = conflictのあるファイルを開くと、GitCometはいくつかの規則を適用します。どの規則も結果が明らかな場合にだけ働くので、解決の内容はご自身で行う場合と同じになります。

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-identical-sides = 両側が同じ
    .body = 両方のbranchが同じ変更をしています。選ぶ必要はありません。

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-only-one-side-changed = 片側だけが変更
    .body = 片方のbranchは共通の祖先と同じままで、もう片方だけが変わっています。どちら側でも、その変更が答えです。

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-split-into-smaller-chunks = 小さなまとまりに分割
    .body = 大きなconflictを行単位の部分に分け、conflictではなくなった部分をmergeします。

# Merge tool page, Resolution section: a note.
# origin: ai
merge-tool-resolver-note = それ以外はすべて未解決のまま残り、判断を待ちます。

# Merge tool page, Controls section: the small label above the section heading.
# origin: ai
merge-tool-controls-kicker = 操作

# Merge tool page, Controls section: the section heading.
# origin: ai
merge-tool-controls-title = 残りはご自身で判断

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-three-columns-output = 3つの列と結果
    .body = base、local、remoteを左右に並べ、解決した結果を下の編集できる欄に表示します。行がそろっているので、3つの列で同じ行を比べられます。2-way表示にもすぐに切り替えられます。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-pick-side-both = 片側だけでも、両方でも
    .body = <kbd>A</kbd>、<kbd>B</kbd>、<kbd>C</kbd>、<kbd>D</kbd>で、base、ours、theirs、または両方を採用します。1つの選択を残りのすべてのconflictにまとめて適用したり、セッション専用の履歴で1つの判断だけを取り消したりできます。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-jump-what-unresolved = 未解決の箇所に移動
    .body = <kbd>Shift</kbd>+<kbd>F2</kbd>と<kbd>Shift</kbd>+<kbd>F3</kbd>で、解決済みの箇所を飛ばして移動します。横の概要列で、残りの作業がどこにあるかがわかります。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-align-lines-by-hand = 行を手動でそろえる
    .body = 自動の位置合わせが大きな移動を読み違えたときは、対応する行を選択して<kbd>Ctrl</kbd>+<kbd>Y</kbd>を押します。KDiff3の手動の位置合わせと同じ機能です。<kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd>ですべての位置合わせを解除します。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-split-join-conflicts = conflictの分割と結合
    .body = 関係のない編集がまとめられているときは1つのconflictを2つに分け、一緒に判断すべきときは隣のconflictと結合できます。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-not-just-text = テキストだけではない
    .body = バイナリのconflict、残すか削除するかのconflict、共通の祖先がないadd/add conflictには、マーカーの羅列ではなく、その判断のための専用の表示があります。

# Merge tool page, Setup section: the small label above the section heading.
# origin: ai
merge-tool-setup-kicker = 設定

# Merge tool page, Setup section: the section heading.
# origin: ai
merge-tool-setup-title = KDiff3やMeldからそのまま置き換え

# Merge tool page, Setup section: the introduction.
# origin: ai
merge-tool-setup-lead = コマンド1つで、GitCometを<code>git mergetool</code>と<code>git difftool</code>の両方に登録できます。画面なしの設定と画面ありの設定を書き込み、<code>guiDefault</code>を<code>auto</code>にするので、ディスプレイがあればウィンドウを、なければアルゴリズムをGitが選びます。

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-configure-git = Gitを設定する
    .copy = mergetoolの設定コマンド

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note = 現在のリポジトリだけを設定するには<code>--local</code>を、適用せずにコマンドを表示するには<code>--dry-run</code>を付けます。設定は何度実行しても結果が同じで、置き換えた値はバックアップされます。

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-undo = 元に戻す
    .copy = mergetoolのアンインストールコマンド

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note-2 = アンインストールすると以前の設定に戻り、ご自身で変更した設定はそのまま残ります。

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-existing-scripts-keep-working = 既存のスクリプトがそのまま動く
    .body = GitCometは、KDiff3とMeldの引数の形式を受け付けます。ラベル用の<code>--L1</code>、<code>--L2</code>、<code>--L3</code>、出力用の<code>-o</code>と<code>--output</code>、位置で指定するパスです。

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-works-without-display = ディスプレイがなくても動く
    .body = <code>gitcomet mergetool --auto</code>は、安全に解決できるものを解決し、ファイルがきれいになれば0、マーカーが残れば1で終了します。スクリプトやCIジョブから使えます。

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-configurable-match-team = チームに合わせて設定
    .body = conflictマーカーは<code>merge</code>、<code>diff3</code>、<code>zdiff3</code>の形式から、差分アルゴリズムはMyersとhistogramから選べ、マーカーの長さも変えられます。

# Merge tool page, Correctness section: the small label above the section heading.
# origin: ai
merge-tool-correctness-kicker = 正しさ

# Merge tool page, Correctness section: the section heading.
# origin: ai
merge-tool-correctness-title = mergeツールは正しくなければならない

# Merge tool page, Correctness section: the introduction.
# origin: ai
merge-tool-correctness-lead = 解決の支援は、信頼できてこそ意味があります。GitCometのmergeエンジンは212通りのmergeケースでテストされています。その多くは<a class="feature-inline-link" href="https://github.com/libgit2/libgit2" target="_blank" rel="noreferrer noopener">libgit2</a>自身のmergeテスト集から移植したものです。

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-parity-git = Gitと同じ結果
    .body = 変更のたびに、継続的インテグレーションでGitCometのmerge結果をGit自身のmergeテストスイートと照合します。

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-end-end-tool-tests = ツールのエンドツーエンドテスト
    .body = 別のジョブで、実際の<code>git mergetool</code>と<code>git difftool</code>の呼び出しを通してGitCometを動かします。

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-regression-corpus = 回帰テスト集
    .body = テスト用のデータ一式はすべてのプルリクエストで実行されるため、昨日正しかった解決は今日も正しいままです。

# Merge tool page, FAQ section: the section heading.
# origin: ai
merge-tool-faq-title = mergeツールとして使うことに関する質問

# Merge tool page: the section heading.
# origin: ai
merge-tool-try-title = mergetoolに設定してみてください。

# Merge tool page: text.
# origin: ai
merge-tool-try-then-find-out-next = 次のconflictで、見る必要のなかったものがどれだけあるかがわかります。

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-i-use-gitcomet = GitCometをgit mergetoolとして使えますか？
    .answer = はい。gitcomet setupを実行すると、GitCometが画面なしと画面ありの両方のmergetoolとdifftoolとして登録され、guiDefaultがautoになります。ディスプレイがあれば画面ありの版を、なければ画面なしの版をGitが選びます。このコマンドは何度実行しても結果が同じで、gitcomet uninstallで以前の設定に戻せます。

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-gitcomet-drop-replacement-kdiff3 = GitCometはKDiff3やMeldをそのまま置き換えられますか？
    .answer = はい。GitCometは、ラベル用のL1、L2、L3、出力用のフラグ、位置で指定する引数を含め、KDiff3とMeldの呼び出し形式を受け付けるので、既存のスクリプトとGitの設定をそのまま使えます。

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-does-merge-tool-resolve = mergeツールはconflictを自動で解決しますか？
    .answer = conflictのあるファイルを開くと、GitCometは控えめな規則をいくつか適用します。両側が同じ場合、共通の祖先から片側だけが変わった場合、空白だけが違う場合です。大きなconflictを行単位の小さなまとまりに分け、きれいにmergeできるようにすることもあります。確信が持てないものは、判断できるように未解決のまま残します。

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-gitcomet-merge-without = グラフィカルなセッションがなくても、GitCometでmergeできますか？
    .answer = はい。mergetoolコマンドには--autoモードがあり、解決できるものを解決して、ファイルが完全に解決されれば0、conflictマーカーが残れば1で終了します。そのため、スクリプトやCIで使えます。

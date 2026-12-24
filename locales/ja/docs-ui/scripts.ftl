# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = ナビゲーションメニューを開く
    .close = ナビゲーションメニューを閉じる

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = ライトモードに切り替える
    .dark = ダークモードに切り替える

# The search window while it loads, before anything is typed, and when it does not work.
# origin: ai
script-search =
    .loading = ドキュメントの索引を読み込んでいます…
    .browse = ドキュメント一覧
    .nothing-yet = 利用できるドキュメントのページはまだありません。
    .failed = 現在、検索を利用できません。
    .section = Docs

# How many pages the search found. `.one` is for a single result and `.many` for more; when the word changes with the number in other ways, write it so that it does not, for example "Results: 3".
# $count: a number, such as 3.
# $query: what the reader typed.
# origin: ai
script-search-results =
    .none = 「{ $query }」に一致する結果はありません。
    .one = 「{ $query }」の検索結果：{ $count }件
    .many = 「{ $query }」の検索結果：{ $count }件

# The link beside a heading, for screen readers.
# $heading: the heading.
# origin: ai
script-heading-link = 「{ $heading }」へのリンク

# The button that copies a code example, and what it says afterwards.
# origin: ai
script-copy = コピー
    .label = コードをコピー
    .copied = コピーしました
    .failed = コピーできませんでした。コードを選択してコピーしてください。

# A code example, for screen readers.
# $language: the name of its language, such as bash.
# origin: ai
script-code = { $language }のコード

# A wide table, for screen readers.
# $number: its place among the tables of the page, such as 2.
# origin: ai
script-table = 表{ $number }、横にスクロールするとほかの列が見られます

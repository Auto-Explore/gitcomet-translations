# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = 開啟導覽選單
    .close = 關閉導覽選單

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = 切換到淺色模式
    .dark = 切換到深色模式

# The search window while it loads, before anything is typed, and when it does not work.
# origin: ai
script-search =
    .loading = 正在載入文件索引……
    .browse = 瀏覽文件
    .nothing-yet = 目前還沒有可用的文件頁面。
    .failed = 搜尋暫時無法使用。
    .section = 文件

# How many pages the search found. `.one` is for a single result and `.many` for more; when the word changes with the number in other ways, write it so that it does not, for example "Results: 3".
# $count: a number, such as 3.
# $query: what the reader typed.
# origin: ai
script-search-results =
    .none = 沒有找到與「{ $query }」相關的結果。
    .one = 找到 { $count } 筆與「{ $query }」相關的結果。
    .many = 找到 { $count } 筆與「{ $query }」相關的結果。

# The link beside a heading, for screen readers.
# $heading: the heading.
# origin: ai
script-heading-link = 「{ $heading }」的連結

# The button that copies a code example, and what it says afterwards.
# origin: ai
script-copy = 複製
    .label = 複製程式碼
    .copied = 已複製
    .failed = 無法複製。請選取程式碼後手動複製。

# A code example, for screen readers.
# $language: the name of its language, such as bash.
# origin: ai
script-code = { $language } 程式碼

# A wide table, for screen readers.
# $number: its place among the tables of the page, such as 2.
# origin: ai
script-table = 表格 { $number }，橫向捲動可查看更多欄

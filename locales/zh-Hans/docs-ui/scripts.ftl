# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = 打开导航菜单
    .close = 关闭导航菜单

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = 切换到浅色模式
    .dark = 切换到深色模式

# The search window while it loads, before anything is typed, and when it does not work.
# origin: ai
script-search =
    .loading = 正在加载文档索引……
    .browse = 浏览文档
    .nothing-yet = 目前还没有可用的文档页面。
    .failed = 搜索暂时不可用。
    .section = 文档

# How many pages the search found. `.one` is for a single result and `.many` for more; when the word changes with the number in other ways, write it so that it does not, for example "Results: 3".
# $count: a number, such as 3.
# $query: what the reader typed.
# origin: ai
script-search-results =
    .none = 没有找到与“{ $query }”相关的结果。
    .one = 找到 { $count } 条与“{ $query }”相关的结果。
    .many = 找到 { $count } 条与“{ $query }”相关的结果。

# The link beside a heading, for screen readers.
# $heading: the heading.
# origin: ai
script-heading-link = “{ $heading }”的链接

# The button that copies a code example, and what it says afterwards.
# origin: ai
script-copy = 复制
    .label = 复制代码
    .copied = 已复制
    .failed = 无法复制。请选中代码后手动复制。

# A code example, for screen readers.
# $language: the name of its language, such as bash.
# origin: ai
script-code = { $language } 代码

# A wide table, for screen readers.
# $number: its place among the tables of the page, such as 2.
# origin: ai
script-table = 表格 { $number }，横向滚动可查看更多列

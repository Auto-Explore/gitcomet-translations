# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = Открыть меню навигации
    .close = Закрыть меню навигации

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = Включить светлый режим
    .dark = Включить тёмный режим

# The search window while it loads, before anything is typed, and when it does not work.
# origin: ai
script-search =
    .loading = Загружается указатель документации...
    .browse = Обзор документации
    .nothing-yet = Страниц документации пока нет.
    .failed = Поиск временно недоступен.
    .section = Документация

# How many pages the search found. `.one` is for a single result and `.many` for more; when the word changes with the number in other ways, write it so that it does not, for example "Results: 3".
# $count: a number, such as 3.
# $query: what the reader typed.
# origin: ai
script-search-results =
    .none = По запросу «{ $query }» ничего не найдено.
    .one = Результатов по запросу «{ $query }»: { $count }.
    .many = Результатов по запросу «{ $query }»: { $count }.

# The link beside a heading, for screen readers.
# $heading: the heading.
# origin: ai
script-heading-link = Ссылка на раздел «{ $heading }»

# The button that copies a code example, and what it says afterwards.
# origin: ai
script-copy = Копировать
    .label = Копировать код
    .copied = Скопировано
    .failed = Не удалось скопировать. Выделите код, чтобы скопировать его.

# A code example, for screen readers.
# $language: the name of its language, such as bash.
# origin: ai
script-code = Код { $language }

# A wide table, for screen readers.
# $number: its place among the tables of the page, such as 2.
# origin: ai
script-table = Таблица { $number }, прокрутите по горизонтали, чтобы увидеть остальные столбцы

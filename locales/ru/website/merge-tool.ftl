# Merge tool page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
merge-tool-page = Инструмент слияния и difftool для Git | GitComet
    .description = Инструмент трёхстороннего слияния, который сам разрешает очевидные конфликты и напрямую заменяет KDiff3 и Meld в роли git mergetool и git difftool.
    .og-title = Инструмент слияния GitComet
    .og-description = Помощь в разрешении трёхсторонних конфликтов, ручное выравнивание строк и прямая замена для git mergetool и difftool, которая работает в CI и без графического интерфейса.
    .breadcrumb = Инструмент слияния

# Merge tool page: the page heading.
# origin: ai
merge-tool-heading = Инструмент слияния Git для конфликтов, в которых нужны вы

# Merge tool page: the introduction under the heading.
# origin: ai
merge-tool-intro = Сдвинулись пробелы. Одна сторона изменилась, а другая нет. Одна и та же правка пришла дважды. GitComet разрешает такие конфликты сразу при открытии файла и оставляет вам те, где действительно нужно решение.

# Merge tool page: text.
# origin: ai
merge-tool-use-as-mergetool = Использовать как mergetool

# Merge tool page: text.
# origin: ai
merge-tool-how-resolution-works = Как работает разрешение

# Merge tool page: a name for screen readers.
# origin: ai
merge-tool-shot-merge-conflict-demonstration-label = Демонстрация конфликта слияния

# Merge tool page, Resolution section: the small label above the section heading.
# origin: ai
merge-tool-resolver-kicker = Разрешение

# Merge tool page, Resolution section: the section heading.
# origin: ai
merge-tool-resolver-title = Помощь, а не автомат

# Merge tool page, Resolution section: the introduction.
# origin: ai
merge-tool-resolver-lead = Когда открывается файл с конфликтами, GitComet применяет к нему небольшой набор правил. Каждое срабатывает только там, где результат однозначен, поэтому его решения совпадают с теми, что приняли бы вы.

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-identical-sides = Стороны одинаковы
    .body = Обе ветки внесли одно и то же изменение. Выбирать не из чего.

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-only-one-side-changed = Изменилась только одна сторона
    .body = Одна ветка совпадает с общим предком, а другая изменилась. Ответ — это изменение, с какой бы стороны оно ни пришло.

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-split-into-smaller-chunks = Деление на меньшие части
    .body = Большой конфликт делится на части по строкам, и те части, где конфликта больше нет, сливаются.

# Merge tool page, Resolution section: a note.
# origin: ai
merge-tool-resolver-note = Всё остальное остаётся открытым и ждёт вашего решения.

# Merge tool page, Controls section: the small label above the section heading.
# origin: ai
merge-tool-controls-kicker = Управление

# Merge tool page, Controls section: the section heading.
# origin: ai
merge-tool-controls-title = Остальное решаете вы

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-three-columns-output = Три столбца и результат
    .body = Базовая, локальная и внешняя версии рядом, а разрешённый результат — в редактируемой области под ними. Строки выровнены, поэтому во всех трёх столбцах сравнивается одна и та же строка. Двусторонний вид включается одним переключателем.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-pick-side-both = Одна сторона или обе
    .body = Клавиши <kbd>A</kbd>, <kbd>B</kbd>, <kbd>C</kbd> и <kbd>D</kbd> берут базовую версию, нашу (ours), их (theirs) или обе. Один выбор можно сразу применить ко всем оставшимся конфликтам, а отдельное решение — отменить через собственную историю отмены сеанса.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-jump-what-unresolved = Переход к неразрешённому
    .body = <kbd>Shift</kbd>+<kbd>F2</kbd> и <kbd>Shift</kbd>+<kbd>F3</kbd> пропускают всё, что уже решено. Обзорная полоса сбоку показывает, где осталась работа.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-align-lines-by-hand = Ручное выравнивание строк
    .body = Если автоматическое выравнивание ошиблось на большом перемещении, выделите строки, которые соответствуют друг другу, и нажмите <kbd>Ctrl</kbd>+<kbd>Y</kbd>. Это та же ручная подсказка для сравнения, что и в KDiff3. Все выравнивания сбрасывает <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd>.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-split-join-conflicts = Деление и объединение конфликтов
    .body = Разделите конфликт на два, если инструмент сгруппировал несвязанные правки, или объедините его с соседним, если решать их нужно вместе.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-not-just-text = Не только текст
    .body = Для двоичных конфликтов, конфликтов «оставить или удалить» и конфликтов add/add без общего предка есть отдельный вид под каждое такое решение вместо стены маркеров.

# Merge tool page, Setup section: the small label above the section heading.
# origin: ai
merge-tool-setup-kicker = Настройка

# Merge tool page, Setup section: the section heading.
# origin: ai
merge-tool-setup-title = Прямая замена KDiff3 и Meld

# Merge tool page, Setup section: the introduction.
# origin: ai
merge-tool-setup-lead = Одна команда регистрирует GitComet и как <code>git mergetool</code>, и как <code>git difftool</code>. Она записывает вариант без графического интерфейса и графический вариант и устанавливает <code>guiDefault</code> в <code>auto</code>, поэтому при наличии экрана Git выбирает окно, а без него — алгоритм.

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-configure-git = Настройка Git
    .copy = команда настройки mergetool

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note = Добавьте <code>--local</code>, чтобы настроить только текущий репозиторий, или <code>--dry-run</code>, чтобы вывести команды без выполнения. Повторная настройка ничего не портит, а заменяемые значения сохраняются в резервной копии.

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-undo = Отмена настройки
    .copy = команда удаления mergetool

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note-2 = Удаление восстанавливает прежнюю конфигурацию и не трогает параметры, которые вы изменили сами.

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-existing-scripts-keep-working = Существующие скрипты продолжают работать
    .body = GitComet принимает аргументы в форме KDiff3 и Meld: флаги меток <code>--L1</code>, <code>--L2</code> и <code>--L3</code>, <code>-o</code> и <code>--output</code>, а также позиционные пути.

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-works-without-display = Работает без экрана
    .body = <code>gitcomet mergetool --auto</code> разрешает всё, что можно разрешить безопасно, и завершается с кодом 0, если файл чист, или с кодом 1, если маркеры остались. Подходит для скрипта или задания CI.

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-configurable-match-team = Настраивается под вашу команду
    .body = Маркеры конфликтов в стиле <code>merge</code>, <code>diff3</code> или <code>zdiff3</code>, сравнение алгоритмом Myers или histogram и любой размер маркеров.

# Merge tool page, Correctness section: the small label above the section heading.
# origin: ai
merge-tool-correctness-kicker = Корректность

# Merge tool page, Correctness section: the section heading.
# origin: ai
merge-tool-correctness-title = Инструмент слияния обязан быть точным

# Merge tool page, Correctness section: the introduction.
# origin: ai
merge-tool-correctness-lead = Помощь в разрешении полезна, только если ей можно доверять. Движок слияния GitComet проверяется на 212 разных случаях слияния, большая часть которых перенесена из собственного набора тестов слияния <a class="feature-inline-link" href="https://github.com/libgit2/libgit2" target="_blank" rel="noreferrer noopener">libgit2</a>.

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-parity-git = Те же результаты, что у Git
    .body = При каждом изменении непрерывная интеграция сверяет результат слияния GitComet с собственными наборами тестов слияния Git.

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-end-end-tool-tests = Сквозные тесты инструмента
    .body = Отдельное задание запускает GitComet через настоящие вызовы <code>git mergetool</code> и <code>git difftool</code>.

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-regression-corpus = Регрессионный набор
    .body = Набор тестовых примеров выполняется для каждого пул-реквеста, поэтому решение, верное вчера, остаётся верным и сегодня.

# Merge tool page, FAQ section: the section heading.
# origin: ai
merge-tool-faq-title = Вопросы об использовании в качестве инструмента слияния

# Merge tool page: the section heading.
# origin: ai
merge-tool-try-title = Сделайте его своим mergetool.

# Merge tool page: text.
# origin: ai
merge-tool-try-then-find-out-next = И уже при следующем конфликте станет видно, на сколько из них можно было не смотреть.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-i-use-gitcomet = Можно ли использовать GitComet как git mergetool?
    .answer = Да. Команда gitcomet setup регистрирует GitComet как mergetool и difftool в двух вариантах, без графического интерфейса и с ним, и устанавливает guiDefault в auto: при наличии экрана Git выбирает графический вариант, а без него — вариант без интерфейса. Повторный запуск команды безопасен, а gitcomet uninstall восстанавливает прежнюю конфигурацию.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-gitcomet-drop-replacement-kdiff3 = Может ли GitComet напрямую заменить KDiff3 или Meld?
    .answer = Да. GitComet принимает формы вызова KDiff3 и Meld, включая флаги меток L1, L2 и L3, флаги вывода и позиционные аргументы, поэтому существующие скрипты и настройки Git продолжают работать.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-does-merge-tool-resolve = Разрешает ли инструмент слияния конфликты автоматически?
    .answer = Когда открывается файл с конфликтами, GitComet применяет небольшой набор осторожных правил: обе стороны одинаковы, изменилась только одна сторона относительно общего предка, различия только в пробелах. Он также может разделить большой конфликт на меньшие части по строкам, которые затем сливаются без конфликтов. Всё, в чём он не уверен, остаётся открытым, и решение принимаете вы.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-gitcomet-merge-without = Может ли GitComet выполнять слияние без графического сеанса?
    .answer = Да. У команды mergetool есть режим --auto: он разрешает всё, что может, и завершается с кодом 0, если файл полностью разрешён, и с кодом 1, если остались маркеры конфликтов. Поэтому её можно использовать в скриптах и CI.

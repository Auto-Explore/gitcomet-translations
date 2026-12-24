# KDiff3 comparison: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-kdiff3-page = Замена KDiff3 для git mergetool | GitComet
    .description = GitComet принимает собственные аргументы командной строки KDiff3, поэтому может заменить его в роли git mergetool и difftool без изменений в скриптах и настройках Git.
    .og-title = GitComet и KDiff3: сравнение
    .og-description = Ручное выравнивание строк, трёхстороннее слияние и помощь в разрешении конфликтов. Аргументы совместимы с KDiff3, поэтому существующие настройки продолжают работать.
    .breadcrumb = GitComet и KDiff3

# KDiff3 comparison: the small label above the heading.
# origin: ai
compare-kdiff3-kicker = Сравнение

# KDiff3 comparison: the page heading.
# origin: ai
compare-kdiff3-heading = GitComet и KDiff3

# KDiff3 comparison: the introduction under the heading.
# origin: ai
compare-kdiff3-intro = Двадцать лет KDiff3 остаётся надёжным инструментом трёхстороннего слияния, а его ручного выравнивания строк по-прежнему нет во многих других программах. GitComet сохраняет эту возможность, принимает собственные аргументы KDiff3 и заранее разрешает очевидные конфликты.

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-swap = Заменить KDiff3

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-how-resolution-works = Как работает разрешение

# KDiff3 comparison, Swap section: the small label above the section heading.
# origin: ai
compare-kdiff3-swap-kicker = Замена

# KDiff3 comparison, Swap section: the section heading.
# origin: ai
compare-kdiff3-swap-title = Больше ничего менять не нужно

# KDiff3 comparison, Swap section: the introduction.
# origin: ai
compare-kdiff3-swap-lead = GitComet принимает формы вызова KDiff3 и Meld: флаги меток <code>--L1</code>, <code>--L2</code> и <code>--L3</code>, <code>-o</code> и <code>--output</code>, а также позиционные пути. Скрипты и настройки Git, которые вызывают KDiff3, продолжают работать, когда за ними стоит программа GitComet.

# KDiff3 comparison, Swap section: the title above a block of commands, and what its Copy button copies.
# origin: ai
compare-kdiff3-swap-register-git = Регистрация в Git
    .copy = команда настройки mergetool

# KDiff3 comparison, Swap section: a note.
# origin: ai
compare-kdiff3-swap-note = Команда записывает вариант без графического интерфейса и графический вариант и устанавливает <code>guiDefault</code> в <code>auto</code>: при наличии экрана Git открывает окно, а без него переходит на алгоритм. Повторный запуск безопасен, заменяемые значения сохраняются в резервной копии, а <code>gitcomet uninstall</code> возвращает прежнюю конфигурацию.

# KDiff3 comparison, Kept section: the small label above the section heading.
# origin: ai
compare-kdiff3-kept-kicker = Что сохранилось

# KDiff3 comparison, Kept section: the section heading.
# origin: ai
compare-kdiff3-kept-title = Что перешло из KDiff3

# KDiff3 comparison, Kept section: a link.
# origin: ai
compare-kdiff3-kept-watch-gitcomet-resolve-merge = Посмотрите, как GitComet разрешает конфликты слияния, с текстовым описанием шагов.

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-manual-line-alignment = Ручное выравнивание строк
    .body = <kbd>Ctrl</kbd>+<kbd>Y</kbd> выравнивает выделенные строки, если автоматическое выравнивание ошиблось на большом перемещении. <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd> сбрасывает выравнивание. Это ручная подсказка для сравнения из KDiff3, и именно из-за неё многие до сих пор выбирают KDiff3.

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-three-columns-overview = Три столбца и обзор
    .body = Базовая, локальная и внешняя версии рядом, а обзорная полоса по краю показывает, где осталась неразрешённая работа. Это расположение ввёл KDiff3.

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-split-join-conflicts = Деление и объединение конфликтов
    .body = Разделите конфликт на два, если были сгруппированы несвязанные правки, или объедините соседние, если решать их нужно вместе.

# KDiff3 comparison, Added section: the small label above the section heading.
# origin: ai
compare-kdiff3-added-kicker = Что добавилось

# KDiff3 comparison, Added section: the section heading.
# origin: ai
compare-kdiff3-added-title = В чём отличия

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-starts-partly-done = Часть работы уже сделана
    .body = Одинаковые стороны, изменения только с одной стороны и различия только в пробелах разрешаются при открытии файла. Большой конфликт также можно разделить на части по строкам, которые затем сливаются без конфликтов. Всё остальное остаётся вам.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-syntax-highlighting = Подсветка синтаксиса
    .body = Языки программирования, конфигурации и разметки, во всех трёх исходных столбцах и в редактируемом результате.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-undo-across-session = Отмена для всего сеанса
    .body = История отмены и повтора есть у всего процесса разрешения, а не только у текстового поля, в котором вы находитесь.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-not-just-text-conflicts = Не только текстовые конфликты
    .body = Для двоичных конфликтов, конфликтов «оставить или удалить» и конфликтов add/add без общего предка есть отдельный вид под каждое такое решение.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-full-git-client-behind = За ним стоит полноценный клиент Git
    .body = При желании это ещё и полноценный графический клиент Git: история, индексирование, перемещение, blame. <a href="/features/">Что ещё он умеет</a>.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-tested-against-libgit2 = Проверен на примерах libgit2
    .body = Движок слияния проверяется на 212 разных случаях слияния, большая часть которых перенесена из собственного набора libgit2. Кроме того, при каждом изменении результаты сверяются с наборами тестов слияния Git.

# KDiff3 comparison, Added section: a note.
# origin: ai
compare-kdiff3-added-note = KDiff3 остаётся свободной программой, есть в пакетах почти везде и проверен двумя десятилетиями работы. Если он вас устраивает, срочных причин менять его нет.

# KDiff3 comparison, FAQ section: the section heading.
# origin: ai
compare-kdiff3-faq-title = Вопросы о замене KDiff3

# KDiff3 comparison: the section heading.
# origin: ai
compare-kdiff3-try-title = Подключите его к Git и посмотрите сами.

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-try-gitcomet-uninstall-puts-everything = <code>gitcomet uninstall</code> возвращает всё в точности как было.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-can-gitcomet-replace-kdiff3 = Может ли GitComet заменить KDiff3 в роли моего git mergetool?
    .answer = Да. Команда gitcomet setup регистрирует его как mergetool и difftool в графическом варианте и в варианте без интерфейса, а выбор между ними зависит от наличия экрана. Он также принимает формы вызова KDiff3, включая флаги меток L1, L2 и L3 и флаги вывода, поэтому существующие скрипты и настройки Git продолжают работать без изменений.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-does-gitcomet-have-kdiff3 = Есть ли в GitComet ручное выравнивание, как в KDiff3?
    .answer = Да. Выделите строки, которые соответствуют друг другу, и нажмите Ctrl-Y, чтобы выровнять их вручную. Это та же ручная подсказка для сравнения, что и в KDiff3. Ctrl-Shift-Y сбрасывает все ручные выравнивания.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-what-does-gitcomet-add = Что GitComet добавляет по сравнению с KDiff3?
    .answer = Он разрешает однозначные конфликты при открытии файла, а не показывает каждый из них. В нём есть подсветка синтаксиса для языков программирования, конфигурации и разметки, редактируемая область с результатом, а также отмена и повтор на протяжении всего сеанса разрешения.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-can-gitcomet-merge-without = Может ли GitComet выполнять слияние без графического сеанса?
    .answer = Да. Команда gitcomet mergetool с флагом --auto разрешает всё, что можно разрешить безопасно, и завершается с кодом 0, если файл чист, и с кодом 1, если остались маркеры конфликтов. Поэтому её можно использовать в скриптах и CI.

# Large repositories page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
large-repositories-page = Клиент Git для больших репозиториев и монорепозиториев | GitComet
    .description = Посмотрите, как GitComet загружает историю Chromium, фильтрует коммиты и показывает большие изменения. Сравните запуск, обновление состояния и расход памяти на своём монорепозитории.
    .breadcrumb = Большие репозитории

# Large repositories page: the page heading.
# origin: ai
large-repositories-heading = Клиент Git для больших репозиториев и монорепозиториев

# Large repositories page: the introduction under the heading.
# origin: ai
large-repositories-intro = GitComet загружает историю постранично, поэтому последние коммиты можно смотреть, пока фоновая работа продолжается. Отфильтруйте граф по ветке, автору или файлу и смотрите только нужные изменения.

# Large repositories page: a button.
# origin: ai
large-repositories-watch-history-search = Видео о поиске по истории

# Large repositories page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
large-repositories-chromium-kicker = Chromium · { $date }

# Large repositories page: the section heading.
# $seconds: a measured time in seconds, such as 1.05.
# origin: ai
large-repositories-chromium-title = { $seconds } с до истории и состояния в Linux

# Large repositories page: the introduction.
# $version: a version, such as v0.3.4.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# $count: how many runs were measured.
# $seconds: a measured time in seconds, such as 1.05.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
large-repositories-chromium-lead = GitComet { $version } открыл локальную копию Chromium: коммитов — { $commits }, отслеживаемых записей — { $files }. Медиана по запускам с прогретым кэшем ({ $count }) составила { $seconds } с, а медиана резидентной памяти в момент готовности — { $residentGiB } ГиБ. <a class="feature-inline-link" href="/compare/#benchmark">Посмотреть оборудование, исходные замеры и скрипт</a>.

# Large repositories page: the caption of a screenshot.
# origin: ai
large-repositories-chromium-filtering-commit-graph-caption = Фильтрация графа коммитов по автору в примере репозитория.

# Large repositories page, On your machine section: the small label above the section heading.
# origin: ai
large-repositories-evaluate-kicker = На вашем компьютере

# Large repositories page, On your machine section: the section heading.
# origin: ai
large-repositories-evaluate-title = Проверьте те части работы, которые отнимают время

# Large repositories page, On your machine section: the introduction.
# origin: ai
large-repositories-evaluate-lead = Используйте одну и ту же локальную копию и ветку в каждом клиенте Git. Начните с чистого рабочего каталога, затем повторите со своими обычными локальными изменениями. Первый запуск записывайте отдельно от повторных.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-find-older-commit = Найдите старый коммит
    .body = Выберите изменение, которое помните. Найдите его по заголовку или началу SHA. Затем <a href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history">отфильтруйте историю по файлу</a>, чтобы проследить изменение до автора.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-refresh-working-tree = Обновите рабочий каталог
    .body = Измените один отслеживаемый файл и вернитесь в клиент. Посмотрите, когда он появится как изменённый. Повторите после обычной сборки, чтобы проверка охватила созданные и неотслеживаемые файлы.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-review-large-diff = Просмотрите большие изменения
    .body = Выберите в каждом клиенте один и тот же коммит с несколькими файлами. Откройте самый большой текстовый файл, переключайтесь между файлами и сравните <a href="/features/#review">режимы сравнения</a>. Быстрая первая страница истории мало говорит об этом шаге.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-separate-work-progress = Отделите незавершённую работу
    .body = Откройте вторую ветку для ревью в <a href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees">связанном worktree</a>. Незаконченные правки останутся в первом рабочем каталоге.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-check-memory-over-time = Следите за памятью во времени
    .body = Запишите память процесса, когда история впервые появилась, когда закончилась фоновая работа и после открытия нескольких больших сравнений. Используйте один и тот же показатель памяти в обоих клиентах.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-include-large-assets = Учтите большие файлы
    .body = Если в репозитории используется <a href="/features/#repository">Git LFS или git-annex</a>, проверьте, какие файлы уже есть локально. Первую загрузку с сервера измеряйте отдельно от просмотра локальной копии.

# Large repositories page, Questions section: the heading above the questions.
# origin: ai
large-repositories-questions-title = Вопросы о больших репозиториях Git

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-gitcomet-need-entire = Нужна ли GitComet вся история, прежде чем её можно будет смотреть?
    .answer = Нет. GitComet загружает историю постранично. Первая страница может быть готова, пока фоновая работа ещё идёт. Поиск старого коммита или открытие большого сравнения — отдельные операции.

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-can-i-narrow-monorepo = Можно ли сузить монорепозиторий до изменений моей команды?
    .answer = Отфильтруйте историю по ветке, автору или файлу либо найдите коммит по заголовку или началу SHA. Фильтры меняют только вид и не затрагивают рабочий каталог и историю веток.

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-free-client-support = Поддерживает ли бесплатный клиент Git LFS и git-annex?
    .answer = Да. Установите соответствующую программу командной строки, чтобы пользоваться в бесплатном клиенте загрузкой, блокировками и отслеживанием Git LFS или передачей файлов и специальными внешними хранилищами git-annex.

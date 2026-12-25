# Comparison page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-page = Сравнение GitComet с другими графическими клиентами Git
    .description = Сравните GitComet с GitHub Desktop, GitKraken, Sourcetree и KDiff3. Посмотрите замеры в Linux и повторите тест с Chromium на своём компьютере.
    .og-title = GitComet и другие клиенты Git
    .og-description = Сравните поддерживаемые рабочие процессы, инструменты ревью и измеренную скорость на большом репозитории Git.
    .breadcrumb = Сравнение

# Comparison page: the page heading.
# origin: ai
compare-heading = GitComet рядом с другими клиентами Git

# Comparison page: the introduction under the heading.
# origin: ai
compare-intro = Сравните настольные платформы, рабочие процессы Git и инструменты для пул-реквестов. Узнайте, как мы измеряли GitComet на Chromium и как повторить тест.

# Comparison page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-kicker = Замеры на Chromium · { $date }

# Comparison page: the section heading.
# origin: ai
compare-benchmark-title = Сколько времени GitComet открывает Chromium?

# Comparison page: the introduction.
# $version: a version, such as v0.3.4.
# $seconds: a measured time in seconds, such as 1.05.
# $count: how many runs were measured.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# origin: ai
compare-benchmark-lead = GitComet { $version } загружал историю и состояние рабочего каталога за <strong>{ $seconds } с</strong> (медиана, число запусков в Linux: { $count }). В локальной копии было коммитов: { $commits }, отслеживаемых записей: { $files }.

# Comparison page: a card, its title and its text.
# origin: ai
compare-benchmark-what-we-timed = Что мы засекали
    .body = Время от запуска процесса GitComet до его сигнала active_repo_ready. К этому моменту репозиторий открыт, состояние и первая страница истории готовы, операции переднего плана завершены. Фоновая индексация может ещё продолжаться.

# Comparison page: a card, its title and its text.
# $range: the shortest and longest time with its unit.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
compare-benchmark-what-we-measured = Что мы измеряли
    .body = Время запуска: { $range }. Медиана резидентной памяти в момент готовности: { $residentGiB } ГиБ. Это значение RSS в Linux включает резидентные отображения файлов и общие страницы. Пиковая и частная память могут отличаться.

# Comparison page: a card, its title and its text.
# $cpu: the name of a processor.
# $memoryGiB: a number, such as 125.7.
# $kernel: a version number.
# $git: a version number.
# origin: ai
compare-benchmark-test-machine = Тестовый компьютер
    .body = { $cpu }, { $memoryGiB } ГиБ видимой оперативной памяти, Linux { $kernel }, Git { $git }. Мы использовали экран Xvfb 1600 × 1000 и новый профиль GitComet для каждого запуска.

# Comparison page: a note.
# origin: ai
compare-benchmark-note = Мы сделали две серии по пять запусков, каждую после одного неучтённого прогрева. Файловый кеш операционной системы оставался прогретым. Первый запуск после перезагрузки, другая видеокарта или активно меняющийся рабочий каталог могут изменить результат. Смотрите, <a class="feature-inline-link" href="/git-gui-for-large-repositories/">как оценить собственный репозиторий</a>.

# Comparison page: text.
# $count: how many runs were measured.
# origin: ai
compare-benchmark-repeat-benchmark-inspect-all = Повторить тест и посмотреть все запуски ({ $count })

# Comparison page: text.
# $commit: the full id of a commit, in an address.
# $short: the first characters of that id.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-start-full-local-clone = Начните с полного локального клона <a href="https://chromium.googlesource.com/chromium/src/+/{ $commit }">Chromium на коммите { $short }</a>. Установите в Linux GitComet { $version }, Git, Node.js и Xvfb. Скачайте <a href="/benchmarks/benchmark-chromium.mjs" download>benchmark-chromium.mjs</a> в пустой рабочий каталог. В первой команде подставьте путь к своему локальному клону. Не меняйте этот клон, пока тестовая копия использует его объекты Git.

# Comparison page: text.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-run-last-command-twice = Выполните последнюю команду дважды. Скрипт запускает выпущенный клиент с отключённой проверкой обновлений и считывает его <a href="https://github.com/Auto-Explore/GitComet/blob/{ $version }/crates/gitcomet-ui-gpui/src/startup_probe.rs">датчик запуска</a>. Каждый запуск завершается, когда активный репозиторий готов. Мы берём медиану десяти значений времени и отдельно медиану десяти значений RSS.

# Comparison page: a name for screen readers.
# origin: ai
compare-benchmark-chromium-launch-measurements-label = Замеры запуска на Chromium

# Comparison page: the caption of a table of measurements.
# $version: a version, such as v0.3.4.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-caption = GitComet { $version }, { $date }

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-batch = Серия

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-run = Запуск

# Comparison page: a column heading.
# origin: ai
compare-benchmark-ready-ms = Готовность (мс)

# Comparison page: a column heading. RSS is resident set size, a measure of memory.
# origin: ai
compare-benchmark-rss-kib = RSS (КиБ)

# Comparison page: the small label above the section heading.
# $date: a year and month, such as 2026-04.
# origin: ai
compare-archive-kicker = Архив · { $date }

# Comparison page: the section heading.
# origin: ai
compare-archive-title = Более ранний тест десяти клиентов Git для Linux

# Comparison page: the introduction.
# origin: ai
compare-archive-lead = В апреле 2026 года мы засекали, через какое время в каждом клиенте можно просматривать историю на одном и том же клоне Chromium. GitComet и GitFiend показали одинаковый результат, около одной секунды. Три клиента аварийно завершились. В тех замерах были другие версии, другая конечная точка и другой показатель памяти, чем в тесте выше.

# Comparison page, Side by side section: the small label above the section heading.
# origin: ai
compare-per-client-kicker = Бок о бок

# Comparison page, Side by side section: the section heading.
# origin: ai
compare-per-client-title = Сравнение с конкретным клиентом

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-github-desktop = GitComet и GitHub Desktop
    .body = Какое приложение выбрать для Linux, частичных коммитов, локальной проверки пул-реквестов и ревью на разных хостингах.

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-gitkraken = GitComet и GitKraken
    .body = Самый известный кроссплатформенный графический клиент Git. Чем они отличаются по скорости, лицензированию и возможностям бесплатного тарифа.

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-sourcetree = GitComet и Sourcetree
    .body = Давний бесплатный клиент от Atlassian, у которого никогда не было сборки для Linux.

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-kdiff3 = GitComet и KDiff3
    .body = Только об инструменте слияния. GitComet принимает собственные аргументы KDiff3, поэтому может заменить его без изменений в ваших скриптах.

# Comparison page: the section heading.
# origin: ai
compare-try-title = Проведите тест сами.

# Comparison page: text.
# origin: ai
compare-try-point-at-largest-repository = Откройте самый большой из своих репозиториев. Только этот замер для вас и важен.

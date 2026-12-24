# Features page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
features-page = Возможности | GitComet, клиент Git для Linux, macOS и Windows
    .description = Индексирование строк, граф коммитов, интерактивное перемещение, Git Flow, помощь в разрешении конфликтов, blame и встроенный редактор — в одном клиенте Git, который работает локально.
    .og-title = Возможности GitComet
    .og-description = Индексирование строк, интерактивное перемещение, помощь в разрешении конфликтов, blame, постоянные ссылки, встроенные терминал и редактор — в одном клиенте Git, который работает локально.
    .breadcrumb = Возможности

# Features page: the page heading.
# origin: ai
features-heading = Вся работа с Git в одном месте

# Features page: the introduction under the heading.
# origin: ai
features-intro = GitComet — настольный клиент Git, написанный на Rust. Он читает репозиторий напрямую с помощью <a class="feature-inline-link" href="https://github.com/GitoxideLabs/gitoxide" target="_blank" rel="noreferrer noopener">gitoxide</a>, рисует интерфейс на видеокарте, а просмотр и правка репозитория остаются на вашем компьютере. Для извлечения, получения и отправки используются внешние репозитории, которые вы настроили.

# Features page: a note.
# origin: ai
features-note = Работайте прямо с тем изменением, которое перед вами: щёлкните правой кнопкой коммит, чтобы скопировать его, ветку, чтобы сравнить её, или выделенные строки, чтобы проиндексировать их. У файлов, спрятанных изменений и worktree тоже есть свои действия.

# Features page: a button shown on phones instead of the download button.
# origin: ai
features-watch-demos = Смотреть демонстрации

# Features page, Review section: the small label above the section heading.
# origin: ai
features-review-kicker = Просмотр

# Features page, Review section: the section heading.
# origin: ai
features-review-title = Изменения, которые действительно можно читать

# Features page, Review section: the introduction.
# origin: ai
features-review-lead = Большую часть времени в клиенте Git вы читаете изменения. Поэтому для GitComet сравнение — основной вид, а не панель предпросмотра.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-inline-side-by-side = В одну и в две колонки
    .body = Переключайте вид клавишами <kbd>Alt</kbd>+<kbd>I</kbd> и <kbd>Alt</kbd>+<kbd>S</kbd> и переходите по изменённым файлам стрелками. Прокрутку можно связать по вертикали, по горизонтали, в обоих направлениях или отключить. Если файл почти не изменился, сверните его до изменённых строк.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-every-file-one-view = Все файлы на одной странице
    .body = Включите Scroll through all files, чтобы прочитать весь коммит или сравнение на одной прокручиваемой странице, не открывая файлы по одному. Вид и число строк контекста настраиваются для каждого файла отдельно.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-diff-beside-history = Сравнение рядом с историей
    .body = Разместите сравнение над графом коммитов, под ним или сбоку, у любого края окна или в отдельном окне на втором мониторе. Каждое рабочее пространство помнит своё расположение.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-syntax-highlighting = Подсветка синтаксиса
    .body = Подсветка синтаксиса для языков программирования, конфигурации и разметки — и в сравнении, и в редакторе; комментарии при желании можно выделять курсивом.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-more-than-plain-text = Больше, чем обычный текст
    .body = Отформатированный Markdown с распространённым HTML и диаграммами Mermaid без интернета. Сравнивайте две версии изображения рядом, сдвигом или с прозрачностью. Файлы, зашифрованные git-crypt или transcrypt, показываются в читаемом виде, как в <code>git diff</code>.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-find-place-long-diff = Не потеряйтесь в длинном сравнении
    .body = Карта меток рядом со сравнением показывает, где в файле есть изменения, и по щелчку переходит к ним. Ищите в сравнении с учётом регистра, по целым словам и регулярным выражениям или не учитывайте изменения регистра букв.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-own-diff-tool = Ваш собственный инструмент сравнения
    .body = Щёлкните файл правой кнопкой, чтобы открыть его сравнение или конфликт во внешней программе из вашей настройки Git, например в Meld или KDiff3. GitComet сравнивает временные копии, поэтому рабочий каталог остаётся как есть.

# Features page, Review section: the caption of a screenshot.
# origin: ai
features-review-side-by-side-caption = Сравнение в две колонки с подсветкой синтаксиса и изменённых слов.

# Features page, Staging section: the small label above the section heading.
# origin: ai
features-staging-kicker = Индексирование

# Features page, Staging section: the section heading.
# origin: ai
features-staging-title = В коммите — ровно то, что вы хотели

# Features page, Staging section: the introduction.
# origin: ai
features-staging-lead = Коммит проще проверять, когда в нём одна мысль. GitComet позволяет разделить работу, не переписывая файл.

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-file-hunk-single-line = Файл, блок или одна строка
    .body = Отделите исправление от остальных правок. Щёлкните правой кнопкой изменённую строку или выделение, чтобы проиндексировать только эти строки или убрать их из индекса, или выберите весь блок. Можно работать и через поле слева от кода; <kbd>Space</kbd> индексирует текущий файл и переходит к следующему.

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-discard-care = Отбрасывайте с осторожностью
    .body = Отбросьте один блок вместо всего файла, исправьте предыдущий коммит и получите предупреждение, прежде чем проиндексировать файл, в котором остались маркеры конфликта.

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-commit-message-fits = Сообщение коммита нужной длины
    .body = Пишите заголовок и описание в отдельных полях. Счётчик столбцов и цвет подсказывают, что строка слишком длинная, а описание переносится на 72 столбцах по мере ввода. Строка Author показывает, кого Git запишет автором коммита.

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-ignore-without-leaving = Игнорируйте, не выходя из окна
    .body = Не допускайте в коммиты созданные файлы. Щёлкните правой кнопкой неотслеживаемый файл, чтобы добавить в <code>.gitignore</code> его точное имя, папку или расширение.

# Features page, History section: the small label above the section heading.
# origin: ai
features-history-kicker = История

# Features page, History section: the section heading.
# origin: ai
features-history-title = История остаётся быстрой, даже если репозиторий немаленький

# Features page, History section: the introduction.
# origin: ai
features-history-lead = GitComet рисует первую страницу истории, продолжая читать граф. Узнайте, <a class="feature-inline-link" href="/git-gui-for-large-repositories/">как работать с большими репозиториями</a>, и <a class="feature-inline-link" href="/compare/#benchmark">повторите измерение на Chromium</a>.

# Features page, History section: a card, its title and its text.
# origin: ai
features-history-rendered-commit-graph = Граф коммитов
    .body = Граф веток на собственном холсте, настроенный для репозиториев с десятками тысяч коммитов. У ещё не отправленных коммитов линии пунктирные, а точки полые. Выберите нужные столбцы и подсветите цепочку выбранного коммита.

# Features page, History section: a card, its title and its text.
# origin: ai
features-history-filter-down-change-want = Отфильтруйте до нужного изменения
    .body = Ищите по всей истории: по заголовку, автору или началу SHA, с учётом регистра, по целым словам и регулярным выражениям. Оставьте только выбранные ветки или внешние репозитории, скройте лишние на графе, фильтруйте по автору или файлу. Служебные ссылки по умолчанию скрыты, это настраивается в Settings. Смотрите, как <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history" target="_blank" rel="noreferrer noopener">фильтровать историю</a>.

# Features page, History section: a card, its title and its text.
# origin: ai
features-history-compare-anything = Сравнивайте что угодно
    .body = Щёлкните правой кнопкой коммит, ветку или метку, чтобы сравнить их с рабочим каталогом, или пометьте для сравнения с другой версией. Сравнение с рабочим каталогом обновляется по мере правки. Просматривайте весь репозиторий таким, каким он был в любом коммите.

# Features page, Rewriting section: the small label above the section heading.
# origin: ai
features-rewriting-kicker = Переписывание истории

# Features page, Rewriting section: the section heading.
# origin: ai
features-rewriting-title = Наведите порядок в ветке, не составляя список rebase вручную

# Features page, Rewriting section: the introduction.
# origin: ai
features-rewriting-lead = Именно при переписывании истории графический интерфейс особенно полезен: эти операции легко описать и легко испортить в терминале.

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-interactive-rebase = Интерактивное перемещение
    .body = Начните интерактивное перемещение из контекстного меню коммита. Перетаскивайте коммиты, чтобы изменить порядок, затем выбирайте pick, reword, squash, fixup или drop. Autosquash группирует коммиты <code>fixup!</code> и <code>squash!</code> так же, как сам Git.

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-edit-commit-message = Правка сообщения коммита
    .body = Щёлкните карандаш в сведениях о коммите, чтобы изменить сообщение, затем выберите Update commit. Если коммит уже есть в вышестоящей ветке, GitComet попросит подтверждение. Узнайте, как <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/reviewing-changes/#edit-a-commit-message" target="_blank" rel="noreferrer noopener">изменить сообщение коммита</a> и когда это возможно.

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-cherry-pick-squash = Копирование и объединение коммитов
    .body = Перенесите одно изменение в текущую ветку, не сливая всю ветку: щёлкните правой кнопкой его коммит и выберите Cherry-pick. Выделите несколько коммитов для интерактивного копирования или объедините подряд идущие коммиты, сразу видя итоговое сообщение.

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-get-back-out-again = Всегда можно вернуться
    .body = Выполняйте сброс soft, mixed или hard, прерывайте начатое слияние, перемещение или копирование коммита. GitComet показывает, на каком этапе операции находится репозиторий.

# Features page, Repository section: the small label above the section heading.
# origin: ai
features-repository-kicker = Репозиторий

# Features page, Repository section: the section heading.
# origin: ai
features-repository-title = Остальной Git, а не только то, что легко нарисовать

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-branches-remotes-tags = Ветки, внешние репозитории и метки
    .body = Сравните ветку, прежде чем переносить её в свою работу. Щёлкните её правой кнопкой на боковой панели, чтобы сравнить, слить, объединить или переместить. Перематывайте и отправляйте ветку, не переключаясь на неё. Управляйте вышестоящими ветками и адресами внешних репозиториев, убирайте слитые ветки, создавайте лёгкие и аннотированные метки.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-git-flow = Git Flow
    .body = Начинайте, завершайте и обновляйте ветки feature, release и hotfix, ничего не устанавливая. GitComet работает с репозиториями, настроенными через git-flow AVH, git-flow-next или Sourcetree, показывает конфликты до запуска команды и предлагает Undo после завершения. Смотрите <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/branch/#git-flow" target="_blank" rel="noreferrer noopener">руководство по Git Flow</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-worktrees = Worktree
    .body = Открывайте ветку сразу в новом worktree из её контекстного меню. Открытые worktree одного репозитория собраны в одну группу вкладок, а боковая панель сортирует их по активности, ветке или папке. При удалении worktree ветка сохраняется, если вы не решите удалить и её. Смотрите <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees" target="_blank" rel="noreferrer noopener">руководство по связанным worktree</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-submodules = Подмодули
    .body = Для подмодулей показаны сводка изменений и сравнение, а любая команда с подмодулями сначала спрашивает, доверяете ли вы ему. После переключения, получения или слияния каждый подмодуль переходит к коммиту, записанному в родительском репозитории. Отправка останавливается, если она опубликовала бы коммит подмодуля, которого нет в его внешнем репозитории. Узнайте, как GitComet <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/submodules/#keep-submodules-in-step-with-the-parent" target="_blank" rel="noreferrer noopener">держит подмодули в согласии с репозиторием</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-stashes-patches = Спрятанные изменения и патчи
    .body = Отложите незаконченную работу: целиком или только отмеченные файлы, блоки и строки. Щёлкните правой кнопкой спрятанные изменения, чтобы применить их, извлечь или удалить. Сохраните один коммит или серию как файл патча либо примените патч к индексу или рабочему каталогу.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-push-pull-way-want = Отправка и получение так, как удобно вам
    .body = Получайте изменения со слиянием, с перемещением, только быстрой перемоткой или перемоткой, если она возможна, — из вышестоящей ветки или из другой внешней. Отправляйте только часть ветки с помощью Push up to here, отправляйте принудительно с проверкой (lease) и видьте, насколько вы впереди вышестоящей ветки или позади неё.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-commit-amend-skip-hooks = Коммит, исправление и пропуск хуков
    .body = Выберите Commit или Commit &amp; Push в поле сообщения, отметьте Amend, чтобы заменить последний коммит, или Skip hooks, чтобы в этом окне не запускались <code>pre-commit</code>, <code>commit-msg</code> и <code>pre-push</code>. Содержимое Git LFS всё равно загружается до отправки. Подробнее <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/#amend-and-skip-hooks" target="_blank" rel="noreferrer noopener">об исправлении коммитов и пропуске хуков</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-automatic-fetch = Автоматическое извлечение
    .body = Включите фоновое извлечение в Global Settings → Remotes, чтобы открытые репозитории оставались актуальными. На каждой вкладке видно, сколько коммитов ждёт получения или отправки, а в меню Pull — состояние извлечения. Когда объединять изменения, решаете вы. Смотрите <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/fetch-pull-and-push/#automatic-fetch" target="_blank" rel="noreferrer noopener">настройки и состояние автоматического извлечения</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-bare-repositories = Репозитории bare
    .body = Просматривайте файлы из коммитов и историю, извлекайте и отправляйте изменения, управляйте связанными worktree в репозитории bare. Значок Git Bare объясняет, каким действиям нужен рабочий каталог. Подробнее <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/repository/#bare-repositories" target="_blank" rel="noreferrer noopener">о поддержке и преобразовании репозиториев bare</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-clone-progress-can-cancel = Клонирование с ходом выполнения и отменой
    .body = При клонировании виден ход выполнения, и его можно прервать. Запросы учётных данных, парольной фразы SSH и проверки узла появляются в приложении, а не в скрытом терминале.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-git-lfs-git-annex = Git LFS и git-annex
    .body = Смотрите состояние и содержимое больших файлов прямо в сравнении. Скачивайте, отслеживайте и блокируйте файлы LFS, получайте, копируйте и перемещайте содержимое git-annex между репозиториями и специальными хранилищами. Чтобы пользоваться их командами, установите <code>git-lfs</code> или <code>git-annex</code>. Смотрите <a class="feature-inline-link" href="https://github.com/Auto-Explore/GitComet/blob/main/docs/git-lfs.md" target="_blank" rel="noreferrer noopener">руководство по LFS</a> и <a class="feature-inline-link" href="https://github.com/Auto-Explore/GitComet/blob/main/docs/git-annex.md" target="_blank" rel="noreferrer noopener">руководство по git-annex</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-blame-reads-like-history = Blame, который читается как история
    .body = Посмотрите авторство строк любого файла в любой версии. Строки оттенены по давности, строки без коммита отмечены как проиндексированные или нет, и от любой строки можно перейти к коммиту, который её добавил.

# Features page, Repository section: the caption of a screenshot.
# origin: ai
features-repository-blame-shaded-by-caption = Blame: оттенок показывает, как давно изменилась каждая строка.

# Features page, Workflow section: the small label above the section heading.
# origin: ai
features-workflow-kicker = Рабочий процесс

# Features page, Workflow section: the section heading.
# origin: ai
features-workflow-title = Меньше поводов покидать окно

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-edit-files-place = Правьте файлы на месте
    .body = Встроенный редактор с подсветкой синтаксиса и необязательным автосохранением. Нажмите <kbd>Alt</kbd>+<kbd>E</kbd>, исправьте опечатку, которую только что заметили в сравнении, сохраните и проиндексируйте.

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-embedded-terminal = Встроенный терминал
    .body = Настоящая командная оболочка внутри панели — для команд, которые ни один графический интерфейс не должен пытаться заменить. Внешний терминал и редактор кода открываются одним сочетанием клавиш, если они вам удобнее.

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-command-palette = Палитра команд
    .body = <kbd>Ctrl</kbd>+<kbd>P</kbd> открывает по названию больше 100 команд. «Назад» и «Вперёд» следуют одной хронологии для каждого окна — через вкладки репозиториев и виды. Закреплённые и недавние репозитории, восстановление сеанса при запуске.

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-keyboard-first = Прежде всего клавиатура
    .body = Извлекайте, отправляйте, получайте, индексируйте всё, переключайте ветку, показывайте и скрывайте боковую панель и терминал без мыши, а между графом, списком файлов и сравнением переходите клавишей <kbd>F6</kbd>. Нажмите <kbd>Ctrl</kbd>+<kbd>/</kbd>, чтобы увидеть шпаргалку по всем сочетаниям. Смотрите <a class="feature-inline-link" href="https://docs.gitcomet.dev/keyboard-shortcuts/" target="_blank" rel="noreferrer noopener">справочник сочетаний клавиш</a>.

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-workspaces-windows = Рабочие пространства и окна
    .body = Объединяйте репозитории в сохранённые рабочие пространства, переносите вкладки репозиториев между окнами и задавайте каждому пространству свою тему. Дайте репозиторию отображаемое имя, не переименовывая папку. Настройки репозитория общие для всех связанных worktree.

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-files-documents = Файлы и документы
    .body = Щёлкните правой кнопкой файл или папку на боковой панели Files, чтобы переименовать, скопировать или переместить их; буфер обмена, отмена и повтор поддерживаются. Создавайте файлы на месте, открывайте недавние документы и правьте файлы вне репозитория с помощью кнопки Documents.

# Features page, Workflow section: the caption of a screenshot.
# origin: ai
features-workflow-two-saved-workspaces-caption = Два сохранённых рабочих пространства, у каждого своё окно и своя тема.

# Features page, Customization section: the small label above the section heading.
# origin: ai
features-customization-kicker = Настройка

# Features page, Customization section: the section heading.
# origin: ai
features-customization-title = Пусть он выглядит и работает так, как хочется вам

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-themes-including-own = Темы, в том числе ваши собственные
    .body = Встроенные тёмные и светлые темы и автоматический режим, который следует за операционной системой и переключается сразу. Выберите тему в Global Settings → Appearance или задайте свою для каждого рабочего пространства. Собственные темы добавляются как наборы JSON. Смотрите <a class="feature-inline-link" href="https://docs.gitcomet.dev/themes/" target="_blank" rel="noreferrer noopener">руководство по темам</a>.

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-typography-scale = Шрифты и масштаб
    .body = Выберите по отдельности шрифт интерфейса и шрифт редактора из установленных в системе, включите или отключите лигатуры и измените масштаб всего интерфейса, не трогая настройки экрана.

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-sidebar-order = Боковая панель в вашем порядке
    .body = Показывайте, скрывайте и переставляйте разделы боковой панели в Global Settings → Sidebar. Щёлкните строку, чтобы увидеть подробности и действия, и сверните разделы, которыми не пользуетесь.

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-links-back-forge = Ссылки на ваш хостинг
    .body = Копируйте постоянную ссылку на коммит или файл для GitHub, GitLab, Bitbucket, Azure DevOps, Gitea, Codeberg, Forgejo и AWS CodeCommit. Хеши коммитов и адреса в сообщениях коммитов можно открыть щелчком.

# Features page, Customization section: the name of an image carousel for screen readers and its caption.
# origin: ai
features-customization-gitcomet-theme-examples = Примеры тем GitComet
    .caption = Один и тот же вид в четырёх встроенных темах: GitComet Dark, GitComet Light, Tokyo Night и Sunset Veil. Любой снимок можно открыть в полном размере.

# Features page, Platform section: the small label above the section heading.
# origin: ai
features-platform-kicker = Платформы

# Features page, Platform section: the section heading.
# origin: ai
features-platform-title = Родное приложение для всех трёх систем, включая ARM

# Features page, Platform section: a card, its title and its text.
# origin: ai
features-platform-windows = Windows
    .body = Подписанный установщик MSI и версия без установки, для x86-64 и ARM64. Есть и в Microsoft Store.

# Features page, Platform section: a card, its title and its text.
# origin: ai
features-platform-macos = macOS
    .body = Заверенный Apple образ диска для Apple silicon и Intel или <code>brew install --cask gitcomet</code>.

# Features page, Platform section: a card, its title and its text.
# origin: ai
features-platform-linux = Linux
    .body = Пакеты apt, AUR, Gentoo GURU, Nixpkgs, Homebrew, AppImage, .deb и Fedora RPM для x86-64 и ARM64. Wayland с автоматическим переходом на X11 и WSLg.

# Features page, Platform section: a note.
# origin: ai
features-platform-note = GitComet требует локально установленный Git 2.53 или новее. Он распространяется по лицензии AGPL-3.0, а код <code>unsafe</code> на Rust запрещён во всём проекте.

# Features page: the section heading.
# origin: ai
features-try-title = Попробуйте на своём самом большом репозитории.

# Features page: text.
# origin: ai
features-try-one-tells-whether-git = Именно он покажет, стоит ли оставлять клиент Git.

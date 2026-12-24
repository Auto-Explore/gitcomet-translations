# Self-hosted review page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
self-hosted-page = Ревью пул-реквестов на своём сервере | GitComet Pro
    .description = Проводите ревью пул-реквестов с рабочего стола на GitHub Enterprise Server, GitLab Self-Managed, Azure DevOps Server, Bitbucket Data Center, Gitea и Forgejo.
    .breadcrumb = Ревью на своём сервере

# Self-hosted review page: the page heading.
# origin: ai
self-hosted-heading = Ревью пул-реквестов на вашем собственном сервере Git

# Self-hosted review page: the introduction under the heading.
# origin: ai
self-hosted-intro = GitComet Pro подключает ваш компьютер напрямую к шести платформам Git, которые можно разместить у себя. Читайте изменения, комментируйте строки и отправляйте ревью. В GitLab merge request открывается в том же рабочем пространстве.

# Self-hosted review page: a button.
# origin: ai
self-hosted-watch-review = Посмотреть ревью

# Self-hosted review page: a button.
# origin: ai
self-hosted-compare-pro-licences = Сравнить лицензии Pro

# Self-hosted review page, Compatibility section: the small label above the section heading.
# origin: ai
self-hosted-hosts-kicker = Совместимость

# Self-hosted review page, Compatibility section: the section heading.
# origin: ai
self-hosted-hosts-title = Какие сервисы на своём сервере можно подключить?

# Self-hosted review page, Compatibility section: the introduction.
# origin: ai
self-hosted-hosts-lead = Проверьте версию сервера, настройки проекта и права в <a class="feature-inline-link" href="https://docs.gitcomet.dev/gitcomet-pro/forge-support-matrix/">таблице поддержки хостингов</a>. Доступные вердикты, работа с черновиками и управление слиянием зависят от хостинга.

# Self-hosted review page, Setup section: the small label above the section heading.
# origin: ai
self-hosted-connect-kicker = Настройка

# Self-hosted review page, Setup section: the section heading.
# origin: ai
self-hosted-connect-title = От существующего клона до первого ревью

# Self-hosted review page, Setup section: the introduction.
# origin: ai
self-hosted-connect-lead = <a class="feature-inline-link" href="/pro/#get-started">Установите и активируйте отдельный клиент Pro</a>. Откройте свою обычную локальную копию на компьютере, с которого доступен сервер.

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-connect-host = 1. Подключите хостинг
    .body = В Global Settings откройте Forge connections и выберите Create connection. Укажите тип хостинга, выберите Use a token и следуйте <a href="https://docs.gitcomet.dev/gitcomet-pro/forge-connections/">руководству по токенам и адресам серверов</a> для вашего сервиса.

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-approve-one-repository = 2. Одобрите один репозиторий
    .body = Откройте Repository access для этого подключения и выберите проект. В <a href="https://docs.gitcomet.dev/gitcomet-pro/explore/">Explore</a> откройте его пул-реквесты. Если список пуст, проверьте одобрение проекта и фильтры.

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-submit-review = 3. Отправьте ревью
    .body = Откройте запрос и выберите Review. Отмечайте файлы по мере чтения, добавляйте комментарии и выберите Finish review. <a href="https://docs.gitcomet.dev/gitcomet-pro/review/">Отправьте доступный вердикт</a>. Перед слиянием, которое выполняется отдельно, проверьте конвейер и правила ветки.

# Self-hosted review page, Setup section: a note.
# origin: ai
self-hosted-connect-note = Если какого-то действия нет, проверьте <a class="feature-inline-link" href="/pro/changelog/">версию клиента</a>, права токена и поддержку сервера. Прочитайте, <a class="feature-inline-link" href="/pro/#privacy">как Pro обращается с данными ревью</a>.

# Self-hosted review page, Questions section: the heading above the questions.
# origin: ai
self-hosted-questions-title = Вопросы о ревью на своём сервере

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-my-self-hosted = Должен ли мой собственный сервер Git быть доступен из интернета?
    .answer = Нет. GitComet Pro отправляет запросы к хостингу напрямую с вашего компьютера. Компьютеру нужен доступ к серверу, например через VPN. Активацией лицензии и её периодической проверкой занимается отдельная служба учётных записей GitComet.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-connecting-forge-give = Даёт ли подключение хостинга GitComet Pro доступ ко всем репозиториям?
    .answer = Нет. Каждый репозиторий одобряется отдельно на каждом устройстве. Хостинг по-прежнему применяет права учётной записи, области действия токена и правила проекта. Для извлечения и отправки в Git используется ваша обычная аутентификация Git.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-where-do-forge-tokens = Куда попадают токены хостинга и комментарии ревью?
    .answer = Учётные данные хостинга хранятся в связке ключей операционной системы. Опубликованные комментарии, одобрения и слияния отправляются напрямую на хостинг. Если включить дополнительные функции ИИ, их запросы уходят выбранному вами поставщику.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-gitcomet-pro-licence-required = Нужна ли для ревью лицензия GitComet Pro?
    .answer = Да, чтобы проводить и отправлять ревью пул-реквестов из GitComet. В бесплатной версии для компьютера можно просматривать локальные ветки, сравнивать изменения и разрешать конфликты слияния.

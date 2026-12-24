# GitKraken comparison: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-gitkraken-page = GitComet и GitKraken: сравнение | Сравнение графических клиентов Git с открытым кодом
    .description = Сравните бесплатный GitComet и Pro с GitKraken Desktop: приватные репозитории, ревью пул-реквестов, Jira, инструменты слияния и скорость в Linux.
    .og-title = GitComet и GitKraken: сравнение
    .og-description = Время открытия и память, измеренные на репозитории Chromium, а также различия в лицензировании, ценах и поддержке платформ.
    .breadcrumb = GitComet и GitKraken

# GitKraken comparison: the small label above the heading.
# origin: ai
compare-gitkraken-kicker = Сравнение

# GitKraken comparison: the page heading.
# origin: ai
compare-gitkraken-heading = GitComet и GitKraken

# GitKraken comparison: the introduction under the heading.
# origin: ai
compare-gitkraken-intro = Выбирайте бесплатный клиент GitComet для локальной работы с приватными репозиториями или GitComet Pro для ревью на шести хостингах кода. Если вместе с коммитами вы ведёте задачи Jira, сравните ниже интеграции GitKraken.

# GitKraken comparison, Measured section: the small label above the section heading.
# origin: ai
compare-gitkraken-speed-kicker = Измерено

# GitKraken comparison, Measured section: the section heading.
# origin: ai
compare-gitkraken-speed-title = GitComet и GitKraken на репозитории Chromium

# GitKraken comparison, Measured section: the introduction.
# origin: ai
compare-gitkraken-speed-lead = В нашем тесте в Linux в апреле 2026 года историю Chromium можно было просматривать примерно через секунду в GitComet v0.1.6 и через 25 секунд в GitKraken v11.10.0. GitFiend тоже открылся примерно за секунду.

# GitKraken comparison, Measured section: a note.
# $version: a version, such as v0.3.4.
# origin: ai
compare-gitkraken-speed-note = Это архивные результаты. Наш <a class="feature-inline-link" href="/compare/#benchmark">новый тест GitComet { $version }</a> измеряет время до появления истории и состояния рабочего каталога и содержит все замеры и скрипт.

# GitKraken comparison, Differences section: the small label above the section heading.
# origin: ai
compare-gitkraken-differences-kicker = Различия

# GitKraken comparison, Differences section: the section heading.
# origin: ai
compare-gitkraken-differences-title = Чем они отличаются по устройству

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-licensing = Лицензирование
    .body = Версия GitComet с открытым кодом распространяется по лицензии AGPL-3.0 и бесплатна для личного и коммерческого использования без учётной записи. GitKraken — проприетарная программа с бесплатным тарифом и платными планами.

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-local-git-connected-features = Локальный Git и сетевые функции
    .body = Бесплатная версия GitComet работает с локальным репозиторием и внешними репозиториями Git. <a href="/pro/">GitComet Pro</a> добавляет прямые подключения к хостингам кода для пул-реквестов, задач и запусков рабочих процессов.

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-implementation = Реализация
    .body = GitComet использует Rust, gitoxide и интерфейс с отрисовкой на GPU. Чтобы оценить скорость, проверьте <a href="/git-gui-for-large-repositories/">историю, состояние и сравнения на своём репозитории</a>.

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-as-merge-tool = В роли инструмента слияния
    .body = GitComet одной командой регистрируется как <code>git mergetool</code> и <code>git difftool</code> и принимает аргументы KDiff3 и Meld, поэтому работает и вне собственного окна. <a href="/merge-tool/">Как это устроено</a>.

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-platforms = Платформы
    .body = Оба работают в Linux, macOS и Windows. GitComet дополнительно выпускает нативные сборки ARM64 для всех трёх систем, а установить его можно через apt, AUR, Gentoo GURU, Nixpkgs, Homebrew, AppImage, Fedora RPM и Microsoft Store.

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-release-history = История выпусков
    .body = Посмотрите <a href="/changelog/">список изменений бесплатной версии</a> и <a href="/pro/changelog/">список изменений Pro</a>, чтобы узнать, в какой версии есть нужные вам функции.

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-large-files = Большие файлы
    .body = GitComet поддерживает загрузку, блокировку и отслеживание файлов Git LFS, а также передачу содержимого и специальные хранилища git-annex. Всё это входит в версию с открытым кодом и использует установленный у вас <code>git-lfs</code> или <code>git-annex</code>. <a href="/features/#repository">Возможности для работы с репозиториями</a>.

# GitKraken comparison, Connected workflows section: the small label above the section heading.
# origin: ai
compare-gitkraken-choose-kicker = Работа с сервисами

# GitKraken comparison, Connected workflows section: the section heading.
# origin: ai
compare-gitkraken-choose-title = Какой клиент подходит для вашего ревью и работы с задачами?

# GitKraken comparison, Connected workflows section: a card, its title and its text.
# origin: ai
compare-gitkraken-choose-review-pull-requests = Ревью пул-реквестов
    .body = И <a href="https://help.gitkraken.com/gitkraken-desktop/pull-requests/">GitKraken Desktop</a>, и <a href="/pro/#review">GitComet Pro</a> поддерживают пул-реквесты. GitComet Pro подключается к GitHub, GitLab, Azure DevOps, Bitbucket, Gitea и Forgejo. Ограничения для конкретных серверов описаны в <a href="/pro/self-hosted-pull-request-review/">руководстве по ревью на своём сервере</a>.

# GitKraken comparison, Connected workflows section: a card, its title and its text.
# origin: ai
compare-gitkraken-choose-work-issues = Работа с задачами
    .body = В GitKraken есть <a href="https://help.gitkraken.com/gitkraken-desktop/jira/">интеграция с Jira</a>. В GitComet Pro раздел <a href="https://docs.gitcomet.dev/gitcomet-pro/explore/#issues">Explore</a> позволяет создавать, комментировать и обновлять задачи на GitHub, GitLab, Gitea и Forgejo.

# GitKraken comparison, Connected workflows section: a note.
# origin: ai
compare-gitkraken-choose-note = <a class="feature-inline-link" href="/pro/#pricing">Сравните лицензии GitComet Pro</a> или <a class="feature-inline-link" href="/download/">скачайте бесплатный локальный клиент</a>.

# GitKraken comparison, FAQ section: the section heading.
# origin: ai
compare-gitkraken-faq-title = Вопросы о переходе с GitKraken

# GitKraken comparison: the section heading.
# origin: ai
compare-gitkraken-try-title = Попробуйте на том репозитории, который тормозит.

# GitKraken comparison: text.
# origin: ai
compare-gitkraken-try-installing-takes-minute-does = Установка занимает минуту и не трогает настройки Git, если вы сами об этом не попросите.

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-gitcomet-free-alternative-gitkraken = Является ли GitComet бесплатной альтернативой GitKraken?
    .answer = Да. Версия GitComet с открытым кодом бесплатна для личного и коммерческого использования по лицензии AGPL-3.0, без учётной записи и без ограничений на приватные репозитории. Платный GitComet Pro добавляет ревью пул-реквестов и интеграцию с хостингами, но основной клиент бесплатный.

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-gitcomet-faster-than-gitkraken = Быстрее ли GitComet, чем GitKraken?
    .answer = В нашем сравнении в Linux в апреле 2026 года историю Chromium можно было просматривать примерно через секунду в GitComet v0.1.6 и через 25 секунд в GitKraken v11.10.0. Этот результат относится к этим версиям и к этой локальной копии.

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-can-i-review-pull = Можно ли в GitComet проводить ревью пул-реквестов и работать с задачами?
    .answer = Да, в GitComet Pro. Для ревью он подключается к GitHub, GitLab, Azure DevOps, Bitbucket, Gitea и Forgejo. Pro также поддерживает задачи репозиториев на GitHub, GitLab, Gitea и Forgejo. Бесплатная версия отвечает за локальную работу с Git.

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-does-gitcomet-run-same = Работает ли GitComet на тех же платформах, что и GitKraken?
    .answer = Оба работают в Linux, macOS и Windows. GitComet дополнительно выпускает нативные сборки ARM64 для всех трёх систем и распространяется через apt, AUR, Gentoo GURU, Nixpkgs, Homebrew, AppImage, пакеты Fedora RPM, Microsoft Store и GitHub Releases.

# The headings of the first columns.
# origin: ai
matrix-operation = Операция
    .area = Область
    .release = Выпуск GitComet Pro

# Above a table with a selection of operations.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-selected = Основные операции в Pro { $release }

# Above a table: the forge, the area, and the release of GitComet Pro.
# $forge: the name of a forge, such as GitHub.
# $area: an area, such as Pull requests.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-of-forge = { $forge } · { $area } в Pro { $release }

# Above a table that compares releases of GitComet Pro.
# origin: ai
matrix-private = Открыть одобренный приватный пул-реквест

# In that table: a release of GitComet Pro and the day it came out.
# $release: a version number, such as 1.0.4.
# $date: a date, such as 10 November 2026.
# origin: ai
matrix-released = Pro { $release }, выпущен { $date }

# A GitHub Enterprise Server (GHES) whose version GitComet could not find out.
# origin: ai
matrix-ghes-undetected = Версия GHES не определена
    .heading = GHES неопределённой версии

# $product: the name of a forge, such as Gitea.
# $version: a version number, such as 1.26.
# origin: ai
matrix-requires = Требуется { $product } { $version } или новее.

# In the list of versions: a heading.
# $release: a forge and its version, such as Gitea 1.26.
# origin: ai
matrix-and-later = { $release } и новее

# A condition after either of the two texts above.
# origin: ai
matrix-condition =
    .if-enabled = В проекте должны быть включены merge trains.
    .licensed-feature = GitLab должен подтвердить, что у проекта есть эта лицензируемая функция.

# HTTP 405 is an error code. The text ends with a link.
# origin: ai
matrix-issue-threads = <strong>Gitea 1.23.0, 1.24.0 и 1.25.0 · Обсуждения ревью.</strong> При попытке завершить или снова открыть обсуждение возвращается HTTP 405, а его состояние не меняется. Спросите администратора об обновлении до Gitea 1.26 или новее. В версиях 1.26.0 и 1.27.1 работали оба действия.
    .link = Маршруты ревью Gitea

# HTTP 404 is an error code. Gitea Actions is a name. The text ends with a link.
# origin: ai
matrix-issue-runs = <strong>Gitea 1.27.1 · Запуски рабочих процессов.</strong> При отмене запуска из очереди или одобрении задержанного запуска из форка в GitComet возвращается HTTP 404. Запуск остаётся в очереди или ждёт одобрения. Откройте его в Gitea Actions, чтобы проверить состояние.
    .link = Маршруты Gitea Actions

# An area: signing in to a forge and choosing repositories.
# origin: ai
matrix-connection = Подключение

# An area: a repository on the forge.
# origin: ai
matrix-repository = Репозиторий

# An area: Explore is GitComet Pro's view of pull requests and issues. The word is the name of that view.
# origin: ai
matrix-explore = Explore

# An area: issues in the issue tracker.
# origin: ai
matrix-issues = Задачи

# An area: labels and assignees of issues.
# origin: ai
matrix-issues-and-labels = Задачи и метки

# An area: a pull request as a whole.
# origin: ai
matrix-pull-requests = Пул-реквесты

# An area: the comments on a pull request.
# origin: ai
matrix-conversation = Обсуждение

# An area: reviewing the changes of a pull request.
# origin: ai
matrix-review = Ревью

# An area: a verdict is a reviewer's decision about a pull request.
# origin: ai
matrix-review-verdict = Вердикт ревью

# An area: tasks, suggested changes and attachments.
# origin: ai
matrix-review-tools = Инструменты ревью

# An area: merging a pull request and what happens to its branch.
# origin: ai
matrix-merge-and-history = Слияние и история

# An area: a stack is a chain of pull requests where each one builds on the one below. PR means pull request.
# origin: ai
matrix-pr-stacks = Цепочки PR

# An area: CI means continuous integration: automatic builds and tests.
# origin: ai
matrix-ci-workflows = Рабочие процессы CI

# An area: a run consists of jobs, and each job writes a log.
# origin: ai
matrix-ci-jobs-and-logs = Задания и журналы CI

# An area: what a person can do with a run.
# origin: ai
matrix-ci-run-actions = Действия с запусками CI

# An operation in the area “Connection”.
# origin: ai
matrix-connect-with-a-token = Подключение по токену

# An operation in the area “Connection”.
# origin: ai
matrix-connect-using-browser-sign-in = Подключение через вход в браузере

# An operation in the area “Connection”.
# origin: ai
matrix-discover-repositories-accessible-to-the-account = Поиск репозиториев, доступных учётной записи

# An operation in the area “Connection”. Approve: allow GitComet to work with the repository.
# origin: ai
matrix-approve-a-discovered-repository-on-this-device = Одобрение найденного репозитория на этом устройстве

# An operation in the area “Repository”.
# origin: ai
matrix-check-the-current-account-s-access-to-an-approved-repository = Проверка доступа текущей учётной записи к одобренному репозиторию

# An operation in the area “Repository”.
# origin: ai
matrix-publish-a-new-repository = Публикация нового репозитория

# An operation in the area “Repository”.
# origin: ai
matrix-read-issue-and-pull-request-templates = Чтение шаблонов задач и пул-реквестов

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-pull-requests-or-merge-requests = Просмотр списка и открытие пул-реквестов или merge request

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-issues = Просмотр списка и открытие задач

# An operation in the area “Explore”.
# origin: ai
matrix-search-pull-requests-and-supported-issue-lists = Поиск по пул-реквестам и поддерживаемым спискам задач

# An operation in the area “Issues”.
# origin: ai
matrix-create-an-issue = Создание задачи

# An operation in the area “Issues”.
# origin: ai
matrix-edit-the-title-or-body-of-an-issue = Изменение заголовка или текста задачи

# An operation in the area “Issues”.
# origin: ai
matrix-close-or-reopen-an-issue = Закрытие или повторное открытие задачи

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-repository-labels = Просмотр меток репозитория

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-labels-on-an-issue-or-pull-request = Назначение меток задаче или пул-реквесту

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-eligible-issue-assignees = Просмотр возможных исполнителей задачи

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-issue-assignees = Назначение исполнителей задачи

# An operation in the area “Pull requests”.
# origin: ai
matrix-create-a-pull-request = Создание пул-реквеста

# An operation in the area “Pull requests”.
# origin: ai
matrix-edit-a-pull-request = Изменение пул-реквеста

# An operation in the area “Pull requests”.
# origin: ai
matrix-close-or-decline-a-pull-request = Закрытие или отклонение пул-реквеста

# An operation in the area “Pull requests”.
# origin: ai
matrix-reopen-a-closed-or-declined-pull-request = Повторное открытие закрытого или отклонённого пул-реквеста

# An operation in the area “Pull requests”.
# origin: ai
matrix-convert-a-pull-request-to-draft = Перевод пул-реквеста в черновик

# An operation in the area “Pull requests”.
# origin: ai
matrix-mark-a-draft-pull-request-ready-for-review = Перевод черновика пул-реквеста в готовые к ревью

# An operation in the area “Pull requests”. Head: the newest commit of the pull request. Worktree: a second working folder of a Git repository.
# origin: ai
matrix-check-out-the-reviewed-head-into-a-worktree = Открытие проверенного последнего коммита в worktree

# An operation in the area “Pull requests”. Either side: the old and the new version of a file.
# origin: ai
matrix-list-changed-files-and-read-either-side-of-a-change = Просмотр списка изменённых файлов и чтение любой стороны изменения

# An operation in the area “Pull requests”.
# origin: ai
matrix-list-commits-in-a-pull-request = Просмотр списка коммитов пул-реквеста

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-a-single-commit-diff-from-the-forge = Чтение изменений одного коммита с хостинга

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-commit-checks-or-policy-status-for-a-pull-request = Чтение проверок коммита или состояния политик для пул-реквеста

# An operation in the area “Pull requests”. Check: the result of an automatic test on a commit.
# origin: ai
matrix-read-check-summaries-for-several-pull-requests = Чтение сводок проверок для нескольких пул-реквестов

# An operation in the area “Pull requests”. Annotation: a note that an automatic check leaves on a line of code.
# origin: ai
matrix-read-individual-check-annotations = Чтение отдельных примечаний проверок

# An operation in the area “Pull requests”. Job log: the output of an automatic test.
# origin: ai
matrix-open-a-verified-check-s-matching-job-log = Открытие журнала задания, соответствующего подтверждённой проверке

# An operation in the area “Conversation”.
# origin: ai
matrix-read-the-pull-request-conversation = Чтение обсуждения пул-реквеста

# An operation in the area “Conversation”.
# origin: ai
matrix-post-a-comment = Публикация комментария

# An operation in the area “Conversation”.
# origin: ai
matrix-edit-a-posted-comment = Изменение опубликованного комментария

# An operation in the area “Conversation”.
# origin: ai
matrix-delete-a-posted-comment = Удаление опубликованного комментария

# An operation in the area “Conversation”.
# origin: ai
matrix-add-or-remove-a-reaction = Добавление или удаление реакции

# An operation in the area “Conversation”.
# origin: ai
matrix-read-pull-request-activity = Чтение активности пул-реквеста

# An operation in the area “Conversation”. Subscription: whether the person gets notifications about it.
# origin: ai
matrix-read-or-change-a-pull-request-subscription = Чтение или изменение подписки на пул-реквест

# An operation in the area “Review”.
# origin: ai
matrix-read-review-threads-and-their-comments = Чтение обсуждений ревью и их комментариев

# An operation in the area “Review”.
# origin: ai
matrix-post-an-inline-review-comment = Публикация комментария ревью к строке

# An operation in the area “Review”.
# origin: ai
matrix-reply-to-an-existing-review-thread = Ответ в существующем обсуждении ревью

# An operation in the area “Review”.
# origin: ai
matrix-resolve-or-reopen-a-review-thread = Завершение или повторное открытие обсуждения ревью

# An operation in the area “Review”. Pending review: comments that only their author sees until the review is submitted.
# origin: ai
matrix-keep-a-pending-review-until-submission = Хранение незавершённого ревью до отправки

# An operation in the area “Review”.
# origin: ai
matrix-submit-an-existing-pending-review-on-the-forge = Отправка незавершённого ревью, уже созданного на хостинге

# An operation in the area “Review”.
# origin: ai
matrix-discard-an-existing-pending-review-on-the-forge = Удаление незавершённого ревью, уже созданного на хостинге

# An operation in the area “Review”.
# origin: ai
matrix-append-a-comment-to-an-existing-pending-review-on-the-forge = Добавление комментария к незавершённому ревью, уже созданному на хостинге

# An operation in the area “Review”.
# origin: ai
matrix-read-or-submit-a-review = Чтение или отправка ревью

# An operation in the area “Review”.
# origin: ai
matrix-dismiss-a-submitted-review = Отклонение отправленного ревью

# An operation in the area “Review”.
# origin: ai
matrix-mark-or-unmark-a-file-as-viewed = Отметка файла просмотренным или снятие отметки

# An operation in the area “Review”.
# origin: ai
matrix-list-candidate-reviewers = Просмотр возможных рецензентов

# An operation in the area “Review”.
# origin: ai
matrix-request-or-remove-individual-reviewers = Запрос или удаление отдельных рецензентов

# An operation in the area “Review”.
# origin: ai
matrix-look-up-teams-and-request-or-remove-team-reviewers = Поиск команд, запрос или удаление команд-рецензентов

# An operation in the area “Review verdict”.
# origin: ai
matrix-comment-without-a-verdict = Комментарий без вердикта

# An operation in the area “Review verdict”. The verdict: the changes are good.
# origin: ai
matrix-approve = Одобрение

# An operation in the area “Review verdict”. The verdict: something has to change first.
# origin: ai
matrix-request-changes = Запрос изменений

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-approval = Отзыв одобрения

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-a-request-for-changes = Отзыв запроса изменений

# An operation in the area “Review verdict”. A verdict of Azure DevOps. Shown there as “Approve with suggestions”.
# origin: ai
matrix-approve-with-suggestions = Одобрение с предложениями

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the reviewer waits for the author. Shown there as “Wait for author”.
# origin: ai
matrix-vote-waiting-for-author = Голос «ожидание автора»

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the changes are refused.
# origin: ai
matrix-reject = Отклонение

# An operation in the area “Review verdict”. Take a verdict back, on Azure DevOps.
# origin: ai
matrix-clear-the-review-vote = Сброс голоса ревью

# An operation in the area “Review tools”.
# origin: ai
matrix-list-structured-review-tasks = Просмотр структурированных заданий ревью

# An operation in the area “Review tools”.
# origin: ai
matrix-create-or-edit-a-review-task = Создание или изменение задания ревью

# An operation in the area “Review tools”.
# origin: ai
matrix-resolve-or-reopen-a-review-task = Завершение или повторное открытие задания ревью

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-review-task = Удаление задания ревью

# An operation in the area “Review tools”.
# origin: ai
matrix-read-suggested-changes = Чтение предложенных изменений

# An operation in the area “Review tools”.
# origin: ai
matrix-apply-a-suggested-change-to-the-pull-request = Применение предложенного изменения к пул-реквесту

# An operation in the area “Review tools”.
# origin: ai
matrix-list-pull-request-attachments = Просмотр вложений пул-реквеста

# An operation in the area “Review tools”.
# origin: ai
matrix-upload-a-file-for-a-pull-request = Загрузка файла для пул-реквеста

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-pull-request-attachment = Удаление вложения пул-реквеста

# An operation in the area “Merge and history”.
# origin: ai
matrix-merge-a-pull-request-with-a-merge-commit = Слияние пул-реквеста с коммитом слияния

# An operation in the area “Merge and history”. Squash: combine all commits into one.
# origin: ai
matrix-squash-and-merge-a-pull-request = Слияние пул-реквеста с объединением коммитов (squash)

# An operation in the area “Merge and history”.
# origin: ai
matrix-rebase-and-merge-a-pull-request = Слияние пул-реквеста с перемещением (rebase)

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-merging-the-base = Обновление ветки PR слиянием с базовой веткой

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-rebasing = Обновление ветки PR перемещением

# An operation in the area “Merge and history”.
# origin: ai
matrix-enable-or-disable-auto-merge-or-auto-complete = Включение или отключение автоматического слияния или завершения

# An operation in the area “Merge and history”.
# origin: ai
matrix-join-a-github-merge-queue = Вход в очередь слияния GitHub

# An operation in the area “Merge and history”.
# origin: ai
matrix-leave-a-github-merge-queue = Выход из очереди слияния GitHub

# An operation in the area “Merge and history”. Merge train: GitLab's queue of merge requests. MR means merge request.
# origin: ai
matrix-read-a-gitlab-merge-train-or-add-or-remove-an-mr = Чтение merge train в GitLab, добавление или удаление MR

# An operation in the area “Merge and history”.
# origin: ai
matrix-create-a-draft-revert-pull-request = Создание черновика пул-реквеста, обращающего изменения

# An operation in the area “Merge and history”.
# origin: ai
matrix-delete-a-merged-pull-request-s-branch = Удаление ветки слитого пул-реквеста

# An operation in the area “PR stacks”.
# origin: ai
matrix-discover-a-stack-of-prs-linked-by-their-branches = Поиск цепочки PR, связанных ветками

# An operation in the area “PR stacks”.
# origin: ai
matrix-read-native-github-stack-metadata = Чтение собственных метаданных цепочек GitHub

# An operation in the area “PR stacks”. Give a pull request in the stack another base branch.
# origin: ai
matrix-retarget-a-layer-in-a-stack = Смена целевой ветки для уровня цепочки

# An operation in the area “PR stacks”.
# origin: ai
matrix-merge-the-bottom-pull-request-in-a-stack = Слияние нижнего пул-реквеста цепочки

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-workflows-or-pipeline-definitions = Просмотр определений рабочих процессов или конвейеров

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-and-open-repository-runs-or-builds = Просмотр списка и открытие запусков или сборок репозитория

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-runs-for-one-specific-workflow = Просмотр запусков одного рабочего процесса

# An operation in the area “CI workflows”.
# origin: ai
matrix-read-inputs-at-the-selected-ref-and-start-a-workflow = Чтение входных данных для выбранной ссылки и запуск рабочего процесса

# An operation in the area “CI workflows”. workflow_dispatch is a name in GitHub's workflow files. Keep it as it is.
# origin: ai
matrix-maximum-github-workflow-dispatch-inputs = Максимум входных данных workflow_dispatch на GitHub

# An operation in the area “CI workflows”.
# origin: ai
matrix-find-the-new-github-run-after-manual-dispatch = Поиск нового запуска GitHub после ручного старта

# An operation in the area “CI workflows”. spec:inputs is a name in GitLab's pipeline files. Keep it as it is.
# origin: ai
matrix-start-a-gitlab-pipeline-that-declares-spec-inputs = Запуск конвейера GitLab, в котором объявлены spec:inputs

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-the-jobs-or-steps-of-a-run = Просмотр заданий или шагов запуска

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-a-completed-job-log = Чтение журнала завершённого задания

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-the-log-while-a-job-is-running = Чтение журнала, пока задание выполняется

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-and-download-run-artifacts = Просмотр и скачивание артефактов запуска

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-whole-existing-run = Повтор всего существующего запуска

# An operation in the area “CI run actions”. Run again is a button in GitComet Pro.
# origin: ai
matrix-start-a-new-pipeline-at-the-same-commit-using-run-again = Запуск нового конвейера на том же коммите через Run again

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-failed-jobs-of-a-run = Повтор неудавшихся заданий запуска

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-one-selected-job = Повтор одного выбранного задания

# An operation in the area “CI run actions”.
# origin: ai
matrix-cancel-a-run = Отмена запуска

# An operation in the area “CI run actions”. Held: the run waits until a person allows it.
# origin: ai
matrix-approve-a-held-workflow-run-from-a-fork = Одобрение задержанного запуска рабочего процесса из форка

# In a cell: GitComet offers the action.
# origin: ai
matrix-yes = Да

# In a cell: GitComet tries the action, and the server decides whether it works.
# origin: ai
matrix-best-effort = По возможности

# In a cell: the server has to offer version 7.1 of its programming interface, which is called REST.
# origin: ai
matrix-needs-rest-7-1 = Нужен REST 7.1

# In a cell: signing in needs GitComet to be registered with the forge.
# origin: ai
matrix-registered-app = Зарегистрированное приложение

# In a cell: GitComet does not offer the action here.
# origin: ai
matrix-no = Нет

# In a cell: works on the forge's own website, such as Gitea.com, and not on servers that people run themselves.
# origin: ai
matrix-hosted-only = Только облачная версия

# In a cell: the forge's server searches.
# origin: ai
matrix-server-search = Поиск на сервере

# In a cell: only what GitComet has already loaded is searched.
# origin: ai
matrix-loaded-rows = Загруженные строки

# In a cell: one request for several pull requests. GraphQL is a name.
# origin: ai
matrix-batched-graphql = Пакетный GraphQL

# In a cell: one request for each pull request (PR). REST is a name.
# origin: ai
matrix-per-pr-rest = REST для каждого PR

# In a cell: the action does not work at the moment. The word leads to an explanation.
# origin: ai
matrix-known-issue = Известная проблема

# In a cell: the forge itself keeps the review until it is submitted.
# origin: ai
matrix-native-review = Собственное ревью

# In a cell: GitLab keeps each comment as a draft until it is published.
# origin: ai
matrix-draft-notes = Черновые заметки

# In a cell: kept only on this device.
# origin: ai
matrix-local = Локально

# In a cell: kept in step with the forge.
# origin: ai
matrix-synced = Синхронизируется

# In a cell: needs a paid plan of GitLab.
# origin: ai
matrix-licensed-feature = Лицензируемая функция

# In a cell: the file becomes an upload of the GitLab project.
# origin: ai
matrix-project-upload = Загрузка в проект

# In a cell: a part of GitComet can do it, but the action is not offered. An adapter is the part that talks to one forge.
# origin: ai
matrix-adapter-only = Только адаптер

# In a cell: works when the project has turned it on.
# origin: ai
matrix-if-enabled = Если включено

# In a cell: works for pipelines that are written in YAML files.
# origin: ai
matrix-yaml-only = Только YAML

# In a cell: a number that GitComet assumes, because the server does not say.
# origin: ai
matrix-25-assumed = 25 (предполагается)

# In a cell: not applicable: the row is about another product.
# origin: ai
matrix-n-a = Не применимо

# In a cell: the server answers with the number (ID) of the new run.
# origin: ai
matrix-run-id = ID запуска

# In a cell: it depends on the server.
# origin: ai
matrix-server-dependent = Зависит от сервера

# In a cell: GitComet searches for the new run.
# origin: ai
matrix-run-lookup = Поиск запуска

# In a cell: works for pipelines that ask for no input values.
# origin: ai
matrix-no-inputs = Без входных данных

# In a cell: GitComet opens the forge's website for this action.
# origin: ai
matrix-browser = Браузер

# In a cell: the action is available.
# origin: ai
matrix-enabled = Включено

# In a cell: Explore, a view of GitComet Pro, does not open.
# origin: ai
matrix-explore-unavailable = Explore недоступен

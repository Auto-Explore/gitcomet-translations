---
title: "Bitbucket"
description: "Подключите GitComet Pro к Bitbucket Cloud с токеном API Atlassian с областями или к Bitbucket Data Center с токеном доступа HTTP. Здесь перечислены точные области для каждой функции и место, где создать токен."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

GitComet Pro работает с **Bitbucket Cloud** (`bitbucket.org`) и **Bitbucket Data Center**. В обоих можно проводить ревью пул-реквестов, одобрять их, запрашивать изменения и выполнять слияние. Explore показывает задачи ревью в Cloud и в Data Center 8.0 и новее. В Cloud можно следить за Bitbucket Pipelines, запускать и останавливать их. В Data Center можно читать статусы сборки коммитов и открывать внешний сервис CI, чтобы посмотреть задания и журналы. [Таблица поддержки хостингов](../../forge-support-matrix/)

Bitbucket подключается только с токеном, входа через браузер нет. Пароли приложений не поддерживаются.

| Ваш сервер | Токен |
| --- | --- |
| Bitbucket Cloud (bitbucket.org) | [Токен API Atlassian с областями](#create-an-api-token-with-scopes) |
| Bitbucket Data Center | [Токен доступа HTTP](#bitbucket-data-center) |

## Создать токен API с областями

Токены Bitbucket Cloud создаются в вашей учётной записи Atlassian, а не в Bitbucket. Там Atlassian предлагает две кнопки: **Create API token** и **Create API token with scopes**. Всегда выбирайте **Create API token with scopes**. Для своего API и для Git Bitbucket принимает только токены с областями, поэтому с токеном без областей подключиться не удастся.

1. Откройте [id.atlassian.com/manage-profile/security/api-tokens](https://id.atlassian.com/manage-profile/security/api-tokens). Из Bitbucket: выберите свой аватар, затем **Account settings**, вкладку **Security** и **Create and manage API tokens**.

   В GitComet Pro эту страницу открывает **Create token in browser**.
2. Нажмите **Create API token with scopes**.
3. Введите имя, например `GitComet Pro`, и срок действия, затем нажмите **Next**. Когда срок действия токена истечёт, создайте новый и подключитесь заново.
4. Выберите приложение **Bitbucket**, затем нажмите **Next**.
5. Отметьте области из следующего раздела, затем нажмите **Next**.
6. Проверьте токен и нажмите **Create token**. Скопируйте его сразу: Atlassian показывает его только один раз.

Те же шаги описаны у Atlassian: [Создание токена API](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/).

### Области токена

Области Bitbucket не включают друг друга. Область `write` не означает `read`, а области для пул-реквестов не дают доступа к коду репозитория, поэтому отметьте все области из таблицы.

| Объём | Для чего его использует GitComet Pro |
| --- | --- |
| `read:user:bitbucket` | Определять при подключении, какой учётной записи принадлежит токен, и отмечать ваши собственные комментарии и ревью. |
| `read:repository:bitbucket` | Выводить список репозиториев вашего рабочего пространства, проверять ваши права на репозиторий и читать ветки, файлы, изменения, базы слияния и статусы коммитов. |
| `read:pullrequest:bitbucket` | Читать пул-реквесты, их коммиты, изменённые файлы, комментарии и задачи. Эта же область позволяет добавлять комментарии, закрывать обсуждения и управлять задачами. |
| `write:pullrequest:bitbucket` | Создавать и изменять пул-реквесты, добавлять рецензентов, одобрять или запрашивать изменения, выполнять слияние или отклонять. |
| `read:pipeline:bitbucket` | Читать запуски конвейеров, шаги и журналы. |
| `write:pipeline:bitbucket` | Запускать и останавливать конвейеры. **Run again** запускает новый конвейер на том же коммите, если GitComet знает, что у предыдущего запуска не было входных данных. |

Добавляйте ещё одну область, только если она нужна:

- `admin:repository:bitbucket`: публикация локального репозитория как нового репозитория Bitbucket Cloud. Больше ни для чего она не нужна.

Если нужно меньше, выберите более узкий набор:

- **Только просмотр:** три области `read:` для пользователя, репозитория и пул-реквеста, а также `read:pipeline:bitbucket`, если нужны конвейеры. Можно читать и комментировать пул-реквесты и видеть конвейеры, но одобрение, слияние и запуск конвейеров завершаются ошибкой прав от Bitbucket.
- **Без конвейеров:** не отмечайте обе области для конвейеров. Функции пул-реквестов продолжают работать, а на страницах конвейеров видна ошибка прав от Bitbucket.

GitComet Pro не нужны области для рабочего пространства, проекта, задач, вебхуков, фрагментов кода, раннеров, ключей SSH и ключей GPG, а также никакие области `delete:`. Подробнее о каждой области см. [Права токенов API](https://support.atlassian.com/bitbucket-cloud/docs/api-token-permissions/) у Atlassian.

Токен никогда не даёт больше, чем ваши собственные права в Bitbucket. Если вы не можете выполнить слияние пул-реквеста в браузере, то и токен с `write:pullrequest:bitbucket` этого не позволит.

### Использовать тот же токен для Git по HTTPS

GitComet Pro не использует этот токен для Git: извлечение, получение и отправка работают через ваши собственные настройки Git. Если вы хотите отправлять изменения по HTTPS с токеном API, Bitbucket требует, чтобы у этого токена были `read:repository:bitbucket` и `write:repository:bitbucket`. Для этого можно взять отдельный токен или использовать SSH; см. [Ключи SSH для хостингов Git](/getting-started/ssh-keys-for-git-hosts/#bitbucket).

## Подключиться с токеном

1. Откройте Global Settings (`Cmd+,` в macOS, `Ctrl+,` в Windows и Linux) и выберите **Forge connections**.
2. Нажмите **Create connection**, выберите **Bitbucket** и нажмите **Use a token**.
3. Заполните форму:
   - **Instance URL (HTTPS):** оставьте пустым для bitbucket.org.
   - **Organisation or workspace:** идентификатор вашего рабочего пространства, первая часть пути в `https://bitbucket.org/<workspace>/<repository>`.
   - **Email or server username (optional):** электронная почта вашей учётной записи Atlassian. Токен API с областями используется вместе с почтой учётной записи, в которой он создан, поэтому без неё он не работает. Если поле пустое, GitComet Pro отправляет только токен, как bearer-токен.
   - **Personal / API / access token:** вставьте токен.
   - **Repository URL (optional):** оставьте пустым.
4. Нажмите **Connect with token**.

GitComet Pro проверяет токен: спрашивает Bitbucket, кому он принадлежит, и затем сохраняет его в связке ключей операционной системы. Токен никогда не покидает ваше устройство, кроме как при отправке в Bitbucket.

Когда подключение сохранено, в его списке **Repository access** появляются репозитории рабочего пространства, участником которых вы являетесь. Выберите каждый репозиторий, с которым хотите работать в GitComet Pro, чтобы одобрить его на этом устройстве.

## Bitbucket Data Center

Bitbucket Data Center использует **токен доступа HTTP**, созданный на вашем собственном сервере.

1. В Bitbucket Data Center выберите свой аватар, затем **Manage account → HTTP access tokens** и нажмите **Create token**. Адрес страницы — `https://<server>/plugins/servlet/access-tokens/manage`, и её открывает **Create token in browser** в GitComet Pro.
2. Введите имя и установите права:
   - **Project permissions:** **Read**.
   - **Repository permissions:** **Write**, чтобы комментировать, одобрять и сливать пул-реквесты. Для одного лишь просмотра достаточно **Read**.
3. Установите срок действия и нажмите **Create**. Сразу скопируйте токен.
4. В GitComet Pro нажмите **Use a token** и введите:
   - **Instance URL (HTTPS):** адрес вашего сервера, например `https://bitbucket.example.com`.
   - **Organisation or workspace:** оставьте пустым.
   - **Email or server username (optional):** оставьте пустым. Токен доступа HTTP отправляется сам по себе.
   - **Personal / API / access token:** вставьте токен.
   - **Repository URL:** URL для клонирования одного из ваших репозиториев. По токенам Data Center нельзя определить владельца, поэтому GitComet Pro проверяет токен по этому репозиторию. Проверка репозитория не означает его одобрения.

В Data Center сначала создайте репозиторий на сервере. Действие **Publish repository** в GitComet Pro доступно для Bitbucket Cloud.

Страница токенов описана у Atlassian: [Токены доступа HTTP](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html).

## Когда срок действия токена истёк

Bitbucket отклоняет токен, который отозван или срок действия которого истёк, и подключение показывает **Reconnect required**. Чтобы исправить это:

1. Создайте новый токен с теми же областями или правами.
2. В GitComet Pro откройте меню подключения и выберите **Reconnect**.
3. Нажмите **Use a token**, вставьте новый токен и нажмите **Reconnect with token**.
4. Одобрите репозитории снова. При повторном подключении одобрения сбрасываются.

## Решение проблем

**Токен сразу отклоняется.** Проверьте, что вы создали его через **Create API token with scopes** и выбрали приложение **Bitbucket**, что в **Email or server username** указана почта учётной записи Atlassian, в которой он создан, и что срок его действия не истёк.

**«Connected, but repositories could not be loaded.»** Токен действителен, но не может вывести список репозиториев. Убедитесь, что у него есть `read:repository:bitbucket` и что идентификатор рабочего пространства верный, затем нажмите **Refresh repositories**.

**Пул-реквесты загружаются, но изменения или файлы пусты.** У токена есть `read:pullrequest:bitbucket`, но нет `read:repository:bitbucket`. Области для пул-реквестов не включают код репозитория.

**Не удаётся одобрить или слить.** У токена нет `write:pullrequest:bitbucket`, или ваша учётная запись не может сливать в целевую ветку из-за ограничений веток.

**Конвейеры не загружаются, или запуск конвейера не удаётся.** У токена нет `read:pipeline:bitbucket` или есть только эта область, а для запуска и остановки нужна `write:pipeline:bitbucket`.

**Не удаётся опубликовать новый репозиторий.** Токену нужна область `admin:repository:bitbucket`, а вашей учётной записи — право создавать репозитории в рабочем пространстве.

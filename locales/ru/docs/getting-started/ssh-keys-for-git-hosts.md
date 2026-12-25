---
title: "Ключи SSH для хостингов Git"
navTitle: "Ключи SSH для хостингов Git"
description: "Как создать ключ SSH для GitHub, GitLab, Azure DevOps, Bitbucket, Gitea или Forgejo, добавить его в учётную запись, указать его для SSH в ~/.ssh/config и проверить подключение перед работой в GitComet или GitComet Pro."
section: Getting Started
sectionTitle: "Первые шаги"
sectionOrder: 3
order: 4
origin: ai
---

Здесь описано, как настроить ключ SSH для каждого хостинга Git, с которым работает GitComet. Шаги одинаковы для GitComet и GitComet Pro: обе версии используют ваши локальные настройки Git и OpenSSH, чтобы клонировать, извлекать, получать и отправлять по SSH.

[Подключение к хостингу](/gitcomet-pro/forge-connections/) в GitComet Pro не связано с SSH. Оно использует вход через браузер или токен, чтобы показывать пул-реквесты и конвейеры, и не меняет то, как Git выполняет вход. Чтобы извлекать и отправлять, по-прежнему нужен ключ SSH или учётные данные HTTPS.

О парах ключей и о том, как их просмотреть, сохранить в резервную копию или удалить, читайте в разделе [Ключи SSH](/getting-started/ssh-keys/). В Windows выполняйте команды ниже в Git Bash.

## Общий порядок

Для каждого хостинга:

1. Создайте ключ, обычно по одному на хостинг и компьютер.
2. Добавьте **открытый** ключ (`.pub`) в свою учётную запись на хостинге.
3. Добавьте запись `Host` в `~/.ssh/config`, чтобы SSH использовал этот ключ для этого хостинга.
4. Проверьте подключение командой `ssh -T`.
5. Клонируйте по адресу SSH этого хостинга или переведите на него существующий внешний репозиторий.

Отдельный ключ для каждого хостинга позволяет отозвать один ключ, не трогая остальные. Если ключей несколько, важна запись в `~/.ssh/config` с `IdentitiesOnly yes`: без неё SSH предлагает все ключи, какие найдёт, а некоторые серверы разрывают соединение после слишком большого числа неудачных попыток.

## Создание ключа

Ed25519 подходит для GitHub, GitLab, Bitbucket, Gitea и Forgejo:

```bash
ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab
```

Azure DevOps принимает только ключи RSA, и в Azure DevOps Services, и в Azure DevOps Server:

```bash
ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops
```

`-f` задаёт имя файла, поэтому новый ключ не перезапишет ваш обычный `~/.ssh/id_ed25519`. `-C` — это комментарий, по которому потом легко узнать ключ в списке на хостинге.

Когда `ssh-keygen` попросит парольную фразу, задайте её. GitComet покажет запрос парольной фразы в приложении, когда ключ понадобится. Чтобы не вводить её каждый раз, загрузите ключ в агент SSH командой `ssh-add ~/.ssh/id_gitlab`. Чтобы добавить или сменить парольную фразу существующего ключа, выполните `ssh-keygen -p -f ~/.ssh/id_gitlab`.

Выведите открытый ключ, чтобы скопировать его:

```bash
cat ~/.ssh/id_gitlab.pub
```

Вставьте всю строку целиком, от типа ключа (`ssh-ed25519` или `ssh-rsa`) до комментария. Никогда не вставляйте закрытый ключ — файл без `.pub`.

## Указать SSH, какой ключ использовать

Добавьте в `~/.ssh/config` по одной записи на каждый хостинг. Если файла нет, создайте его и сделайте так, чтобы читать его могли только вы (`chmod 600 ~/.ssh/config`).

```text
Host github.com
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_github
    IdentitiesOnly yes

Host gitlab.com
    HostName gitlab.com
    User git
    IdentityFile ~/.ssh/id_gitlab
    IdentitiesOnly yes

Host ssh.dev.azure.com
    HostName ssh.dev.azure.com
    User git
    IdentityFile ~/.ssh/id_azuredevops
    IdentitiesOnly yes

Host ssh.bitbucket.org
    HostName ssh.bitbucket.org
    User git
    IdentityFile ~/.ssh/id_bitbucket
    IdentitiesOnly yes

Host gitea.com
    HostName gitea.com
    User git
    IdentityFile ~/.ssh/id_gitea
    IdentitiesOnly yes

Host codeberg.org
    HostName codeberg.org
    User git
    IdentityFile ~/.ssh/id_codeberg
    IdentitiesOnly yes
```

Оставьте только те хостинги, которыми пользуетесь. Для своего сервера укажите имя его узла в `Host` и `HostName` и добавьте строку `Port`, если служба SSH слушает не порт 22.

При первом подключении SSH просит подтвердить отпечаток ключа узла. Прежде чем принять его, сравните с отпечатком, который публикует хостинг: [GitHub](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints), [GitLab.com](https://docs.gitlab.com/user/gitlab_com/#ssh-host-keys-fingerprints), [Azure DevOps](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate), [Bitbucket Cloud](https://bitbucket.org/site/ssh) и [Codeberg](https://docs.codeberg.org/security/ssh-fingerprint/). Для своего сервера спросите администратора.

## GitHub

1. Создайте ключ: `ssh-keygen -t ed25519 -C "you@example.com (github)" -f ~/.ssh/id_github`
2. На GitHub откройте **Settings → SSH and GPG keys** ([github.com/settings/keys](https://github.com/settings/keys)) и выберите **New SSH key**.
3. Оставьте в поле **Key type** значение **Authentication Key**, вставьте открытый ключ и нажмите **Add SSH key**.
4. Проверьте подключение:

   ```bash
   ssh -T git@github.com
   ```

   Если ключ работает, придёт ответ `Hi <username>! You've successfully authenticated, but GitHub does not provide shell access.`

Формат адреса SSH: `git@github.com:owner/repository.git`

Если ваша организация использует единый вход SAML, откройте **Configure SSO** рядом с ключом на GitHub и разрешите его для этой организации. До этого операции Git с репозиториями организации не работают, даже если `ssh -T` проходит успешно.

Официальная документация GitHub:

- [Создание нового ключа SSH и добавление его в ssh-agent](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)
- [Добавление нового ключа SSH в учётную запись GitHub](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)
- [Проверка подключения по SSH](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection)
- [Разрешение ключа SSH для единого входа](https://docs.github.com/en/enterprise-cloud@latest/authentication/authenticating-with-single-sign-on/authorizing-an-ssh-key-for-use-with-single-sign-on)

## GitLab

1. Создайте ключ: `ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab`
2. В GitLab нажмите на свой аватар, затем **Preferences → SSH Keys** ([gitlab.com/-/user_settings/ssh_keys](https://gitlab.com/-/user_settings/ssh_keys)) и выберите **Add new key**.
3. Вставьте открытый ключ. Оставьте в поле **Usage type** значение **Authentication & Signing** или выберите **Authentication**. Укажите срок действия, если этого требуют ваши правила, и нажмите **Add key**.
4. Проверьте подключение:

   ```bash
   ssh -T git@gitlab.com
   ```

   Если ключ работает, придёт ответ `Welcome to GitLab, @<username>!`

Формат адреса SSH: `git@gitlab.com:group/project.git`

Для GitLab Self-Managed укажите имя узла своего сервера вместо `gitlab.com` в шагах, в проверке и в `~/.ssh/config`. Когда срок ключа истекает, GitLab перестаёт его принимать, поэтому добавьте новый заранее.

Официальная документация GitLab: [Использование ключей SSH для связи с GitLab](https://docs.gitlab.com/user/ssh/).

## Azure DevOps

1. Создайте ключ RSA: `ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops`
2. В Azure DevOps откройте **User settings** (значок рядом с аватаром), затем **SSH public keys**. Можно также сразу перейти по адресу `https://dev.azure.com/<organization>/_usersSettings/keys`.
3. Выберите **+ New Key**, введите имя, вставьте открытый ключ и нажмите **Add**.
4. Проверьте подключение:

   ```bash
   ssh -T git@ssh.dev.azure.com
   ```

   Если ключ работает, придёт ответ `remote: Shell access is not supported.` Это значит, что ключ принят. Отклонённый ключ даёт `Permission denied (publickey)`.

Формат адреса SSH для Azure DevOps Services:

```text
git@ssh.dev.azure.com:v3/<organization>/<project>/<repository>
```

Например, репозиторий по адресу `https://dev.azure.com/contoso/Website/_git/website` клонируется через `git@ssh.dev.azure.com:v3/contoso/Website/website`. Точный адрес показывает кнопка **Clone** в репозитории, в разделе **SSH**.

Старые организации `*.visualstudio.com` используют узел SSH `vs-ssh.visualstudio.com`. Если он есть в ваших адресах, добавьте в `~/.ssh/config` запись `Host vs-ssh.visualstudio.com` с тем же ключом.

В Azure DevOps Server адрес SSH выглядит как `ssh://devops.example.com:22/<collection>/<project>/_git/<repository>`. Берите адрес из кнопки **Clone**: порт и коллекция зависят от вашего сервера.

Администратор организации может отключить вход по SSH. Если в ваших настройках нет пункта **SSH public keys**, обратитесь к администратору или используйте HTTPS с личным токеном доступа.

Официальная документация Microsoft: [Использование входа по ключу SSH](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate).

Если вы пользуетесь и функциями GitComet Pro для Azure DevOps, о подключении к хостингу читайте в разделе [Azure DevOps](/gitcomet-pro/forge-connections/azure-devops/).

## Bitbucket

1. Создайте ключ: `ssh-keygen -t ed25519 -C "you@example.com (bitbucket)" -f ~/.ssh/id_bitbucket`
2. В Bitbucket Cloud нажмите на шестерёнку настроек, затем **Personal Bitbucket settings → SSH keys** ([bitbucket.org/account/settings/ssh-keys](https://bitbucket.org/account/settings/ssh-keys/)) и выберите **Add key**.
3. Введите метку, вставьте открытый ключ и нажмите **Add key**.
4. Проверьте подключение:

   ```bash
   ssh -T git@ssh.bitbucket.org
   ```

   Если ключ работает, в ответе говорится, что вы вошли по ключу SSH и что доступ к оболочке отключён.

Формат адреса SSH: `git@ssh.bitbucket.org:workspace/repository.git`

Если у вас уже есть внешний репозиторий Bitbucket Cloud по SSH, замените в его адресе `bitbucket.org` на `ssh.bitbucket.org`, а путь к репозиторию оставьте прежним. [Atlassian отключает SSH на `bitbucket.org` 10 декабря 2026 года](https://community.atlassian.com/forums/discussion/3234032/). Внешних репозиториев по HTTPS это не касается.

В Bitbucket Data Center добавьте ключ через свой аватар → **Manage account → SSH keys**. Служба SSH там часто слушает порт 7999, поэтому берите адрес из диалога **Clone** репозитория, например `ssh://git@bitbucket.example.com:7999/project/repository.git`.

Официальная документация Atlassian:

- Bitbucket Cloud: настройка личных ключей SSH в [Linux](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-linux/), [macOS](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-macos/) или [Windows](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-windows/)
- Bitbucket Data Center: [пользовательские ключи SSH для личного использования](https://confluence.atlassian.com/bitbucketserver/ssh-user-keys-for-personal-use-776639793.html)

## Gitea и Forgejo

Шаги одинаковы для Gitea, Forgejo и сервисов gitea.com и Codeberg, который работает на Forgejo. В каждом шаге используйте имя узла своего сервиса:

| Сервис | Узел | Страница ключей SSH |
| --- | --- | --- |
| gitea.com | `gitea.com` | [gitea.com/user/settings/keys](https://gitea.com/user/settings/keys) |
| Codeberg | `codeberg.org` | [codeberg.org/user/settings/keys](https://codeberg.org/user/settings/keys) |
| Ваш собственный сервер | имя его узла | `https://<server>/user/settings/keys` |

1. Создайте ключ. Для gitea.com:

   ```bash
   ssh-keygen -t ed25519 -C "you@example.com (gitea)" -f ~/.ssh/id_gitea
   ```

2. Добавьте в `~/.ssh/config` запись `Host` для этого сервиса, как показано в разделе [Указать SSH, какой ключ использовать](#point-ssh-at-the-key).
3. Нажмите на свой аватар, затем **Settings → SSH / GPG Keys** (страница ключей SSH из таблицы) и выберите **Add key** в разделе **Manage SSH keys**.
4. Введите имя, вставьте открытый ключ и нажмите **Add key**.
5. При желании нажмите **Verify** рядом с ключом и по инструкции подтвердите, что он ваш.
6. Проверьте подключение:

   ```bash
   ssh -T git@gitea.com
   ```

   Если ключ работает, придёт приветствие с именем учётной записи и ключа, например `Hi there, <username>! You've successfully authenticated with the SSH key named <name>.`, а затем `Gitea does not provide shell access.` Серверы Forgejo пишут Forgejo вместо Gitea.

   При первом подключении нужно подтвердить ключ узла. У gitea.com это ключ RSA с отпечатком `SHA256:Fo6Tm/SLyse8uglFB1JShqQWchU0kcPzSRueD1O9K0I`.

Формат адреса SSH: `git@gitea.com:owner/repository.git`, а на Codeberg — `git@codeberg.org:owner/repository.git`.

На собственных серверах имя пользователя SSH или порт могут быть другими. Берите адрес SSH со страницы репозитория и укажите в `~/.ssh/config` такие же `User` и `Port`.

У Gitea нет руководства пользователя по ключам SSH. Официальная документация Codeberg подходит и для серверов Gitea и Forgejo: [Добавление ключа SSH в учётную запись](https://docs.codeberg.org/security/ssh-key/).

Если вы пользуетесь и функциями GitComet Pro для Gitea и Forgejo, о подключении к хостингу читайте в разделе [Gitea и Forgejo](/gitcomet-pro/forge-connections/gitea-and-forgejo/).

## Работа с ключом в GitComet

Клонируйте по адресу SSH хостинга или переведите существующий внешний репозиторий с HTTPS на SSH:

```bash
git remote set-url origin git@gitlab.com:group/project.git
```

После этого GitComet использует ключ, чтобы извлекать, получать и отправлять. Если у ключа есть парольная фраза и он не загружен в агент, GitComet спросит её. Автоматическое извлечение не открывает запросов, поэтому загрузите ключ командой `ssh-add` или один раз запустите **Fetch all**, чтобы ввести парольную фразу.

## Решение проблем

**`Permission denied (publickey)`.** Хостинг не принял ни одного ключа, который предложил SSH. Проверьте, что вы добавили файл `.pub` того же ключа, который указан в `IdentityFile`, и что запись `Host` точно совпадает с узлом в адресе внешнего репозитория. Выполните `ssh -vT git@<host>`, чтобы увидеть, какие файлы ключей пробует SSH.

**`Too many authentication failures`.** SSH предложил несколько ключей раньше нужного. Добавьте `IdentitiesOnly yes` в запись этого узла в `~/.ssh/config`.

**В терминале работает, а в GitComet нет.** GitComet должен видеть тот же агент SSH и тот же `~/.ssh/config`, что и терминал. В Linux и macOS запускайте GitComet из сеанса, где задан `SSH_AUTH_SOCK`. В Windows проверьте, что Git и GitComet используют один и тот же клиент SSH.

**`Host key verification failed`.** Ключа узла нет в `~/.ssh/known_hosts`, или он изменился. Выполните в терминале `ssh -T git@<host>`, сравните отпечаток с опубликованным хостингом и примите его. Если ключ узла изменился, а хостинг об этом не объявлял, не принимайте его.

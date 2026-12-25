---
title: "Git 호스팅 서비스용 SSH 키"
navTitle: "Git 호스팅 서비스용 SSH 키"
description: "GitHub, GitLab, Azure DevOps, Bitbucket, Gitea, Forgejo용 SSH 키를 만들어 계정에 추가하고, ~/.ssh/config로 SSH가 사용할 키를 지정한 뒤, GitComet이나 GitComet Pro에서 사용하기 전에 연결을 테스트하는 방법입니다."
section: Getting Started
sectionTitle: "시작하기"
sectionOrder: 3
order: 4
origin: ai
---

이 페이지에서는 GitComet이 지원하는 Git 호스팅 서비스마다 SSH 키를 설정하는 방법을 설명합니다. 단계는 GitComet과 GitComet Pro가 같습니다. 둘 다 SSH를 통한 복제, 가져오기, pull, 푸시에 로컬 Git과 OpenSSH 설정을 사용합니다.

GitComet Pro의 [호스팅 서비스 연결](/gitcomet-pro/forge-connections/)은 SSH와 별개입니다. 브라우저 로그인이나 토큰을 사용해 풀 리퀘스트와 파이프라인을 표시하며, Git의 인증 방식은 바꾸지 않습니다. 가져오기와 푸시에는 여전히 SSH 키나 HTTPS 자격 증명이 필요합니다.

키 쌍의 기본 개념과 키를 보고, 백업하고, 삭제하는 방법은 [SSH 키](/getting-started/ssh-keys/)를 참고하십시오. Windows에서는 아래 명령을 Git Bash에서 실행하십시오.

## 개요

호스팅 서비스마다 다음을 수행합니다.

1. 키를 만듭니다. 보통 서비스와 컴퓨터마다 하나씩 만듭니다.
2. **공개** 키(`.pub`)를 해당 서비스의 계정에 추가합니다.
3. `~/.ssh/config`에 `Host` 항목을 추가해 SSH가 해당 서비스에 그 키를 사용하게 합니다.
4. `ssh -T`로 연결을 테스트합니다.
5. 서비스의 SSH URL로 복제하거나 기존 리모트를 그 URL로 바꿉니다.

서비스마다 별도의 키를 쓰면 다른 키를 건드리지 않고 하나만 폐기할 수 있습니다. 키가 여러 개라면 `~/.ssh/config`에 `IdentitiesOnly yes`가 있는 항목이 중요합니다. 이 항목이 없으면 SSH가 찾을 수 있는 모든 키를 제시하고, 일부 서버는 실패가 너무 많으면 연결을 끊습니다.

## 키 만들기

Ed25519는 GitHub, GitLab, Bitbucket, Gitea, Forgejo에서 사용할 수 있습니다.

```bash
ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab
```

Azure DevOps는 RSA 키만 허용합니다. Azure DevOps Services와 Azure DevOps Server 모두 마찬가지입니다.

```bash
ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops
```

`-f`로 파일 이름을 지정하므로 새 키가 기본 `~/.ssh/id_ed25519`를 덮어쓰지 않습니다. `-C`는 나중에 서비스의 키 목록에서 키를 알아보는 데 도움이 되는 주석입니다.

`ssh-keygen`이 암호를 물으면 암호를 설정하십시오. GitComet은 키가 필요할 때 앱에서 암호 입력 창을 표시합니다. 매번 입력하지 않으려면 `ssh-add ~/.ssh/id_gitlab`으로 키를 SSH 에이전트에 로드하십시오. 기존 키에 암호를 추가하거나 바꾸려면 `ssh-keygen -p -f ~/.ssh/id_gitlab`을 실행하십시오.

공개 키를 출력하여 복사합니다.

```bash
cat ~/.ssh/id_gitlab.pub
```

키 유형(`ssh-ed25519` 또는 `ssh-rsa`)부터 주석까지 한 줄 전체를 붙여 넣으십시오. `.pub`가 없는 파일인 개인 키는 절대 붙여 넣지 마십시오.

## SSH에서 사용할 키 지정

`~/.ssh/config`에 서비스마다 항목을 하나씩 추가하십시오. 파일이 없으면 만들고, 본인만 읽을 수 있게 하십시오(`chmod 600 ~/.ssh/config`).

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

사용하는 서비스만 남기십시오. 자체 호스팅 서버라면 `Host`와 `HostName`에 서버의 호스트 이름을 쓰고, SSH 서비스가 포트 22에서 수신하지 않으면 `Port` 줄을 추가하십시오.

처음 연결할 때 SSH는 서버의 호스트 키 지문을 확인하도록 요청합니다. 수락하기 전에 서비스가 공개한 지문과 비교하십시오: [GitHub](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints), [GitLab.com](https://docs.gitlab.com/user/gitlab_com/#ssh-host-keys-fingerprints), [Azure DevOps](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate), [Bitbucket Cloud](https://bitbucket.org/site/ssh), [Codeberg](https://docs.codeberg.org/security/ssh-fingerprint/). 자체 호스팅 서버라면 관리자에게 문의하십시오.

## GitHub

1. 키를 만듭니다: `ssh-keygen -t ed25519 -C "you@example.com (github)" -f ~/.ssh/id_github`
2. GitHub에서 **Settings → SSH and GPG keys**([github.com/settings/keys](https://github.com/settings/keys))를 열고 **New SSH key**를 선택합니다.
3. **Key type**은 **Authentication Key**로 두고, 공개 키를 붙여 넣은 다음 **Add SSH key**를 선택합니다.
4. 연결을 테스트합니다.

   ```bash
   ssh -T git@github.com
   ```

   키가 작동하면 `Hi <username>! You've successfully authenticated, but GitHub does not provide shell access.`라고 응답합니다.

SSH URL 형식: `git@github.com:owner/repository.git`

조직에서 SAML 싱글 사인온을 사용한다면 GitHub에서 키 옆의 **Configure SSO**를 열고 해당 조직에 대해 키를 승인하십시오. 승인하기 전에는 `ssh -T`가 성공해도 그 조직의 저장소에 대한 Git 작업이 실패합니다.

GitHub 공식 문서:

- [새 SSH 키를 생성하고 ssh-agent에 추가하기](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)
- [GitHub 계정에 새 SSH 키 추가하기](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)
- [SSH 연결 테스트하기](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection)
- [싱글 사인온에 사용할 SSH 키 승인하기](https://docs.github.com/en/enterprise-cloud@latest/authentication/authenticating-with-single-sign-on/authorizing-an-ssh-key-for-use-with-single-sign-on)

## GitLab

1. 키를 만듭니다: `ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab`
2. GitLab에서 아바타를 선택하고 **Preferences → SSH Keys**([gitlab.com/-/user_settings/ssh_keys](https://gitlab.com/-/user_settings/ssh_keys))로 이동한 다음 **Add new key**를 선택합니다.
3. 공개 키를 붙여 넣습니다. **Usage type**은 **Authentication & Signing**으로 두거나 **Authentication**을 선택합니다. 정책에 필요하면 만료일을 설정한 다음 **Add key**를 선택합니다.
4. 연결을 테스트합니다.

   ```bash
   ssh -T git@gitlab.com
   ```

   키가 작동하면 `Welcome to GitLab, @<username>!`이라고 응답합니다.

SSH URL 형식: `git@gitlab.com:group/project.git`

GitLab Self-Managed에서는 각 단계, 테스트, `~/.ssh/config`에서 `gitlab.com` 대신 서버의 호스트 이름을 사용하십시오. 키가 만료되면 GitLab이 더 이상 받아들이지 않으므로 만료일 전에 새 키를 추가하십시오.

GitLab 공식 문서: [SSH 키로 GitLab과 통신하기](https://docs.gitlab.com/user/ssh/).

## Azure DevOps

1. RSA 키를 만듭니다: `ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops`
2. Azure DevOps에서 **User settings**(아바타 옆의 아이콘)를 열고 **SSH public keys**를 선택합니다. `https://dev.azure.com/<organization>/_usersSettings/keys`로 바로 이동할 수도 있습니다.
3. **+ New Key**를 선택하고, 이름을 입력하고, 공개 키를 붙여 넣은 다음 **Add**를 선택합니다.
4. 연결을 테스트합니다.

   ```bash
   ssh -T git@ssh.dev.azure.com
   ```

   키가 작동하면 `remote: Shell access is not supported.`라고 응답합니다. 이는 키가 수락되었다는 뜻입니다. 키가 거부되면 `Permission denied (publickey)`라고 표시됩니다.

Azure DevOps Services의 SSH URL 형식:

```text
git@ssh.dev.azure.com:v3/<organization>/<project>/<repository>
```

예를 들어 `https://dev.azure.com/contoso/Website/_git/website`에 있는 저장소는 `git@ssh.dev.azure.com:v3/contoso/Website/website`로 복제합니다. 정확한 URL은 저장소의 **Clone** 버튼에서 **SSH** 아래에 표시됩니다.

오래된 `*.visualstudio.com` 조직은 SSH 호스트로 `vs-ssh.visualstudio.com`을 사용합니다. URL이 이 호스트를 사용한다면 같은 키로 `Host vs-ssh.visualstudio.com` 항목을 `~/.ssh/config`에 추가하십시오.

Azure DevOps Server에서 SSH URL은 `ssh://devops.example.com:22/<collection>/<project>/_git/<repository>`와 같은 형태입니다. 포트와 컬렉션은 서버에 따라 다르므로 **Clone** 버튼에 표시된 URL을 사용하십시오.

조직 관리자는 SSH 인증을 끌 수 있습니다. 사용자 설정에 **SSH public keys**가 없으면 관리자에게 문의하거나, HTTPS와 개인 액세스 토큰을 사용하십시오.

Microsoft 공식 문서: [SSH 키 인증 사용하기](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate).

GitComet Pro의 Azure DevOps 기능도 사용한다면 서비스 연결에 대해 [Azure DevOps](/gitcomet-pro/forge-connections/azure-devops/)를 참고하십시오.

## Bitbucket

1. 키를 만듭니다: `ssh-keygen -t ed25519 -C "you@example.com (bitbucket)" -f ~/.ssh/id_bitbucket`
2. Bitbucket Cloud에서 설정 톱니바퀴를 선택하고 **Personal Bitbucket settings → SSH keys**([bitbucket.org/account/settings/ssh-keys](https://bitbucket.org/account/settings/ssh-keys/))로 이동한 다음 **Add key**를 선택합니다.
3. 레이블을 입력하고, 공개 키를 붙여 넣은 다음 **Add key**를 선택합니다.
4. 연결을 테스트합니다.

   ```bash
   ssh -T git@ssh.bitbucket.org
   ```

   키가 작동하면 SSH 키로 인증되었고 셸 접근은 꺼져 있다는 메시지로 응답합니다.

SSH URL 형식: `git@ssh.bitbucket.org:workspace/repository.git`

기존 Bitbucket Cloud SSH 리모트라면 리모트 URL의 `bitbucket.org`를 `ssh.bitbucket.org`로 바꾸고 저장소 경로는 그대로 두십시오. [Atlassian은 2026년 12월 10일에 `bitbucket.org`의 SSH를 종료합니다](https://community.atlassian.com/forums/discussion/3234032/). HTTPS 리모트는 영향을 받지 않습니다.

Bitbucket Data Center에서는 아바타 → **Manage account → SSH keys**에서 키를 추가하십시오. SSH 서비스가 포트 7999에서 수신하는 경우가 많으므로 `ssh://git@bitbucket.example.com:7999/project/repository.git`처럼 저장소의 **Clone** 대화 상자에 표시된 URL을 사용하십시오.

Atlassian 공식 문서:

- Bitbucket Cloud: [Linux](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-linux/), [macOS](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-macos/), [Windows](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-windows/)에서 개인 SSH 키 설정하기
- Bitbucket Data Center: [개인용 SSH 사용자 키](https://confluence.atlassian.com/bitbucketserver/ssh-user-keys-for-personal-use-776639793.html)

## Gitea와 Forgejo

Gitea, Forgejo, 그리고 호스팅 서비스인 gitea.com과 Codeberg(Forgejo로 운영)의 단계는 모두 같습니다. 각 단계에서 사용하는 서비스의 호스트 이름을 쓰십시오.

| 서비스 | 호스트 | SSH 키 페이지 |
| --- | --- | --- |
| gitea.com | `gitea.com` | [gitea.com/user/settings/keys](https://gitea.com/user/settings/keys) |
| Codeberg | `codeberg.org` | [codeberg.org/user/settings/keys](https://codeberg.org/user/settings/keys) |
| 직접 운영하는 서버 | 서버의 호스트 이름 | `https://<server>/user/settings/keys` |

1. 키를 만듭니다. gitea.com의 경우:

   ```bash
   ssh-keygen -t ed25519 -C "you@example.com (gitea)" -f ~/.ssh/id_gitea
   ```

2. [SSH에서 사용할 키 지정](#point-ssh-at-the-key)에 나온 대로 서비스의 `Host` 항목을 `~/.ssh/config`에 추가합니다.
3. 아바타를 열고 **Settings → SSH / GPG Keys**(표에 있는 SSH 키 페이지)를 선택한 다음 **Manage SSH keys** 아래의 **Add key**를 선택합니다.
4. 이름을 입력하고, 공개 키를 붙여 넣은 다음 **Add key**를 선택합니다.
5. 원하면 키 옆의 **Verify**를 선택하고 안내에 따라 본인의 키임을 증명합니다.
6. 연결을 테스트합니다.

   ```bash
   ssh -T git@gitea.com
   ```

   키가 작동하면 `Hi there, <username>! You've successfully authenticated with the SSH key named <name>.`처럼 계정과 키 이름이 담긴 인사말로 응답하고, 이어서 `Gitea does not provide shell access.`가 표시됩니다. Forgejo 서버에서는 Gitea 대신 Forgejo라고 표시됩니다.

   처음 연결할 때 서버의 호스트 키를 확인하도록 요청합니다. gitea.com은 RSA 호스트 키를 제공하며 지문은 `SHA256:Fo6Tm/SLyse8uglFB1JShqQWchU0kcPzSRueD1O9K0I`입니다.

SSH URL 형식: `git@gitea.com:owner/repository.git`. Codeberg에서는 `git@codeberg.org:owner/repository.git`입니다.

자체 호스팅 서버는 SSH 사용자나 포트가 다를 수 있습니다. 저장소 페이지에 표시된 SSH URL을 사용하고 `~/.ssh/config`의 `User`와 `Port`를 여기에 맞추십시오.

Gitea에는 SSH 키 사용자 안내가 없습니다. Codeberg의 공식 문서는 Gitea와 Forgejo 서버에도 적용됩니다: [계정에 SSH 키 추가하기](https://docs.codeberg.org/security/ssh-key/).

GitComet Pro의 Gitea 및 Forgejo 기능도 사용한다면 서비스 연결에 대해 [Gitea와 Forgejo](/gitcomet-pro/forge-connections/gitea-and-forgejo/)를 참고하십시오.

## GitComet에서 키 사용하기

서비스의 SSH URL로 복제하거나 기존 HTTPS 리모트를 SSH로 바꿉니다.

```bash
git remote set-url origin git@gitlab.com:group/project.git
```

그러면 GitComet은 가져오기, pull, 푸시에 이 키를 사용합니다. 키에 암호가 있고 에이전트에 로드되어 있지 않으면 GitComet이 암호를 묻습니다. 자동 가져오기는 입력 창을 열지 않으므로 `ssh-add`로 키를 로드하거나 **Fetch all**을 한 번 실행하여 암호를 입력하십시오.

## 문제 해결

**`Permission denied (publickey)`.** 서비스가 SSH가 제시한 어떤 키도 받아들이지 않았습니다. `IdentityFile`에 지정한 키와 같은 키의 `.pub` 파일을 추가했는지, `Host` 항목이 리모트 URL의 호스트와 정확히 일치하는지 확인하십시오. `ssh -vT git@<host>`를 실행하면 SSH가 시도하는 키 파일을 볼 수 있습니다.

**`Too many authentication failures`.** SSH가 올바른 키보다 먼저 여러 키를 제시했습니다. `~/.ssh/config`에서 해당 호스트 항목에 `IdentitiesOnly yes`를 추가하십시오.

**터미널에서는 되지만 GitComet에서는 되지 않습니다.** GitComet은 터미널과 같은 SSH 에이전트와 `~/.ssh/config`를 볼 수 있어야 합니다. Linux와 macOS에서는 `SSH_AUTH_SOCK`이 설정된 세션에서 GitComet을 시작하십시오. Windows에서는 Git과 GitComet이 같은 SSH 클라이언트를 사용하는지 확인하십시오.

**`Host key verification failed`.** 서버의 호스트 키가 `~/.ssh/known_hosts`에 없거나 바뀌었습니다. 터미널에서 `ssh -T git@<host>`를 실행하고, 지문을 서비스가 공개한 지문과 비교한 뒤 수락하십시오. 호스트 키가 바뀌었는데 서비스에서 변경을 공지하지 않았다면 수락하지 마십시오.

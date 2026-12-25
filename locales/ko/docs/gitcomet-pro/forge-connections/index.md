---
title: "호스팅 서비스 연결"
navTitle: "호스팅 서비스 연결"
description: "브라우저 로그인이나 개인 액세스 토큰으로 GitComet Pro를 GitHub, GitLab, Azure DevOps, Bitbucket, Gitea, Forgejo에 연결하고, 호스팅 서비스 기능이 이 기기에서 사용할 수 있는 저장소를 승인합니다."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

호스팅 서비스 연결은 GitComet Pro를 코드 호스팅 서비스의 계정과 이어 줍니다. 연결하면 GitComet Pro에 저장소의 풀 리퀘스트, 리뷰 스레드, 파이프라인 실행이 표시되고, 앱을 벗어나지 않고 의견을 남기고 투표하고 병합할 수 있습니다.

GitComet Pro는 다음 호스팅 서비스를 지원합니다.

| 호스팅 서비스 | 호스팅형 서비스 | 자체 호스팅 |
| --- | --- | --- |
| GitHub | github.com 및 데이터 상주를 사용하는 GitHub Enterprise Cloud(`*.ghe.com`) | GitHub Enterprise Server |
| GitLab | gitlab.com | GitLab 자체 관리형 |
| Azure DevOps | dev.azure.com | Azure DevOps Server |
| Bitbucket | bitbucket.org | Bitbucket Data Center |
| Gitea와 Forgejo | gitea.com, codeberg.org | 직접 운영하는 인스턴스 |

특정 서버 버전을 확인하거나 호스팅 서비스별 작업을 비교하려면 [호스팅 서비스 지원 표](../forge-support-matrix/)를 참고하십시오.

## 연결은 기기에만 보관됨

GitComet Pro는 사용자의 컴퓨터에서 호스팅 서비스와 직접 통신합니다. 호스팅 서비스의 자격 증명은 운영 체제의 키체인에 저장되며 GitComet Pro 서버에는 절대 전달되지 않습니다. 연결은 기기 간에 동기화되지 않으므로 컴퓨터마다 다시 연결해야 합니다.

연결한다고 해서 저장소가 저절로 GitComet Pro에 열리지는 않습니다. 저장소마다 먼저 **이 기기에서 승인**해야 합니다. 승인하기 전에는 토큰으로 읽을 수 있는 저장소라도 GitComet Pro가 호스팅 서비스에서 아무것도 불러오지 않습니다. 승인은 호스팅 서비스 기능에만 적용됩니다. Git으로 가져오기, pull, 푸시하는 것은 전과 똑같이 동작합니다.

호스팅 서비스 연결은 Git 자체에는 쓰이지 않습니다. SSH로 가져오고 푸시하려면 [Git 호스팅 서비스용 SSH 키](/getting-started/ssh-keys-for-git-hosts/)의 설명에 따라 호스팅 서비스 계정에 SSH 키를 추가하십시오.

## 연결 만들기

1. Global Settings(macOS에서는 `Cmd+,`, Windows와 Linux에서는 `Ctrl+,`)를 열고 **Forge connections**를 선택합니다.
2. **Create connection**을 선택한 다음 호스팅 서비스를 선택합니다.
3. 다음 두 가지 방법 중 하나로 연결합니다.
   - **브라우저 로그인.** 호스팅 서비스 이름이 붙은 **Connect** 버튼을 선택합니다. GitComet Pro가 해당 서비스의 로그인 페이지를 열거나 그곳에 입력할 코드를 표시합니다. 브라우저 로그인은 GitComet Pro의 앱이 등록된 호스팅형 서비스에서만 사용할 수 있습니다. 사용하는 서버에서 지원되지 않으면 연결 버튼이 비활성화되고 양식에 **Browser sign-in is unavailable for this host in this build**가 표시됩니다. 이때는 토큰을 사용하십시오. 토큰으로는 모든 호스팅 서비스에 연결할 수 있습니다.
   - **토큰.** **Use a token**을 선택한 다음 양식을 작성합니다. **Create token in browser**는 호스팅 서비스의 토큰 페이지를 엽니다. 토큰을 붙여넣고 **Connect with token**을 선택합니다.
4. 연결이 저장되면 저장소 목록이 나타납니다. 사용할 저장소를 각각 선택해 이 기기에서 승인합니다.

모든 설정 양식에는 이 사이트에 있는 해당 호스팅 서비스의 안내를 여는 **Setup guide** 버튼이 있습니다.

### 토큰 양식

| 필드 | 입력할 내용 |
| --- | --- |
| **Instance URL (HTTPS)** | 호스팅형 서비스라면 비워 둡니다. 자체 호스팅 서버라면 `https://git.example.com`과 같은 주소를 입력합니다. 데이터 상주를 사용하는 GitHub Enterprise Cloud라면 `https://octocorp.ghe.com`과 같은 엔터프라이즈 주소를 입력합니다. |
| **Organisation or workspace** | Azure DevOps와 Bitbucket에만 해당합니다. 저장소가 속한 조직, 컬렉션 또는 워크스페이스입니다. |
| **Email or server username (optional)** | Bitbucket에만 해당합니다. API 토큰이면 Atlassian 계정 이메일을 입력합니다. Data Center HTTP 액세스 토큰처럼 Bitbucket이 그 자체로 받아들이는 토큰이면 비워 둡니다. |
| **Personal / API / access token** | 만든 토큰입니다. GitLab에서는 이 필드의 이름이 **Personal access token (Legacy token in GitLab)**입니다. |
| **Repository URL (optional)** | 프로젝트 액세스 토큰처럼 소유자를 식별할 수 없는 토큰에 사용합니다. GitComet Pro는 대신 이 저장소로 토큰을 확인합니다. 저장소를 확인한다고 승인되지는 않습니다. |

토큰은 필요한 최소한의 권한으로 만드십시오. GitComet Pro가 어떤 기능을 제공하든 토큰은 범위가 허용하는 것 이상을 할 수 없습니다.

## 저장소 승인

연결을 열면 **Repository access** 목록이 보입니다. 저장소를 선택하면 승인되고, 다시 선택하면 승인이 취소됩니다. 저장소가 목록에 없으면 **Refresh repositories**를 선택하거나, **Verify repository URL**을 선택하고 복제 URL을 붙여넣으십시오.

호스팅 서비스 자체의 권한과 로컬 승인은 별개입니다. 호스팅 서비스의 권한만으로 저장소가 승인되는 일은 없으며, 승인한다고 해서 호스팅 서비스 계정으로 할 수 없던 일을 할 수 있게 되지도 않습니다.

## 다시 연결, 비활성화 또는 연결 제거

- **Reconnect**(연결의 메뉴에 있음)는 자격 증명을 교체합니다. 토큰이 만료되었거나 취소되었을 때 사용하십시오. 다시 연결하면 해당 연결의 저장소 승인이 지워지므로, 그 후에 저장소를 다시 승인하십시오.
- **Enabled** 스위치는 아무것도 삭제하지 않고 연결을 끕니다. 다시 켤 때까지 자격 증명, 승인, 로컬 리뷰가 그대로 유지됩니다.
- **Remove connection**은 키체인에서 자격 증명을 연결의 승인과 함께 삭제합니다. 호스팅 서비스에서 토큰을 취소하지는 않습니다. 더 이상 필요하지 않으면 그곳에서도 취소하십시오.

## 호스팅 서비스별 설정

### GitHub

**Connect GitHub**를 선택해 로그인합니다. GitComet Pro가 먼저 코드를 표시하며, GitHub를 열어 코드를 입력하는 시점은 직접 정합니다. GitHub App의 접근 권한과 로컬 승인은 별개입니다. **Choose repositories on GitHub**는 앱이 접근할 수 있는 저장소를 바꾸며, 이 기기에서 저장소를 하나씩 승인하는 것은 여전히 필요합니다.

브라우저 로그인은 github.com에서만 사용할 수 있습니다. GitHub Enterprise Server와 데이터 상주를 사용하는 GitHub Enterprise Cloud(GHE.com)는 항상 토큰으로 연결합니다.

토큰으로 연결할 때 github.com이라면 **Instance URL**을 비워 둡니다. 그 외에는 GitHub Enterprise Server 주소나 `https://octocorp.ghe.com`과 같은 GHE.com 주소를 입력합니다. GHE.com 주소에는 GitComet Pro 1.0.6 이상이 필요합니다.

**세분화된 개인 액세스 토큰**에는 다음 저장소 권한이 필요합니다.

| 저장소 권한 | 접근 수준 |
| --- | --- |
| **Contents**, **Pull requests**, **Issues**, **Actions** | **Read and write** |
| **Metadata**, **Commit statuses** | **Read-only** |

GitHub에는 세분화된 토큰용 Checks 권한이 없습니다. 이 토큰을 쓰면 GitComet Pro가 풀 리퀘스트의 GitHub Actions 검사와 커밋 상태를 표시합니다. 다른 앱의 검사와 검사 주석에는 `repo` 범위가 있는 **personal access token (classic)**이 필요하며, 조직이나 서버가 기존 방식의 토큰을 허용해야 합니다. 어느 토큰을 쓰든 계정에 저장소 접근 권한이 있어야 하고, 조직이 요구하는 SSO 승인을 마쳐야 합니다. 연결한 다음에는 이 기기에서 저장소를 승인하십시오.

전체 절차, 각 권한의 용도, 선택 권한, GHE.com 연결은 [GitHub](./github/)를 참고하십시오. GitHub의 안내: [세분화된 개인 액세스 토큰 만들기](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token), [GitHub Enterprise Server에서 기존 방식의 개인 액세스 토큰 만들기](https://docs.github.com/en/enterprise-server@3.20/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-personal-access-token-classic).

### GitLab

**Connect GitLab**을 선택하면 gitlab.com에 브라우저로 로그인합니다. 브라우저에서 GitComet Pro로 돌아올 수 없으면 토큰 양식의 **Use device sign-in**이 대신 입력할 코드를 표시합니다.

토큰을 사용하려면 `api` 범위가 있는 개인 액세스 토큰을 만드십시오. GitLab에서는 이를 레거시 토큰이라고 부르며, 양식의 필드 이름은 **Personal access token (Legacy token in GitLab)**입니다. **Create token in browser**는 이 범위가 이미 선택된 상태로 GitLab의 토큰 페이지를 엽니다. GitLab 자체 관리형은 항상 토큰으로 연결합니다. **Repository URL**도 입력하면 프로젝트 액세스 토큰도 사용할 수 있습니다. GitLab의 안내: [개인 액세스 토큰](https://docs.gitlab.com/user/profile/personal_access_tokens/), [프로젝트 액세스 토큰](https://docs.gitlab.com/user/project/settings/project_access_tokens/).

### Azure DevOps

Azure DevOps Services에서는 빌드에 등록된 Microsoft 앱이 포함되어 있으면 **Connect Azure DevOps**를 선택해 회사 또는 학교 계정으로 로그인합니다. **Use a token**은 Services에서도 사용할 수 있으며, 개인 Microsoft 계정과 Azure DevOps Server에서는 반드시 필요합니다. [Azure DevOps 설정과 토큰 범위](./azure-devops/) · [Microsoft의 개인 액세스 토큰 안내](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate)

### Bitbucket

Bitbucket은 토큰으로만 연결합니다. Bitbucket Cloud에서는 **Create token in browser**, **Create API token with scopes**를 차례로 선택하고, 앱으로 **Bitbucket**을 선택한 다음 GitComet Pro에 필요한 범위를 선택합니다. 일반 **Create API token**으로 만든 토큰은 범위가 없어 Bitbucket에서 동작하지 않습니다. 앱 비밀번호는 지원되지 않습니다.

Bitbucket Data Center에서는 서버 주소를 입력하고 HTTP 액세스 토큰을 사용합니다. Data Center 토큰은 소유자를 식별할 수 없으므로 **Repository URL**도 입력하십시오.

전체 절차와 정확한 범위는 [Bitbucket](./bitbucket/)을, Atlassian의 안내는 [API 토큰 만들기](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/)와 [HTTP 액세스 토큰](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html)을 참고하십시오.

### Gitea와 Forgejo

**Gitea / Forgejo**를 선택하고 **Gitea.com** 또는 **Codeberg**를 선택한 다음 브라우저로 로그인합니다. 직접 운영하는 Gitea나 Forgejo 서버라면 **Use a token**을 선택하고 서버 주소를 입력한 다음, 해당 서버의 **Settings → Applications**에서 액세스 토큰을 만드십시오. **Repository and Organization Access**에서 **All**을 선택하고, **repository**와 **issue**는 **Read and Write**로, **user**는 **Read**로 설정합니다. **organization: Read and Write**는 새 저장소를 조직에 게시할 때만 추가하십시오.

전체 절차와 각 권한의 용도는 [Gitea와 Forgejo](./gitea-and-forgejo/)를 참고하고, Forgejo의 [액세스 토큰 범위](https://forgejo.org/docs/latest/user/authentication/token-scope/)와 Codeberg의 [액세스 토큰 생성](https://docs.codeberg.org/advanced/access-token/)도 함께 참고하십시오.

## 문제 해결

**"Browser sign-in is unavailable for this host in this build."** 이 빌드에는 해당 서버용으로 등록된 로그인 앱이 없어서 연결 버튼이 비활성화되어 있습니다. 자체 호스팅 서버에서는 항상 그렇습니다. **Use a token**을 선택하십시오.

**"This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration."** GitComet Pro 1.0.5는 모든 `.ghe.com` 주소를 거부했습니다. 토큰으로 GHE.com에 연결하는 GitComet Pro 1.0.6 이상으로 업데이트하십시오. [GHE.com에 연결하기](./github/#connect-to-ghe-com)를 참고하십시오.

**"Connected, but repositories could not be loaded."** 토큰은 받아들여졌지만 저장소 목록을 볼 수 없습니다. 대개 범위가 하나 빠져 있습니다. 위에서 해당 호스팅 서비스의 섹션을 확인한 다음 **Refresh repositories**를 선택하십시오.

**오류에서 자체 호스팅 서버 업데이트를 권합니다.** 일부 Gitea 및 Forgejo 작업에서 Pro 1.0.5는 설치된 버전과 GitComet에서 그 작업을 지원하는 버전을 알려 줍니다. 오래된 GitHub Enterprise Server가 GraphQL 필드를 거부하면 메시지에 GitComet의 호환 기준인 3.20이 표시됩니다. 지원되는 릴리스에 대해 관리자에게 문의하십시오. 그동안에는 호스팅 서비스에서 저장소를 열 수 있습니다. 업데이트한 다음에는 Forge connections에서 **Refresh repositories**를 선택하십시오. [호스팅 서비스 지원 표](../forge-support-matrix/)

**"Reconnect required."** 호스팅 서비스가 저장된 자격 증명을 거부했습니다. 대개 토큰이 만료되었거나 취소되었기 때문입니다. 새 토큰을 만들고 연결의 메뉴에서 **Reconnect**를 선택하십시오.

**"This credential belongs to a different connection."** 토큰이 다른 연결로 이미 연결된 계정의 것입니다. 새 연결로 추가하거나 그 다른 연결을 다시 연결하십시오.

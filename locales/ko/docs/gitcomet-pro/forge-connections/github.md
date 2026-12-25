---
title: "GitHub"
description: "GitComet Pro를 github.com, 데이터 상주를 사용하는 GitHub Enterprise Cloud(GHE.com), GitHub Enterprise Server에 연결합니다. 기능별로 필요한 세분화된 토큰 권한과 GHE.com 주소의 형식을 정리했습니다."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 2
origin: ai
---

GitComet Pro는 **github.com**, **데이터 상주를 사용하는 GitHub Enterprise Cloud**(`.ghe.com`으로 끝나는 주소), **GitHub Enterprise Server**를 지원합니다. 어느 것을 사용하는지에 따라 연결 방법이 달라집니다.

| 사용하는 GitHub | 주소 | 사용할 방법 |
| --- | --- | --- |
| github.com(그곳에서 호스팅되는 Enterprise Cloud 조직 포함) | `github.com` | 브라우저 로그인 또는 [개인 액세스 토큰](#create-a-fine-grained-token) |
| 데이터 상주를 사용하는 GitHub Enterprise Cloud(GHE.com) | `SUBDOMAIN.ghe.com`(예: `octocorp.ghe.com`) | [개인 액세스 토큰](#connect-to-ghe-com). GitComet Pro 1.0.6 이상이 필요합니다. |
| GitHub Enterprise Server | 직접 운영하는 서버의 주소 | 개인 액세스 토큰. [버전 지원](../../forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server)을 참고하십시오. |

어느 것을 사용하는지 모르겠다면 브라우저에서 저장소의 주소를 확인하십시오. `https://github.com/`으로 시작하면 회사가 GitHub Enterprise 요금을 내고 있더라도 github.com을 사용합니다. `.ghe.com`으로 끝나면 [GHE.com에 연결하기](#connect-to-ghe-com)를 따르십시오.

## 브라우저로 로그인

브라우저 로그인은 github.com에서만 사용할 수 있습니다.

1. Global Settings(macOS에서는 `Cmd+,`, Windows와 Linux에서는 `Ctrl+,`)를 열고 **Forge connections**를 선택합니다.
2. **Create connection**, **GitHub**, **Connect GitHub**를 차례로 선택합니다.
3. GitComet Pro가 코드를 표시합니다. 준비가 되면 GitHub를 열어 코드를 입력하고 GitComet Pro를 승인합니다.
4. GitComet Pro로 돌아옵니다. 연결이 저장되고 저장소 목록이 표시됩니다.

GitHub App의 접근 권한과 로컬 승인은 별개입니다. **Choose repositories on GitHub**는 앱이 접근할 수 있는 저장소를 바꾸며, 이 기기에서 저장소를 하나씩 승인하는 것은 여전히 필요합니다.

## 세분화된 토큰 만들기

세분화된 개인 액세스 토큰은 선택한 저장소와 권한으로 제한됩니다. GitComet Pro는 github.com, GHE.com, 그리고 이 토큰을 제공하는 GitHub Enterprise Server 릴리스에서 이 토큰을 지원합니다.

1. GitComet Pro에서 **Create connection**, **GitHub**, **Use a token**을 차례로 선택합니다. GHE.com이나 GitHub Enterprise Server라면 먼저 **Instance URL (HTTPS)**에 주소를 입력합니다.
2. **Create token in browser**를 선택합니다. 해당 주소에서 GitHub의 **New fine-grained personal access token** 페이지가 열립니다. GitHub 프로필 사진에서 **Settings → Developer settings → Personal access tokens → Fine-grained tokens**로 이동해도 됩니다.
3. `GitComet Pro`와 같은 이름과 만료일을 입력합니다.
4. **Resource owner**에서 저장소를 소유한 계정이나 조직을 선택합니다. 세분화된 토큰은 한 소유자의 저장소에만 접근합니다. 조직에 따라 토큰이 동작하기 전에 소유자의 승인이 필요할 수 있습니다.
5. **Repository access**에서 **All repositories** 또는 **Only select repositories**를 선택합니다.
6. **Permissions → Repository permissions**에서 다음 섹션에 나오는 권한을 설정합니다. 나머지 행은 모두 **No access**로 둡니다.
7. **Generate token**을 선택하고 바로 토큰을 복사합니다. GitHub는 토큰을 한 번만 표시합니다.

### 토큰 권한

| 저장소 권한 | 접근 수준 | GitComet Pro에서의 용도 |
| --- | --- | --- |
| **Metadata** | **Read-only** | 저장소 목록을 보고 설정을 읽습니다. GitHub가 자동으로 선택합니다. |
| **Contents** | **Read and write** | 파일, 커밋, 브랜치, diff를 읽습니다. 쓰기 권한은 병합, 풀 리퀘스트 브랜치 업데이트, 제안된 변경 사항 적용, 병합된 풀 리퀘스트의 브랜치 삭제에 사용합니다. |
| **Pull requests** | **Read and write** | 풀 리퀘스트, 리뷰, 리뷰 스레드의 목록을 보고 엽니다. 쓰기 권한은 풀 리퀘스트 생성과 편집, 의견, 리뷰, 레이블, 리뷰어 요청에 사용합니다. |
| **Issues** | **Read and write** | 이슈, 레이블, 담당자의 목록을 보고 엽니다. 쓰기 권한은 이슈 생성, 편집, 닫기와 의견, 레이블, 담당자에 사용합니다. |
| **Actions** | **Read and write** | 워크플로, 실행, 작업, 로그, 아티팩트의 목록을 봅니다. 쓰기 권한은 실행의 시작, 재실행, 취소에 사용합니다. |
| **Commit statuses** | **Read-only** | 다른 서비스가 풀 리퀘스트의 커밋에 보고한 상태를 표시합니다. |

다음 권한은 필요할 때만 추가하십시오.

- **Workflows: Read and write**: GitComet Pro에서 하는 변경이 `.github/workflows` 아래의 파일을 건드릴 때 필요합니다. 워크플로에 제안된 변경 사항을 적용하는 경우가 그 예입니다. 이 권한이 없으면 GitHub가 이런 변경을 거부합니다.
- **Administration: Read-only**: 리뷰어를 요청할 때 저장소의 팀을 제시합니다. 이 권한이 없어도 팀 이름을 직접 입력할 수 있습니다.
- **Administration: Read and write**: 추가로 로컬 저장소를 GitHub의 새 저장소로 게시할 수 있습니다.

필요한 기능이 적다면 권한을 더 줄일 수 있습니다.

- **보기만 하기:** **Contents**, **Pull requests**, **Issues**, **Actions**를 **Read-only**로 설정합니다. 풀 리퀘스트, 이슈, 실행을 볼 수 있지만, 무언가를 변경하는 작업은 모두 GitHub의 권한 오류로 실패합니다.

토큰은 GitHub에서 본인이 가진 권한보다 많은 권한을 주지 않습니다. 브라우저에서 병합할 수 없는 풀 리퀘스트는 **Contents: Read and write** 권한이 있는 토큰으로도 병합할 수 없습니다.

### 세분화된 토큰을 쓸 때의 검사

GitHub는 세분화된 개인 액세스 토큰용 **Checks** 권한을 제공하지 않으므로, 세분화된 토큰으로 검사 실행을 요청하면 거부합니다. GitComet Pro 1.0.6 이상은 대신 **Actions** 권한으로 풀 리퀘스트의 검사를 읽습니다.

- **GitHub Actions 작업**은 다른 토큰을 쓸 때와 마찬가지로 상태, 소요 시간, 로그와 함께 **Checks** 탭에 표시됩니다.
- **커밋 상태**는 평소처럼 표시됩니다.
- 코드 스캔이나 배포 서비스 같은 **다른 GitHub App의 검사**는 목록에 표시할 수 없습니다. 풀 리퀘스트에 이런 검사가 있으면 **Checks** 탭에 안내가 표시됩니다.
- Review의 **검사 주석**은 사용할 수 없습니다.

다른 앱의 검사나 주석이 필요하면 [기존 방식의 토큰](#use-a-classic-token)으로 연결하십시오.

GitComet Pro 1.0.5 이하에서는 세분화된 토큰을 쓰면 **Checks** 탭에 오류가 표시됩니다.

## 기존 방식의 토큰 사용하기

**personal access token (classic)**은 조직이나 엔터프라이즈가 기존 방식의 토큰을 허용하면 어디서나 사용할 수 있습니다. **Settings → Developer settings → Personal access tokens → Tokens (classic)**에서 다음 범위로 만드십시오.

| 범위 | GitComet Pro에서의 용도 |
| --- | --- |
| `repo` | 검사 실행을 포함해 [권한 표](#token-permissions)에 있는 모든 것. 계정이 접근할 수 있는 모든 저장소에 적용됩니다. |
| `workflow` | `.github/workflows` 아래의 파일 변경. 필요할 때만 추가하십시오. |

조직이 SAML 싱글 사인온을 사용하면 GitHub에서 토큰 옆의 **Configure SSO**를 선택하고 해당 조직에 대해 승인하십시오. 그러기 전까지 GitHub는 토큰에 그 조직의 저장소를 숨깁니다.

## 토큰으로 연결

1. **Forge connections**에서 **Create connection**, **GitHub**, **Use a token**을 차례로 선택합니다.
2. 양식을 작성합니다.
   - **Instance URL (HTTPS):** github.com이라면 비워 둡니다. GHE.com이라면 `https://octocorp.ghe.com`과 같은 엔터프라이즈 주소를 입력합니다. GitHub Enterprise Server라면 서버 주소를 입력합니다.
   - **Personal / API / access token:** 토큰을 붙여넣습니다.
   - **Repository URL (optional):** 비워 둡니다.
3. **Connect with token**을 선택합니다.

GitComet Pro는 토큰이 누구의 것인지 GitHub에 물어 확인한 다음 운영 체제의 키체인에 저장합니다. 토큰은 GitHub로 보낼 때 말고는 기기를 벗어나지 않습니다.

연결이 저장되면 **Repository access** 목록에 저장소가 표시됩니다. GitComet Pro에서 사용할 저장소를 각각 선택해 이 기기에서 승인합니다.

## GHE.com에 연결하기

데이터 상주를 사용하는 GitHub Enterprise Cloud는 엔터프라이즈마다 고유한 주소 `SUBDOMAIN.ghe.com`을 제공합니다. GitComet Pro 1.0.6 이상은 토큰으로 이 주소에 연결합니다.

1. 브라우저에서 `https://SUBDOMAIN.ghe.com`을 열고 엔터프라이즈에 로그인합니다.
2. 그곳에서 [세분화된 토큰을 만들거나](#create-a-fine-grained-token) [기존 방식의 토큰](#use-a-classic-token)을 만듭니다. github.com의 토큰은 GHE.com에서 동작하지 않습니다. 둘은 계정도 따로인 별개의 서비스입니다.
3. **Instance URL (HTTPS)**에 `https://SUBDOMAIN.ghe.com`을 입력해 [토큰으로 연결](#connect-with-the-token)합니다. 브라우저에 보이는 주소를 경로 없이 입력하십시오. API는 GitComet Pro가 `api.SUBDOMAIN.ghe.com`에서 직접 찾습니다.

GHE.com에서 다른 점은 다음과 같습니다.

- **브라우저 로그인을 사용할 수 없습니다.** 연결 버튼이 비활성화되고 양식에 **Browser sign-in is unavailable for this host in this build**가 표시됩니다. 토큰을 사용하십시오.
- **계정은 엔터프라이즈가 관리합니다.** 사용자 이름에 `mona_octocorp`처럼 엔터프라이즈의 짧은 코드가 붙습니다. 접근할 수 있는 저장소는 엔터프라이즈가 그 계정에 허용한 저장소입니다.
- **GitHub 자체의 풀 리퀘스트 스택**은 github.com에서만 읽습니다.
- 그 밖에는 모두 [호스팅 서비스 지원 표](../../forge-support-matrix/)의 **GitHub.com** 열과 같습니다.

네트워크에서 목록에 있는 호스트만 허용하면, GitComet Pro가 HTTPS로 `SUBDOMAIN.ghe.com`과 `api.SUBDOMAIN.ghe.com`에 접근할 수 있어야 합니다.

Git 자체는 이 모든 내용의 영향을 받지 않습니다. GHE.com 저장소를 복제하고, 가져오고, 푸시할 때는 호스팅 서비스 연결이 있든 없든 Git 자격 증명이나 SSH 키를 사용합니다.

## 토큰이 만료되거나 취소된 경우

GitHub는 만료되거나 취소된 토큰을 거부하며, 연결에 **Reconnect required**가 표시됩니다. 해결 방법은 다음과 같습니다.

1. 같은 권한으로 새 토큰을 만들거나, GitHub에서 이전 토큰 옆의 **Regenerate token**을 선택합니다.
2. GitComet Pro에서 연결의 메뉴를 열고 **Reconnect**를 선택합니다.
3. **Use a token**을 선택하고 새 토큰을 붙여넣은 다음 **Reconnect with token**을 선택합니다.
4. 저장소를 다시 승인합니다. 다시 연결하면 승인이 지워집니다.

## 문제 해결

**"This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration."** GitComet Pro 1.0.5는 1.0.4로 만든 연결을 포함해 모든 `.ghe.com` 주소를 거부했습니다. GitComet Pro 1.0.6 이상으로 업데이트하십시오. 이전에 저장한 연결은 다시 연결하지 않아도 다시 동작합니다.

**토큰이 바로 거부됩니다.** 토큰을 입력한 주소와 같은 주소에서 만들었는지 확인하십시오. github.com 토큰은 GHE.com이나 GitHub Enterprise Server에서 동작하지 않으며, 그 반대도 마찬가지입니다.

**목록에 없는 저장소가 있습니다.** 세분화된 토큰은 **Resource owner**의 저장소 가운데 **Repository access**에서 선택한 것만 보여 줍니다. GitHub에서 토큰을 편집한 다음 **Refresh repositories**를 선택하십시오. 소유자가 조직이면 조직 소유자가 아직 토큰을 승인해야 할 수 있습니다. 기존 방식의 토큰이라면 조직의 싱글 사인온에 대해 승인하십시오.

**Checks 탭에 일부 검사가 표시되지 않는다고 나옵니다.** GitHub에는 세분화된 토큰용 Checks 권한이 없으므로 GitHub Actions 이외의 앱이 만든 검사는 목록에 표시할 수 없습니다. [세분화된 토큰을 쓸 때의 검사](#checks-with-a-fine-grained-token)를 참고하십시오.

**Checks 탭에 Actions를 언급하는 권한 오류가 표시됩니다.** 토큰에 **Actions: Read-only** 이상이 없습니다. GitHub에서 토큰을 편집해 추가하십시오. 다시 연결할 필요는 없습니다.

**풀 리퀘스트는 불러와지지만 의견, 레이블 지정 또는 생성이 실패합니다.** 토큰의 **Pull requests** 또는 **Issues**가 **Read-only**로 되어 있습니다. **Read and write**로 설정하십시오.

**병합이나 브랜치 업데이트가 실패합니다.** 토큰에 **Contents: Read and write**가 필요하고, 계정에 GitHub에서 같은 작업을 할 권한이 있어야 합니다.

**실행의 시작, 재실행 또는 취소가 실패합니다.** 토큰에 **Actions: Read and write**가 필요합니다.

**워크플로 파일 변경이 거부됩니다.** 세분화된 토큰에는 **Workflows: Read and write**를, 기존 방식의 토큰에는 `workflow` 범위를 추가하십시오.

**오류에 서버 버전이 언급됩니다.** 오래된 GitHub Enterprise Server 릴리스에는 GitComet Pro가 요청하는 기능 중 일부가 없습니다. [호스팅 서비스 지원 표](../../forge-support-matrix/)를 참고하십시오.

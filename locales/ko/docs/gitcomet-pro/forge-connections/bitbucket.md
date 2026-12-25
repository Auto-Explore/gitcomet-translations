---
title: "Bitbucket"
description: "범위가 있는 Atlassian API 토큰으로 GitComet Pro를 Bitbucket Cloud에 연결하거나, HTTP 액세스 토큰으로 Bitbucket Data Center에 연결합니다. 기능별로 필요한 정확한 범위와 토큰을 만드는 위치를 정리했습니다."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

GitComet Pro는 **Bitbucket Cloud**(`bitbucket.org`)와 **Bitbucket Data Center**를 지원합니다. 어느 쪽에서든 풀 리퀘스트를 리뷰하고, 승인하고, 변경을 요청하고, 병합할 수 있습니다. Cloud와 Data Center 8.0 이상에서는 Explore에 리뷰 작업이 표시됩니다. Cloud에서는 Bitbucket Pipelines를 지켜보고, 시작하고, 중지할 수 있습니다. Data Center에서는 커밋의 빌드 상태를 읽을 수 있으며, 작업과 로그는 외부 CI 서비스를 열어 확인합니다. [호스팅 서비스 지원 표](../../forge-support-matrix/)

Bitbucket은 토큰으로만 연결하며 브라우저 로그인은 없습니다. 앱 비밀번호는 지원되지 않습니다.

| 사용하는 서버 | 토큰 |
| --- | --- |
| Bitbucket Cloud (bitbucket.org) | [범위가 있는 Atlassian API 토큰](#create-an-api-token-with-scopes) |
| Bitbucket Data Center | [HTTP 액세스 토큰](#bitbucket-data-center) |

## 범위가 있는 API 토큰 만들기

Bitbucket Cloud 토큰은 Bitbucket이 아니라 Atlassian 계정에서 만듭니다. Atlassian은 그곳에 **Create API token**과 **Create API token with scopes**라는 두 버튼을 제공합니다. 항상 **Create API token with scopes**를 선택하십시오. Bitbucket은 API와 Git에 범위가 있는 토큰만 받아들이므로, 범위가 없는 토큰은 연결에 실패합니다.

1. [id.atlassian.com/manage-profile/security/api-tokens](https://id.atlassian.com/manage-profile/security/api-tokens)를 엽니다. Bitbucket에서는 아바타를 선택한 다음 **Account settings**, **Security** 탭, **Create and manage API tokens**를 차례로 선택합니다.

   GitComet Pro에서는 **Create token in browser**가 이 페이지를 엽니다.
2. **Create API token with scopes**를 선택합니다.
3. `GitComet Pro`와 같은 이름과 만료일을 입력한 다음 **Next**를 선택합니다. 토큰이 만료되면 새로 만들어 다시 연결합니다.
4. 앱으로 **Bitbucket**을 선택한 다음 **Next**를 선택합니다.
5. 다음 섹션에 나오는 범위를 선택한 다음 **Next**를 선택합니다.
6. 토큰을 검토하고 **Create token**을 선택합니다. 바로 복사하십시오. Atlassian은 토큰을 한 번만 표시합니다.

Atlassian은 같은 절차를 [API 토큰 만들기](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/)에서 설명합니다.

### 토큰 범위

Bitbucket의 범위는 서로를 포함하지 않습니다. `write` 범위가 있다고 `read`까지 되는 것은 아니며, 풀 리퀘스트 범위로는 저장소의 코드에 접근할 수 없습니다. 따라서 표에 있는 범위를 모두 선택하십시오.

| 범위 | GitComet Pro에서의 용도 |
| --- | --- |
| `read:user:bitbucket` | 연결할 때 토큰이 속한 계정을 식별하고, 본인의 의견과 리뷰를 표시합니다. |
| `read:repository:bitbucket` | 워크스페이스의 저장소 목록을 보고, 저장소에 대한 본인의 권한을 확인하고, 브랜치, 파일, diff, 병합 기준, 커밋 상태를 읽습니다. |
| `read:pullrequest:bitbucket` | 풀 리퀘스트와 그 커밋, 변경된 파일, 의견, 작업을 읽습니다. 의견 추가, 스레드 해결, 작업 관리에도 사용합니다. |
| `write:pullrequest:bitbucket` | 풀 리퀘스트를 만들고 편집하며, 리뷰어를 추가하고, 승인하거나 변경을 요청하고, 병합하거나 거절합니다. |
| `read:pipeline:bitbucket` | 파이프라인 실행, 단계, 로그를 읽습니다. |
| `write:pipeline:bitbucket` | 파이프라인을 시작하고 중지합니다. **Run again**은 이전 실행에 입력이 없었다는 것을 GitComet이 알고 있을 때 같은 커밋에서 새 파이프라인을 시작합니다. |

다음 범위는 필요할 때만 추가하십시오.

- `admin:repository:bitbucket`: 로컬 저장소를 새 Bitbucket Cloud 저장소로 게시합니다. 다른 기능에는 필요하지 않습니다.

필요한 기능이 적다면 권한을 더 줄일 수 있습니다.

- **보기만 하기:** 사용자, 저장소, 풀 리퀘스트에 대한 세 가지 `read:` 범위. 파이프라인도 보려면 `read:pipeline:bitbucket`을 추가합니다. 풀 리퀘스트를 읽고 의견을 남기고 파이프라인을 볼 수 있지만, 승인, 병합, 파이프라인 실행은 Bitbucket의 권한 오류로 실패합니다.
- **파이프라인 없이 사용:** 파이프라인 범위 두 개를 모두 선택하지 않습니다. 풀 리퀘스트 기능은 계속 동작하며, 파이프라인 화면에는 Bitbucket의 권한 오류가 표시됩니다.

GitComet Pro에는 워크스페이스, 프로젝트, 이슈, 웹훅, 스니펫, 러너, SSH 키, GPG 키 범위나 `delete:` 범위가 필요하지 않습니다. 각 범위에 대한 자세한 내용은 Atlassian의 [API 토큰 권한](https://support.atlassian.com/bitbucket-cloud/docs/api-token-permissions/)을 참고하십시오.

토큰은 Bitbucket에서 본인이 가진 권한보다 많은 권한을 주지 않습니다. 브라우저에서 병합할 수 없는 풀 리퀘스트는 `write:pullrequest:bitbucket` 권한이 있는 토큰으로도 병합할 수 없습니다.

### 같은 토큰을 HTTPS를 통한 Git에 사용하기

GitComet Pro는 이 토큰을 Git에 사용하지 않습니다. 가져오기, pull, 푸시는 사용자의 Git 설정으로 동작합니다. API 토큰으로 HTTPS를 통해 푸시하려면 Bitbucket에서 해당 토큰에 `read:repository:bitbucket`과 `write:repository:bitbucket`이 필요합니다. 별도의 토큰을 쓰거나 대신 SSH를 사용할 수도 있습니다. [Git 호스팅 서비스용 SSH 키](/getting-started/ssh-keys-for-git-hosts/#bitbucket)를 참고하십시오.

## 토큰으로 연결

1. Global Settings(macOS에서는 `Cmd+,`, Windows와 Linux에서는 `Ctrl+,`)를 열고 **Forge connections**를 선택합니다.
2. **Create connection**, **Bitbucket**, **Use a token**을 차례로 선택합니다.
3. 양식을 작성합니다.
   - **Instance URL (HTTPS):** bitbucket.org라면 비워 둡니다.
   - **Organisation or workspace:** 워크스페이스 ID. `https://bitbucket.org/<workspace>/<repository>`에서 경로의 첫 부분입니다.
   - **Email or server username (optional):** Atlassian 계정 이메일. 범위가 있는 API 토큰은 토큰을 만든 계정의 이메일과 함께 사용하므로 이메일이 없으면 동작하지 않습니다. 이 필드를 비워 두면 GitComet Pro는 토큰만 베어러 토큰으로 보냅니다.
   - **Personal / API / access token:** 토큰을 붙여넣습니다.
   - **Repository URL (optional):** 비워 둡니다.
4. **Connect with token**을 선택합니다.

GitComet Pro는 토큰이 누구의 것인지 Bitbucket에 물어 확인한 다음 운영 체제의 키체인에 저장합니다. 토큰은 Bitbucket으로 보낼 때 말고는 기기를 벗어나지 않습니다.

연결이 저장되면 **Repository access** 목록에 워크스페이스의 저장소 중 본인이 구성원인 것이 표시됩니다. GitComet Pro에서 사용할 저장소를 각각 선택해 이 기기에서 승인합니다.

## Bitbucket Data Center

Bitbucket Data Center에서는 직접 운영하는 서버에서 만든 **HTTP 액세스 토큰**을 사용합니다.

1. Bitbucket Data Center에서 아바타를 선택하고 **Manage account → HTTP access tokens**로 이동한 다음 **Create token**을 선택합니다. 주소는 `https://<server>/plugins/servlet/access-tokens/manage`이며, GitComet Pro의 **Create token in browser**로 열 수 있습니다.
2. 이름을 입력하고 권한을 설정합니다.
   - **Project permissions:** **Read**.
   - **Repository permissions:** **Write**. 풀 리퀘스트에 의견을 남기고, 승인하고, 병합하는 데 필요합니다. 보기만 할 때는 **Read**로 충분합니다.
3. 만료일을 설정하고 **Create**를 선택합니다. 바로 토큰을 복사하십시오.
4. GitComet Pro에서 **Use a token**을 선택하고 다음을 입력합니다.
   - **Instance URL (HTTPS):** `https://bitbucket.example.com`과 같은 서버 주소.
   - **Organisation or workspace:** 비워 둡니다.
   - **Email or server username (optional):** 비워 둡니다. HTTP 액세스 토큰은 단독으로 전송됩니다.
   - **Personal / API / access token:** 토큰을 붙여넣습니다.
   - **Repository URL:** 사용하는 저장소 중 하나의 복제 URL. Data Center 토큰은 소유자를 식별할 수 없으므로 GitComet Pro는 대신 이 저장소로 토큰을 확인합니다. 저장소를 확인한다고 승인되지는 않습니다.

Data Center에서는 먼저 서버에서 저장소를 만드십시오. GitComet Pro의 **Publish repository** 작업은 Bitbucket Cloud에서 사용할 수 있습니다.

Atlassian은 토큰 페이지를 [HTTP 액세스 토큰](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html)에서 설명합니다.

## 토큰이 만료된 경우

Bitbucket은 만료되거나 취소된 토큰을 거부하며, 연결에 **Reconnect required**가 표시됩니다. 해결 방법은 다음과 같습니다.

1. 같은 범위 또는 권한으로 새 토큰을 만듭니다.
2. GitComet Pro에서 연결의 메뉴를 열고 **Reconnect**를 선택합니다.
3. **Use a token**을 선택하고 새 토큰을 붙여넣은 다음 **Reconnect with token**을 선택합니다.
4. 저장소를 다시 승인합니다. 다시 연결하면 승인이 지워집니다.

## 문제 해결

**토큰이 바로 거부됩니다.** **Create API token with scopes**로 만들고 앱으로 **Bitbucket**을 선택했는지, **Email or server username**이 토큰을 만든 Atlassian 계정의 이메일인지, 토큰이 만료되지 않았는지 확인하십시오.

**"Connected, but repositories could not be loaded."** 토큰은 유효하지만 저장소 목록을 볼 수 없습니다. 토큰에 `read:repository:bitbucket`이 있고 워크스페이스 ID가 올바른지 확인한 다음 **Refresh repositories**를 선택하십시오.

**풀 리퀘스트는 불러와지지만 diff나 파일이 비어 있습니다.** 토큰에 `read:pullrequest:bitbucket`은 있지만 `read:repository:bitbucket`이 없습니다. 풀 리퀘스트 범위에는 저장소의 코드가 포함되지 않습니다.

**승인이나 병합이 실패합니다.** 토큰에 `write:pullrequest:bitbucket`이 없거나, 브랜치 제한 때문에 계정으로 대상 브랜치에 병합할 수 없습니다.

**파이프라인을 불러오지 못하거나 파이프라인 실행이 실패합니다.** 토큰에 `read:pipeline:bitbucket`이 없거나, 실행과 중지에 필요한 `write:pipeline:bitbucket`이 없습니다.

**새 저장소를 게시하지 못합니다.** 토큰에 `admin:repository:bitbucket`이 필요하고, 계정에 워크스페이스에서 저장소를 만들 권한이 있어야 합니다.

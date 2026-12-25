---
title: "Gitea와 Forgejo"
description: "브라우저 로그인이나 액세스 토큰으로 GitComet Pro를 Gitea, Forgejo, Codeberg 또는 직접 운영하는 서버에 연결합니다. 기능별로 필요한 정확한 토큰 권한과 토큰을 만드는 위치를 정리했습니다."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 5
origin: ai
---

GitComet Pro는 **gitea.com**, **Codeberg**, 직접 운영하는 서버를 포함해 **Gitea**와 **Forgejo**를 지원합니다. 풀 리퀘스트를 리뷰하고, 승인하거나 변경을 요청하고, 병합하고, 레이블을 관리할 수 있습니다. Explore는 Gitea 1.25 또는 Forgejo 15부터 워크플로 수동 실행을 제공합니다. 재실행은 Gitea 1.26부터 제공합니다. Forgejo에서 재실행하려면 호스팅 서비스에서 해당 실행을 여십시오. [호스팅 서비스 지원 표](../../forge-support-matrix/)

| 사용하는 서버 | 사용할 방법 |
| --- | --- |
| gitea.com 또는 codeberg.org | 브라우저 로그인 또는 액세스 토큰 |
| 직접 운영하는 Gitea 또는 Forgejo 서버 | [액세스 토큰](#create-an-access-token) |

## 브라우저로 로그인

1. Global Settings(macOS에서는 `Cmd+,`, Windows와 Linux에서는 `Ctrl+,`)를 열고 **Forge connections**를 선택합니다.
2. **Create connection**을 선택한 다음 **Gitea / Forgejo**를 선택합니다.
3. **Gitea.com** 또는 **Codeberg**를 선택한 다음 연결 버튼을 선택합니다. 브라우저에서 로그인 페이지가 열립니다. 로그인하고 GitComet Pro를 승인합니다.
4. GitComet Pro로 돌아옵니다. 연결이 저장되고 저장소 목록이 표시됩니다.

gitea.com에서 GitComet Pro는 `read:user`, `read:organization`, `write:repository`, `write:issue`를 요청합니다. 아래에 나온 토큰 권한에 소속 조직에 대한 읽기 권한을 더한 것입니다. Codeberg는 계정 전체를 한 번에 승인합니다.

연결 버튼이 비활성화되어 있고 양식에 **Browser sign-in is unavailable for this host in this build**가 표시되면, 이 빌드에는 해당 서비스용으로 등록된 앱이 없는 것입니다. 대신 [액세스 토큰](#create-an-access-token)을 사용하십시오.

## 액세스 토큰 만들기

1. 서버에서 **Settings → Applications**(`https://<server>/user/settings/applications`)를 엽니다. GitComet Pro에서는 서버 주소를 입력한 다음 **Create token in browser**를 선택하면 이 페이지가 열립니다.
2. **Generate New Token**에 `GitComet Pro`와 같은 이름을 입력합니다.
3. **Repository and Organization Access**에서 **All (public, private, and limited)**을 선택합니다. **Public only**를 선택하면 토큰으로 자신이나 소속 조직의 비공개 저장소를 볼 수 없습니다.
4. 다음 섹션에 나오는 권한을 설정합니다. 나머지 행은 모두 **No Access**로 둡니다.
5. **Generate Token**을 선택하고 바로 토큰을 복사합니다. 서버는 토큰을 한 번만 표시합니다.

페이지에 **You must select at least one permission to create a token**이 표시되면 **No Access**보다 높게 설정된 행이 아직 없는 것입니다.

### 토큰 권한

| 권한 | 접근 수준 | GitComet Pro에서의 용도 |
| --- | --- | --- |
| **repository** | **Read and Write** | 저장소 목록을 보고 풀 리퀘스트, 파일, 커밋, 브랜치, 태그, 커밋 상태를 읽습니다. 쓰기 권한은 풀 리퀘스트 생성, 편집, 병합, 리뷰 제출과 철회, 리뷰어 요청, 그리고 사용하는 버전에서 제공되는 Actions 작업에 사용합니다. |
| **issue** | **Read and Write** | 이슈, 풀 리퀘스트 대화, 타임라인, 레이블을 읽습니다. 쓰기 권한은 의견, 레이블, 구독, 그리고 지원되는 버전에서는 첨부 파일에 사용합니다. Gitea는 풀 리퀘스트의 대화를 이슈로 취급하므로 **repository**와 함께 이 권한이 필요합니다. |
| **user** | **Read** | 연결할 때 토큰이 속한 계정을 식별하고, 본인의 의견과 리뷰를 표시합니다. |

다음 권한은 필요할 때만 추가하십시오.

- **organization: Read and Write**: 로컬 저장소를 조직이 소유하는 새 저장소로 게시합니다. 본인 계정에 게시할 때는 필요하지 않습니다.

필요한 기능이 적다면 권한을 더 줄일 수 있습니다.

- **보기만 하기:** **repository: Read**, **issue: Read**, **user: Read**. 풀 리퀘스트, 대화, Actions 실행을 볼 수 있지만, 무언가를 변경하는 작업은 모두 서버의 권한 오류로 실패합니다.

GitComet Pro는 **activitypub**, **misc**, **notification**, **package**를 사용하지 않습니다. **No Access**로 두십시오.

토큰은 서버에서 본인이 가진 권한보다 많은 권한을 주지 않습니다. 브라우저에서 병합할 수 없는 풀 리퀘스트는 **repository: Read and Write** 권한이 있는 토큰으로도 병합할 수 없습니다.

각 권한이 다루는 범위는 Forgejo의 [액세스 토큰 범위](https://forgejo.org/docs/latest/user/authentication/token-scope/)와 Codeberg의 [액세스 토큰 생성](https://docs.codeberg.org/advanced/access-token/)을 참고하십시오.

## 토큰으로 연결

1. **Forge connections**에서 **Create connection**, **Gitea / Forgejo**, **Use a token**을 차례로 선택합니다.
2. 양식을 작성합니다.
   - **Instance URL (HTTPS):** `https://git.example.com`과 같은 서버 주소. 호스팅형 서비스라면 `https://gitea.com` 또는 `https://codeberg.org`를 입력합니다.
   - **Personal / API / access token:** 토큰을 붙여넣습니다.
   - **Repository URL (optional):** 비워 둡니다.
3. **Connect with token**을 선택합니다.

GitComet Pro는 토큰이 누구의 것인지 서버에 물어 확인한 다음 운영 체제의 키체인에 저장합니다. 토큰은 사용하는 서버로 보낼 때 말고는 기기를 벗어나지 않습니다.

연결이 저장되면 **Repository access** 목록에 저장소가 표시됩니다. GitComet Pro에서 사용할 저장소를 각각 선택해 이 기기에서 승인합니다.

## 토큰이 만료되거나 삭제된 경우

서버는 삭제된 토큰을 거부하며, 연결에 **Reconnect required**가 표시됩니다. 해결 방법은 다음과 같습니다.

1. 같은 권한으로 새 토큰을 생성합니다.
2. GitComet Pro에서 연결의 메뉴를 열고 **Reconnect**를 선택합니다.
3. **Use a token**을 선택하고 새 토큰을 붙여넣은 다음 **Reconnect with token**을 선택합니다.
4. 저장소를 다시 승인합니다. 다시 연결하면 승인이 지워집니다.

## 문제 해결

**토큰이 바로 거부됩니다.** **user**가 **Read**로 설정되어 있는지 확인하십시오. 이 권한이 없으면 GitComet Pro가 토큰의 소유자를 식별할 수 없습니다.

**"Connected, but repositories could not be loaded."** 토큰에 **repository** 접근 권한이 없습니다. **repository**를 **Read** 이상으로 설정한 다음 **Refresh repositories**를 선택하십시오.

**비공개 저장소가 보이지 않습니다.** 토큰이 **Public only**로 만들어졌습니다. **All (public, private, and limited)**로 새로 만들고 다시 연결하십시오.

**풀 리퀘스트는 불러와지지만 대화가 비어 있거나 의견을 남길 수 없습니다.** 토큰에 **issue**가 없거나, 의견을 남기는 데 **Read and Write**가 필요한데 **Read**로 되어 있습니다.

**병합, 리뷰 또는 워크플로 실행이 실패합니다.** 토큰에 **repository: Read**만 있습니다. **Read and Write**로 새로 만들고 다시 연결하십시오.

**조직에 게시하지 못합니다.** 토큰에 **organization: Read and Write**가 필요하고, 계정에 해당 조직에서 저장소를 만들 권한이 있어야 합니다.

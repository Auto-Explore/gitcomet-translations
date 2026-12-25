---
title: "Azure DevOps"
description: "개인 액세스 토큰이나 Microsoft 로그인으로 GitComet Pro를 Azure DevOps Services 또는 Azure DevOps Server에 연결합니다. 기능별로 필요한 정확한 토큰 범위와 토큰을 만드는 위치를 정리했습니다."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 3
origin: ai
---

GitComet Pro는 **Azure DevOps Services**(`dev.azure.com`, 이전 `*.visualstudio.com` 주소 포함)와 REST API 7.1을 갖춘 **Azure DevOps Server**의 Git 저장소를 지원합니다. 연결하면 풀 리퀘스트와 스레드를 리뷰하고, 투표하고, 풀 리퀘스트를 완료하거나 중단하고, YAML 파이프라인을 시작할 수 있습니다. 자동 완료를 설정하거나 클래식 파이프라인을 시작하려면 브라우저에서 Azure DevOps를 여십시오. [호스팅 서비스 지원 표](../../forge-support-matrix/)

Azure DevOps 작업 항목은 표시되지 않습니다. GitComet Pro는 Azure Repos와 Azure Pipelines만 지원하며, Team Foundation Version Control (TFVC) 저장소는 지원하지 않습니다.

## 연결 방법 선택

| 사용하는 계정 | 사용할 방법 |
| --- | --- |
| dev.azure.com의 회사 또는 학교 계정(Microsoft Entra ID) | [Microsoft 로그인](#sign-in-with-a-work-or-school-account) 또는 토큰 |
| 개인 Microsoft 계정(outlook.com, hotmail.com, live.com) | [개인 액세스 토큰](#create-a-personal-access-token) |
| Azure DevOps Server | [개인 액세스 토큰](#create-a-personal-access-token) |

Microsoft 로그인은 회사 및 학교 계정에서만 사용할 수 있으므로 개인 Microsoft 계정에는 토큰이 필요합니다. 등록된 Microsoft 앱이 없는 빌드에도 토큰이 필요합니다. 이 경우 양식에 **Browser sign-in is unavailable for this host in this build**가 표시됩니다.

## 조직 이름 찾기

조직은 Azure DevOps 주소에서 경로의 첫 부분입니다.

```text
https://dev.azure.com/contoso/Website/_git/website
                      ^^^^^^^ organization
```

`https://contoso.visualstudio.com`과 같은 이전 주소에서는 조직이 `contoso`입니다.

Azure DevOps Server에서는 대신 **컬렉션**을 입력합니다. 보통 `DefaultCollection`입니다. 서버가 `https://devops.example.com/tfs/DefaultCollection`과 같은 가상 디렉터리 아래에 있으면 컬렉션으로 `tfs/DefaultCollection`을 입력하십시오.

## 회사 또는 학교 계정으로 로그인

1. Global Settings(macOS에서는 `Cmd+,`, Windows와 Linux에서는 `Ctrl+,`)를 열고 **Forge connections**를 선택합니다.
2. **Create connection**을 선택한 다음 **Azure DevOps**를 선택합니다.
3. **Organisation or server collection**에 조직을 입력합니다.
4. **Connect Azure DevOps**를 선택합니다. 브라우저에서 Microsoft 로그인 페이지가 열립니다. 로그인하고 권한 요청을 수락합니다.
5. GitComet Pro로 돌아옵니다. 연결이 저장되고 저장소 목록이 표시됩니다.

브라우저에서 GitComet Pro로 돌아올 수 없으면 **Use a token**으로 토큰 양식을 열고 **Use device sign-in**을 선택합니다. GitComet Pro에 코드가 표시되면 로그인 페이지를 열어 코드를 입력하고 요청을 승인하십시오.

로그인하기 전에 조직의 Microsoft Entra 관리자가 GitComet Pro를 허용해야 할 수 있습니다. Microsoft에서 관리자 승인을 요구하면 관리자에게 요청을 보내거나 개인 액세스 토큰을 사용하십시오.

## 개인 액세스 토큰 만들기

개인 액세스 토큰은 조직 안에서 사용자별로 만듭니다. Microsoft는 같은 절차를 [개인 액세스 토큰 사용](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate)에서 설명합니다.

1. [dev.azure.com](https://dev.azure.com)에 로그인하고 조직을 엽니다.
2. **User settings**(오른쪽 위 아바타 옆에 있는 톱니바퀴 달린 사람 아이콘)를 열고 **Personal access tokens**를 선택합니다.

   다음 주소로 바로 이동할 수도 있습니다.

   ```text
   https://dev.azure.com/<organization>/_usersSettings/tokens
   ```

   Azure DevOps Server에서는 주소가 `https://<server>/<collection>/_usersSettings/tokens`입니다.

   GitComet Pro에서는 조직을 입력한 다음 **Create token in browser**를 선택하면 이 페이지가 열립니다.
3. **New Token**을 선택합니다.
4. 양식을 작성합니다.
   - **Name:** `GitComet Pro` 또는 나중에 알아보기 쉬운 이름.
   - **Organization:** 저장소가 있는 조직. **All accessible organizations**는 피하십시오. 한 조직용 토큰이 더 안전하며, GitComet Pro는 연결마다 하나의 조직을 사용합니다.
   - **Expiration (UTC):** 조직 정책이 허용하는 한 길게 설정합니다. 최대 1년입니다. 토큰이 만료되면 새로 만들어 다시 연결합니다.
   - **Scopes:** **Custom defined**를 선택하고 다음 섹션에 나오는 범위를 선택합니다. **Full access**는 선택하지 마십시오.
5. **Create**를 선택하고 바로 토큰을 복사합니다. Azure DevOps는 토큰을 한 번만 표시합니다.

### 토큰 범위

GitComet Pro에는 세 가지 범위가 필요합니다. 각 범위의 접근 수준에 따라 사용할 수 있는 기능이 정해집니다.

| 범위 | 접근 수준 | GitComet Pro에서의 용도 |
| --- | --- | --- |
| **Code** | **Read & write** | 저장소, 풀 리퀘스트, 변경된 파일, 의견 스레드, 브랜치 정책 결과를 읽습니다. 쓰기 권한이 있으면 의견을 남기고, 답하고, 스레드를 해결하고, 투표하고, 리뷰어를 추가하고, 풀 리퀘스트를 만들고 편집하고 완료하고, 파일을 첨부할 수도 있습니다. |
| **Build** | **Read & execute** | 파이프라인, 실행, 스테이지, 작업, 로그를 읽습니다. 실행 권한이 있으면 파이프라인을 실행하고, 실행을 취소하고, 실패한 스테이지를 다시 시도할 수도 있습니다. |
| **Project and Team** | **Read** | 조직의 프로젝트 목록을 봅니다. GitComet Pro는 이 방법으로 저장소를 찾습니다. 리뷰어를 추가할 때 팀 구성원 목록을 보는 데도 사용합니다. |

**Project and Team**은 처음 표시되는 범위 목록에 없습니다. 양식 아래쪽의 **Show all scopes**를 선택하면 찾을 수 있습니다.

필요한 기능이 적다면 권한을 더 줄일 수 있습니다.

- **보기만 하기:** Code **Read**, Build **Read**, Project and Team **Read**. 풀 리퀘스트, 스레드, 파이프라인을 볼 수 있지만, 무언가를 변경하는 작업은 모두 Azure DevOps의 권한 오류로 실패합니다.
- **새 저장소 게시:** **Read & write** 대신 Code **Read, write, & manage**를 사용합니다. 로컬 저장소를 새 Azure Repos 저장소로 게시할 때만 필요합니다.
- **파이프라인 없이 사용:** **Build**를 선택하지 않습니다. 풀 리퀘스트 기능은 계속 동작하며, 파이프라인 화면에는 Azure DevOps의 권한 오류가 표시됩니다.

GitComet Pro에는 **Work Items**, **Release**, **Test Management**, **Packaging**, **Identity**나 Code의 **Full** 및 **Status** 수준이 필요하지 않습니다.

토큰은 Azure DevOps에서 본인이 가진 권한보다 많은 권한을 주지 않습니다. 브라우저에서 완료할 수 없는 풀 리퀘스트는 쓰기 권한이 있는 토큰으로도 완료할 수 없습니다.

## 토큰으로 연결

1. **Forge connections**에서 **Create connection**, **Azure DevOps**, **Use a token**을 차례로 선택합니다.
2. 양식을 작성합니다.
   - **Instance URL (HTTPS):** dev.azure.com이라면 비워 둡니다. Azure DevOps Server라면 `https://devops.example.com`과 같은 서버 주소를 입력합니다.
   - **Organisation or workspace:** 조직 또는 서버 컬렉션.
   - **Personal / API / access token:** 토큰을 붙여넣습니다.
   - **Repository URL (optional):** 비워 둡니다.
3. **Connect with token**을 선택합니다.

GitComet Pro는 토큰이 누구의 것인지 Azure DevOps에 물어 확인한 다음 운영 체제의 키체인에 저장합니다. 토큰은 Azure DevOps로 보낼 때 말고는 기기를 벗어나지 않습니다.

## 저장소 승인

연결이 저장되면 **Repository access** 목록에 조직에서 읽을 수 있는 모든 프로젝트의 Git 저장소가 표시됩니다. GitComet Pro에서 사용할 저장소를 각각 선택해 이 기기에서 승인합니다. 승인하기 전에는 해당 저장소에 대해 Azure DevOps에서 아무것도 불러오지 않습니다.

GitComet Pro는 리모트 URL을 통해 로컬 복제본을 Azure DevOps와 대응시킵니다. 다음 형식을 모두 인식합니다.

```text
https://dev.azure.com/contoso/Website/_git/website
https://contoso@dev.azure.com/contoso/Website/_git/website
https://contoso.visualstudio.com/Website/_git/website
git@ssh.dev.azure.com:v3/contoso/Website/website
```

## 토큰이 만료된 경우

Azure DevOps는 만료되거나 취소된 토큰을 거부하며, 연결에 **Reconnect required**가 표시됩니다. 해결 방법은 다음과 같습니다.

1. 같은 범위로 새 토큰을 만들거나, **Personal access tokens**에서 이전 토큰을 열고 **Regenerate**를 선택합니다.
2. GitComet Pro에서 연결의 메뉴를 열고 **Reconnect**를 선택합니다.
3. **Use a token**을 선택하고 새 토큰을 붙여넣은 다음 **Reconnect with token**을 선택합니다.
4. 저장소를 다시 승인합니다. 다시 연결하면 승인이 지워집니다.

## 문제 해결

**"Enter an Azure DevOps organisation or collection."** **Organisation** 필드가 비어 있습니다. Azure DevOps 주소에 있는 이름을 입력하십시오.

**"Connected, but repositories could not be loaded."** 토큰은 유효하지만 프로젝트나 저장소 목록을 볼 수 없습니다. 토큰에 **Project and Team: Read**와 **Code: Read**가 있고, 다른 조직이 아니라 이 조직용으로 만들었는지 확인하십시오. 그런 다음 **Refresh repositories**를 선택하십시오.

**토큰이 바로 거부됩니다.** 토큰의 **Organization**이 입력한 조직과 일치하는지, 토큰이 만료되지 않았는지 확인하십시오. 조직 관리자가 정책으로 개인 액세스 토큰을 제한할 수도 있습니다. 토큰이 허용되는지 관리자에게 문의하십시오.

**풀 리퀘스트는 불러와지지만 의견이나 투표가 실패합니다.** 토큰에 Code **Read**만 있습니다. Code **Read & write**로 새로 만들고 다시 연결하십시오.

**파이프라인을 불러오지 못하거나 파이프라인 실행이 실패합니다.** 토큰에 **Build**가 없거나, 실행에는 **Read & execute**가 필요한데 Build **Read**로 되어 있습니다.

**목록에 없는 저장소가 있습니다.** 목록에는 정상 상태인 프로젝트에서 읽을 수 있는 Git 저장소가 표시됩니다. 프로젝트의 구성원인지 확인한 다음 **Refresh repositories**를 선택하십시오. **Verify repository URL**을 선택하고 복제 URL을 붙여넣어도 됩니다.

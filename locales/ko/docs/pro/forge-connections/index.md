---
title: "호스팅 서비스 연결하기"
navTitle: "호스팅 서비스 연결"
description: "브라우저 로그인이나 토큰으로 GitHub, GitLab, Azure DevOps, Bitbucket, Gitea, Forgejo를 GitComet Pro에 연결합니다. 호스팅형 서버와 자체 호스팅 서버를 모두 지원합니다."
section: pro-forge-connections
sectionTitle: "호스팅 서비스 연결"
sectionOrder: 103
order: 1
reviewedVersion: "1.0.0"
origin: ai
---

호스팅 서비스를 연결하면 GitComet Pro에서 저장소의 풀 리퀘스트, 이슈, CI 실행을 읽고 작업할 수 있습니다. 연결은 기기에서 만들어지고 자격 증명은 운영 체제의 키체인에 보관됩니다. 연결에 관한 정보는 GitComet 계정에 저장되지 않습니다.

## 지원하는 호스팅 서비스

| 호스팅 서비스 | 호스팅형 | 자체 호스팅 |
| --- | --- | --- |
| GitHub | github.com 및 `*.ghe.com`에서 데이터 상주를 사용하는 GitHub Enterprise Cloud([설정](/gitcomet-pro/forge-connections/github/#connect-to-ghe-com)) | GitHub Enterprise Server([버전 지원](/gitcomet-pro/forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server)) |
| GitLab | gitlab.com | GitLab 자체 관리형 |
| Azure DevOps | Azure DevOps Services | Azure DevOps Server |
| Bitbucket | Bitbucket Cloud | Bitbucket Data Center |
| Gitea | gitea.com | 직접 운영하는 Gitea 서버 |
| Forgejo | Codeberg | 직접 운영하는 Forgejo 서버 |

사용할 수 있는 기능은 호스팅 서비스와 서버 버전에 따라 다릅니다. 버전별 지원 범위는 [호스팅 서비스 지원 표](/gitcomet-pro/forge-support-matrix/)를 참고하십시오.

## 연결 만들기

1. Global Settings → **Forge connections**를 열고 **Create connection**을 선택합니다.
2. 호스팅 서비스를 선택합니다.
3. 브라우저 로그인 또는 **Use a token**을 선택합니다. 자체 호스팅 서버에는 토큰을 사용하십시오.
4. 선택한 방법에 맞게 아래 단계를 따릅니다. 연결이 만들어지면 GitComet은 볼 수 있는 저장소를 불러옵니다.
5. 이 기기에서 사용할 [저장소를 승인](/pro/forge-connections/approve-repositories/)합니다. 새 연결에는 처음에 승인된 저장소가 없습니다.

### 브라우저 로그인

GitHub에서는 GitComet이 페이지를 열기 전에 코드를 보여 줍니다. **Copy code**를 선택한 다음 **Open sign-in page**를 선택하고, 열린 페이지에 코드를 입력합니다. GitComet이 기다리는 동안 코드는 계속 표시되며, **Cancel**을 누르면 시도를 멈춥니다.

GitHub 접근은 GitComet Pro GitHub App을 통해 이루어집니다. 로그인한 뒤 **Choose repositories on GitHub**를 선택하고, 계정이나 조직과 **Only select repositories**를 선택한 다음, GitComet으로 돌아와 **Refresh repositories**를 선택합니다. 조직에서는 소유자가 먼저 설치를 승인해야 할 수 있습니다.

GitLab.com, Azure DevOps Services, gitea.com, Codeberg는 브라우저에서 호스팅 서비스의 로그인 페이지를 열고, 권한을 부여하면 GitComet으로 돌아옵니다. 브라우저가 열리지 않으면 **Open sign-in page**를 다시 선택하거나 주소를 직접 입력하십시오. Azure DevOps는 Microsoft 회사 또는 학교 계정을 사용합니다.

브라우저 로그인을 지원하지 않는 호스트라면 GitComet이 이를 알려 줍니다. 그럴 때는 **Use a token**을 선택하십시오.

### 토큰

**Use a token**을 선택한 다음, **Create token in browser**로 호스팅 서비스의 토큰 설정을 열거나 이미 가지고 있는 토큰을 붙여 넣습니다. 필요한 권한만 부여하십시오.

| 호스팅 서비스 | 토큰 |
| --- | --- |
| GitHub | 선택한 저장소로 제한된 세분화된 개인 액세스 토큰 |
| GitLab | `api` 범위가 있는 API 토큰. 프로젝트 액세스 토큰으로는 저장소 URL을 확인할 수 있습니다. |
| Azure DevOps | 사용하는 작업에 필요한 Code 및 Build 권한이 있는 개인 액세스 토큰 |
| Bitbucket Cloud | Atlassian API 토큰 또는 액세스 토큰. Basic 인증으로 사용하려면 Atlassian 계정 이메일을 추가합니다. 앱 비밀번호는 지원하지 않습니다. |
| Bitbucket Data Center | 사용자 이름과 HTTP 액세스 토큰 |
| Gitea와 Forgejo | 액세스 토큰 |

자체 호스팅 서버는 `https://git.example.com:8443/bitbucket`처럼 포트나 경로가 있으면 함께 포함하여 HTTPS 주소를 입력합니다. Azure DevOps에는 조직이나 컬렉션도 필요하고, Bitbucket Cloud에는 워크스페이스도 필요합니다. 데스크톱 앱이 서버에 직접 연결하므로 VPN으로 접속하는 서버도 사용할 수 있습니다.

## 연결 관리하기

Global Settings → **Forge connections**에는 각 연결이 호스팅 서비스, 계정, 호스트, 상태와 함께 표시됩니다.

- **Enabled**는 연결을 일시 중지하거나 다시 시작합니다. 끄면 대기 중인 작업은 취소되지만 자격 증명, 승인, 로컬 리뷰는 유지됩니다.
- 연결의 상황에 맞는 메뉴나 작업 메뉴에 있는 **Reconnect**는 다시 로그인합니다. 다시 연결하면 승인된 저장소가 없는 상태로 시작합니다.
- **Remove connection**은 보내지 않은 초안을 포함해 자격 증명, 승인, 로컬 리뷰 데이터를 이 기기에서 삭제합니다. 호스팅 서비스의 토큰을 취소하지는 않으므로 서비스의 설정에서 직접 취소하십시오.

같은 호스팅 서비스 계정으로 다시 로그인하면 기존 연결을 재사용합니다. 서로 다른 계정과 호스트는 따로 유지되며, GitComet은 한 계정에서 다른 계정으로 대신 전환하지 않습니다.

Linux에서는 GNOME Keyring처럼 Secret Service를 제공하는 키체인이 잠금 해제되어 있어야 연결할 수 있습니다. 키체인이 잠겨 있으면 GitComet이 연결을 만들 수 없습니다.

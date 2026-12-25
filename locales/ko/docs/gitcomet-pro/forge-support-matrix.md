---
title: "호스팅 서비스 지원 표"
navTitle: "호스팅 서비스 지원 표"
description: "GitComet Pro 데스크톱 앱의 작업을 호스팅 서비스와 서버 버전별로 비교합니다. 이전 자체 호스팅 릴리스도 포함합니다."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

**GitComet Pro 1.0.5**에서 호스팅 서비스별로 사용할 수 있는 작업을 비교합니다. 이 표는 2026년 11월 25일에 확인했습니다. **GHE.com** 열은 Pro 1.0.6을 설명하며 2026년 12월 8일에 확인했습니다. Pro 1.0.5는 데이터 상주를 사용하는 GitHub Enterprise Cloud에 연결하지 못합니다. **병합된 풀 리퀘스트의 브랜치 삭제** 행은 Pro 1.1.0을 설명합니다. Pro 1.0.4를 GitHub Enterprise Server와 함께 사용한다면 [릴리스 비교](#opening-a-private-pull-request-on-github-enterprise-server)를 참고하십시오.

**1.26+**처럼 링크가 걸린 버전은 GitComet이 해당 작업을 제공하는 호스팅 서비스의 첫 릴리스를 나타냅니다. 자세한 내용을 보려면 버전에 포인터를 올리거나 버전을 선택하십시오.

<a href="./forge-support-matrix.csv" download>전체 지원 표 다운로드(CSV, 영어)</a>. 스프레드시트에서는 머리글 행과 **Area**, **Operation** 열을 고정하십시오.

## 알려진 문제

{% include "forge-support/known-issues.njk" %}

## 자주 쓰는 작업 비교

{% include "forge-support/common-operations.njk" %}

## 호스팅 서비스별 모든 작업

사용하는 호스팅 서비스를 연 다음 기능 영역을 선택하십시오. ‘풀 리퀘스트’에는 GitLab의 병합 요청(merge request)도 포함됩니다. `github.com`의 GitHub Enterprise Cloud 계정에는 **GitHub.com**을 사용하십시오. `.ghe.com`으로 끝나는 엔터프라이즈 주소에는 Pro 1.0.6 이상이 필요한 **GHE.com**을 사용하십시오. Gitea.com과 Codeberg에는 감지된 Gitea 또는 Forgejo 버전을 사용하십시오.

{% include "forge-support/all-operations.njk" %}

## GitHub Enterprise Server에서 비공개 풀 리퀘스트 열기

**Pro 1.0.4**에서는 Explore가 풀 리퀘스트를 불러오기 전에 GitHub Enterprise Server (GHES) 버전을 확인합니다. Pro 1.0.5는 Global Settings에 버전 경고가 표시되어도 읽기를 시도합니다. 이 표는 올바른 인스턴스에 연결하고, 이 기기에서 비공개 저장소를 승인하고, 자격 증명에 읽기 권한을 준 상태를 가정합니다. 전체 지원 표의 **3.23.0-rc.1**은 릴리스 후보를 설명합니다. [호스팅 서비스 연결 설정](../forge-connections/#approve-repositories) · [Pro 1.0.4 릴리스 정보](https://gitcomet.dev/pro/changelog/#v1.0.4)

{% include "forge-support/private-pull-requests.njk" %}

## 셀 읽는 방법

{% from "forge-support/macros.njk" import status with context %}

| 셀 | 의미 |
| --- | --- |
| {{ status("Yes") }} | GitComet이 선택한 제품과 버전에서 이 작업을 제공합니다. 라이선스, 로컬 저장소 승인, 계정의 접근 권한, 토큰 범위, 저장소 설정, 풀 리퀘스트나 실행의 상태가 영향을 줄 수 있습니다. |
| {{ status("No") }} | 이 호스팅 서비스와 버전에서는 이 빌드에 해당 작업을 위한 자체 기능이 없습니다. 호스팅 서비스의 웹사이트나 API에서는 제공할 수도 있습니다. |
| [1.26+](#from-gitea-1-26) | 이 작업에는 같은 호스팅 서비스의 더 새로운 릴리스가 필요합니다. 이 예에서 GitComet은 Gitea 1.26부터 해당 작업을 제공합니다. |
| {{ status("Known issue") }} | GitComet이 이 작업을 제공하지만, 요청이 공급업체의 API와 맞지 않거나 설정된 서버에서 실패했습니다. 영향을 받는 버전과 대처 방법을 보려면 강조 표시된 셀을 선택하십시오. |
| **{{ "Browser" | supportLabel }}** / **{{ "N/A" | supportLabel }}** | ‘브라우저’는 이 작업을 위해 호스팅 서비스의 웹사이트를 연다는 뜻입니다. ‘해당 없음’은 GitHub의 입력 개수 제한처럼 그 행이 다른 제품에만 해당한다는 뜻입니다. |
| **{{ "Best effort" | supportLabel }}** | GHES 버전이 Pro 1.0.5의 기준인 3.20보다 낮거나 알 수 없습니다. GitComet은 작업을 시도하고, 성공 여부는 서버가 결정합니다. 이 릴리스들에 대해 나열한 모드와 제한에도 이 조건이 적용됩니다. |
| **{{ "Adapter only" | supportLabel }}** | GitComet이 요청을 만들 수는 있지만, Explore에서 이 작업을 제공하려면 이 풀 리퀘스트에 대한 명시적인 권한이 필요합니다. 여기서는 연결이 그 권한을 제공하지 않습니다. 호스팅 서비스의 웹사이트를 사용하십시오. |
| **{{ "If enabled" | supportLabel }}** / **{{ "Licensed feature" | supportLabel }}** | 저장소에서 해당하는 자동 병합, GitHub 병합 대기열 또는 GitLab 병합 열차가 켜져 있어야 합니다. GitLab에서 라이선스 기능이 확인되어야 GitComet이 그에 맞는 리뷰 판정을 제공합니다. |
| **{{ "Local" | supportLabel }}** / **{{ "Synced" | supportLabel }}** | 로컬 초안이나 확인한 파일 표시는 이 기기에 남습니다. 동기화되는 표시는 GitHub의 확인한 파일 API를 사용하며, 서버에 필요한 필드가 없으면 진행 상황을 로컬에 저장합니다. |
| **{{ "Native review" | supportLabel }}** / **{{ "Draft notes" | supportLabel }}** | 자체적인 대기 중인 리뷰는 제출할 때까지 호스팅 서비스에 보관됩니다. GitLab은 게시할 때까지 초안 메모를 하나씩 저장합니다. |
| **{{ "Server search" | supportLabel }}** / **{{ "Loaded rows" | supportLabel }}** | ‘서버 검색’은 호스팅 서비스에 질의합니다. ‘불러온 행’은 GitComet이 이미 가져온 결과에서만 검색합니다. |
| **{{ "Registered app" | supportLabel }}** / **{{ "Hosted only" | supportLabel }}** | 브라우저 로그인을 하려면 데스크톱 빌드에 앱이 등록되어 있어야 합니다. Gitea는 Gitea.com에서, Forgejo는 Codeberg에서 사용할 수 있습니다. 자체 호스팅 인스턴스에서는 토큰을 사용합니다. |
| **{{ "Per-PR REST" | supportLabel }}** / **{{ "Batched GraphQL" | supportLabel }}** | GitComet은 검사 요약을 풀 리퀘스트마다 하나씩 가져오거나, 여러 풀 리퀘스트에 대해 한 번의 쿼리로 가져옵니다. |
| **{{ "Run ID" | supportLabel }}** / **{{ "Run lookup" | supportLabel }}** / **{{ "Server dependent" | supportLabel }}** | GitHub 워크플로를 시작하면 GitComet은 반환된 ID로 실행을 열거나 새 실행을 조회합니다. ‘서버에 따라 다름’은 두 가지 응답을 모두 처리한다는 뜻입니다. 버전이 감지되지 않은 GHES는 수동 입력을 25개까지 허용하는 것으로 가정합니다. |
| **{{ "No inputs" | supportLabel }}** / **{{ "YAML only" | supportLabel }}** / **{{ "Project upload" | supportLabel }}** | Bitbucket Cloud의 **Run again**에는 입력이 비어 있다고 확인된 이전 파이프라인이 필요합니다. Azure에서는 YAML 파이프라인을 앱에서 시작하고, 클래식 파이프라인은 웹사이트에서 엽니다. GitLab은 프로젝트 업로드에 대해 Markdown 참조를 반환합니다. |
| **{{ "Needs REST 7.1" | supportLabel }}** | GitComet은 REST 7.1 요청을 보냅니다. Microsoft의 목록에는 Azure DevOps Server 2022가 REST 7.0, Server 2022.1이 7.1로 되어 있습니다. [Microsoft의 API 버전 표](https://learn.microsoft.com/en-us/rest/api/azure/devops/#api-and-tfs-version-mapping) |

## 호스팅 서비스의 최소 버전

{% include "forge-support/versions.njk" %}

## 테스트가 다루는 범위

이 표는 데스크톱 앱의 작업을 설명합니다. 어댑터 테스트는 제품과 버전별로 어떤 작업을 제공한다고 알리는지 확인합니다. 다른 테스트는 지원되지 않는 쓰기를 클라이언트가 보내기 전에 막는지 확인합니다. 이런 확인만으로는 공급업체가 어떤 엔드포인트를 구현하는지 알 수 없습니다.

- **GitHub.com.** 실제 데스크톱 앱 세션으로 토큰 연결과 저장소 승인을 확인했습니다. 실제 저장소 테스트로 풀 리퀘스트 읽기, 초안과 준비 완료 상태 전환, 브랜치 업데이트, 병합을 확인했습니다. Pro 1.0.5의 CI는 병합 대기열 요청 두 가지도 GitHub의 GraphQL 스키마와 대조합니다. Pro 1.0.4는 대기열에서 나갈 때 잘못된 입력을 보냅니다. 이 릴리스에서 대기열에서 나가려면 GitHub에서 풀 리퀘스트를 여십시오. [GitHub의 대기열 제거 입력](https://docs.github.com/en/graphql/reference/pulls#dequeuepullrequestinput)
- **데이터 상주를 사용하는 GitHub Enterprise Cloud (GHE.com).** 체험용 엔터프라이즈에서 세분화된 토큰과 비공개 저장소를 사용한 실제 데스크톱 앱 세션으로 토큰 연결, 저장소 승인, 풀 리퀘스트와 이슈와 Actions 목록, 풀 리퀘스트 열기, 그리고 이슈의 생성, 의견, 레이블 지정, 담당자 지정, 닫기, 다시 열기를 확인했습니다. 데스크톱 앱의 테스트는 이 세션들의 기록을 재생합니다. 풀 리퀘스트 쓰기, 워크플로 실행, 로그, 아티팩트는 그곳에서 시험하지 않았으며, 해당 셀은 GitHub.com을 따릅니다. 세분화된 토큰으로는 어떤 GitHub 호스트에서도 풀 리퀘스트의 검사 실행을 읽을 수 없습니다. [토큰 권한](../forge-connections/github/#token-permissions)
- **GitHub Enterprise Server.** 릴리스별 테스트로 REST 요청과 GraphQL을 GitHub가 공개한 3.18, 3.19, 3.20, 3.21, 3.22, 3.23.0-rc.1 스키마와 대조했습니다. 테스트는 승인된 비공개 풀 리퀘스트 읽기를 포함해 선택한 작업을 다룹니다. 테스트는 모의 서버를 상대로 실행했습니다. 버전 3.6과 버전이 감지되지 않은 설치에는 고정 데이터 기반 테스트가 있습니다. 예를 들어 GitHub 문서에는 GHES 3.20의 병합 대기열이 설명되어 있지만, GitComet은 그 버전에서 대기열 조작 기능을 제공하지 않습니다. [GHES 3.20 병합 대기열](https://docs.github.com/en/enterprise-server@3.20/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue)
- **Gitea와 Forgejo.** CI는 Gitea 1.25.0, 1.26.0, 1.27.1과 Forgejo 17.0.2를 상대로 데스크톱 어댑터를 실행합니다. 저장소 찾기, 승인된 비공개 풀 리퀘스트 읽기, 그리고 별도로 다시 읽어 확인하는 이슈 쓰기를 검사합니다. Gitea에서는 1.25.0의 스레드 해결 오류와 더 새로운 두 릴리스의 상태 변경 두 가지도 검사합니다. API를 직접 호출하는 테스트로 표시된 아홉 개 버전 모두에서 풀 리퀘스트 반응을 추가하고 제거했지만, 데스크톱 앱에는 반응 기능이 없습니다. [Gitea API](https://docs.gitea.com/api/1.27/) · [Forgejo API](https://forgejo.org/docs/latest/user/api/usage/)
- **GitLab과 Azure DevOps.** CI는 GitLab 어댑터의 프로젝트 조회, 병합 요청 목록, 파이프라인 작업 목록을 GitLab 19.5.1 스키마와 대조합니다. API를 직접 호출하는 별도 테스트로 GitLab 자체 관리형과 Azure DevOps Services에서 빌드 아티팩트를 다운로드했습니다. GitComet은 두 곳 모두에서 자체 아티팩트 다운로드를 제공하지 않습니다. 실제 GitLab 서버는 릴리스를 공개하지 않았습니다. Azure DevOps Server의 요구 사항은 데스크톱 앱의 요청과 Microsoft의 버전 표를 바탕으로 합니다. [GitLab 작업 아티팩트 API](https://docs.gitlab.com/api/job_artifacts/#download-job-artifacts-by-job-id) · [Azure 빌드 아티팩트 API](https://learn.microsoft.com/en-us/rest/api/azure/devops/build/artifacts/list?view=azure-devops-rest-7.1)
- **Bitbucket.** CI는 저장소 조회, 풀 리퀘스트 목록, 버전이 지정된 풀 리퀘스트 편집을 Data Center 8.18 및 10.2 스키마와 대조합니다. 별도의 모의 테스트로 Cloud의 풀 리퀘스트 목록을 검사했고, 데스크톱 앱이 제공하지 않는 Data Center 10.2 저장소 생성 요청이 받아들여지는 것을 확인했습니다. 실제 Cloud 저장소에서는 사용 중단된 이슈 트래커가 HTTP 410을 반환했고, 저장소 세부 정보는 200을 반환했습니다. [Cloud 이슈 트래커 사용 중단](https://developer.atlassian.com/cloud/bitbucket/changelog/#CHANGE-3401) · [Data Center 10.2 OpenAPI](https://dac-static.atlassian.com/server/bitbucket/10.2.swagger.v3.json)

나머지 셀은 데스크톱 앱의 구현과 버전 확인을 설명합니다. 테스트는 선택한 요청, 고정 데이터, 실제 설치를 다룹니다. 모든 작업과 릴리스에 대해 공급업체의 지원이나 거부를 입증하지는 않습니다.

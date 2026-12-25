---
title: "Explore"
description: "GitComet Pro의 Explore 작업 공간에서 저장소의 승인된 리모트에 있는 풀 리퀘스트를 둘러보고, 거르고, 만들고, 병합하고, 이슈를 처리하고, 워크플로 실행을 시작하고 지켜보고 다시 실행합니다."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 5
reviewedVersion: "1.1.0"
origin: ai
---

Explore는 열린 저장소와 관련해 호스팅 서비스에서 일어나는 일, 즉 풀 리퀘스트, 이슈, 워크플로 실행을 보여 줍니다. History와 Review 옆의 **Explore** 탭으로 엽니다.

Explore를 사용하려면 저장소가 있는 서비스에 대한 [호스팅 서비스 연결](../forge-connections/)이 필요하고, 저장소가 이 기기에서 승인되어 있어야 합니다. 그전까지 Explore에는 해결용 버튼과 함께 **Repository approval required**가 표시됩니다.

표시되는 작업은 데스크톱 앱 빌드와 호스팅 서비스 버전에 따라 다릅니다. 이전 버전의 GitHub Enterprise Server와 서비스별 기능은 [호스팅 서비스 지원 표](../forge-support-matrix/)를 참고하십시오.

## 개요

Explore를 열면 **Overview**가 나타나 저장소의 승인된 모든 리모트에 있는 열린 풀 리퀘스트, 이슈, 실행을 보여 줍니다. 사이드바에는 **Overview**, 그다음에 **Pull requests**, **Issues**, **Actions**가 각각의 개수와 함께 나열됩니다. GitLab에서는 **Merge requests**와 **Pipelines**로 표시됩니다.

- 사이드바의 **Remotes**는 모든 목록을 **All remotes**에서 리모트 하나로 좁힙니다.
- **Saved groups**에는 **Opened by me**나 **Review requested**처럼 자주 쓰는 필터가 보관됩니다. 그룹은 이 저장소와 계정에 대해 이 기기에 저장됩니다.
- 머리글의 **New**로 풀 리퀘스트나 이슈를 만듭니다.

행을 선택하면 **Details** 패널에서 미리 볼 수 있습니다. 전체 페이지를 보려면 **Open**을 선택하거나 `Enter`를 누르십시오. 뒤로와 앞으로는 Explore, Review, History를 오가며 열었던 목록, 검색, 페이지를 이동합니다.

### 목록 검색과 필터

**Search** 또는 `/`는 목록에 불러온 행을 거릅니다. 명령 팔레트의 **Search forge**도 같은 필드로 이동합니다. 저장된 그룹에는 검색어를 포함할 수 있으며, 호스팅 서비스가 지원하면 서비스에서 직접 검색합니다.

풀 리퀘스트 목록의 머리글에는 **Open**, **Yours**, **Review requested**, **Drafts**, **Merged**, **Closed**가 있는 보기 메뉴가 있습니다. **Filters** 버튼은 불러온 행을 **Author**, **Label**, **Milestone**, **Reviews**, **Assignee**로 좁히고, **Clear filters**는 이를 해제합니다. 필터는 호스팅 서비스의 목록에 해당 정보가 있을 때만 나타납니다.

열 머리글을 클릭하면 불러온 행을 정렬합니다. 열 가장자리를 끌면 너비가 바뀌고, 가장자리를 두 번 클릭하면 초기화됩니다. **Status** 열은 전체 검사 중 통과한 검사 수로 시작합니다. 끝에 붙은 `+`는 결과가 더 도착하고 있다는 뜻입니다.

## 풀 리퀘스트

풀 리퀘스트 페이지에는 **Overview**, **Commits**, **Checks** 탭이 있습니다. 변경된 파일을 읽으려면 **Review**를 선택하십시오. 풀 리퀘스트가 [Review](../review/)에서 열립니다.

사용할 수 있는 풀 리퀘스트 작업은 호스팅 서비스, 권한, 풀 리퀘스트 상태에 따라 다릅니다.

- 의견 작성, 승인 또는 변경 요청
- 호스팅 서비스에서 병합. 필수 검사와 브랜치 규칙은 서비스에서 계속 적용합니다.
- **Mark pull request ready** 또는 **Convert pull request to draft**, **Close pull request** 또는 **Reopen pull request**, 그리고 **Edit**로 제목과 설명 편집
- 검색할 수 있는 목록에서 레이블 지정, 담당자 편집, 리뷰 요청
- **Check out**으로 풀 리퀘스트의 현재 리비전 체크아웃. 먼저 로컬 변경 사항을 커밋하거나 스태시에 넣으십시오.
- **Open on GitHub**(또는 사용하는 서비스 이름)로 브라우저에서 열기

GitHub에서는 팀에 리뷰를 요청할 수 있습니다. 토큰으로 팀을 읽을 수 있으면 **Load teams**가 팀 목록을 표시합니다. 그렇지 않으면 리뷰어 필드에 `@organization/team`을 입력하십시오.

### 풀 리퀘스트 만들기

**New** → **Create a pull request**를 선택하면 양식이 열립니다. GitLab에서는 **Create a merge request**로 표시됩니다.

1. **From**과 **Into** 아래에서 브랜치를 선택하십시오. 변경된 파일이 양식 아래에 나타나며, 하나를 선택하면 **Details**에 diff가 표시됩니다.
2. 브랜치나 최신 커밋이 아직 호스팅 서비스에 없으면 양식에서 **Push branch** 또는 **Push commits**를 선택하십시오.
3. 제목과 설명을 입력하십시오. 설명에는 **Write**와 **Preview** 탭, 서식 버튼, 저장소의 **Templates**가 있습니다.
4. **Open draft pull request** 또는 **Open pull request**를 선택하십시오. 버튼 옆의 메뉴로 **Draft**와 **Ready for review**를 전환합니다. 호스팅 서비스가 초안을 지원하면 초안이 기본값입니다.

AI를 켜면 요청 한 번으로 제목과 설명의 초안을 작성합니다. 비어 있는 필드만 채웁니다. 완성하지 않은 풀 리퀘스트는 열거나 버릴 때까지 사이드바의 **Draft** 아래에 남습니다.

### 병합 후

병합하면 호스팅 서비스가 병합을 확인할 때까지 대화 상자가 열려 있습니다. 병합이 대기 중이면 **Check again**으로 다시 병합하지 않고 결과를 확인합니다.

그런 다음 **Clean up leftovers?**에 풀 리퀘스트가 남긴 항목이 확인란과 함께 나열됩니다.

- 로컬 브랜치. 그 브랜치가 체크아웃되어 있으면 먼저 기준 브랜치로 전환하는 옵션이 있습니다.
- 원격 브랜치
- 연결된 worktree. worktree를 제거하면 무시된 파일을 포함해 폴더가 삭제됩니다.

**Delete leftovers**를 선택하거나, 모두 남겨 두려면 **Done**을 선택하십시오. 삭제한 개수나 삭제하지 못한 항목을 알림으로 알려 줍니다.

GitHub에서는 병합된 풀 리퀘스트에 **Delete branch**도 제공됩니다. 확인을 거쳐 호스팅 서비스에 있는 풀 리퀘스트의 브랜치를 삭제하고, 로컬 브랜치는 남겨 둡니다. 토큰에 **Contents: Read and write** 권한이 필요합니다.

## 이슈

GitHub, GitLab, Gitea, Forgejo에서는 **Issues** 섹션에 저장소의 이슈가 나열됩니다. 이슈를 열어 의견을 읽고 추가하거나, 편집하거나, 레이블과 담당자를 바꾸거나, 닫고 다시 열 수 있습니다. **Create issue**는 새 이슈를 만듭니다.

## 작업

**Actions**에는 실행 목록이, **Workflows** 아래에는 호스팅 서비스에서 사용할 수 있는 워크플로가 나열됩니다. 보기 메뉴에는 **All runs**, **In progress**, **Failed**, **Passed**, **Workflows**가 있습니다. 실행을 열면 연결이 지원하는 작업, 로그, 아티팩트를 볼 수 있습니다. 실행이 진행되는 동안 Explore는 끝날 때까지 지켜보며 화면을 새로 고칩니다.

끝난 작업은 처음 실패했거나 취소된 단계에서 열리고, 다른 단계는 선택하면 불러옵니다. **Full log**는 전체 작업을 표시합니다. 3.23 이전의 GitHub Enterprise Server에서는 Explore가 대신 전체 작업 로그를 불러옵니다.

호스팅 서비스에 따라 실행에 **Re-run**, **Re-run failed jobs**, **Re-run job**, **Cancel run**을 사용할 수 있고, 승인을 기다리는 실행에는 **Approve workflow**를 사용할 수 있습니다.

### 워크플로 실행 시작하기

1. **Workflows**에서 워크플로를 선택하고 **Run workflow**를 선택하십시오.
2. 실행할 브랜치나 태그를 선택하고 워크플로의 입력값을 채우십시오. 양식은 호스팅 서비스에서 그 참조에 있는 워크플로 파일의 입력 항목을 읽습니다. 서비스가 실행하는 것이 바로 그 파일이기 때문입니다.
3. 확인하십시오. 실행은 되돌릴 수 없으므로 GitComet Pro는 실행할 때마다 물어보며, 스스로 다시 시도하지 않습니다.

GitComet이 새 실행을 식별할 수 있으면 Explore가 그 실행을 선택하고 지켜봅니다. 실행 양식은 GitHub, GitLab, Gitea 1.25 이상, Forgejo 15 이상, Bitbucket Cloud, 그리고 YAML 파이프라인을 사용하는 Azure DevOps에서 사용할 수 있습니다. Bitbucket Data Center에서는 외부 CI 서비스로 빌드를 시작하십시오.

워크플로 파일이 다른 곳에서 포함하거나 가져오는 설정은 읽지 않으며, 양식에 그 사실이 표시됩니다.

## Explore가 할 수 있는 일은 토큰에 따라 다름

Explore는 호스팅 서비스 계정과 자격 증명이 허용하는 것 이상은 할 수 없습니다. 작업이 실패하거나 보이지 않으면 [호스팅 서비스 연결](../forge-connections/#forge-setup)에서 사용하는 서비스에 필요한 권한을 확인하십시오.

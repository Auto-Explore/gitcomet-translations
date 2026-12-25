---
title: "검사와 병합"
navTitle: "검사와 병합"
description: "Review에서 풀 리퀘스트의 검사와 주석을 읽은 다음, GitComet Pro의 Explore에서 병합, 업데이트, 자동 병합, 병합 대기열을 사용합니다."
section: pro-review
sectionTitle: "리뷰"
sectionOrder: 104
order: 5
reviewedVersion: "1.1.0"
origin: ai
---

Review에는 풀 리퀘스트의 검사가 통과했는지 표시됩니다. 병합은 풀 리퀘스트 작업이 있는 Explore에서 합니다.

## Review의 검사

**Evidence** 탭을 열거나 `E`를 누르십시오. **Checks**에는 각 검사가 **Passed**, **Failed**, **Running**, **Waiting** 중 하나로 표시됩니다. **Annotations**는 검사 주석을 파일과 줄별로 묶어 보여 주며, 검사를 선택하면 그 검사의 주석만 볼 수 있습니다.

검사는 특정 리비전에 속합니다. 이전 리비전을 읽고 있으면 Evidence에 검사가 호스팅 서비스의 최신 리비전에 대한 것이라고 표시됩니다. 풀 리퀘스트가 없는 브랜치와 worktree에는 검사가 없습니다.

## Explore에서 병합하기

작업 모음에서 Explore를 열고 **Pull requests**를 선택한 다음 풀 리퀘스트를 여십시오. 리뷰를 완료한 뒤에는 Review의 **Discussion** 탭에 있는 **Open pull request page**로도 이동할 수 있습니다. 제공되는 작업은 호스팅 서비스, 저장소 설정, 권한에 따라 다르며, 사용할 수 없는 작업은 도구 설명에 이유가 표시됩니다.

버전별 지원 내용은 [호스팅 서비스 지원 표](/gitcomet-pro/forge-support-matrix/)를 참고하십시오.

| 호스팅 서비스 | 병합 방식 | 추가 기능 |
| --- | --- | --- |
| GitHub | 병합, 스쿼시, 리베이스 | 자동 병합, github.com의 병합 대기열, 병합 또는 리베이스로 업데이트 |
| GitLab | 병합, 스쿼시 | 자동 병합, GitLab 17.11 이상의 병합 열차, 리베이스로 업데이트 |
| Azure DevOps | 병합, 스쿼시, 리베이스 | 자동 완료 |
| Bitbucket Cloud | 병합, 스쿼시 | |
| Bitbucket Data Center | 병합, 스쿼시, 리베이스 | |
| Gitea와 Forgejo | 병합, 스쿼시, 리베이스 | 병합 또는 리베이스로 업데이트 |

GitHub 저장소가 병합 대기열을 사용하면 **Join merge queue**와 **Leave merge queue**가 나타납니다. **Enable auto-merge**(Azure DevOps에서는 **Enable auto-complete**)는 요구 사항이 충족되면 풀 리퀘스트를 병합합니다.

## 병합 후 정리하기

병합이 끝나면 **Clean up leftovers?**에 풀 리퀘스트가 남긴 로컬 브랜치, 원격 브랜치, 연결된 worktree가 나열됩니다. 삭제할 항목을 선택하십시오. [병합 후](/gitcomet-pro/explore/#after-a-merge)를 참고하십시오.

## Actions와 실행

Explore → **Actions**에는 저장소의 CI 실행이 나열됩니다. 호스팅 서비스가 지원하면 작업 로그를 읽고 **Re-run**, **Re-run failed jobs**, **Cancel run**을 사용할 수 있습니다. 끝난 작업은 처음 실패한 단계에서 열리고, 다른 단계는 선택하면 로드됩니다.

## 충돌

충돌이 있는 풀 리퀘스트는 Review의 제목 영역에 **Conflicts**가 표시됩니다. **Resolve merge**는 풀 리퀘스트의 브랜치가 있는 로컬 worktree를 선택하거나 추가하고 그 안에 base를 병합하므로, 그곳에서 GitComet의 병합 도구로 충돌을 해결할 수 있습니다. 직접 푸시할 때까지 아무것도 푸시되지 않습니다. 병합 도구는 [Diff 및 병합 도구](/diff-and-merge-tools/)에서, **Resolve using AI**는 [전송되는 내용과 AI 끄기](/pro/ai/)에서 설명합니다.

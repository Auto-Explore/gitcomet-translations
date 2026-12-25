---
title: "리뷰"
description: "GitComet Pro에서 풀 리퀘스트, 브랜치, 커밋하지 않은 작업을 파일별로 리뷰합니다. 받은 편지함은 기다리고 있는 항목을 보여 주고, 표시는 읽은 내용을 기억하며, Finish review는 결정을 게시합니다."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 6
reviewedVersion: "1.1.0"
origin: ai
---

Review에서는 GitComet 자체의 파일 목록과 diff 보기에서 변경 사항을 파일별로 읽을 수 있고, 읽은 내용이 기억됩니다. History 옆의 **Review** 탭으로 엽니다.

Review는 로컬 Git 저장소에서 변경 사항을 읽습니다. 리뷰는 아무것도 스테이징하거나 커밋하거나 병합하지 않습니다.

## 리뷰 받은 편지함

Review를 열면 이 저장소에서 리뷰할 수 있는 모든 것이 받은 편지함에 표시됩니다. 사이드바의 **Inbox** 그룹으로 목록을 거릅니다.

| 필터 | 표시 내용 |
| --- | --- |
| **Everything** | 아래의 모든 행. |
| **Your turn** | 리뷰를 요청받은 풀 리퀘스트, 새 커밋이 추가된 내 리뷰, 그리고 검사 실패나 변경 요청 등으로 내가 처리해야 하는 내 풀 리퀘스트. |
| **In progress** | 시작한 리뷰, 내 초안 풀 리퀘스트, 로컬 작업. 로컬 작업은 기준 브랜치보다 앞선 브랜치, 작업 폴더, 연결된 worktree입니다. |
| **Waiting on others** | 그 밖의 모든 열린 풀 리퀘스트. |

풀 리퀘스트는 [호스팅 서비스 연결](../forge-connections/)이 있는, 이 저장소의 승인된 모든 리모트에서 가져옵니다. 리모트 하나만 표시하려면 **All remotes** 대신 그 리모트를 선택하십시오. 병합된 풀 리퀘스트는 표시되지 않습니다.

**Search reviews** 또는 `/`로 목록을 거릅니다. 목록 머리글에 있는 두 아이콘 버튼은 목록을 **Needs attention** 또는 **Changed since review**로 좁힙니다. 읽은 뒤에 풀 리퀘스트나 브랜치가 더 진행된 행은 **Status** 열에 **New commits**가 표시됩니다.

행을 선택하면 **Details** 패널에서 미리 볼 수 있습니다. 그런 다음 **Start review** 또는 **Resume review**를 선택하거나 `Enter`를 누르십시오.

### 다른 항목의 리뷰 시작하기

사이드바의 **Start a review** 아래에서 다음을 선택할 수 있습니다.

- **Working tree**는 `HEAD`를 기준으로 스테이징한 변경, 스테이징하지 않은 변경, 추적하지 않는 변경을 리뷰합니다.
- **A branch or range**는 원하는 base와 head를 비교합니다. 비교는 풀 리퀘스트와 마찬가지로 head가 base에서 갈라진 지점부터 시작합니다.
- **PR by number** 또는 `Cmd+K` / `Ctrl+K`는 목록에 불러오지 않은 풀 리퀘스트를 엽니다. GitLab에서는 **MR by number**로 표시됩니다.

## 파일 읽고 표시하기

파일을 선택하면 diff가 표시됩니다. 다 읽은 파일은 검토함으로 표시하십시오. 표시는 읽은 내용을 기록합니다. 나중에 파일이 바뀌면 **Changed since review**가 표시되고 다시 검토해야 합니다.

diff 도구 모음에서 **Scroll through all files**를 켜면 Review가 모든 파일을 스크롤되는 하나의 보기에 표시합니다. 각 파일 머리글에 있는 확인란으로 그 자리에서 표시할 수 있고, `R`을 누르면 스크롤하지 않고 현재 파일을 표시합니다.

diff 아래쪽 표시줄에서 **Auto-mark**를 켜면 파일의 모든 변경 사항을 지나간 뒤에 파일이 검토함으로 표시됩니다. Global Settings → **Code Review** → **Automatically mark viewed files reviewed**에서 Auto-mark를 처음부터 켤지 설정합니다.

GitHub에서는 본 것으로 표시한 파일이 풀 리퀘스트에도 동기화됩니다. 다른 호스팅 서비스에서는 표시가 이 기기에만 남습니다.

읽는 동안 작성자가 푸시하면 새 리비전이 있다는 배너가 나타납니다. **Advance**를 선택할 때까지는 열어 둔 리비전을 계속 읽으며, 바뀌지 않은 파일의 표시는 그대로 이어집니다.

| 키 | 작업 |
| --- | --- |
| `J` | 다음 파일 |
| `K` | 이전 파일 |
| `R` | 파일의 검토 표시 전환 |
| `U` | 파일을 검토하지 않음으로 표시 |
| `C` | 선택한 줄에 의견 달기 |
| `E` | 검사 보기 |
| `Esc` | 받은 편지함으로 돌아가기 |
| `?` | 이 키 표시 |

같은 작업이 명령 팔레트의 **Review:** 아래에도 있습니다. 받은 편지함에서는 `Up` / `Down` 또는 `K` / `J`로 행을 이동하고, `Home` / `End`로 첫 번째 행이나 마지막 행으로 갑니다.

## 세부 정보 탭

열려 있는 리뷰의 **Details** 패널에는 다음 탭이 있습니다.

- **Context**: 변경의 내용과 읽기 시작할 곳, 관련 파일, 선택한 파일의 소유자.
- **Evidence**: 풀 리퀘스트의 **Checks**와 그 주석.
- **Impact**: 새 호출, 호출하는 코드, 관련 테스트처럼 선택한 파일의 주변 코드.
- **Hotspots**: 변경된 코드가 최근 얼마나 자주 바뀌었는지.
- **Discussion**: 풀 리퀘스트의 의견 스레드. 의견에 답글을 달고, 해결하고, 편집하고, 삭제할 수 있으며, 선택한 줄에 직접 의견을 추가할 수 있습니다. 해당 줄이 바뀐 의견에는 **Outdated**가 표시됩니다.
- **Activity**: 알림처럼 호스팅 서비스가 풀 리퀘스트에 제공하는 추가 작업.

## 리뷰 완료하기

**Finish review**를 선택하십시오. 마지막 파일을 직접 표시해도 열립니다. GitComet Pro는 아직 검토하지 않은 파일 수, 열려 있는 스레드 수, 게시할 초안 의견 수를 보여 줍니다. **Comment**, **Approve**, **Request changes** 중 하나를 선택한 다음 **Finish review**를 선택하면 리뷰와 초안 의견이 호스팅 서비스에 게시됩니다.

**Exit review**는 판정 없이 리뷰를 끝내고 아무것도 게시하지 않습니다.

브랜치, 범위, 커밋하지 않은 작업에는 게시할 것이 없으므로 버튼이 **Record decision**으로 표시되고 결정은 이 기기에 남습니다.

완료하면 **You approved this**처럼 리뷰의 결과가 **Discussion**에 표시되고, **Open pull request page**를 통해 [Explore](../explore/)에서 이어서 작업할 수 있습니다.

## AI로 리뷰하기

풀 리퀘스트의 **Report** 탭에는 AI 보고서가 있습니다. 선택한 코딩 에이전트가 풀 리퀘스트를 리뷰하고, 관리자 모델이 그 답변을 모아 발견 사항으로 정리합니다. [AI 리뷰 보고서](../ai-features/#ai-review-reports)를 참고하십시오.

## 스택형 풀 리퀘스트

풀 리퀘스트가 스택의 일부이면 Review에 관련 풀 리퀘스트가 표시되고 **Rebase stack**, **Merge bottom PR**, **Open next PR** 같은 스택 관리 작업이 제공됩니다.

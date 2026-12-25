---
title: "리뷰 받은 편지함"
navTitle: "리뷰"
description: "GitComet Pro에서 Review를 열어 나를 기다리는 풀 리퀘스트, 시작한 리뷰, 리뷰할 수 있는 로컬 브랜치와 worktree를 확인합니다."
section: pro-review
sectionTitle: "리뷰"
sectionOrder: 104
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

Review는 저장소의 작업 모음에서 History 옆에 있는 보기입니다. 열면 리뷰 받은 편지함이 나타나며, 이 저장소에서 리뷰할 수 있는 모든 것이 모여 있습니다.

## 받은 편지함에 표시되는 내용

사이드바의 **Inbox** 그룹으로 목록을 필터링합니다.

- **Your turn**: 내 리뷰가 요청된 풀 리퀘스트, 새 커밋이 생긴 내 리뷰, 그리고 검사 실패나 변경 요청 등으로 내 조치가 필요한 내 풀 리퀘스트.
- **In progress**: 시작한 리뷰, 내 초안 풀 리퀘스트, 로컬 작업. 로컬 작업은 기준 브랜치보다 앞선 각 브랜치, 작업 폴더, 연결된 각 worktree입니다.
- **Waiting on others**: 그 밖의 열려 있는 모든 풀 리퀘스트.
- **Everything**: 위의 모든 항목.

풀 리퀘스트는 이 저장소의 승인된 모든 리모트에서 가져옵니다. 따라서 받은 편지함에 표시하려면 [호스팅 서비스 연결](/pro/forge-connections/)과 [승인된 저장소](/pro/forge-connections/approve-repositories/)가 필요합니다. 리모트 하나만 표시하려면 **All remotes** 대신 그 리모트를 선택하십시오.

각 행에는 **Status**, **Checks**, **Last activity**가 표시됩니다. 읽은 뒤에 풀 리퀘스트나 브랜치가 더 진행된 리뷰에는 **New commits**가 표시됩니다. `/`를 누르면 목록을 검색할 수 있습니다.

리뷰할 것이 없으면 받은 편지함에 **Nothing new to review**가 표시됩니다.

## 리뷰 열기

행을 선택하면 세부 정보 패널에서 미리 볼 수 있습니다. **Start review**를 선택하거나, 이미 시작한 리뷰라면 **Resume review**를 선택하거나, `Enter`를 누르십시오.

## 목록에 없는 항목 리뷰하기

사이드바의 **Start a review** 아래에서 다음을 선택할 수 있습니다.

- **Working tree**는 `HEAD`와 비교하여 스테이징한 변경, 스테이징하지 않은 변경, 추적되지 않은 변경을 리뷰합니다.
- **A branch or range**는 선택한 base와 head를 비교합니다. 풀 리퀘스트와 마찬가지로 head가 base에서 갈라진 지점부터 비교합니다.
- **PR by number** 또는 `Cmd+K` / `Ctrl+K`는 목록에 로드되지 않은 풀 리퀘스트를 엽니다.

## 호스팅 서비스 없이 리뷰하기

브랜치, worktree, 범위도 풀 리퀘스트와 같은 방식으로 리뷰합니다. 파일을 표시하고, 메모를 쓰고, 마지막에 결정을 내립니다. 호스팅 서비스가 없으면 의견은 기기에 메모로 보관되고, **Record decision**은 읽은 내용과 함께 결정을 저장합니다. 어디에도 전송되지 않습니다.

## 다음 단계

- [풀 리퀘스트 리뷰하기](/pro/review/review-a-pull-request/)
- [의견, 초안, 스레드](/pro/review/comments/)
- [승인 또는 변경 요청](/pro/review/verdicts/)
- [검사와 병합](/pro/review/checks-and-merging/)

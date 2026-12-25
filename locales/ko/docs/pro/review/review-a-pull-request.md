---
title: "풀 리퀘스트 리뷰하기"
navTitle: "풀 리퀘스트 리뷰하기"
description: "GitComet Pro에서 풀 리퀘스트의 변경된 파일을 읽고, 검토함으로 표시하고, Context, Evidence, Discussion, Activity 탭을 사용하는 방법입니다."
section: pro-review
sectionTitle: "리뷰"
sectionOrder: 104
order: 2
reviewedVersion: "1.1.0"
origin: ai
---

[리뷰 받은 편지함](/pro/review/)에서 풀 리퀘스트를 선택하고 **Start review**를 선택하십시오. Explore의 풀 리퀘스트 페이지에서 **Review** 버튼으로 열 수도 있습니다.

GitComet은 풀 리퀘스트를 로컬 Git에서 읽습니다. 저장소에 풀 리퀘스트의 head 커밋이 이미 있으면 바로 열리고, 없으면 GitComet이 그 커밋 하나만 먼저 가져옵니다. 호스팅 서비스는 풀 리퀘스트의 세부 정보, 본 파일, 토론을 제공할 뿐 파일 내용은 제공하지 않습니다.

## 화면 구성

- 제목 영역에는 제목, **Draft**, **Merged**, **Closed** 같은 상태, 해당하는 경우 **Conflicts** 표시, 주요 작업, 비교 대상이 표시됩니다. **Finish review**와 [AI 리뷰 보고서](/gitcomet-pro/ai-features/#ai-review-reports)를 위한 **Report** 탭도 제목 영역에 있습니다.
- 사이드바의 **Changed files** 탭에는 파일과 함께 각 파일의 검토 표시와 의견 수가 나열됩니다. 목록 머리글에서 그룹화하고 정렬할 수 있습니다.
- diff에는 선택한 파일이 인라인이나 나란히 보기로 표시되며, GitComet의 다른 diff와 같습니다. diff 도구 모음에서 **Scroll through all files**를 켜면 모든 파일을 하나의 스크롤 화면에서 읽을 수 있습니다.
- 세부 정보 탭에는 **Context**(설명과 코드 소유자), **Evidence**(검사와 주석), **Discussion**(스레드와 초안), **Activity**(누가 언제 무엇을 했는지)가 있습니다. **Impact**와 **Hotspots**도 여기에 있습니다.

**Open locally**는 풀 리퀘스트의 브랜치를 체크아웃한 worktree를 열어 빌드하고 실행할 수 있게 합니다. 그 브랜치를 가진 worktree가 없으면 버튼이 **Open as worktree**로 바뀌고 새로 추가합니다.

## 파일을 검토함으로 표시하기

diff 아래쪽 표시줄에서 **Mark reviewed**를 선택하거나 `R`을 누르십시오. 파일을 하나씩 볼 때는 다음 파일이 열립니다. 모든 파일을 스크롤할 때는 각 파일 머리글에 확인란이 있고, 표시해도 보던 위치에 그대로 머뭅니다.

diff 아래쪽 표시줄에서 **Auto-mark**를 켜면 파일의 모든 변경 사항을 지나간 뒤에 파일이 검토함으로 표시됩니다.

표시는 파일 이름만이 아니라 읽은 내용을 기록합니다. 리베이스 뒤나 다른 브랜치에 같은 내용이 나타나면 검토한 상태로 유지됩니다.

표시한 뒤에 파일이 바뀌면 표시가 **Changed since review**로 바뀝니다. 변경 사항을 읽고 **Mark reviewed again**을 선택하십시오.

GitHub에서는 표시가 풀 리퀘스트의 **Viewed** 확인란과 백그라운드에서 동기화되므로 github.com에 보이는 것과 일치합니다. 다른 호스팅 서비스에서는 표시가 기기에 보관됩니다.

## 키보드 단축키

Review에 포커스가 있고 텍스트 필드에는 포커스가 없을 때 작동합니다. Review에서 `?`를 누르면 볼 수 있습니다.

| 키 | 작업 |
| --- | --- |
| `J` | 다음 파일 |
| `K` | 이전 파일 |
| `R` | 파일의 검토 표시 전환 |
| `U` | 파일을 검토하지 않음으로 표시 |
| `C` | 선택한 줄에 의견 달기 |
| `E` | 검사 보기 |
| `Esc` | 받은 편지함으로 돌아가기 |

## 최신 리비전

읽는 동안 작성자가 푸시하면 더 새로운 리비전이 있다는 배너가 나타나고, GitComet은 열어 둔 리비전을 계속 표시합니다. 표시, 초안, 판정은 읽고 있는 리비전에 적용됩니다. 새 리비전으로 이동하려면 **Advance**를 선택하십시오. 바뀌지 않은 파일의 표시는 그대로 이어집니다. **Later**를 선택하면 배너가 **Newer revision waiting** 표시로 남습니다.

## 다음 단계

[의견, 초안, 스레드](/pro/review/comments/).

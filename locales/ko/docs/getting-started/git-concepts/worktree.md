---
title: "Worktree"
reviewedVersion: "0.4.0"
description: "Git worktree가 무엇인지, 저장소 히스토리나 스테이징 영역과 어떻게 다른지, GitComet에서 연결된 worktree를 별도의 탭으로 여는 방법을 알아봅니다."
section: Getting Started
sectionTitle: "시작하기"
sectionOrder: 3
order: 6
origin: ai
---

Worktree(워크트리), 즉 작업 폴더는 체크아웃한 [저장소](../repository/)의 파일이 현재 디스크에 놓여 있는 모습입니다.

간단히 말하면 지금 편집기에서 보고 편집할 수 있는 프로젝트 버전입니다.

## Worktree에 속하는 것

Worktree에는 다음이 포함됩니다.

- 이미 저장소에 속한 파일.
- 만들었지만 아직 커밋하지 않은 새 파일.
- 로컬에서 수정하거나 삭제한 파일.

저장소 폴더를 열면 그 worktree를 보게 됩니다. 파일에 입력하거나, 파일을 저장하거나, 이름을 바꾸거나, 무언가를 삭제하면 그 변경은 먼저 worktree에서 일어납니다.

## Worktree와 저장소 히스토리 비교

디스크의 파일과 Git에 저장된 히스토리를 구분하면 이해하기 쉽습니다.

저장소에는 커밋 히스토리와 Git 데이터가 들어 있습니다. Worktree는 그 저장소에서 현재 체크아웃한 파일에, 마지막 커밋 이후의 로컬 편집 내용을 더한 것입니다.

즉 다음과 같습니다.

- Worktree에는 끝나지 않은 변경 사항이 있을 수 있습니다.
- 저장소 히스토리에는 저장된 커밋이 있습니다.
- 파일을 변경해도 Git 히스토리가 바로 바뀌지는 않습니다.

편집 내용을 스테이징하고 커밋하기 전까지는 로컬 worktree의 변경 사항일 뿐입니다.

## Worktree와 스테이징 영역의 관계

Worktree와 [스테이징 영역](../staging-area/)은 밀접한 관계가 있지만 같은 것은 아닙니다.

Worktree에는 디스크에서 변경한 모든 것이 있습니다. 스테이징 영역에는 다음 커밋을 위해 선택한 변경 사항만 있습니다.

예를 들면 다음과 같습니다.

```text
Worktree
  file-a.txt   modified
  file-b.txt   modified
  file-c.txt   modified
       |
       | stage file-b.txt
       v
Staging area
  file-b.txt   staged

Still only in worktree
  file-a.txt   unstaged
  file-c.txt   unstaged
```

이렇게 나뉘어 있기 때문에 Git은 현재 작업의 일부만으로 커밋을 만들 수 있습니다.

## 깨끗한 worktree가 중요한 이유

**깨끗한 worktree**는 커밋하지 않은 로컬 변경 사항이 없다는 뜻입니다.

Worktree가 깨끗하면 일부 Git 동작이 더 안전하거나 간단해지기 때문에 중요합니다. 예를 들어 Git이 로컬 편집 내용을 덮어쓰거나 다른 작업에 섞을 걱정이 없으면 브랜치를 전환하거나, 리베이스하거나, 변경 사항을 pull하기가 더 쉽습니다.

## GitComet의 worktree

GitComet에서 파일이 바뀌었을 때 보통 가장 먼저 눈에 띄는 것이 worktree입니다.

GitComet은 다음을 보여 줍니다.

- Worktree에서 변경된 파일.
- 아직 스테이징하지 않은 변경 사항.
- 커밋하려고 이미 스테이징한 변경 사항.
- Worktree를 스테이징한 상태나 커밋된 상태와 비교하는 diff.

## 연결된 worktree

Git은 연결된 worktree도 추가로 지원합니다. 같은 저장소 히스토리를 공유하는 별도의 체크아웃 디렉터리입니다. 각각 체크아웃한 브랜치, 파일, 스테이징 영역을 따로 가집니다. 기능 브랜치를 열어 둔 채 다른 폴더에서 다른 브랜치를 리뷰하거나 고칠 수 있습니다.

GitComet은 사이드바의 **Worktrees** 섹션에 이를 표시하고, GitComet 밖에서 worktree가 추가되거나 제거되면 목록을 업데이트합니다. Worktree의 상황에 맞는 메뉴에서 **Open in new tab**, 파일 관리자에서 여는 **Open folder location**, **Open in code editor**, **Copy worktree path**, **Remove worktree**를 사용할 수 있습니다. 추가하려면 **Worktrees** 머리글 메뉴를 열고 **Add worktree**를 선택합니다.

**Worktrees** 머리글의 **Sort** 아이콘은 목록을 기본값인 **Git order**나 **Last activity**, **Branch**, **Folder** 순으로 정렬합니다. 이 선택은 모든 저장소와 창에 적용됩니다.

로컬 또는 원격 브랜치를 마우스 오른쪽 버튼으로 클릭하고 **Open in new worktree**를 선택하면 그 브랜치가 선택된 상태로 만들기 대화 상자가 열립니다. 이미 다른 곳에 체크아웃된 브랜치에는 대신 **Open worktree**가 표시됩니다. 새 worktree는 만든 뒤 탭에서 열립니다. GitComet은 현재 체크아웃 옆에, 그 이름과 브랜치 이름을 딴 폴더를 제안합니다.

만들기 대화 상자에서 **Create new branch**는 기본으로 켜져 있습니다. 기존 브랜치를 체크아웃하려면 끄십시오. GitComet은 브랜치 이름을 확인하고, 선택한 내용이 분리된 HEAD로 시작하게 되면 경고합니다. 원격 브랜치의 상황에 맞는 메뉴에서 로컬 브랜치를 만들면 추적이 설정됩니다. 시작 리비전에서 새 기능 브랜치를 만들 때는 그 리비전이 자동으로 업스트림이 되지 않습니다.

Worktree를 제거해도 로컬 브랜치는 기본으로 유지됩니다. 브랜치도 제거하려는 경우에만 제거 대화 상자에서 **Also delete local branch**를 선택하십시오. 체크아웃을 제거하기 전에 커밋하지 않은 작업을 검토하십시오.

커밋하지 않은 변경 사항이 있는 등의 이유로 Git이 worktree 제거를 거부하면, **Delete worktree anyway?**라는 제목의 알림에 강제 실행 명령이 표시되고 **Delete anyway**와 **Cancel**을 선택할 수 있습니다. 제거가 진행되는 동안 창을 닫거나 종료하면 GitComet은 진행 중인 작업을 보여 주고 중단하기 전에 묻습니다.

GitComet은 연결된 worktree와 창 사이에서 저장소 환경 설정을 공유합니다. 히스토리 모드, 사이드바의 고정 항목과 접은 섹션, 숨김·무시 파일 표시 여부, 변경된 파일 정렬이 해당합니다. 한 worktree에서 이 설정을 바꾸면 같은 저장소의 다른 열린 화면도 업데이트됩니다. 브랜치, 파일, 스테이징 영역은 여전히 worktree마다 따로 있습니다.

### Worktree 탭 그룹

각 창은 한 저장소에서 열려 있는 worktree들을 [저장소 이름](/getting-started/#name-a-repository)이 표시된 머리글 아래에 묶습니다. 그룹의 각 탭에는 해당 브랜치가 표시됩니다. 열린 체크아웃이 하나뿐인 저장소는 일반 탭을 그대로 사용합니다.

- 머리글을 클릭하면 그룹을 접거나 펼칠 수 있고, 끌면 그룹 전체를 옮길 수 있습니다.
- 머리글을 마우스 오른쪽 버튼으로 클릭하거나 머리글에 포커스가 있을 때 `Shift+F10`을 누르면 **Rename group**과 **Close group**을 사용할 수 있습니다. 그룹 이름은 그 작업 공간에만 적용됩니다.
- 하위 모듈의 탭에는 육각형 배지가 있으며 상위 worktree 옆에 놓입니다.

그룹 없이 탭을 표시하려면 Global Settings → **Appearance** → **Group worktree tabs**를 끄십시오.

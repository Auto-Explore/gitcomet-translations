---
title: "시작하기"
description: "GitComet에서 저장소를 열거나 복제하고, 변경 사항을 검토하고, 첫 커밋을 스테이징하고, 리모트와 동기화합니다. Git, 사용자 정보, 작업 공간을 설정합니다."
section: Getting Started
sectionTitle: "시작하기"
sectionOrder: 3
order: 1
origin: ai
---

[GitComet을 설치](/installation/)한 뒤 저장소를 열고 검토, 스테이징, 커밋 과정을 한 번 진행해 보십시오.

## Git과 사용자 정보 확인

GitComet에는 Git 2.53 이상이 필요합니다. macOS에서는 `Cmd+,`, Windows와 Linux에서는 `Ctrl+,`로 Global Settings를 열고 **Executables**를 선택하면 감지된 버전과 경로를 볼 수 있습니다. 원하는 Git이 앱의 `PATH`에 없다면 사용자 지정 실행 파일을 선택하십시오.

Git은 설정된 이름과 이메일을 커밋에 사용합니다. 아직 설정하지 않았다면 저장소 안에서 다음 명령을 실행해 그 저장소에 맞게 설정하십시오.

```bash
git config user.name "Your Name"
git config user.email "you@example.com"
```

모든 저장소에서 같은 사용자 정보를 기본으로 쓰려면 대신 `git config --global`을 사용하십시오.

## 저장소 열기 또는 복제

- **기존 저장소 열기:** `Cmd+O` 또는 `Ctrl+O`를 누르고 폴더를 선택합니다. 저장소 폴더를 GitComet으로 드래그해도 됩니다.
- **원격 저장소 복제:** **Clone repository**를 선택한 다음 원격 URL과 대상 위치를 입력합니다. 복제 대화 상자에 진행 상황이 표시되며 취소할 수 있습니다.
- **새 저장소 만들기:** **Initialize repository**를 선택하거나, [init](/getting-started/git-concepts/init/) 안내를 따른 뒤 GitComet에서 폴더를 엽니다.

**Open repository**, **Clone repository**, **Initialize repository**는 앱 메뉴와 저장소 탭 뒤의 **+** 메뉴에 있습니다. 명령 팔레트(`Cmd+P` 또는 `Ctrl+P`)에서도 사용할 수 있습니다.

터미널에서 `gitcomet` 명령을 쓸 수 있다면 저장소를 바로 열 수 있습니다.

```bash
gitcomet /path/to/repo
```

Linux와 macOS에서는 GitComet 창이 열리면 명령이 끝나고, 터미널을 닫아도 앱은 계속 실행됩니다. 로그 출력을 보거나 창이 닫힐 때까지 스크립트를 기다리게 하는 등 GitComet을 터미널에 연결해 두려면 `--foreground`를 전달하거나 `GITCOMET_FOREGROUND=1`을 설정하십시오.

```bash
gitcomet --foreground /path/to/repo
```

`git difftool`과 `git mergetool` 세션은 항상 도구 창이 닫힐 때까지 기다립니다.

GitComet은 저장소를 탭으로 엽니다. `Cmd+Shift+O` 또는 `Ctrl+Shift+O`로 열려 있거나 최근에 닫은 저장소를 찾습니다. 목록에는 가장 최근 저장소 150개가 남습니다.

## 작업 공간과 창

작업 공간은 한 창에 있는 저장소를 묶습니다. `Cmd+N` 또는 `Ctrl+N`으로 새 창을 열고 그 안에서 저장소를 엽니다. Global Settings → **Workspaces**에서 저장된 작업 공간과 이름, 색, 테마 재정의를 관리할 수 있습니다.

작업 공간은 그 안에서 저장소를 열면 저장됩니다. 이름, 제목 표시줄 색 또는 테마를 지정하면 마지막 저장소를 닫은 뒤에도 유지됩니다.

`Cmd+Shift+R` 또는 `Ctrl+Shift+R`을 눌러 저장된 작업 공간을 엽니다. 빈 창에서는 그 자리에서 열리고, 그렇지 않으면 GitComet이 작업 공간의 전용 창으로 전환하거나 새로 엽니다. 탭을 정리하려면 저장소 탭을 마우스 오른쪽 버튼으로 클릭하고 **Move**를 연 다음 **Move to new window** 또는 이름이 있는 작업 공간을 선택하십시오.

같은 저장소의 열린 worktree는 창마다 하나의 [탭 그룹](/getting-started/git-concepts/worktree/#worktree-tab-groups)을 공유합니다.

작업 공간은 GitComet에서 프로젝트를 묶는 단위입니다. [연결된 worktree](/getting-started/git-concepts/worktree/#linked-worktrees)는 별도로 체크아웃된 Git 작업 폴더이며, 다른 저장소처럼 작업 공간 탭에서 열 수 있습니다.

## 저장소 이름 지정

GitComet은 저장소를 폴더 이름으로 표시합니다. 다른 이름으로 표시하려면 앱 메뉴에서 **Repository Settings**를 선택하거나, 저장소 탭을 마우스 오른쪽 버튼으로 클릭하고 **Repository Settings**를 선택하십시오. **Repository name**을 입력하고 **Save**를 선택합니다. 필드를 비우고 저장하면 폴더 이름으로 돌아갑니다.

이 이름은 Home, 저장소 선택기, 탭 그룹 머리글에 표시되며, 해당 복제본의 모든 작업 공간과 연결된 worktree가 함께 사용합니다. GitComet은 이름을 사용자의 컴퓨터에 저장합니다. 폴더, Git 설정, 리모트는 그대로 유지됩니다. [저장소 설정 안내](https://github.com/Auto-Explore/GitComet/blob/main/docs/repository-settings.md)를 참고하십시오.

## 화면 구성 살펴보기

| 영역 | 용도 |
| --- | --- |
| 저장소 탭 | 다른 앱을 열지 않고 프로젝트를 전환합니다. |
| 사이드바 | 브랜치, 리모트, 태그, worktree, 하위 모듈, 스태시, 파일을 탐색하거나 한 파일의 히스토리를 따라갑니다. |
| History | 커밋을 선택해 메시지와 변경된 파일을 확인합니다. |
| 작업 중인 파일과 스테이징된 파일 | 현재 편집 내용을 검토하고 다음 커밋에 넣을 것을 고릅니다. |
| Diff 패널 | 변경 사항을 읽고, 선택한 부분을 스테이징하고, 파일을 편집하거나 충돌을 해결합니다. |
| 터미널 | 그래픽 화면과 함께 저장소에서 셸 명령을 실행합니다. |
| 문서 | 최근 파일이나 개별 파일을 엽니다. 저장소 밖의 파일도 열 수 있습니다. |

사이드바의 **Tags** 섹션에서 태그를 선택하면 History에 해당 커밋이 표시됩니다. 태그를 마우스 오른쪽 버튼으로 클릭하고 **Focus**를 선택하면 [그 태그에서 도달할 수 있는 히스토리](/getting-started/git-concepts/history-and-head/#filter-and-inspect-history)가 표시됩니다.

사이드바 행을 클릭하면 그 아래에 세부 정보와 작업이 열리고, 마우스를 올리면 나타나는 **⋮** 버튼으로 메뉴를 열 수도 있습니다. 각 섹션 머리글의 메뉴에는 **Add worktree**, **Add branch**, **Add remote**, **Stash changes**처럼 항목을 추가하는 작업이 있습니다. Global Settings → **Sidebar**에서 각 섹션을 표시하거나 숨기고 순서를 정할 수 있으며, **Reset order**로 기본 순서를 복원합니다.

**Back**과 **Forward**는 저장소 탭, 화면, 열었던 커밋을 아우르는 창별 시간순 기록을 따라 이동합니다. 두 버튼 중 하나를 길게 누르거나 마우스 오른쪽 버튼으로 클릭하면 돌아갈 수 있는 위치가 나열됩니다.

명령 팔레트는 **Create Branch**, **Fetch All**, **Reload Repository**, **Open Global Settings** 같은 작업도 제공합니다. 파일, 커밋, 브랜치의 상황에 맞는 메뉴에는 선택한 항목에 대한 작업이 표시됩니다.

## 첫 커밋 만들기

1. 평소 쓰는 편집기에서 파일을 편집하거나, GitComet에서 작업 폴더의 파일을 열고 macOS에서는 `Option+E`, Windows와 Linux에서는 `Alt+E`를 눌러 내장 편집기로 들어갑니다. 편집기가 열려 있는 동안 `Cmd+S` 또는 `Ctrl+S`로 저장합니다.
2. 작업 중인 파일 목록에서 변경된 파일을 선택하고 diff를 검토합니다.
3. 파일을 스테이징하거나, diff 여백을 사용해 함께 묶일 부분이나 줄만 스테이징합니다. 작업 폴더 diff에서 `Space`를 누르면 현재 파일을 스테이징하거나 스테이징을 취소하고 인접한 파일로 넘어갑니다.
4. 스테이징된 diff를 검토합니다. Git이 커밋할 내용이 바로 이것입니다. 이후에 스테이징하지 않은 편집은 커밋에 들어가지 않습니다.
5. **Summary**를 입력하고, 변경 사항에 설명이 필요하면 **Description**도 입력합니다. **Commit**을 선택하거나, 커밋을 바로 공개하려면 **Commit & Push**를 선택합니다. 메시지 입력란에 포커스가 있고 버튼이 활성화되어 있으면 `Cmd+Enter` 또는 `Ctrl+Enter`는 **Commit**을, `Cmd+Shift+Enter` 또는 `Ctrl+Shift+Enter`는 **Commit & Push**를 실행합니다. pre-commit 훅이 거부하는 등의 이유로 커밋에 실패하면 GitComet이 메시지를 보존하므로, 문제를 고친 뒤 다시 커밋할 수 있습니다.

### 커밋 메시지 작성

커밋 상자에는 **Summary**와 **Description** 두 필드가 있습니다. Summary에서 `Tab`이나 `Enter`를 누르면 Description으로 이동하고, Description에서 `Shift+Tab`을 누르면 돌아갑니다. Summary에 여러 줄을 붙여 넣으면 첫 줄은 Summary에, 나머지는 Description 맨 위에 들어갑니다.

필드 아래에는 **Ln 1, Col 12**처럼 커서 위치가 표시됩니다. Summary는 경고 열(기본값 50)을 넘으면 색이 바뀌고, Description은 줄 길이 제한(기본값 72)을 넘으면 색이 바뀝니다. Description에 입력한 글은 줄 길이 제한에서 줄바꿈되며, 붙여 넣은 글은 그대로 유지됩니다. Global Settings → **Change tracking**에서 두 열과 **Wrap commit descriptions as you type**를 설정합니다.

메시지 아래의 **Author**에는 Git이 커밋에 기록할 이름과 이메일이 표시됩니다. **Set user.name and user.email to commit**은 커밋에 사용할 사용자 정보가 Git에 없다는 뜻입니다. [Git과 사용자 정보 확인](#check-git-and-your-identity)을 참고하십시오.

### 커밋 수정과 훅 건너뛰기

커밋 메시지 아래의 두 확인란은 버튼의 동작을 바꿉니다.

- **Amend previous commit**은 마지막 커밋을 스테이징된 변경 사항과 새 메시지로 바꿉니다. 두 필드에는 마지막 커밋의 메시지가 채워지고, 이 옵션을 끄면 입력하던 내용이 돌아옵니다. 버튼은 **Amend**와 **Amend & Push**로 바뀝니다. 이미 리모트에 있는 커밋을 수정했다면 lease를 사용한 강제 푸시를 명시적으로 해야 합니다.
- **Skip hooks**는 `git commit --no-verify`처럼 저장소의 `pre-commit`과 `commit-msg` 훅을 실행하지 않고 커밋합니다. `prepare-commit-msg`와 `post-commit` 같은 다른 훅은 그대로 실행됩니다. 이때 **Commit & Push**는 `pre-push` 훅도 건너뜁니다. 버튼에는 **Commit without Hooks**나 **Amend & Push without Hooks**처럼 선택한 내용이 표시됩니다.

**Skip hooks**는 끌 때까지 같은 창의 이후 커밋에도 유지됩니다. 저장되지는 않으므로 새 창은 항상 훅을 실행합니다. 도구 모음의 **Push**는 항상 훅을 실행합니다.

Git LFS는 `pre-push` 훅에서 파일 내용을 업로드합니다. **Commit & Push**가 이 훅을 건너뛰고 공개할 커밋에 LFS 파일이 있으면, GitComet이 푸시하기 전에 직접 `git lfs push`를 실행합니다. LFS 내용이 없으면 리모트가 제공할 수 없는 파일이 담긴 커밋을 공개하는 대신 푸시를 중단합니다.

부분 스테이징, 비교, 미리보기, blame은 [변경 사항 검토](/getting-started/reviewing-changes/)를 참고하십시오.

## 리모트와 동기화

**Fetch**는 원격 히스토리를 내려받아 들어올 변경 사항을 검토할 수 있게 합니다. **Pull**은 원격 변경 사항을 현재 브랜치에 통합하며, GitComet은 병합, 리베이스, 정방향 진행 방식을 제공합니다. **Push**는 로컬 커밋을 설정된 리모트에 공개합니다.

GitComet은 기존 Git 인증 설정을 사용하며, 자격 증명, SSH 암호, 호스트 확인 요청을 앱 안에서 표시할 수 있습니다. SSH 리모트는 [SSH 키](/getting-started/ssh-keys/)를, 이 작업들의 차이는 [가져오기, pull, 푸시](/getting-started/git-concepts/fetch-pull-and-push/)를 참고하십시오.

## 이 섹션의 내용

- [변경 사항 검토](/getting-started/reviewing-changes/)
- [Git 기초](/getting-started/git-concepts/)
- [SSH 키](/getting-started/ssh-keys/)
- [Git 호스팅 서비스용 SSH 키](/getting-started/ssh-keys-for-git-hosts/)
- [병합 중단 또는 되돌리기](/getting-started/undoing-a-merge/)

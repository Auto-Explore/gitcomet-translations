---
title: "Diff 및 병합 도구"
description: "GitComet을 화면 없이 또는 GUI로 실행하는 독립된 Git difftool이나 mergetool로 사용하는 방법을 설명합니다. Git 연동을 설정하고, 파일을 비교하고, 충돌을 대화형으로 해결합니다."
section: Diff and Merge Tools
sectionTitle: "Diff 및 병합 도구"
sectionOrder: 4
order: 1
origin: ai
---

## Git difftool / mergetool로 사용하기

GitComet은 `git difftool`과 `git mergetool`이 호출하는 독립된 diff 및 병합 도구로 사용할 수 있습니다.

명령줄 작업 흐름을 위한 **화면 없는** 모드와 대화형 창을 여는 **GUI** 모드를 모두 지원합니다. 저장소 브라우저 안에서 바로 충돌을 해결할 수도 있습니다.

## 대화형 충돌 해결

1. 저장소에서 충돌이 있는 파일을 선택하거나, 아래 설정을 마친 다음 `git mergetool --gui`를 실행합니다.
2. 줄에 맞춰 정렬된 입력과 편집할 수 있는 출력을 검토합니다. 3방향 보기에서 **Base**는 공통 조상, **Ours**는 로컬 입력, **Theirs**는 들어오는 입력입니다. 리베이스 중에는 창 레이블을 주의 깊게 확인하십시오. Git의 ours/theirs 역할은 리베이스 작업에 따라 정해집니다.
3. GitComet은 파일을 열 때 같은 편집과 그 밖의 신뢰도가 높은 경우를 자동으로 해결합니다. 상태 요약에는 전체 블록 수, 자동으로 해결된 블록 수, 해결되지 않은 블록 수가 표시됩니다.
4. `Shift+F2`와 `Shift+F3`으로 해결되지 않은 충돌을 차례로 확인합니다. 한쪽 입력을 선택하거나, 둘 다 유지하거나, 결과를 편집합니다. **Both**는 내 쪽 다음에 상대 쪽을 이어 붙이므로 결과의 순서를 확인하십시오.
5. 저장소 브라우저에서 **Save & stage**를 선택하면 해결한 파일을 쓰고 Git에서 해결된 것으로 표시합니다. **Save**는 스테이징하지 않고 결과만 씁니다. 독립된 mergetool에서는 **Save & close**로 병합 결과를 쓰고 종료합니다.
6. 충돌이 있는 파일을 모두 해결한 다음, 중단된 병합, 리베이스 또는 커밋 빼오기를 계속합니다.

출력에 해결되지 않은 충돌이 남아 있는 동안에는 저장 동작을 사용할 수 없습니다. 키보드 선택은 보기에 따라 다릅니다.

| 보기 | 선택 키 | 숫자 선택 |
| --- | --- | --- |
| 3방향 | `A` Base, `B` Ours, `C` Theirs, `D` Both | `Cmd+1` / `Ctrl+1` Base, `Cmd+2` / `Ctrl+2` Ours, `Cmd+3` / `Ctrl+3` Theirs |
| 2방향 | `A` Local, `B` Remote, `C` Both | `Cmd+1` / `Ctrl+1` Local, `Cmd+2` / `Ctrl+2` Remote, `Cmd+3` / `Ctrl+3` Both |

숫자 선택은 KDiff3와 같으며 결과를 편집하는 동안에도 작동합니다. `Cmd+Shift+2` / `Ctrl+Shift+2`처럼 `Shift`를 더하면 해당 입력을 파일의 모든 충돌에 적용합니다. `U`는 활성 충돌을 다시 해결되지 않은 상태로 되돌립니다. 크게 옮겨진 부분을 수동으로 맞춰야 하면 해당하는 소스 줄을 선택하고 `Cmd+Y` / `Ctrl+Y`를 누릅니다. 수동 맞춤은 `Cmd+Shift+Y` / `Ctrl+Shift+Y`로 지웁니다. 이동과 포커스 규칙은 [키보드 단축키](/keyboard-shortcuts/)를 참고하십시오.

해결 화면 옆의 좁은 열은 표시 지도입니다. 전체 파일에서 충돌과 변경 사항이 있는 위치를 보여 주며, 클릭하면 해당 위치로 이동합니다.

다른 병합 도구에서 파일을 해결하려면 충돌이 있는 파일을 마우스 오른쪽 버튼으로 클릭하고 **Open in external merge tool**을 선택합니다. GitComet이 도구를 고르는 방식은 [다른 도구에서 diff 열기](/getting-started/reviewing-changes/#open-a-diff-in-another-tool)를 참고하십시오.

저장소 브라우저에서 병합을 포기하려면 저장소 작업 표시줄의 **MERGING** 옆에 있는 **Abort merge**를 선택하고 확인합니다. 그러면 해당 병합의 충돌 해결 작업이 버려집니다. 진행 중인 병합을 취소하거나 완료된 병합을 되돌리는 방법은 [병합 중단 또는 되돌리기](/getting-started/undoing-a-merge/)를 참고하십시오.

## 설정 / 제거

GitComet을 Git과 연동하는 권장 방법은 GitComet이 도구 항목을 대신 설정하게 하는 것입니다.

설치된 `gitcomet` 명령을 사용합니다. AppImage, 휴대용 압축 파일 또는 macOS 디스크 이미지를 직접 설치했다면 실행 파일의 전체 경로를 사용합니다.

```bash
# Configure Git globally to use GitComet for both difftool and mergetool
gitcomet setup

# Remove GitComet integration safely
gitcomet uninstall
```

전역 Git 설정이 아니라 현재 저장소에만 적용하려면 `--local`을 사용합니다.

변경 사항을 적용하기 전에 명령을 출력하려면 `--dry-run`을 사용합니다.

`setup`은 `guiDefault=auto`로 화면 없는 방식과 GUI 방식을 모두 등록합니다. 따라서 Git은 디스플레이를 사용할 수 있으면 GUI를 선택하고, 그렇지 않으면 화면 없는 방식을 사용합니다.

`setup`과 `uninstall`은 여러 번 실행해도 결과가 달라지지 않도록 만들어졌습니다.

`uninstall`은 애플리케이션이 아니라 Git 연동을 제거합니다. 설정할 때는 필요하면 공유 Git 설정을 백업합니다. 제거할 때는 설정이 관리하던 값이 그대로 남아 있는 경우에만 복원하며, 이후에 바꾼 설정은 유지합니다.

설정을 마친 다음 저장소 안에서 다음 명령을 실행합니다.

```bash
# Review unstaged changes in a window
git difftool --gui

# Review staged changes in a window
git difftool --gui --cached

# Resolve files left conflicted by a merge, rebase, or cherry-pick
git mergetool --gui
```

## difftool 모드

GitComet으로 파일의 두 버전을 비교할 때 difftool 모드를 사용합니다.

```bash
gitcomet difftool --local <path> --remote <path> [--path <display_name>] [--label-left <label>] [--label-right <label>]
```

Git이 GitComet을 difftool로 호출하면 GitComet은 대체 값으로 환경 변수 `LOCAL`과 `REMOTE`도 읽을 수 있습니다.

`--gui` 없이 difftool을 직접 호출하면 diff를 표준 출력에 표시합니다. 임의의 파일을 창에서 비교하려면 다음과 같이 합니다.

```bash
gitcomet difftool --gui --local before.txt --remote after.txt
```

이 창은 두 가지 diff 엔진을 모두 지원합니다. [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic)으로 바꾸려면 diff 도구 모음의 톱니바퀴 메뉴를 사용합니다. 디렉터리, 바이너리 파일, UTF-8이 아닌 파일, 심볼릭 링크, 너무 큰 파일은 패치 보기로 유지됩니다.

## mergetool 모드

GitComet으로 병합 충돌을 해결하여 병합 결과를 출력 파일에 쓸 때 mergetool 모드를 사용합니다.

```bash
gitcomet mergetool --local <path> --remote <path> --merged <path> [--base <path>] [--label-local <label>] [--label-remote <label>] [--label-base <label>]
```

Git이 호출하면 GitComet은 환경 변수 `LOCAL`, `REMOTE`, `MERGED`, `BASE`도 읽습니다.

양쪽에서 같은 파일을 추가한 충돌(add/add)에서는 `--base`가 선택 사항입니다.

명령줄에서 해결하는 대신 대화형 병합 창을 열려면 `--gui`를 추가합니다. 창에서 병합된 파일을 쓸 수 없으면 창이 열린 채로 **Retry**와 **Save As…**를 제공합니다. 심볼릭 링크는 출력 파일로 사용할 수 없습니다.

### 병합 옵션

| 옵션 | 효과 |
| --- | --- |
| `--conflict-style <STYLE>` | `merge`(기본값), `diff3` 또는 `zdiff3` |
| `--diff-algorithm <ALGORITHM>` | `myers`(기본값) 또는 `histogram` |
| `--marker-size <N>` | 충돌 표시의 너비입니다. 0보다 커야 합니다. 기본값은 `7`입니다 |

명시적으로 지정한 플래그가 우선합니다. 플래그가 없으면 GitComet은 Git 설정에서 `merge.conflictstyle`과 `diff.algorithm`을 읽고, 그것도 없으면 위의 기본값을 사용합니다.

## 자동 해결

`gitcomet mergetool --auto`는 창을 열지 않고 모든 충돌을 해결하려고 시도합니다. 처음에 3방향 병합을 한 다음 휴리스틱 단계를 차례로 실행합니다.

- **양쪽이 같은 변경 감지**: 양쪽이 같은 변경을 했으므로 어느 쪽이든 맞습니다
- **한쪽만 바뀐 변경 감지**: 한쪽은 여전히 기준과 같고 다른 쪽만 바뀌었습니다
- **공백만 다른 차이의 정규화**: 양쪽의 차이가 공백뿐입니다
- **더 작은 단위로 나누기**: 큰 충돌 블록을 줄 단위의 작은 조각으로 나누며, 각 조각은 대개 문제없이 병합됩니다

모든 충돌이 해결되면 GitComet은 충돌 없는 출력을 쓰고 **0으로 종료**합니다. 충돌이 하나라도 남으면 충돌 표시를 쓰고 **1로 종료**합니다. 이는 `git mergetool`이 이미 기대하는 규칙입니다. 따라서 종료 상태만으로 결과를 판단하는 스크립트와 CI에서도 이 플래그를 사용할 수 있습니다.

`--conflict-style diff3` 또는 `zdiff3`과 함께 사용하십시오. 휴리스틱은 양쪽을 공통 조상과 비교하므로, 파일에 기준 내용이 없으면 활용할 정보가 훨씬 적습니다.

`--auto-merge`는 Meld와 호환되는 별칭으로 사용할 수 있습니다.

대화형 창은 파일을 열 때 신뢰도가 높은 규칙을 적용하고, 공백만 다른 차이는 직접 결정하도록 남겨 둡니다. 명령줄의 `--auto` 모드는 공백 정규화도 사용하므로 의미 있는 들여쓰기 변경이 가려질 수 있습니다. 커밋하기 전에 출력을 검토하십시오. 들여쓰기에 민감한 언어에서는 특히 그렇습니다.

### 종료 상태

| 코드 | 의미 |
| --- | --- |
| `0` | 작업이 정상적으로 완료되었습니다. 병합인 경우 해결된 출력이 기록되었습니다. |
| `1` | 병합 충돌이 남아 있거나, 결과가 완성되지 않은 채 대화형 병합이 취소되었습니다. |
| `2` | 인수, 입출력 또는 내부 오류로 인해 완료하지 못했습니다. |

## 호환성

GitComet은 다음을 포함하여 KDiff3와 Meld 방식의 호출 형식을 지원합니다.

- `--L1`, `--L2`, `--L3`
- `-o`, `--output`, `--out`
- `--base`
- 위치 인수

따라서 GitComet은 기존 difftool 및 mergetool 설정에서 다른 도구를 그대로 대체할 수 있습니다.

## 함께 보기

- [GitComet 병합 도구](https://gitcomet.dev/merge-tool/): 충돌 해결 지원의 작동 방식과 3방향 보기에서 할 수 있는 일
- [GitComet과 KDiff3 비교](https://gitcomet.dev/compare/kdiff3/): 인수 수준의 호환성과 그대로 이어지는 항목

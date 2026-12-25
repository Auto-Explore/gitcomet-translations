---
title: "키보드 단축키"
reviewedVersion: "0.4.0"
description: "GitComet에서 사용할 수 있는 키보드 단축키를 정리했습니다. 이동, 스테이징, 커밋, diff, 충돌 해결에 쓰는 macOS, Windows, Linux 키를 찾아볼 수 있습니다."
section: Keyboard Shortcuts
sectionTitle: "키보드 단축키"
sectionOrder: 5
order: 1
origin: ai
---

`Cmd`와 `Option`은 macOS의 보조키이고, Windows와 Linux에서는 `Ctrl`과 `Alt`를 사용합니다. 단축키는 포커스 위치에 따라 달라집니다. 텍스트 입력란, 터미널, 파일 편집기, 충돌 출력에서는 각각의 편집 키가 그대로 유지됩니다. 상황에 맞는 메뉴와 명령 팔레트에는 사용할 수 있는 동작의 단축키가 표시됩니다.

macOS에서는 `Cmd+/`, Windows와 Linux에서는 `Ctrl+/`를 누르면 검색할 수 있는 키보드 단축키 요약표가 열립니다. 상태 표시줄에도 이를 여는 버튼이 있습니다.

## 앱

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 새 창 | `Cmd+N`, `Cmd+Shift+N` | `Ctrl+N`, `Ctrl+Shift+N` |
| 전역 설정 | `Cmd+,` | `Ctrl+,` |
| 명령 팔레트 | `Cmd+P`, `Cmd+Shift+P` | `Ctrl+P`, `Ctrl+Shift+P` |
| 키보드 단축키 요약표 | `Cmd+/` | `Ctrl+/` |
| 현재 보기에서 검색 | `Cmd+F` | `Ctrl+F` |
| 저장소 열기 | `Cmd+O` | `Ctrl+O` |
| 뒤로 / 앞으로 | `Option+Left`, `Option+Right` | `Alt+Left`, `Alt+Right` |
| 작업 공간 열기 | `Cmd+Shift+R` | `Ctrl+Shift+R` |
| 커밋, 브랜치, 태그 또는 리비전으로 이동 | `Cmd+G` | `Ctrl+G` |
| 저장소의 리모트를 브라우저에서 열기 | `Cmd+K` | `Ctrl+K` |
| 열려 있는 저장소와 최근에 닫은 저장소 | `Cmd+Shift+O`, `Option+Cmd+O`, `Cmd+Shift+A` | `Ctrl+Shift+O`, `Ctrl+Shift+A` |
| 활성 저장소를 외부 코드 편집기에서 열기 | `Cmd+Shift+E` | `Ctrl+Shift+E` |
| 열려 있는 파일을 GitComet의 Files 사이드바에서 찾아 보기 | `Cmd+Shift+L` | `Ctrl+Shift+L` |
| diff에 있는 파일의 파일 히스토리 탭 열기 | `Ctrl+H` | `Ctrl+H` |
| 활성 저장소 탭 닫기, 닫을 수 있는 저장소 탭이 없으면 창 닫기 | `Cmd+W` | `Ctrl+W` |
| 활성 창 닫기 | `Cmd+Shift+W` | `Ctrl+Shift+W` |
| 이전 저장소 탭 | `Cmd+PageUp`, `Cmd+{`, `Option+Cmd+Left` | `Ctrl+PageUp`, `Ctrl+Shift+Tab` |
| 다음 저장소 탭 | `Cmd+PageDown`, `Cmd+}`, `Option+Cmd+Right` | `Ctrl+PageDown`, `Ctrl+Tab` |
| UI 크게 | `Cmd++`, `Cmd+=` | `Ctrl++`, `Ctrl+=` |
| UI 작게 / 배율 초기화 | `Cmd+-`, `Cmd+0` | `Ctrl+-`, `Ctrl+0` |
| 전체 화면 전환 | `Ctrl+Cmd+F` | `F11` |
| 창 최소화 | `Cmd+M` | `-` |
| GitComet 숨기기 | `Cmd+H` | `-` |
| 다른 앱 숨기기 | `Option+Cmd+H` | `-` |
| 종료 | `Cmd+Q` | `Ctrl+Q` |

Windows와 Linux에서는 `Ctrl` + 스크롤로도 기본 창의 UI 배율이 바뀝니다. macOS에서는 키를 사용하십시오. `Cmd`를 누른 채 스크롤하면 내용이 스크롤됩니다.

## 저장소와 레이아웃

명령 팔레트와 같은 명령을 실행합니다. 터미널, 상황에 맞는 메뉴 또는 대화 상자에 포커스가 있는 동안에는 적용되지 않습니다.

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 저장소 다시 불러오기 | `Cmd+R`, `F5` | `Ctrl+R`, `F5` |
| 모두 가져오기 | `Cmd+Shift+F` | `Ctrl+Shift+F` |
| Pull | `Cmd+Option+Down` | `-` |
| 푸시 | `Cmd+Option+Up` | `-` |
| 변경 사항 커밋 | `Cmd+Option+Enter` | `Ctrl+Alt+Enter` |
| 모든 변경 사항 스테이징 | `Cmd+Option+S` | `Ctrl+Alt+S` |
| 모든 변경 사항의 스테이징 취소 | `Cmd+Option+U` | `Ctrl+Alt+U` |
| 브랜치 만들기 | `Cmd+Option+N` | `Ctrl+Alt+N` |
| 브랜치 체크아웃 | `Cmd+Option+C` | `Ctrl+Alt+C` |
| Git Flow: 다음 동작 | `Cmd+Option+F` | `Shift+Alt+F` |
| 변경 사항을 스태시에 넣기 | `Cmd+Shift+S` | `Ctrl+Shift+S` |
| 사이드바 전환 | `Cmd+B` | `Ctrl+B` |
| 세부 정보 패널 전환 | `Cmd+Option+B`, `Cmd+Shift+B` | `Ctrl+Alt+B`, `Ctrl+Shift+B` |
| 터미널 전환 | `Cmd+J` | `Ctrl+J`, `Ctrl+Shift+J` |
| 외부 터미널에서 열기 | `Cmd+Option+T` | `-` |

Windows에서 `AltGr`은 `Ctrl+Alt`로 애플리케이션에 전달됩니다. 폴란드어 자판의 `AltGr+S`처럼 사용 중인 자판 배열에서 문자를 입력하는 조합은 단축키를 실행하지 않고 해당 문자를 입력합니다.

## 검토 중 이동

히스토리, 변경된 파일 목록, diff 사이에서 포커스를 옮깁니다. [파일과 변경 사항 사이 이동](/getting-started/reviewing-changes/#move-through-files-and-changes)을 참고하십시오.

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 다음 / 이전 창 | `F6`, `Shift+F6` | `F6`, `Shift+F6` |
| 히스토리 목록에서 커밋의 파일로 포커스 이동 | `Enter` | `Enter` |
| 파일 목록에서 diff로 포커스 이동 | `Enter` | `Enter` |
| diff에서 파일 목록으로 돌아가기 | `Escape` | `Escape` |
| 파일 목록에서 히스토리로 돌아가기 | `Escape` | `Escape` |
| 파일 목록의 폴더나 그룹 펼치기 / 접기 | `Right`, `Left` 또는 `Enter` | `Right`, `Left` 또는 `Enter` |
| 포커스가 있는 파일 목록 필터링 | `Cmd+F` | `Ctrl+F` |
| 이전 / 다음 커밋 | `Option+Shift+Up`, `Option+Shift+Down` | `Alt+Shift+Up`, `Alt+Shift+Down` |
| 선택한 커밋이나 파일의 메뉴 열기 | `Shift+F10` | `Shift+F10` |

이전 또는 다음 커밋으로 이동해도 열려 있는 커밋 diff는 같은 파일에 머무릅니다. diff가 [외부 창](/getting-started/reviewing-changes/#place-the-diff-panel)에 있을 때 변경된 파일에서 `Enter`를 누르면 키보드 포커스가 그 창으로 이동하고, `Escape`를 누르면 기본 창으로 돌아갑니다.

## 입력란과 컨트롤 사이 이동

`Tab`을 누르면 텍스트 입력란, 버튼, 그 밖의 컨트롤을 차례로 지나 앞으로 이동합니다. `Shift+Tab`을 누르면 뒤로 이동합니다. 포커스는 창, 대화 상자 또는 팝오버 안에서 순환합니다. `Tab`은 탭 문자를 입력하지 않고 입력란 사이를 이동합니다. [커밋 상자](#commit-composer)에서는 Summary와 Description을 거친 다음 밖으로 나갑니다.

내장 터미널에서는 셸이 `Tab`을 자동 완성에 사용합니다. diff 파일 편집기, Documents 편집기, 충돌 출력 편집기에서는 텍스트를 편집할 수 있으면 `Tab`이 탭 문자를 삽입합니다. `Shift+Tab`은 이전 컨트롤로 이동합니다. 이 편집기의 텍스트가 읽기 전용이면 `Tab`은 다음 컨트롤로 이동합니다.

## 텍스트 입력란

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 표준 편집 단축키 | `Cmd+A`, `Cmd+C`, `Cmd+V`, `Cmd+X`, `Cmd+Z`, `Cmd+Shift+Z` | `Ctrl+A`, `Ctrl+C`, `Ctrl+V`, `Ctrl+X`, `Ctrl+Z`, `Ctrl+Shift+Z` |
| 문자 팔레트 | `Ctrl+Cmd+Space` | `-` |
| 이동 또는 선택 | `Arrows`, `Shift+Arrows` | `Arrows`, `Shift+Arrows` |
| 줄의 처음/끝으로 이동 | `Cmd+Left`, `Cmd+Right`, `Home`, `End` | `Home`, `End` |
| 줄의 처음/끝까지 선택 | `Cmd+Shift+Left`, `Cmd+Shift+Right`, `Shift+Home`, `Shift+End` | `Shift+Home`, `Shift+End` |
| 문서의 처음/끝으로 이동 | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 페이지 이동 | `PageUp`, `PageDown`, `Shift+PageUp`, `Shift+PageDown` | `PageUp`, `PageDown`, `Shift+PageUp`, `Shift+PageDown` |
| 단어 단위로 이동 | `Option+Left`, `Option+Right` | `Ctrl+Left`, `Ctrl+Right` |
| 단어 단위로 선택 | `Option+Shift+Left`, `Option+Shift+Right` | `Ctrl+Shift+Left`, `Ctrl+Shift+Right` |
| 왼쪽/오른쪽 단어 삭제 | `Option+Backspace`, `Option+Delete` | `Ctrl+Backspace`, `Ctrl+Delete` |
| 줄의 처음/끝까지 삭제 | `Cmd+Backspace`, `Cmd+Delete` | `Ctrl+Shift+Backspace`, `Ctrl+Shift+Delete` |
| 호환용 별칭 | 텍스트 입력란에서는 `Ctrl+A`, `Ctrl+C`, `Ctrl+V`, `Ctrl+X`도 작동하며, 다른 보조키를 쓰는 일부 단어 단위 단축키도 사용할 수 있습니다 | `-` |

## 커밋 작성란

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 스테이징한 변경 사항 커밋 | `Cmd+Enter` | `Ctrl+Enter` |
| 커밋하고 푸시 | `Cmd+Shift+Enter` | `Ctrl+Shift+Enter` |
| Summary에서 Description으로 | `Tab`, `Enter`, 마지막 행에서 `Down` | `Tab`, `Enter`, 마지막 행에서 `Down` |
| Description에서 Summary로 | `Shift+Tab`, 맨 앞에서 `Backspace`, 첫 행에서 `Up` | `Shift+Tab`, 맨 앞에서 `Backspace`, 첫 행에서 `Up` |

커밋 키는 커밋 메시지 입력란에 포커스가 있고 버튼이 활성화되어 있을 때만 적용됩니다. **Amend previous commit** 또는 **Skip hooks**가 켜져 있으면 버튼에 표시된 대로 같은 키가 커밋을 수정하거나 훅을 건너뜁니다.

## 커밋 메시지 편집기

**Commit details**에서 기존 커밋의 메시지를 편집할 때 적용됩니다. Summary와 Description 입력란 사이의 이동은 커밋 상자와 같습니다.

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 커밋 업데이트 | `Cmd+Enter` | `Ctrl+Enter` |
| 편집 취소 | `Escape` | `Escape` |

업데이트는 **Update commit**이 활성화되어 있을 때만 실행됩니다. 이미 업스트림에 있는 커밋이면 처음 누를 때 확인을 요청합니다. [커밋 메시지 편집](/getting-started/reviewing-changes/#edit-a-commit-message)을 참고하십시오.

## 내장 터미널

내장 터미널에 포커스가 있을 때 적용됩니다. `Ctrl+C`, `Ctrl+V`, `Ctrl+A`만 누르면 GitComet이 처리하지 않고 셸로 전달됩니다.

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 터미널 선택 영역 복사 | `Cmd+C` | `Ctrl+Shift+C` |
| 클립보드 텍스트 붙여넣기 | `Cmd+V` | `Ctrl+Shift+V` |
| 터미널 버퍼 전체 선택 | `Cmd+A` | `Ctrl+Shift+A` |
| 터미널 기록 스크롤 | `Shift+PageUp`, `Shift+PageDown`, `Shift+Home`, `Shift+End` | `Shift+PageUp`, `Shift+PageDown`, `Shift+Home`, `Shift+End` |
| 터미널 숨기기 | `Cmd+J` | `Ctrl+Shift+J` |
| 키보드 단축키 요약표 | `Cmd+/` | `Ctrl+Shift+/` |

Windows와 Linux에서는 터미널에 포커스가 있는 동안 `Ctrl+J`와 `Ctrl+/`가 셸로 전달됩니다.

## History

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 이전 / 다음 커밋 | `Up`, `Down` | `Up`, `Down` |
| 이전 / 다음 페이지 | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 첫 번째 / 마지막 커밋 | `Home`, `End` | `Home`, `End` |
| 커밋 찾기 | `Cmd+F` | `Ctrl+F` |
| 다음 일치 항목 | `Enter`, `F3` | `Enter`, `F3` |
| 이전 일치 항목 | `Shift+Enter`, `F2` | `Shift+Enter`, `F2` |
| 찾기 표시줄 닫기 | `Escape` | `Escape` |

행 이동은 히스토리 목록에 포커스가 있을 때 적용되며 선택한 커밋의 세부 정보를 표시합니다. 선택한 항목이 없으면 `PageUp` / `PageDown`이 첫 번째 커밋을 선택합니다.

히스토리 검색은 전체 히스토리에서 요약, 작성자, 그리고 16진수 문자가 네 자 이상인 일반 텍스트 SHA 앞부분과 일치하는 항목을 찾습니다. Match Case, Whole Word, Regex를 지원합니다. `Enter`와 `Shift+Enter`는 찾기 표시줄에 포커스가 있을 때 적용됩니다. [커밋 찾기](/getting-started/reviewing-changes/#find-a-commit)를 참고하십시오.

## 사이드바

사이드바의 Branches 목록에 포커스가 있을 때 적용됩니다.

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 이전 / 다음 머리글, 폴더 또는 항목 | `Up`, `Down` | `Up`, `Down` |
| 첫 번째 / 마지막 행 | `Home`, `End` | `Home`, `End` |
| 섹션이나 폴더 접기, 또는 항목의 세부 정보 표시 | `Space` | `Space` |
| 포커스가 있는 행 펼치기 / 접기 | `Right`, `Left` | `Right`, `Left` |
| 항목의 커밋을 히스토리에 표시 | `Enter` | `Enter` |

## 선택 창

선택 창의 검색 입력란에 포커스가 있을 때 적용됩니다. 독립된 선택 창, 명령 팔레트, Home 검색에서는 `Shift+Tab`과 `Tab`으로도 결과 사이를 이동합니다. **Create branch**, **Add worktree** 같은 대화 상자에서는 이 키로 입력란 사이를 이동합니다.

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 이전 / 다음 결과 | `Up`, `Down` | `Up`, `Down` |
| 첫 번째 / 마지막 결과 | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 이전 / 다음 페이지 | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 선택한 결과 열기 | `Enter` | `Enter` |
| 상황에 맞는 메뉴를 닫은 다음 선택 창 닫기 | `Escape` | `Escape` |

## 파일 히스토리 탭

사이드바의 파일 히스토리 탭에서 필터 입력란에 포커스가 있을 때 적용됩니다. 커밋을 선택하면 바로 기본 diff에 표시됩니다.

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 이전 / 다음 커밋 | `Up`, `Down` | `Up`, `Down` |
| 이전 / 다음 페이지 | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 첫 번째 / 마지막 커밋 | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 필터 지우기 | `Escape` | `Escape` |

macOS에서도 diff에서 `Ctrl+H`를 누르면 이 탭이 열립니다. `Cmd+H`는 애플리케이션을 숨깁니다. 이 단축키는 텍스트 입력란의 편집 키를 가로채지 않습니다. [파일 히스토리](/getting-started/reviewing-changes/#file-history)를 참고하십시오.

## 파일 탐색기

Files 사이드바에 포커스가 있을 때 적용되는 단축키입니다. 텍스트 편집기와 터미널은 각각의 편집 키를 유지합니다.

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 복사 / 잘라내기 / 붙여넣기 | `Cmd+C`, `Cmd+X`, `Cmd+V` | `Ctrl+C`, `Ctrl+X`, `Ctrl+V` |
| 이전에 복사한 파일을 여기로 이동 | `Option+Cmd+V` | 잘라낸 다음 붙여넣기 |
| 복제 | `Cmd+D` | `Ctrl+D` |
| 표시된 모든 항목 선택 | `Cmd+A` | `Ctrl+A` |
| 선택 이동 | `Up`, `Down`, `Home`, `End` | `Up`, `Down`, `Home`, `End` |
| 선택 확장 | `Shift` + 이동 키 | `Shift` + 이동 키 |
| 선택을 바꾸지 않고 포커스 이동 | `Cmd` + 이동 키 | `Ctrl` + 이동 키 |
| 폴더 펼치기 / 접기 또는 상위 폴더로 이동 | `Right`, `Left` | `Right`, `Left` |
| 이름 바꾸기 | `F2` | `F2` |
| 폴더 펼치기 또는 접기 | `Enter`, `Space` | `Enter`, `Space` |
| 포커스가 있는 파일 열기 | `Enter` | `Enter` |
| 파일 작업 실행 취소 / 다시 실행 | `Cmd+Z`, `Cmd+Shift+Z` | `Ctrl+Z`, `Ctrl+Shift+Z` 또는 `Ctrl+Y` |
| 휴지통으로 이동 / 영구 삭제 | `Delete`, `Shift+Delete` | `Delete`, `Shift+Delete` |
| 인라인 입력, 대기 중인 잘라내기 또는 전송 취소 | `Escape` | `Escape` |

영구 삭제는 되돌릴 수 없습니다. [파일과 문서 관리](/getting-started/reviewing-changes/#manage-files-and-documents)를 참고하십시오.

## Diff / 충돌

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| diff 검색 | `Cmd+F` | `Ctrl+F` |
| diff 검색에 줄바꿈 삽입 | `Shift+Enter` | `Shift+Enter` |
| 이전 / 다음 검색 일치 항목 | `F2`, `F3` | `F2`, `F3` |
| 검색 닫기, 파일 목록으로 돌아가기 또는 현재 diff 닫기 | `Escape` | `Escape` |
| 작업 중인 파일 가운데 이전 / 다음 파일 | `F1`, `F4` | `F1`, `F4` |
| diff가 열린 목록의 이전 / 다음 파일 | `Option+Up`, `Option+Down` | `Alt+Up`, `Alt+Down` |
| 이전 / 다음 변경 블록 | `Up`, `Down` | `Up`, `Down` |
| diff를 한 페이지씩 스크롤 | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 파일의 첫 번째 / 마지막 변경 블록 | `Home`, `End` | `Home`, `End` |
| 이전 변경 사항 | `F2`, `Shift+F7` | `F2`, `Shift+F7` |
| 다음 변경 사항 | `F3`, `F7` | `F3`, `F7` |
| 인라인 diff | `Option+I` | `Alt+I` |
| 분할 diff | `Option+S` | `Alt+S` |
| 공백 문자 표시 전환 | `Option+W` | `Alt+W` |
| 파일 편집기 열기 또는 종료 | `Option+E` | `Alt+E` |
| 파일 편집기가 열려 있는 동안 저장 | `Cmd+S` | `Ctrl+S` |
| 현재 파일 스테이징(스테이징하지 않은 diff) | `Cmd+S` | `Ctrl+S` |
| 현재 파일의 스테이징 취소(스테이징한 diff) | `Cmd+U` | `Ctrl+U` |
| 확인 후 현재 파일 버리기(스테이징하지 않은 diff) | `Cmd+U` | `Ctrl+U` |
| 선택한 파일의 스테이징 취소(스테이징한 목록) 또는 확인 후 버리기(스테이징하지 않은 목록) | `Delete`, `Backspace` | `Delete` |
| 현재 작업 폴더 파일을 스테이징하거나 스테이징을 취소하고 다음으로 이동 | `Space` | `Space` |
| 선택한 줄이나 테두리로 표시한 변경 블록 스테이징 | `S` | `S` |
| 선택한 줄이나 테두리로 표시한 변경 블록의 스테이징 취소(스테이징한 diff) 또는 버리기(스테이징하지 않은 diff) | `U` | `U` |
| 파일의 상대 경로 복사(작업 폴더 diff) | `Cmd+Shift+C` | `Ctrl+Shift+C` |
| 외부 코드 편집기에서 파일 열기 | `Cmd+E` | `Ctrl+E` |
| blame 전환 | `Option+B` | `Alt+B` |
| diff 텍스트 모두 선택 / 선택한 텍스트 복사 | `Cmd+A`, `Cmd+C` | `Ctrl+A`, `Ctrl+C` |
| 3방향 충돌의 선택 | `A` 기준, `B` 내 쪽(ours), `C` 상대 쪽(theirs), `D` 둘 다 | `A` 기준, `B` 내 쪽(ours), `C` 상대 쪽(theirs), `D` 둘 다 |
| 2방향 충돌의 선택 | `A` 로컬, `B` 리모트, `C` 둘 다 | `A` 로컬, `B` 리모트, `C` 둘 다 |
| 활성 충돌에 첫 번째, 두 번째 또는 세 번째 입력 선택 | `Cmd+1`, `Cmd+2`, `Cmd+3` | `Ctrl+1`, `Ctrl+2`, `Ctrl+3` |
| 모든 충돌에 첫 번째, 두 번째 또는 세 번째 입력 선택 | `Cmd+Shift+1`, `Cmd+Shift+2`, `Cmd+Shift+3` | `Ctrl+Shift+1`, `Ctrl+Shift+2`, `Ctrl+Shift+3` |
| 활성 충돌을 다시 해결되지 않은 상태로 되돌리기 | `U` | `U` |
| 이전 / 다음 해결되지 않은 충돌 | `Shift+F2`, `Shift+F3` | `Shift+F2`, `Shift+F3` |
| 첫 번째 / 마지막 차이(충돌 해결 화면) | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 선택한 줄을 수동으로 맞추기(충돌 해결 화면) | `Cmd+Y` | `Ctrl+Y` |
| 수동 맞춤 모두 지우기 | `Cmd+Shift+Y` | `Ctrl+Shift+Y` |

검색은 Match Case, Whole Word, Regex를 지원합니다. 검색이 열려 있는 동안 `F2` / `F3`은 변경 사항 대신 일치 항목 사이를 이동합니다. 렌더링된 Markdown 미리 보기에서는 렌더링된 텍스트를 검색하고, 현재 일치 항목이 들어 있는 접힌 섹션을 펼칩니다.

포커스가 있는 diff에서 `Up` / `Down`은 한 번에 변경 블록 하나씩 테두리로 표시하고, 첫 번째나 마지막 블록을 지나면 이전 또는 다음 파일로 이어집니다. `Option+Up` / `Alt+Up`과 `Option+Down` / `Alt+Down`은 옆의 파일로 바로 이동합니다. 커밋, 비교, 작업 폴더, 상태 목록에서 `Up` / `Down`, `PageUp` / `PageDown`, `Home` / `End`는 파일을 선택하며 첫 번째나 마지막 파일에서 멈춥니다.

`S`와 `U`는 선택한 줄에 적용되며, 선택한 줄이 없으면 테두리로 표시한 변경 블록에 적용됩니다. 스테이징하지 않은 diff에서 `U`는 묻지 않고 작업 폴더에서 해당 줄을 버립니다. 외부 편집기 단축키는 Global Settings에서 편집기를 설정하면 사용할 수 있습니다.

숫자 선택은 해결 화면의 열 순서를 따릅니다. 3방향 병합에서는 기준, 내 쪽, 상대 쪽이고, 2방향 병합에서는 로컬, 리모트, 둘 다입니다. 해결 결과 편집기에 포커스가 있는 동안에도 작동합니다.

파일 편집기가 열려 있는 동안 `Cmd+S` / `Ctrl+S`는 포커스가 어디에 있든 저장합니다. 편집기 밖에서는 이 단축키가 현재 파일을 스테이징합니다. 편집기나 검색란에 입력하는 동안에는 충돌 선택용 글자 하나만 눌러도 입력이 선택되지 않습니다. 해결 결과 편집기에 포커스가 있는 동안에도 `Shift+F2` / `Shift+F3`은 해결되지 않은 충돌 사이를 이동합니다. 첫 번째/마지막 차이 단축키는 이 편집기에서 커서 이동 키로 유지됩니다.

인라인/분할 전환과 `Space` 스테이징은 원본 파일 diff에 적용됩니다. 원본 diff 컨트롤을 사용하려면 렌더링된 미리 보기에서 소스 모드로 돌아가십시오.

스테이징한 파일 목록이나 스테이징하지 않은 파일 목록에 포커스가 있으면 `Space`는 선택한 파일 하나에도 적용되고 다음 파일로 이동합니다. 포커스는 목록에 남으므로 `Space`를 다시 누르면 다음 파일에 적용됩니다. `Up` / `Down`, `PageUp` / `PageDown`, `Home` / `End`는 목록의 파일을 차례로 이동하며 하나씩 diff에서 엽니다. 이 목록에서 `Cmd+A` / `Ctrl+A`는 모든 파일을 선택하고, `Cmd+S` / `Ctrl+S`는 선택한 파일을 스테이징하며, `Cmd+U` / `Ctrl+U`는 스테이징한 목록에서는 스테이징을 취소하고 스테이징하지 않은 목록에서는 확인 후 버립니다.

## 이미지와 다이어그램 미리 보기

이미지 diff와 이미지 충돌 미리 보기를 포함하여 이미지에 포커스가 있을 때 적용됩니다.

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 확대 / 축소 | `+`, `-` | `+`, `-` |
| 화면에 맞추기 | `0` 또는 두 번 클릭 | `0` 또는 두 번 클릭 |
| 실제 크기(100%) | `1` | `1` |
| 포인터를 중심으로 확대/축소 | `Cmd` + 스크롤 | `Ctrl` + 스크롤 |
| 화면 이동 | 끌기 또는 스크롤 | 끌기 또는 스크롤 |
| Swipe 구분선이나 Transparency 슬라이더에 포커스 두기 | `Tab` | `Tab` |
| 구분선이나 슬라이더 이동 | `Left`, `Right` | `Left`, `Right` |
| 구분선이나 슬라이더를 한쪽 끝으로 이동 | `Home`, `End` | `Home`, `End` |

Mermaid 다이어그램 위에서 `Cmd` + 스크롤 / `Ctrl` + 스크롤은 다이어그램을 확대/축소하고, 두 번 클릭하면 100%로 돌아갑니다. Windows와 Linux의 다른 곳에서는 `Ctrl` + 스크롤이 UI 배율을 바꾸지만, macOS의 `Cmd` + 스크롤은 바꾸지 않습니다. [이미지와 Markdown 미리 보기](/getting-started/reviewing-changes/#preview-images-and-markdown)를 참고하십시오.

## 상황에 맞는 메뉴

| 작업 | 모든 플랫폼 |
| --- | --- |
| 선택 이동 | `Up`, `Down`, `Tab`, `Shift+Tab` |
| 첫 번째 / 마지막 사용 가능 항목 | `Home`, `End` |
| 하위 메뉴 열기 | `Right`, `Enter`, `Space` |
| 상위 메뉴로 돌아가기 | `Left`, `Escape` |
| 선택한 항목 또는 첫 번째 사용 가능 항목 실행 | `Enter`, `Space` |
| 메뉴 닫기 | `Escape` |
| 레이블이 있는 항목 실행 | 항목 옆에 표시된 한 글자 단축키 |

히스토리 메뉴에서는 `Right`가 브랜치나 태그 그룹을 펼치고 `Left`가 접습니다. 커밋 메뉴에서는 하위 메뉴를 열지 않고도 `B`와 `I`로 일반 리베이스와 대화형 리베이스를, `M`과 `N`으로 기본 병합과 정방향 진행을 하지 않는 병합을 실행할 수 있습니다.

## Diff 전용 창

| 작업 | Mac | Windows/Linux |
| --- | --- | --- |
| 닫기 | `Cmd+W`, `Ctrl+W`, `Escape`, `Q` | `Ctrl+W`, `Escape`, `Q` |
| 이전 변경 사항 | `F2`, `Shift+F7` | `F2`, `Shift+F7` |
| 다음 변경 사항 | `F3`, `F7` | `F3`, `F7` |

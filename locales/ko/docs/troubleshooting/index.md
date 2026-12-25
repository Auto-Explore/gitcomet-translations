---
title: "문제 해결"
reviewedVersion: "0.3.3"
description: "GitComet 문제를 진단하고, 유용한 정보를 모으고, 문제를 보고하는 방법입니다. Git 설정, 시작 문제, 그래픽, 인증, 병합 충돌에 관한 도움말을 찾을 수 있습니다."
section: Troubleshooting
sectionTitle: "문제 해결"
sectionOrder: 7
order: 1
origin: ai
---

GitComet이 예상대로 동작하지 않을 때 이 섹션을 참고하십시오.

이 섹션의 내용:

- [비정상 종료 보고서](/troubleshooting/crash-reports/)

원하지 않은 병합을 했다면 [병합 중단 또는 되돌리기](/getting-started/undoing-a-merge/)를 참고하십시오.

## 먼저 확인할 사항

최신 버전에서 이미 해결된 문제인지 확인하십시오. [변경 기록](https://gitcomet.dev/changelog/)에는 모든 릴리스가 있고, [다운로드](https://gitcomet.dev/download/)에는 플랫폼별 설치 방법이 있습니다.

## Git이 없거나 버전이 너무 낮음

GitComet에는 Git 2.53 이상이 필요합니다. Global Settings → **Executables**에서 앱이 표시하는 버전과 경로를 확인하십시오. 데스크톱 앱의 환경은 터미널 환경과 다를 수 있습니다. Git 버전이 낮으면 업데이트 안내가 표시되고, 저장소 유지 관리처럼 최신 Git이 필요한 기능은 꺼집니다.

자동으로 찾게 하려면 **System PATH**를, Git을 직접 지정하려면 **Custom executable**을 선택하십시오. 실행 파일을 찾아 선택하거나 경로를 입력하고 **Use Path**를 선택하면 됩니다. GitComet이 Git을 사용할 수 없다는 화면을 열면 그 화면의 **Open Global Settings**로 경로를 바로잡으십시오.

## Linux에서 창이 열리지 않음

활성 상태인 Wayland 또는 X11 데스크톱 세션에서 GitComet을 시작하십시오. WSL에서는 WSLg를 사용하십시오. Wayland만 있는 세션에는 `WAYLAND_DISPLAY`와 `XDG_RUNTIME_DIR`이 모두 필요하고, X11에는 `DISPLAY`가 필요합니다.

기본 창이 열리지 않으면 GitComet의 오류 메시지에 근본 원인이 모두 표시됩니다. 보고할 때 전체 내용을 포함하십시오.

Debian이나 Ubuntu에서 직접 설치한 바이너리가 Fontconfig, XCB, XKB, Vulkan, EGL, Wayland 라이브러리가 없다고 표시하면 [Linux 설치 안내](/installation/linux/)에 나온 런타임 라이브러리를 설치하십시오. 안내에는 명령과 함께 AppImage를 실행할 수 없는 시스템을 위한 대안도 있습니다.

## `gitcomet` 실행 후 터미널에 출력이 없음

Linux와 macOS에서 터미널로 시작한 `gitcomet`은 창이 열리면 터미널에서 분리됩니다. 그래서 이후의 로그 출력은 터미널에 나타나지 않고 명령은 바로 끝납니다. 문제를 재현하는 동안 GitComet을 터미널에 연결해 두려면 `gitcomet --foreground`를 실행하거나 `GITCOMET_FOREGROUND=1`을 설정하십시오. 명령이 코드 2로 끝나면 GitComet이 창을 열기 전에 실패한 것이며, 오류는 터미널에 출력됩니다.

## Windows 그래픽 문제

시작할 때나 실행 중에 DirectX 12가 실패하면 GitComet은 스스로 DirectX 11로 전환하고 계속 사용합니다. 직접 선택하려면 Global Settings → **General** → **Graphics** → **Graphics renderer**를 열고 **DirectX 11 — compatibility**를 선택한 뒤 다시 시작하십시오. 드라이버를 업데이트한 뒤 DirectX 12를 다시 시도하려면 **Automatic**을 선택하고 다시 시작하십시오. 저장된 DirectX 11 설정은 자동으로 초기화되지 않습니다. [Windows 그래픽 렌더러](/installation/windows/#graphics-renderer)를 참고하십시오.

Global Settings가 열리기 전에 시작이 실패하면 PowerShell에서 임시로 렌더러를 지정하여 GitComet을 시작하십시오.

```powershell
$env:GPUI_WINDOWS_RENDERER = "dx11"
gitcomet.exe
```

실행 파일이 `PATH`에 없으면 전체 경로를 사용하십시오. 이 지정은 해당 셸 세션에서만 유지되며 저장된 렌더러 설정은 바뀌지 않습니다.

## 저장소 유지 관리 권장

Global Settings → **Maintenance**에서 **Recommend repository maintenance**를 설정합니다. GitComet은 Git이 유지 관리를 권장하는지 하루에 한 번 확인하고 실행을 제안합니다. 유지 관리를 자동으로 시작하지는 않습니다. 권장 알림을 받지 않으려면 이 설정을 끄고, 특정 저장소만 제외하려면 그 저장소의 Git 설정에서 `maintenance.auto`를 `false`로 지정하십시오. 이 기능에는 Git 2.53 이상이 필요합니다.

## 가져오기, pull, 푸시, 복제가 실패함

리모트 URL과 인증 요청을 확인하십시오. SSH 리모트라면 짝이 되는 공개 키가 Git 호스팅 서비스에 등록되어 있는지, SSH 설정에서 개인 키를 사용할 수 있는지 확인하십시오. [SSH 키](/getting-started/ssh-keys/)를 참고하십시오.

Global Settings → **Security / Privacy**에서 허용할 Git 전송 프로토콜을 설정합니다. GitComet은 하위 모듈 작업을 실행하기 전에 저장소를 신뢰하는지 물을 수도 있습니다. 작업이 차단되면 요청 내용과 해당 저장소를 확인하십시오.

Pull을 사용할 수 없으면 도구 설명을 확인하고, 현재 브랜치에 이름이 있는 리모트에서 가져온 업스트림이 있는지 확인하십시오. 이름이 같은 원격 브랜치가 있는 것만으로는 부족합니다. [Pull](/getting-started/git-concepts/fetch-pull-and-push/#pull)을 참고하십시오.

자동 가져오기가 실패하면 **Pull** 드롭다운을 열어 이유를 확인하십시오. 자동 가져오기는 인증 요청을 표시하지 않습니다. **Fetch all**을 사용해 로그인을 마치고 일시 중지된 리모트를 다시 시작하십시오. [자동 가져오기](/getting-started/git-concepts/fetch-pull-and-push/#automatic-fetch)를 참고하십시오.

Git 명령은 출력이나 진행 없이 300초가 지나면 시간 초과됩니다. 진행 중인 전송은 더 오래 실행될 수 있습니다. 이 제한 시간을 바꾸려면 GitComet을 시작하는 환경에 `GITCOMET_GIT_COMMAND_TIMEOUT_SECS`를 설정하십시오. **Git activity**를 열면 명령, 마지막 진행 상황, 기록된 출력을 볼 수 있습니다. **Stop**은 작업을 취소하지만 이미 끝난 작업을 되돌리지는 않습니다.

## WSL 저장소의 변경 사항이 나타나지 않음

`\\wsl.localhost\`나 `\\wsl$\` 같은 WSL 공유로 연 저장소는 Windows가 파일 변경 알림을 보낼 수 없습니다. GitComet은 창이 다시 포커스를 받을 때 이런 저장소의 변경 사항을 확인합니다. 변경된 파일 목록에는 사선이 그어진 눈 아이콘과 바로 확인할 수 있는 **Refresh** 버튼이 표시됩니다.

## 백그라운드 탭을 선택하면 다시 로드됨

메모리와 열린 파일 수를 제한하기 위해 각 창은 활성 저장소와 가장 최근에 사용한 비활성 탭 두 개만 준비 상태로 유지합니다. 다른 탭은 로드한 데이터를 해제하고 다시 선택할 때 로드합니다. 선택 항목, 탐색 위치, 열린 문서는 유지됩니다. pull, 푸시, 커밋 같은 작업이 실행 중인 탭은 끝날 때까지 로드된 상태로 남습니다.

시스템의 파일 디스크립터가 부족해지면("Too many open files") GitComet은 비활성 탭을 30초 동안 해제하고 활성 탭을 다시 엽니다. GitComet은 시작할 때 시스템의 하드 제한 안에서 열 수 있는 파일 수 제한을 8192까지 높이려고 합니다. 큰 저장소를 많이 열어 둔 상태에서 오류가 계속되면 탭을 몇 개 닫거나 세션의 하드 제한을 높이십시오.

## 잘못된 브랜치를 병합한 뒤 Abort merge가 보이지 않음

**Abort merge**는 병합이 진행 중일 때 **MERGING** 옆에 나타납니다. 정방향 진행을 포함해 충돌 없이 끝난 병합에는 중단할 것이 없습니다. 병합 전에 현재 브랜치가 가리키던 커밋을 마우스 오른쪽 버튼으로 클릭하고 재설정 모드를 선택하거나, 그 커밋에서 새 브랜치를 만드십시오. 재설정하기 전에, 특히 로컬 수정 사항이 있거나 병합을 이미 푸시했다면 [병합 중단 또는 되돌리기](/getting-started/undoing-a-merge/)를 참고하십시오.

## 병합 결과를 저장할 수 없음

결과에 해결되지 않은 충돌이 남아 있는 동안에는 병합 화면에서 저장할 수 없습니다. `Shift+F2` / `Shift+F3`으로 남은 충돌을 찾고, 원하는 쪽을 선택하거나 출력을 편집한 뒤 저장하십시오. 저장소 안에서는 **Save & stage**가 Git에서도 파일을 해결된 것으로 표시합니다. [대화형 충돌 해결](/diff-and-merge-tools/#interactive-conflict-resolution)을 참고하십시오.

## 커밋 서명 배지가 보이지 않음

Global Settings → **Git log** → **Verify commit signatures**를 켜십시오. 확인이 꺼져 있는 동안 **Executables**에는 **GPG**와 **ssh-keygen**이 **Not checked**로 표시됩니다. 서명 형식에 맞는 확인 프로그램이 설치되어 있고 서명자의 공개 키에 접근할 수 있는지 확인하십시오. 확인 프로그램 설정, 배지의 의미, 캐시된 결과를 새로 고치는 방법은 [커밋 서명 배지](/getting-started/git-concepts/history-and-head/#commit-signature-badges)를 참고하십시오.

## Difftastic이 줄 단위 diff를 표시함

Difftastic이 파일을 비교할 수 없으면 뷰어는 줄 단위 엔진으로 바뀌고 이유를 표시합니다. 지원되지 않는 언어, 구문 분석 오류, 1 MB가 넘는 소스, 5초보다 오래 걸리는 비교 등이 원인입니다. 다른 파일에서는 Difftastic 설정이 그대로 유지됩니다. [Difftastic을 사용한 구문 인식 diff](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic)를 참고하십시오.

## 사용자 지정 테마가 나타나지 않음

`.json` 번들을 [사용자 테마 디렉터리](/themes/custom-themes/#theme-file-location)에 넣고 `"schema_version": 2`를 선언한 다음, 기본 제공 테마와 겹치지 않는 파일 이름과 테마 키를 지정하십시오. Global Settings → **Appearance**에는 건너뛴 파일과 테마가 경로 및 이유와 함께 표시됩니다. 기본 제공 테마가 늘어나면서 `github.json`, `nord.json`, `catppuccin.json`, `eldritch.json` 같은 파일 이름이 예약되었습니다. 겹치는 사용자 지정 파일은 이름을 바꾸고 테마에 고유한 키를 지정하십시오. [테마 유효성 검사](/themes/custom-themes/#overrides-and-validation-behavior)를 참고하십시오.

## 재현 가능한 문제 보고

[GitHub 이슈](https://github.com/Auto-Explore/GitComet/issues)에 GitComet 버전, 운영 체제, Git 버전, 설치 방법, 정확한 오류, 재현 단계를 적으십시오. 앱이 예기치 않게 종료되었다면 [비정상 종료 보고서와 로그 파일](/troubleshooting/crash-reports/)을 사용하십시오.

---
title: "비정상 종료 보고서"
description: "비정상 종료 로그를 찾고, 조사에 필요한 정보를 담아 비정상 종료를 보고합니다."
section: Troubleshooting
sectionTitle: "문제 해결"
sectionOrder: 7
order: 2
origin: ai
---

## 비정상 종료 로그

GitComet은 Rust 패닉, 런타임 오류, 예기치 않게 끝난 세션의 복구 정보를 기록합니다. 로그가 저장되는 위치는 다음과 같습니다.

- Linux: `$XDG_STATE_HOME/gitcomet/crashes/` (대체 위치: `~/.local/state/gitcomet/crashes/`)
- macOS: `~/Library/Logs/gitcomet/crashes/`
- Windows: `%LOCALAPPDATA%\gitcomet\crashes\` (대체 위치: `%APPDATA%\gitcomet\crashes\`)

| 파일 | 내용 |
| --- | --- |
| `panic-*.log` | Rust 패닉의 세부 정보와 백트레이스. Difftastic 안에서 일어난 패닉은 로그를 남기지 않으며, 해당 파일은 줄 단위 diff로 표시됩니다. |
| `session-in-progress-<pid>.log` | 프로세스별 세션 표시 파일. 네이티브 코드가 중단되거나, 프로세스가 강제 종료되거나, UI가 예기치 않게 종료된 뒤에 남아 있을 수 있습니다. |
| `last-runtime-error-<pid>.log` | 가장 최근에 기록된 런타임 오류. 호출 위치와 메시지(있는 경우)를 포함합니다. |
| `pending-startup-report.log` | 다음 시작 시 알림을 위해 보관된 복구된 비정상 종료 정보. |

세션 표시 파일은 아직 실행 중인 GitComet 인스턴스의 것일 수 있습니다. 복구 과정에서는 이런 인스턴스를 비정상 종료로 처리하지 않고 무시합니다.

정상적으로 끝나지 않은 세션만으로는 스택이나 원인이 기록되지 않습니다. Linux에서는 X11 또는 Wayland 이벤트 루프가 반환한 오류를 보고서에서 확인할 수 있습니다. Rust 패닉은 패닉이 일어난 지점의 스택을 제공할 수 있습니다.

## 비정상 종료 보고

1. GitComet을 다시 시작하십시오. 다음에 UI가 시작되면 복구된 보고서가 표시됩니다. 터미널에서 시작했다면 GitComet은 미리 채워진 이슈 URL과 로그 경로도 터미널에 출력합니다. Linux와 macOS에서는 `gitcomet --foreground`를 사용하면 터미널이 연결된 상태로 유지되어 전체 세션의 출력을 볼 수 있습니다.
2. 보고서를 열고 미리 채워진 [GitHub 이슈](https://github.com/Auto-Explore/GitComet/issues)를 검토하십시오. 앱 버전, 플랫폼, 확인된 오류 정보, 기록된 백트레이스가 포함됩니다. GitComet Pro에서는 대신 자체 [지원 문의 양식](/gitcomet-pro/privacy-and-support/)이 열립니다.
3. 비정상 종료로 이어진 단계와 그때 하던 작업을 추가하십시오. 설치 방법과 함께 큰 diff나 진행 중인 병합 같은 관련 저장소의 특성도 적으십시오.
4. 이슈를 제출하기 전에 경로나 그 밖의 민감한 정보가 있는지 검토하고, 필요하면 관련 로그를 첨부하십시오.

무료 버전에서는 GitHub 이슈를 연 뒤에도 직접 닫을 때까지 알림이 남아 있습니다. Pro에서는 제출에 성공하면 검토한 사건이 확인된 것으로 처리됩니다. 이후 시작에 실패하면 대기 중인 보고서가 유지됩니다.

앱이 알림을 표시할 만큼 오래 열려 있지 못하면 로그 디렉터리를 직접 열고 같은 정보를 담은 이슈를 직접 만드십시오.

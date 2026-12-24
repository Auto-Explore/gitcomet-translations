---
title: "설치"
description: "플랫폼에서 지원하는 배포 방식으로 macOS, Windows, Linux에 GitComet을 설치합니다."
section: Installation
sectionTitle: "설치"
sectionOrder: 2
order: 1
origin: ai
---

패키지 관리자로 GitComet을 설치하거나 운영체제와 프로세서에 맞는 릴리스를 내려받으십시오. 데스크톱 빌드는 Linux, macOS, Windows에서 x86-64와 ARM64용으로 제공됩니다.

## 요구 사항

- 시스템에 `git` 2.53 이상이 설치되어 있어야 합니다.
- 데스크톱 앱에는 그래픽 세션이 필요합니다. Linux에서는 Wayland, X11, WSLg를 지원합니다.

터미널에서 Git 버전을 확인합니다.

```bash
git --version
```

Global Settings → **Executables**에는 GitComet이 감지한 버전과 실행 파일이 표시됩니다. **System PATH**를 선택하거나, **Custom executable**을 선택하고 원하는 Git 실행 파일을 지정하십시오. 데스크톱 앱과 터미널이 서로 다른 Git 설치를 찾을 때 유용합니다.

Git 버전이 낮으면 GitComet이 업데이트 안내를 표시하고 저장소 유지 관리처럼 최신 Git이 필요한 기능을 끕니다. 대용량 파일 명령을 사용한다면 `git-lfs`나 `git-annex`를 따로 설치하십시오. **Executables**에는 이 도구들을 사용할 수 있는지도 표시됩니다. macOS에서 Finder나 Dock으로 시작한 GitComet은 Homebrew와 MacPorts 디렉터리에서도 이 도구들을 찾습니다. [macOS 문제 해결](/installation/macos/#macos-troubleshooting)을 참고하십시오.

## 지원 플랫폼

| 플랫폼 | 설치 방법 |
| --- | --- |
| [macOS](/installation/macos/) | Homebrew 또는 디스크 이미지. macOS 13 Ventura 이상. |
| [Windows](/installation/windows/) | Microsoft Store, 서명된 MSI 설치 프로그램 또는 휴대용 ZIP. |
| [Linux](/installation/linux/) | apt, Fedora RPM, AUR, GURU, Nix, Homebrew, AppImage, `.deb` 또는 릴리스 tarball. |

## GitHub Releases

GitHub Releases에서 최신 바이너리와 설치 프로그램을 내려받을 수도 있습니다.

- [GitComet 릴리스](https://github.com/Auto-Explore/GitComet/releases)

## 소스에서 빌드

최신 개발 버전을 쓰고 싶거나, 로컬 빌드가 필요하거나, 위의 패키지 설치 방법이 플랫폼을 지원하지 않을 때는 어느 환경에서든 소스에서 빌드할 수 있습니다.

내려받은 소스의 `Cargo.toml`이 요구하는 버전의 [Rust](https://rust-lang.org/)와 플랫폼의 네이티브 빌드 도구를 설치하십시오.

- **Linux:** Clang, mold 3.0.0, C/C++ 도구 모음, `pkg-config`, XCB 및 XKB 개발 라이브러리. Debian/Ubuntu에서는 `build-essential clang pkg-config libxcb1-dev libxkbcommon-dev libxkbcommon-x11-dev`를 설치합니다. 빌드하기 전에 [기여자 설정](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md#getting-started)을 따라 지정된 버전의 mold 링커를 설치하십시오.
- **macOS:** Xcode와 UI 렌더러에 필요한 Metal 개발 도구.
- **Windows:** **Desktop development with C++**가 포함된 Visual Studio 2022 또는 Build Tools, MSVC, Windows 10/11 SDK. 재배포 가능 런타임만으로는 앱을 컴파일할 수 없습니다.

```bash
git clone https://github.com/Auto-Explore/GitComet.git
cd GitComet
cargo build --release -p gitcomet --features ui-gpui,gix
cargo run --release -p gitcomet --features ui-gpui,gix -- /path/to/repo
```

데스크톱 빌드에는 위에 나온 UI 기능과 Git 백엔드 기능이 모두 필요합니다. 현재 기여자 설정은 [CONTRIBUTING.md](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md)를 참고하십시오.

## 설치 파일 위치

### GitComet 설정 디렉터리의 기본 경로

GitComet은 세션, 설정, 사용자 테마를 사용자별 애플리케이션 데이터 디렉터리에 저장합니다. 이 디렉터리는 처음 실행할 때 만들어집니다.

| 플랫폼 | 경로 |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet`(없으면 `~/.local/share/gitcomet`) |
| macOS | `~/Library/Application Support/gitcomet` |
| Windows | `%LOCALAPPDATA%\gitcomet`(없으면 `%APPDATA%\gitcomet`) |

사용자 지정 테마는 이 디렉터리 안의 `themes` 폴더에서 읽습니다. [사용자 지정 테마](/themes/custom-themes/)를 참고하십시오.

비정상 종료 로그는 다른 위치에 저장됩니다. [비정상 종료 보고서](/troubleshooting/crash-reports/)를 참고하십시오.

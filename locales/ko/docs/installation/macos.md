---
title: "macOS"
description: "macOS 13 이상에서 Homebrew나 Apple Silicon 또는 Intel용 디스크 이미지로 GitComet을 설치합니다. Git 설정을 확인하고 흔한 실행 문제를 해결합니다."
section: Installation
sectionTitle: "설치"
sectionOrder: 2
order: 2
origin: ai
---

## Homebrew

GitComet은 Apple Silicon과 Intel Mac에서 macOS 13 Ventura 이상을 지원합니다.

[Homebrew cask](https://formulae.brew.sh/cask/gitcomet)로 데스크톱 앱과 `gitcomet` 명령을 설치합니다.

```bash
brew install --cask gitcomet
```

이 cask에는 `gitcomet setup`, `difftool`, `mergetool`이 사용하는 명령이 포함되어 있어 별도의 CLI 패키지가 필요 없습니다.

## 디스크 이미지(.dmg)

Homebrew를 사용하지 않으려면 macOS 디스크 이미지로 GitComet을 직접 설치할 수도 있습니다.

1. [GitComet 릴리스](https://github.com/Auto-Explore/GitComet/releases)에서 `arm64`(Apple Silicon) 또는 `x86_64`(Intel)용 `.dmg` 파일을 내려받습니다.
2. 디스크 이미지를 엽니다.
3. GitComet을 응용 프로그램 폴더로 드래그합니다.
4. 응용 프로그램에서 GitComet을 실행합니다.

앱을 응용 프로그램으로 드래그해도 셸 명령은 설치되지 않습니다. 앱에 포함된 실행 파일을 직접 호출할 수 있습니다.

```bash
/Applications/GitComet.app/Contents/MacOS/gitcomet --help
```

같은 경로로 `setup`을 실행하면 앱을 [Git diff 및 병합 도구](/diff-and-merge-tools/)로 등록할 수 있습니다.

## macOS 문제 해결

현재 공개된 macOS 파일은 공증된 디스크 이미지로 배포됩니다. 앱이 손상되었거나 열 수 없다고 macOS가 알리면 프로세서에 맞는 최신 릴리스를 새로 내려받아 기존 앱을 교체하십시오. 문제가 계속되면 릴리스 파일 이름과 macOS의 정확한 메시지를 함께 신고하십시오.

GitComet이 Git을 찾지 못하면 Global Settings → **Executables**를 열어 감지된 버전과 경로를 확인하십시오. Git 2.53 이상의 실행 파일을 선택하십시오. 기존 개발 도구에 포함된 Git은 버전이 낮을 수 있습니다.

Finder, Dock 또는 `open`으로 GitComet을 시작하면 macOS는 최소한의 `PATH`만 제공합니다. 그래서 GitComet은 터미널에 보통 있는 디렉터리를 추가합니다. Homebrew(`/opt/homebrew/bin`, `/usr/local/bin`), MacPorts(`/opt/local/bin`), 그리고 `/etc/paths`와 `/etc/paths.d`의 항목입니다. 덕분에 Git이 `git-lfs`, 자격 증명 관리자, `gpg` 같은 보조 프로그램을 찾을 수 있습니다. `~/.cargo/bin`이나 버전 관리 도구의 디렉터리처럼 셸 프로필에서만 추가하는 디렉터리의 도구는 여전히 찾지 못합니다. 이런 보조 프로그램은 Git 설정에 절대 경로로 지정하거나, 터미널에서 `gitcomet`으로 GitComet을 시작하십시오.

## 확인

```bash
git --version
gitcomet --help
```

디스크 이미지로 설치했다면 위의 앱 내부 실행 파일 경로를 사용하십시오. 응용 프로그램에서 GitComet을 실행하고 저장소를 열면 확인이 끝납니다.

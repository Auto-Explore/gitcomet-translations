---
title: "Linux"
description: "Linux에서 apt, Fedora RPM, AUR, GURU, Nix, Homebrew, AppImage, deb 패키지 또는 릴리스 tarball로 GitComet을 설치하고 데스크톱 실행 환경 요구 사항을 확인합니다."
section: Installation
sectionTitle: "설치"
sectionOrder: 2
order: 4
origin: ai
---

배포판과 프로세서(x86-64 또는 ARM64)에 맞는 패키지를 선택하십시오. GitComet에는 Git 2.53 이상이 필요하고, 데스크톱 앱에는 그래픽 세션도 필요합니다.

## apt(Debian/Ubuntu)

Debian 기반 시스템에서는 공식 apt 저장소를 사용합니다.

```bash
curl -fsSL https://apt.gitcomet.dev/gitcomet-archive-keyring.gpg | sudo tee /usr/share/keyrings/gitcomet-archive-keyring.gpg >/dev/null
curl -fsSL https://apt.gitcomet.dev/gitcomet.sources | sudo tee /etc/apt/sources.list.d/gitcomet.sources >/dev/null
sudo apt update
sudo apt install gitcomet
```

공식 apt 패키지에는 GUI 실행에 필요한 의존성이 선언되어 있습니다. Debian, Ubuntu, WSLg에서 tarball이나 바이너리를 직접 내려받았다면 따로 설치하십시오. GitComet은 글꼴을 찾을 때 Fontconfig, 렌더링에 Vulkan 또는 EGL, Wayland 세션에서는 Wayland 라이브러리를 사용합니다.

```bash
sudo apt install libfontconfig1 libxcb1 libxkbcommon0 libxkbcommon-x11-0 libvulkan1 libegl1 libwayland-client0 libwayland-egl1
```

## RPM(Fedora)

[GitComet 릴리스](https://github.com/Auto-Explore/GitComet/releases)에서 프로세서에 맞는 `.rpm`을 내려받습니다. x86-64 시스템은 `x86_64`, ARM64는 `aarch64`를 선택하십시오. 내려받은 디렉터리에서 예시 파일 이름을 실제 패키지 이름으로 바꾸어 설치합니다.

```bash
sudo dnf install ./name-of-downloaded-file.rpm
```

이 RPM은 Fedora 42 이상을 지원하며 glibc 2.35 이상이 필요합니다. RHEL 9과 그 재빌드 배포판은 glibc 2.34를 사용하므로 이 패키지를 설치할 수 없습니다.

## AUR(Arch Linux)

`gitcomet-bin` 패키지는 Arch 기반 시스템에 릴리스 바이너리를 설치합니다. x86-64와 ARM64를 지원합니다.

```bash
git clone https://aur.archlinux.org/gitcomet-bin.git
cd gitcomet-bin && makepkg -si
```

패키지 페이지:

- [GitComet AUR 패키지](https://aur.archlinux.org/packages/gitcomet-bin)

## GURU(Gentoo Linux)

Gentoo 시스템에서는 GURU를 사용합니다.

```bash
emerge --ask dev-vcs/gitcomet
```

## Homebrew

GitComet Homebrew cask는 Linux AppImage를 설치하고 `gitcomet` 명령을 제공합니다.

```bash
brew tap auto-explore/gitcomet
brew install --cask gitcomet
```

시스템에서 AppImage가 실행되지 않으면 apt, Fedora RPM, AUR 패키지, `.deb` 또는 릴리스 tarball을 선택하십시오.

## Nix와 NixOS

설치하지 않고 GitComet을 실행합니다.

```bash
nix run nixpkgs#gitcomet
```

또는 사용자 프로필에 추가합니다.

```bash
nix profile install nixpkgs#gitcomet
```

NixOS에서는 시스템 설정에 GitComet을 추가합니다.

```nix
environment.systemPackages = with pkgs; [
  gitcomet
];
```

`sudo nixos-rebuild switch`로 설정을 적용합니다. 사용 중인 채널에서 패키지를 쓸 수 있는지는 [Nixpkgs 패키지 목록](https://search.nixos.org/packages?show=gitcomet&query=gitcomet)에서 확인하십시오.

## AppImage

Linux AppImage로 GitComet을 직접 설치할 수도 있습니다.

1. [GitComet 릴리스](https://github.com/Auto-Explore/GitComet/releases)에서 아키텍처에 맞는 `.AppImage`를 내려받습니다.
2. 파일을 실행 가능하게 만듭니다.
3. AppImage를 실행합니다.

```bash
chmod +x gitcomet-v*-linux-*.AppImage
./gitcomet-v*-linux-*.AppImage
```

실행하려는 AppImage만 패턴과 일치하도록 한 뒤 내려받은 디렉터리에서 이 명령들을 실행하십시오. AppImage를 직접 열면 `gitcomet`이 `PATH`에 추가되지 않습니다. [difftool과 mergetool 설정](/diff-and-merge-tools/)에는 전체 경로를 사용하십시오.

## Debian 패키지 또는 릴리스 tarball

GitHub Releases에서는 `.deb` 패키지와 `.tar.gz` 압축 파일도 제공합니다. 아키텍처에 맞는 Linux 파일을 선택하십시오. 내려받은 `.deb`는 파일 이름을 실제 패키지 이름으로 바꾸어 `sudo apt install ./name-of-downloaded-file.deb`로 설치합니다.

tarball은 압축을 풀고 안에 있는 `gitcomet` 바이너리를 실행합니다. Debian이나 Ubuntu에서는 위의 런타임 라이브러리를 설치하십시오.

## Wayland, X11, WSLg

GitComet은 Wayland를 우선 사용하고 필요하면 X11을 사용합니다. WSL에서는 WSLg 세션을 사용하고 배포판 안에 Linux 빌드와 런타임 라이브러리를 설치하십시오. 터미널만 있는 WSL 세션은 데스크톱 앱에 필요한 화면 환경을 제공하지 않습니다.

## 확인

```bash
git --version
gitcomet --help
```

AppImage나 압축을 푼 바이너리는 `gitcomet` 대신 실제 경로를 사용합니다. 그런 다음 앱을 실행하고 로컬 저장소를 열어 그래픽 환경도 확인하십시오.

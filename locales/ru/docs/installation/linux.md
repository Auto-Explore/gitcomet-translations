---
title: "Linux"
description: "Установите GitComet в Linux через apt, Fedora RPM, AUR, GURU, Nix, Homebrew, AppImage, пакеты deb или архивы выпусков и проверьте требования к среде рабочего стола."
section: Installation
sectionTitle: "Установка"
sectionOrder: 2
order: 4
origin: ai
---

Выберите пакет для своего дистрибутива и процессора: x86-64 или ARM64. GitComet требуется Git 2.53 или новее, а настольному приложению — графический сеанс.

## apt (Debian/Ubuntu)

В системах на основе Debian используйте официальный репозиторий apt.

```bash
curl -fsSL https://apt.gitcomet.dev/gitcomet-archive-keyring.gpg | sudo tee /usr/share/keyrings/gitcomet-archive-keyring.gpg >/dev/null
curl -fsSL https://apt.gitcomet.dev/gitcomet.sources | sudo tee /etc/apt/sources.list.d/gitcomet.sources >/dev/null
sudo apt update
sudo apt install gitcomet
```

В официальном пакете apt указаны зависимости графического интерфейса. Если вы вручную скачали архив или исполняемый файл для Debian, Ubuntu или WSLg, установите их отдельно. GitComet использует Fontconfig для поиска шрифтов, Vulkan или EGL для отрисовки и библиотеки Wayland в сеансах Wayland:

```bash
sudo apt install libfontconfig1 libxcb1 libxkbcommon0 libxkbcommon-x11-0 libvulkan1 libegl1 libwayland-client0 libwayland-egl1
```

## RPM (Fedora)

Скачайте `.rpm` для своего процессора со страницы [выпусков GitComet](https://github.com/Auto-Explore/GitComet/releases). Для x86-64 выберите `x86_64`, для ARM64 — `aarch64`. Установите его из каталога загрузки, заменив имя файла в примере на имя скачанного пакета:

```bash
sudo dnf install ./name-of-downloaded-file.rpm
```

RPM поддерживает Fedora 42 и новее и требует glibc 2.35 или новее. В RHEL 9 и его пересборках используется glibc 2.34, поэтому установить этот пакет там нельзя.

## AUR (Arch Linux)

Пакет `gitcomet-bin` устанавливает готовые сборки в системах на основе Arch, для x86-64 и ARM64.

```bash
git clone https://aur.archlinux.org/gitcomet-bin.git
cd gitcomet-bin && makepkg -si
```

Страница пакета:

- [Пакет GitComet в AUR](https://aur.archlinux.org/packages/gitcomet-bin)

## GURU (Gentoo Linux)

В системах Gentoo используйте GURU.

```bash
emerge --ask dev-vcs/gitcomet
```

## Homebrew

Cask GitComet для Homebrew устанавливает AppImage для Linux и предоставляет команду `gitcomet`:

```bash
brew tap auto-explore/gitcomet
brew install --cask gitcomet
```

Если AppImage не запускается в вашей системе, выберите apt, Fedora RPM, пакет AUR, `.deb` или архив выпуска.

## Nix и NixOS

Запустите GitComet без установки:

```bash
nix run nixpkgs#gitcomet
```

Или добавьте его в профиль пользователя:

```bash
nix profile install nixpkgs#gitcomet
```

В NixOS добавьте GitComet в конфигурацию системы:

```nix
environment.systemPackages = with pkgs; [
  gitcomet
];
```

Примените конфигурацию командой `sudo nixos-rebuild switch`. Доступность пакета в вашем канале можно проверить в [списке пакетов Nixpkgs](https://search.nixos.org/packages?show=gitcomet&query=gitcomet).

## AppImage

GitComet можно установить и вручную из AppImage для Linux:

1. Скачайте `.AppImage` для своей архитектуры со страницы [выпусков GitComet](https://github.com/Auto-Explore/GitComet/releases).
2. Сделайте файл исполняемым.
3. Запустите AppImage.

```bash
chmod +x gitcomet-v*-linux-*.AppImage
./gitcomet-v*-linux-*.AppImage
```

Выполняйте эти команды в каталоге загрузки, где под шаблон подходит только тот AppImage, который вы хотите запустить. При запуске AppImage напрямую `gitcomet` не добавляется в `PATH`; для [настройки difftool и mergetool](/diff-and-merge-tools/) указывайте полный путь.

## Пакет Debian или архив выпуска

На GitHub Releases есть также пакеты `.deb` и архивы `.tar.gz`. Выберите файл для Linux и своей архитектуры. Установите скачанный `.deb` командой `sudo apt install ./name-of-downloaded-file.deb`, заменив имя файла на настоящее имя пакета.

Архив распакуйте и запустите находящийся в нём файл `gitcomet`. В Debian или Ubuntu установите перечисленные выше библиотеки.

## Wayland, X11 и WSLg

GitComet предпочитает Wayland, а при необходимости использует X11. В WSL используйте сеанс WSLg и установите сборку для Linux и нужные библиотеки внутри дистрибутива. Сеанс WSL только с терминалом не даёт экрана, который нужен настольному приложению.

## Проверка

```bash
git --version
gitcomet --help
```

Для AppImage или распакованного файла вместо `gitcomet` указывайте настоящий путь. Затем запустите приложение и откройте локальный репозиторий, чтобы проверить и графическую среду.

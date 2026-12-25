---
title: "Установка"
description: "Установите GitComet в macOS, Windows или Linux способом, который поддерживается на вашей платформе."
section: Installation
sectionTitle: "Установка"
sectionOrder: 2
order: 1
origin: ai
---

Установите GitComet через менеджер пакетов или скачайте выпуск для своей операционной системы и процессора. Настольные сборки доступны для x86-64 и ARM64 в Linux, macOS и Windows.

## Требования

- В системе должен быть установлен `git` 2.53 или новее.
- Настольному приложению нужен графический сеанс. В Linux поддерживаются Wayland, X11 и WSLg.

Проверьте версию Git в терминале:

```bash
git --version
```

В Global Settings → **Executables** показаны версия и исполняемый файл, которые нашёл GitComet. Выберите **System PATH** или **Custom executable** и укажите нужный исполняемый файл Git. Это полезно, когда приложение и терминал находят разные установки Git.

Если версия Git старая, GitComet показывает уведомление об обновлении и отключает функции, которым нужен более новый Git, в том числе обслуживание репозитория. Если вы пользуетесь командами `git-lfs` или `git-annex` для больших файлов, установите их отдельно; в **Executables** видно и то, доступны ли эти инструменты. В macOS приложение GitComet, запущенное из Finder или Dock, ищет эти инструменты и в каталогах Homebrew и MacPorts, см. [Решение проблем в macOS](/installation/macos/#macos-troubleshooting).

## Поддерживаемые платформы

| Платформа | Способы установки |
| --- | --- |
| [macOS](/installation/macos/) | Homebrew или образ диска; macOS 13 Ventura или новее. |
| [Windows](/installation/windows/) | Microsoft Store, подписанный установщик MSI или портативный ZIP. |
| [Linux](/installation/linux/) | apt, Fedora RPM, AUR, GURU, Nix, Homebrew, AppImage, `.deb` или архив выпуска. |

## GitHub Releases

Последние готовые сборки и установщики можно также скачать на GitHub Releases:

- [Выпуски GitComet](https://github.com/Auto-Explore/GitComet/releases)

## Сборка из исходного кода

Сборка из исходного кода подходит для любой платформы: если нужна последняя версия в разработке, требуется локальная сборка или для вашей платформы нет готового пакета из списка выше.

Установите [Rust](https://rust-lang.org/) версии, указанной в `Cargo.toml` вашей копии исходного кода, и средства сборки для своей платформы:

- **Linux:** Clang, mold 3.0.0, набор инструментов C/C++, `pkg-config` и библиотеки разработки XCB и XKB. В Debian/Ubuntu установите `build-essential clang pkg-config libxcb1-dev libxkbcommon-dev libxkbcommon-x11-dev`. Перед сборкой установите закреплённую версию компоновщика mold по [инструкции для участников](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md#getting-started).
- **macOS:** Xcode и средства разработки Metal, нужные для отрисовки интерфейса.
- **Windows:** Visual Studio 2022 или Build Tools с компонентом **Desktop development with C++**, MSVC и Windows 10/11 SDK. Одного распространяемого пакета среды выполнения для сборки недостаточно.

```bash
git clone https://github.com/Auto-Explore/GitComet.git
cd GitComet
cargo build --release -p gitcomet --features ui-gpui,gix
cargo run --release -p gitcomet --features ui-gpui,gix -- /path/to/repo
```

Настольной сборке нужны обе показанные выше части: интерфейс и модуль работы с Git. Актуальная настройка для участников описана в [CONTRIBUTING.md](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md).

## Расположение файлов

### Путь к каталогу настроек GitComet по умолчанию

GitComet хранит сеанс, настройки и пользовательские темы в каталоге данных приложения, отдельном для каждого пользователя. Он создаётся при первом запуске.

| Платформа | Путь |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet` (если не задано, `~/.local/share/gitcomet`) |
| macOS | `~/Library/Application Support/gitcomet` |
| Windows | `%LOCALAPPDATA%\gitcomet` (если не задано, `%APPDATA%\gitcomet`) |

Собственные темы читаются из папки `themes` в этом каталоге, см. [Собственные темы](/themes/custom-themes/).

Журналы сбоев хранятся в другом месте, см. [Отчёты о сбоях](/troubleshooting/crash-reports/).

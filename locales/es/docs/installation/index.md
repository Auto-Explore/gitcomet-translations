---
title: "Instalación"
description: "Instala GitComet en macOS, Windows o Linux con el canal de distribución compatible con tu plataforma."
section: Installation
sectionTitle: "Instalación"
sectionOrder: 2
order: 1
origin: ai
---

Instala GitComet con un gestor de paquetes o descarga una versión para tu sistema operativo y procesador. Hay versiones de escritorio para x86-64 y ARM64 en Linux, macOS y Windows.

## Requisitos

- `git` 2.53 o posterior debe estar instalado en tu sistema.
- La aplicación de escritorio necesita una sesión gráfica. En Linux es compatible con Wayland, X11 y WSLg.

Comprueba tu versión de Git en un terminal:

```bash
git --version
```

Global Settings → **Executables** muestra la versión y el ejecutable que GitComet ha detectado. Selecciona **System PATH**, o elige **Custom executable** y busca el ejecutable de Git que prefieras. Es útil cuando la aplicación de escritorio y tu terminal encuentran instalaciones de Git distintas.

Con una versión anterior de Git, GitComet muestra un aviso de actualización y desactiva las funciones que necesitan un Git más reciente, incluido el mantenimiento del repositorio. Instala `git-lfs` o `git-annex` por separado si usas sus comandos para archivos grandes; **Executables** también muestra si estas herramientas están disponibles. En macOS, si GitComet se inicia desde el Finder o el Dock, también busca estas herramientas en los directorios de Homebrew y MacPorts; consulta [Solución de problemas en macOS](/installation/macos/#macos-troubleshooting).

## Plataformas compatibles

| Plataforma | Opciones de instalación |
| --- | --- |
| [macOS](/installation/macos/) | Homebrew o una imagen de disco; macOS 13 Ventura o posterior. |
| [Windows](/installation/windows/) | Microsoft Store, instalador MSI firmado o ZIP portátil. |
| [Linux](/installation/linux/) | apt, RPM de Fedora, AUR, GURU, Nix, Homebrew, AppImage, `.deb` o tarball de la versión. |

## GitHub Releases

También puedes descargar los últimos binarios e instaladores ya compilados desde GitHub Releases:

- [Versiones de GitComet](https://github.com/Auto-Explore/GitComet/releases)

## Compilar desde el código fuente

Compilar desde el código fuente sirve en cualquier plataforma: cuando quieres la última versión de desarrollo, necesitas una compilación local o tu plataforma no está cubierta por los métodos anteriores.

Instala [Rust](https://rust-lang.org/) en la versión que pide el `Cargo.toml` de tu copia, además de las herramientas de compilación nativas de tu plataforma:

- **Linux:** Clang, mold 3.0.0, un conjunto de herramientas de C/C++, `pkg-config` y las bibliotecas de desarrollo de XCB y XKB. En Debian/Ubuntu, instala `build-essential clang pkg-config libxcb1-dev libxkbcommon-dev libxkbcommon-x11-dev`. Sigue la [configuración para colaborar](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md#getting-started) para instalar la versión fijada del enlazador mold antes de compilar.
- **macOS:** Xcode y las herramientas de desarrollo de Metal que necesita el motor gráfico de la interfaz.
- **Windows:** Visual Studio 2022 o Build Tools con **Desktop development with C++**, MSVC y el SDK de Windows 10/11. Un paquete redistribuible por sí solo no basta para compilar la aplicación.

```bash
git clone https://github.com/Auto-Explore/GitComet.git
cd GitComet
cargo build --release -p gitcomet --features ui-gpui,gix
cargo run --release -p gitcomet --features ui-gpui,gix -- /path/to/repo
```

La versión de escritorio necesita tanto la interfaz como el backend de Git que se muestran arriba. Para la configuración actual, consulta [CONTRIBUTING.md](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md).

## Ubicación de los archivos de la instalación

### Ruta predeterminada del directorio de ajustes de GitComet

GitComet guarda su sesión, los ajustes y los temas del usuario en un directorio de datos propio de cada usuario, que se crea en el primer inicio.

| Plataforma | Ruta |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet` (o, en su defecto, `~/.local/share/gitcomet`) |
| macOS | `~/Library/Application Support/gitcomet` |
| Windows | `%LOCALAPPDATA%\gitcomet` (o, en su defecto, `%APPDATA%\gitcomet`) |

Los temas personalizados se leen de una carpeta `themes` dentro de ese directorio; consulta [Temas personalizados](/themes/custom-themes/).

Los registros de fallos se guardan en otro lugar; consulta [Informes de fallos](/troubleshooting/crash-reports/).

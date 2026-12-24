---
title: "Linux"
description: "Instala GitComet en Linux con apt, RPM de Fedora, AUR, GURU, Nix, Homebrew, AppImage, paquetes deb o tarballs, y comprueba los requisitos del entorno de escritorio."
section: Installation
sectionTitle: "Instalación"
sectionOrder: 2
order: 4
origin: ai
---

Elige un paquete para tu distribución y procesador: x86-64 o ARM64. GitComet requiere Git 2.53 o posterior y una sesión gráfica para la aplicación de escritorio.

## apt (Debian/Ubuntu)

Usa el repositorio oficial de apt en sistemas basados en Debian.

```bash
curl -fsSL https://apt.gitcomet.dev/gitcomet-archive-keyring.gpg | sudo tee /usr/share/keyrings/gitcomet-archive-keyring.gpg >/dev/null
curl -fsSL https://apt.gitcomet.dev/gitcomet.sources | sudo tee /etc/apt/sources.list.d/gitcomet.sources >/dev/null
sudo apt update
sudo apt install gitcomet
```

El paquete oficial de apt declara las dependencias de la interfaz gráfica. Si descargas a mano un tarball o un binario en Debian, Ubuntu o WSLg, instálalas por separado. GitComet usa Fontconfig para encontrar fuentes, Vulkan o EGL para dibujar la interfaz y las bibliotecas de Wayland en sesiones de Wayland:

```bash
sudo apt install libfontconfig1 libxcb1 libxkbcommon0 libxkbcommon-x11-0 libvulkan1 libegl1 libwayland-client0 libwayland-egl1
```

## RPM (Fedora)

Descarga el `.rpm` para tu procesador desde las [versiones de GitComet](https://github.com/Auto-Explore/GitComet/releases). Elige `x86_64` para un sistema x86-64 o `aarch64` para ARM64. Instálalo desde el directorio de descarga y sustituye el nombre de ejemplo por el del paquete que has descargado:

```bash
sudo dnf install ./name-of-downloaded-file.rpm
```

El RPM es compatible con Fedora 42 y posteriores y requiere glibc 2.35 o posterior. RHEL 9 y sus derivadas usan glibc 2.34 y no pueden instalar este paquete.

## AUR (Arch Linux)

El paquete `gitcomet-bin` instala los binarios de la versión en sistemas basados en Arch, para x86-64 y ARM64.

```bash
git clone https://aur.archlinux.org/gitcomet-bin.git
cd gitcomet-bin && makepkg -si
```

Página del paquete:

- [Paquete AUR de GitComet](https://aur.archlinux.org/packages/gitcomet-bin)

## GURU (Gentoo Linux)

Usa GURU en sistemas Gentoo.

```bash
emerge --ask dev-vcs/gitcomet
```

## Homebrew

El cask de GitComet para Homebrew instala la AppImage de Linux y proporciona el comando `gitcomet`:

```bash
brew tap auto-explore/gitcomet
brew install --cask gitcomet
```

Si las AppImage no funcionan en tu sistema, elige apt, el RPM de Fedora, el paquete de AUR, un `.deb` o un tarball.

## Nix y NixOS

Ejecuta GitComet sin instalarlo:

```bash
nix run nixpkgs#gitcomet
```

O añádelo a tu perfil de usuario:

```bash
nix profile install nixpkgs#gitcomet
```

En NixOS, añade GitComet a la configuración del sistema:

```nix
environment.systemPackages = with pkgs; [
  gitcomet
];
```

Aplica la configuración con `sudo nixos-rebuild switch`. Consulta la [ficha del paquete en Nixpkgs](https://search.nixos.org/packages?show=gitcomet&query=gitcomet) para saber si está disponible en tu canal.

## AppImage

También puedes instalar GitComet a mano con la AppImage de Linux:

1. Descarga la `.AppImage` de tu arquitectura desde las [versiones de GitComet](https://github.com/Auto-Explore/GitComet/releases).
2. Haz ejecutable el archivo.
3. Ejecuta la AppImage.

```bash
chmod +x gitcomet-v*-linux-*.AppImage
./gitcomet-v*-linux-*.AppImage
```

Ejecuta estos comandos en el directorio de descarga, con solo la AppImage que quieras iniciar coincidiendo con el patrón. Abrir una AppImage directamente no añade `gitcomet` a tu `PATH`; usa su ruta completa para [configurar difftool y mergetool](/diff-and-merge-tools/).

## Paquete de Debian o tarball

GitHub Releases también ofrece paquetes `.deb` y archivos `.tar.gz`. Elige el de Linux para tu arquitectura. Instala un `.deb` descargado con `sudo apt install ./name-of-downloaded-file.deb`, sustituyendo el nombre por el del paquete real.

Con un tarball, extrae el contenido e inicia el binario `gitcomet` que hay dentro. Instala las bibliotecas indicadas arriba si usas Debian o Ubuntu.

## Wayland, X11 y WSLg

GitComet prefiere Wayland y recurre a X11 cuando hace falta. En WSL, usa una sesión de WSLg e instala la versión de Linux y sus bibliotecas dentro de la distribución. Una sesión de WSL solo con terminal no ofrece la pantalla que necesita la aplicación de escritorio.

## Verificar

```bash
git --version
gitcomet --help
```

Con una AppImage o un binario extraído, usa su ruta real en lugar de `gitcomet`. Después inicia la aplicación y abre un repositorio local para comprobar también el entorno gráfico.

---
title: "macOS"
description: "Instala GitComet en macOS 13 o posterior con Homebrew o una imagen de disco para Apple Silicon o Intel. Verifica la configuración de Git y resuelve problemas habituales de inicio."
section: Installation
sectionTitle: "Instalación"
sectionOrder: 2
order: 2
origin: ai
---

## Homebrew

GitComet es compatible con macOS 13 Ventura o posterior en Macs con Apple Silicon e Intel.

Instala la aplicación de escritorio y el comando `gitcomet` con el [cask de Homebrew](https://formulae.brew.sh/cask/gitcomet):

```bash
brew install --cask gitcomet
```

El cask incluye el comando que usan `gitcomet setup`, `difftool` y `mergetool`; no hace falta un paquete de CLI aparte.

## Imagen de disco (.dmg)

Si no quieres usar Homebrew, también puedes instalar GitComet a mano desde la imagen de disco de macOS:

1. Descarga el archivo `.dmg` para `arm64` (Apple Silicon) o `x86_64` (Intel) desde las [versiones de GitComet](https://github.com/Auto-Explore/GitComet/releases).
2. Abre la imagen de disco.
3. Arrastra GitComet a la carpeta Aplicaciones.
4. Inicia GitComet desde Aplicaciones.

Arrastrar la aplicación a Aplicaciones no instala un comando de shell. Puedes llamar directamente al ejecutable incluido:

```bash
/Applications/GitComet.app/Contents/MacOS/gitcomet --help
```

Usa esa misma ruta con `setup` para registrar la aplicación como tu [herramienta de diff y fusión de Git](/diff-and-merge-tools/).

## Solución de problemas en macOS

Las descargas públicas actuales para macOS se distribuyen como imágenes de disco notarizadas. Si macOS indica que la aplicación está dañada o no se puede abrir, descarga de nuevo la última versión para tu procesador y reemplaza la aplicación anterior. Si el problema continúa, incluye en el informe el nombre del archivo y el mensaje exacto de macOS.

Si GitComet no encuentra Git, abre Global Settings → **Executables** y comprueba la versión y la ruta detectadas. Selecciona un ejecutable de Git 2.53 o posterior; la versión de Git incluida en tus herramientas de desarrollo puede ser anterior.

Al iniciar GitComet desde el Finder, el Dock u `open`, macOS le da un `PATH` mínimo. GitComet añade entonces los directorios que tendría normalmente un terminal: Homebrew (`/opt/homebrew/bin`, `/usr/local/bin`), MacPorts (`/opt/local/bin`) y las entradas de `/etc/paths` y `/etc/paths.d`. Así Git encuentra ayudantes como `git-lfs`, los gestores de credenciales y `gpg`. Las herramientas en directorios que solo añade el perfil de tu shell, como `~/.cargo/bin` o el directorio de un gestor de versiones, siguen sin encontrarse. Indica esos ayudantes con su ruta absoluta en la configuración de Git, o inicia GitComet desde un terminal con `gitcomet`.

## Verificar

```bash
git --version
gitcomet --help
```

Con una instalación desde imagen de disco, usa la ruta del ejecutable incluido que aparece arriba. Inicia GitComet desde Aplicaciones y abre un repositorio para terminar la verificación.

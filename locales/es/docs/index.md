---
title: "Introducción"
navTitle: "Introducción"
description: "Instala GitComet y aprende a explorar repositorios, preparar cambios con precisión, trabajar con el historial y usar las herramientas de diff y fusión, los atajos y los temas, y a resolver problemas."
section: Introduction
sectionTitle: "Introducción"
sectionOrder: 1
order: 1
origin: ai
---

GitComet es un cliente de Git de escritorio y de código abierto para Linux, macOS y Windows. Úsalo para explorar el historial del repositorio, revisar cambios y hacer stage, crear commits, gestionar ramas y resolver conflictos.

El trabajo en el escritorio se hace en local, sin cuenta de GitComet. Fetch, pull y push se conectan a los remotos de Git que configures. La edición de código abierto es gratuita para uso personal y comercial.

## Empieza aquí

- [**Instalación**](/installation/) con paquetes o desde el código fuente
- [**Primeros pasos**](/getting-started/) para abrir un repositorio, hacer tu primer commit, conocer lo básico de Git y autenticarte
- [**Revisar cambios**](/getting-started/reviewing-changes/) para hacer stage de líneas y fragmentos, comparar, usar el editor de archivos y ver blame
- [**Herramientas de diff y fusión**](/diff-and-merge-tools/) para usar GitComet como `git difftool` y `git mergetool`
- [**Atajos de teclado**](/keyboard-shortcuts/) para la aplicación, la entrada de texto y la navegación por el diff
- [**Temas**](/themes/) para los temas integrados, el cambio de tema y los paquetes JSON de temas personalizados
- [**Solución de problemas**](/troubleshooting/) para diagnosticar problemas

Si es la primera vez que usas GitComet, empieza por [Instalación](/installation/) y sigue con [Primeros pasos](/getting-started/).

## Flujos de trabajo cotidianos

- Revisa diffs en línea o en paralelo, línea por línea o según la sintaxis con [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic), de un archivo en uno o con [todos los archivos en una sola vista](/getting-started/reviewing-changes/#scroll-through-all-files).
- Haz stage de archivos completos, fragmentos o líneas sueltas.
- Compara commits, ramas y etiquetas entre sí o con tu árbol de trabajo.
- Ordena el historial local con [rebase interactivo](/getting-started/git-concepts/rebase/#interactive-rebase-in-gitcomet), squash y cherry-pick.
- Trabaja con [worktrees vinculados](/getting-started/git-concepts/worktree/#linked-worktrees), [submódulos](/getting-started/git-concepts/submodules/) y [stashes](/getting-started/git-concepts/stash/), incluido un stash con solo los archivos, fragmentos o líneas que elijas.
- [Actualiza una rama o haz push de ella](/getting-started/git-concepts/branch/#update-or-push-a-branch-without-checking-it-out) sin hacer checkout, y ejecuta comandos de [Git Flow](/getting-started/git-concepts/branch/#git-flow).
- Resuelve conflictos en la [herramienta de fusión interactiva](/diff-and-merge-tools/#interactive-conflict-resolution) o registra GitComet como difftool y mergetool de la línea de comandos.
- Abre la paleta de comandos con `Cmd+P` en macOS o `Ctrl+P` en Windows y Linux para encontrar una acción.

## Ediciones y versiones

Estas guías describen la aplicación de escritorio de código abierto **GitComet 0.4.0**, con espacios de trabajo, grupos de pestañas de worktrees, gestión de archivos, diffs de Difftastic, Git Flow, Git LFS, git-annex y vistas previas de imágenes y Mermaid. GitComet Pro, la edición de pago, añade conexiones con plataformas, revisión de pull requests, ayuda de IA e inicio de sesión único. Consulta las [guías de GitComet Pro](/pro/) para la configuración y el uso. La [página de GitComet Pro](https://gitcomet.dev/pro/) muestra los planes y precios, y la [página de ediciones](https://gitcomet.dev/#editions) compara las ediciones.

GitComet evoluciona con rapidez. Si en tu instalación falta un control descrito aquí, compara la versión de tu aplicación con el [registro de cambios](https://gitcomet.dev/changelog/) y las [versiones publicadas](https://github.com/Auto-Explore/GitComet/releases).

## Más recursos

- [Pedir una función o informar de un error](https://github.com/Auto-Explore/GitComet/issues)
- [Únete a nuestro Discord](https://discord.gg/2ufDGP8RnA)
- [Qué hace GitComet](https://gitcomet.dev/features/): la lista completa de funciones.
- [Registro de cambios](https://gitcomet.dev/changelog/): todas las versiones, de la más reciente a la más antigua.

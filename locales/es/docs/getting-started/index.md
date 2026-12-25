---
title: "Primeros pasos"
description: "Abre o clona un repositorio, revisa cambios, haz stage y tu primer commit, y sincroniza con un remoto en GitComet. Configura Git, tu identidad y los espacios de trabajo."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 1
origin: ai
---

Después de [instalar GitComet](/installation/), abre un repositorio y completa un ciclo de revisión, stage y commit.

## Comprobar Git y tu identidad

GitComet requiere Git 2.53 o posterior. Abre Global Settings con `Cmd+,` en macOS o `Ctrl+,` en Windows y Linux, y selecciona **Executables** para ver la versión y la ruta detectadas. Elige un ejecutable personalizado si la instalación de Git que prefieres no está en el `PATH` de la aplicación.

Git usa en los commits el nombre y el correo que hayas configurado. Si aún no los has definido, ejecuta estos comandos dentro del repositorio para configurarlos en él:

```bash
git config user.name "Your Name"
git config user.email "you@example.com"
```

Usa `git config --global` si quieres la misma identidad por defecto en todos tus repositorios.

## Abrir o clonar un repositorio

- **Abrir un repositorio existente:** pulsa `Cmd+O` o `Ctrl+O` y elige su carpeta. También puedes arrastrar una carpeta de repositorio a GitComet.
- **Clonar un repositorio remoto:** elige **Clone repository** e introduce la URL remota y el destino. El diálogo de clonación muestra el progreso y permite cancelar.
- **Empezar un repositorio nuevo:** elige **Initialize repository**, o sigue [Init](/getting-started/git-concepts/init/) y abre la carpeta en GitComet.

**Open repository**, **Clone repository** e **Initialize repository** están en el menú de la aplicación y en el menú **+** que hay después de las pestañas de repositorios. También están en la paleta de comandos (`Cmd+P` o `Ctrl+P`).

Si el comando `gitcomet` está disponible en tu terminal, puedes abrir un repositorio directamente:

```bash
gitcomet /path/to/repo
```

En Linux y macOS, el comando termina en cuanto se abre la ventana de GitComet, y la aplicación sigue funcionando después de cerrar el terminal. Para mantener GitComet unido al terminal, por ejemplo para ver sus registros o para que un script espere a que se cierre la ventana, pasa `--foreground` o define `GITCOMET_FOREGROUND=1`:

```bash
gitcomet --foreground /path/to/repo
```

Las sesiones de `git difftool` y `git mergetool` siempre esperan a que se cierre la ventana de la herramienta.

GitComet abre los repositorios en pestañas. Usa `Cmd+Shift+O` o `Ctrl+Shift+O` para encontrar repositorios abiertos y cerrados hace poco; la lista conserva los 150 más recientes.

## Espacios de trabajo y ventanas

Un espacio de trabajo agrupa los repositorios de una ventana. Abre una ventana nueva con `Cmd+N` o `Ctrl+N` y abre repositorios en ella. En Global Settings → **Workspaces** puedes gestionar los espacios de trabajo guardados, con sus nombres, colores y temas propios.

Un espacio de trabajo se guarda cuando abres un repositorio en él. Si le das un nombre, un color de barra de título o un tema, se conserva incluso después de cerrar su último repositorio.

Pulsa `Cmd+Shift+R` o `Ctrl+Shift+R` para abrir un espacio de trabajo guardado. En una ventana vacía se abre ahí mismo; si no, GitComet enfoca o abre la ventana propia del espacio. Para reorganizar las pestañas, haz clic derecho en la pestaña de un repositorio, abre **Move** y elige **Move to new window** o un espacio de trabajo con nombre.

Los worktrees abiertos del mismo repositorio comparten un [grupo de pestañas](/getting-started/git-concepts/worktree/#worktree-tab-groups) en cada ventana.

Los espacios de trabajo agrupan proyectos en GitComet. Un [worktree vinculado](/getting-started/git-concepts/worktree/#linked-worktrees) es un checkout de Git independiente; puedes abrir worktrees en las pestañas de un espacio de trabajo como cualquier otro repositorio.

## Poner nombre a un repositorio

GitComet muestra cada repositorio con el nombre de su carpeta. Para mostrar otro nombre, elige **Repository Settings** en el menú de la aplicación, o haz clic derecho en la pestaña del repositorio y elige **Repository Settings**. Escribe un **Repository name** y elige **Save**. Vacía el campo y guarda para volver al nombre de la carpeta.

El nombre aparece en Home, en el selector de repositorios y en las cabeceras de los grupos de pestañas, y lo comparten todos los espacios de trabajo y worktrees vinculados de ese clon. GitComet guarda el nombre en tu equipo. La carpeta, la configuración de Git y los remotos no cambian. Consulta la [guía de ajustes del repositorio](https://github.com/Auto-Explore/GitComet/blob/main/docs/repository-settings.md).

## Orientarte en la aplicación

| Área | Para qué sirve |
| --- | --- |
| Pestañas de repositorios | Cambiar de proyecto sin abrir otra aplicación. |
| Barra lateral | Explorar ramas, remotos, etiquetas, worktrees, submódulos, stashes y archivos, o seguir el historial de un archivo. |
| History | Seleccionar un commit para ver su mensaje y los archivos cambiados. |
| Copia de trabajo y archivos en stage | Revisar los cambios actuales y elegir qué entra en tu próximo commit. |
| Panel de diff | Leer cambios, hacer stage de partes seleccionadas, editar un archivo o resolver conflictos. |
| Terminal | Ejecutar comandos de shell en el repositorio junto a la interfaz gráfica. |
| Documentos | Abrir archivos recientes o sueltos, incluidos los que están fuera de un repositorio. |

En la sección **Tags** de la barra lateral, selecciona una etiqueta para mostrar su commit en History. Haz clic derecho en una etiqueta y elige **Focus** para [mostrar el historial alcanzable desde ella](/getting-started/git-concepts/history-and-head/#filter-and-inspect-history).

Haz clic en una fila de la barra lateral para abrir debajo sus detalles y acciones, o usa el botón **⋮** que aparece al pasar el cursor para abrir su menú. El menú de la cabecera de cada sección contiene las acciones que añaden elementos, como **Add worktree**, **Add branch**, **Add remote** y **Stash changes**. Global Settings → **Sidebar** muestra u oculta cada sección y define su orden; **Reset order** restaura el orden predeterminado.

**Back** y **Forward** siguen una sola línea de tiempo por ventana, que abarca pestañas de repositorios, vistas y los commits que abriste. Mantén pulsado cualquiera de los botones, o haz clic derecho en él, para ver los lugares a los que puedes volver.

La paleta de comandos también ofrece acciones como **Create Branch**, **Fetch All**, **Reload Repository** y **Open Global Settings**. Los menús contextuales de archivos, commits y ramas muestran las acciones del elemento seleccionado.

## Haz tu primer commit

1. Edita un archivo en tu editor habitual, o abre un archivo del árbol de trabajo en GitComet y pulsa `Option+E` en macOS o `Alt+E` en Windows y Linux para entrar en el editor integrado. Guarda con `Cmd+S` o `Ctrl+S` mientras el editor está abierto.
2. Selecciona el archivo cambiado en la copia de trabajo y revisa su diff.
3. Haz stage del archivo, o usa el margen del diff para hacer stage solo de los fragmentos o líneas que van juntos. En un diff del árbol de trabajo, `Space` hace stage del archivo actual, o lo deshace, y pasa a un archivo contiguo.
4. Revisa el diff en stage. Ese es el contenido que Git guardará en el commit; los cambios posteriores sin stage quedan fuera.
5. Escribe un **Summary** y, si el cambio lo necesita, una **Description**. Elige **Commit**, o **Commit & Push** para publicar el commit de inmediato. Con el foco en el mensaje, `Cmd+Enter` o `Ctrl+Enter` activa **Commit**, y `Cmd+Shift+Enter` o `Ctrl+Shift+Enter` activa **Commit & Push** cuando están disponibles. Si el commit falla, por ejemplo porque lo rechaza un hook pre-commit, GitComet conserva tu mensaje para que puedas corregir el problema y repetir el commit.

### Escribir el mensaje de commit

El cuadro de commit tiene dos campos: **Summary** y **Description**. `Tab` o `Enter` en Summary pasa a Description, y `Shift+Tab` en Description vuelve atrás. Si pegas varias líneas en Summary, la primera se queda ahí y el resto pasa al principio de Description.

Debajo de los campos se muestra la posición del cursor, por ejemplo **Ln 1, Col 12**. Summary se tiñe a partir de la columna de aviso, 50 por defecto, y Description a partir del límite de línea, 72 por defecto. El texto que escribes en Description se ajusta al límite de línea; el texto pegado queda tal cual. Global Settings → **Change tracking** define ambas columnas y **Wrap commit descriptions as you type**.

Debajo del mensaje, **Author** muestra el nombre y el correo que Git registrará en el commit. **Set user.name and user.email to commit** significa que Git no tiene una identidad para el commit; consulta [Comprobar Git y tu identidad](#check-git-and-your-identity).

### Enmendar y omitir hooks

Dos casillas bajo el mensaje de commit cambian lo que hacen los botones:

- **Amend previous commit** reemplaza el último commit con los cambios en stage y el mensaje nuevo. Ambos campos se rellenan con el mensaje del último commit, y lo que habías escrito vuelve al desactivar la opción. Los botones pasan a ser **Amend** y **Amend & Push**. Enmendar un commit que ya está en el remoto exige un push forzado explícito con lease.
- **Skip hooks** hace el commit sin ejecutar los hooks `pre-commit` y `commit-msg` del repositorio, como `git commit --no-verify`. Otros hooks, como `prepare-commit-msg` y `post-commit`, se siguen ejecutando. **Commit & Push** omite entonces también el hook `pre-push`. Los botones muestran la elección, por ejemplo **Commit without Hooks** o **Amend & Push without Hooks**.

**Skip hooks** sigue activado para los commits posteriores de la misma ventana hasta que lo desactives. Nunca se guarda, así que una ventana nueva siempre ejecuta los hooks. El botón **Push** de la barra de herramientas siempre ejecuta los hooks.

Git LFS sube el contenido de los archivos desde su hook `pre-push`. Cuando **Commit & Push** omite ese hook y los commits que publica contienen archivos LFS, GitComet ejecuta `git lfs push` antes de hacer push. Si falta contenido LFS, el push se detiene en lugar de publicar commits cuyos archivos el remoto no puede servir.

Consulta [Revisar cambios](/getting-started/reviewing-changes/) para el stage parcial, las comparaciones, las vistas previas y blame.

## Sincronizar con un remoto

**Fetch** descarga el historial remoto para que puedas revisar los cambios entrantes. **Pull** integra los cambios remotos en tu rama actual; GitComet ofrece políticas de merge, rebase y fast-forward. **Push** publica tus commits locales en el remoto configurado.

GitComet usa tu configuración de autenticación de Git y puede mostrar en la aplicación las solicitudes de credenciales, de frase de contraseña SSH y de verificación del host. Consulta [Claves SSH](/getting-started/ssh-keys/) para los remotos SSH y [Fetch, pull y push](/getting-started/git-concepts/fetch-pull-and-push/) para las diferencias entre estas operaciones.

## En esta sección

- [Revisar cambios](/getting-started/reviewing-changes/)
- [Conceptos básicos de Git](/getting-started/git-concepts/)
- [Claves SSH](/getting-started/ssh-keys/)
- [Claves SSH para plataformas de Git](/getting-started/ssh-keys-for-git-hosts/)
- [Cancelar o deshacer una fusión](/getting-started/undoing-a-merge/)

---
title: "Worktree"
reviewedVersion: "0.4.0"
description: "Aprende qué es el worktree de Git, en qué se diferencia del historial del repositorio y del área de stage, y cómo abrir worktrees vinculados en pestañas separadas en GitComet."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 6
origin: ai
---

El worktree, o árbol de trabajo, es el conjunto actual de archivos en disco del [repositorio](../repository/) del que hiciste checkout.

Dicho de forma más sencilla, es la versión del proyecto que puedes ver y editar ahora mismo en tu editor.

## Qué forma parte del worktree

El worktree incluye:

- Archivos que ya pertenecen al repositorio.
- Archivos nuevos que creaste y de los que aún no hiciste commit.
- Archivos que modificaste o eliminaste en local.

Cuando abres la carpeta de un repositorio, estás viendo su worktree. Si escribes en un archivo, lo guardas, cambias un nombre o eliminas algo, esos cambios ocurren primero en el worktree.

## Worktree e historial del repositorio

Ayuda separar los archivos en disco del historial guardado en Git.

El repositorio incluye el historial de commits y los datos de Git. El worktree es solo la copia actual de los archivos de ese repositorio, más las ediciones locales que hiciste desde el último commit.

Es decir:

- El worktree puede contener cambios sin terminar.
- El historial del repositorio contiene commits guardados.
- Cambiar un archivo no cambia de inmediato el historial de Git.

Hasta que haces stage y commit de tus ediciones, son solo cambios locales del worktree.

## Cómo se relaciona el worktree con el área de stage

El worktree y el [área de stage](../staging-area/) están muy relacionados, pero no son lo mismo.

El worktree contiene todo lo que cambiaste en disco. El área de stage contiene solo los cambios que elegiste para el próximo commit.

Por ejemplo:

```text
Worktree
  file-a.txt   modified
  file-b.txt   modified
  file-c.txt   modified
       |
       | stage file-b.txt
       v
Staging area
  file-b.txt   staged

Still only in worktree
  file-a.txt   unstaged
  file-c.txt   unstaged
```

Esa separación es lo que permite a Git crear un commit con solo una parte de tu trabajo actual.

## Por qué importa un worktree limpio

Un **worktree limpio** significa que no hay cambios locales sin commit.

Importa porque algunas acciones de Git son más seguras o sencillas cuando el worktree está limpio. Por ejemplo, cambiar de rama, hacer rebase o hacer pull de cambios es más fácil cuando Git no tiene que preocuparse de sobrescribir ediciones locales o mezclarlas con otra tarea.

## Worktree en GitComet

En GitComet, el worktree suele ser lo primero que notas cuando cambian los archivos.

GitComet puede mostrarte:

- Qué archivos cambiaron en tu worktree.
- Qué cambios siguen sin stage.
- Qué cambios ya están en stage para el commit.
- Diffs que comparan el worktree con el estado en stage o con el último commit.

## Worktrees vinculados

Git también admite worktrees vinculados adicionales: carpetas de checkout separadas que comparten el mismo historial del repositorio. Cada una tiene su propia rama en checkout, sus archivos y su área de stage. Así puedes mantener abierta una rama de función mientras revisas o corriges otra rama en una carpeta distinta.

GitComet los enumera en la sección **Worktrees** de la barra lateral y actualiza la lista cuando se añaden o quitan worktrees fuera de GitComet. Usa el menú contextual de un worktree para **Open in new tab**, **Open folder location** en tu gestor de archivos, **Open in code editor**, **Copy worktree path** o **Remove worktree**. Para añadir uno, abre el menú del encabezado **Worktrees** y elige **Add worktree**.

El icono **Sort** del encabezado **Worktrees** ordena la lista por **Git order**, la opción predeterminada, o por **Last activity**, **Branch** o **Folder**. La elección se aplica a todos los repositorios y ventanas.

Haz clic derecho en una rama local o remota y elige **Open in new worktree** para abrir el cuadro de diálogo de creación con esa rama seleccionada. Una rama que ya está en checkout en otro lugar ofrece **Open worktree**. El worktree nuevo se abre en una pestaña al crearse. GitComet sugiere una carpeta junto a la copia actual, con el nombre de esta y el de la rama.

En el cuadro de diálogo de creación, **Create new branch** está activado de forma predeterminada. Desactívalo para hacer checkout de una rama existente. GitComet comprueba los nombres de rama y avisa cuando una opción empezaría con HEAD separado. Crear una rama local desde una rama remota con su menú contextual configura el seguimiento; crear una rama de función nueva desde una revisión inicial no convierte automáticamente esa revisión en su upstream.

Al quitar un worktree se conserva su rama local de forma predeterminada. Selecciona **Also delete local branch** en el cuadro de diálogo solo si también quieres eliminar la rama. Revisa el trabajo sin commit antes de quitar una copia.

Cuando Git se niega a quitar un worktree, por ejemplo porque tiene cambios sin commit, una notificación titulada **Delete worktree anyway?** muestra el comando forzado y ofrece **Delete anyway** y **Cancel**. Si cierras la ventana o sales mientras todavía se está quitando un worktree, GitComet enumera lo que está en curso y pregunta antes de detenerlo.

GitComet comparte las preferencias del repositorio entre los worktrees vinculados y las ventanas: el modo de historial, los elementos fijados y las secciones contraídas de la barra lateral, la visibilidad de archivos ocultos o ignorados y el orden de los archivos cambiados. Cambiar una de estas preferencias en un worktree actualiza las demás vistas abiertas del mismo repositorio. Cada worktree sigue teniendo su propia rama, sus archivos y su área de stage.

### Grupos de pestañas de worktrees

Cada ventana agrupa los worktrees abiertos de un repositorio bajo un encabezado que muestra el [nombre del repositorio](/getting-started/#name-a-repository). Cada pestaña del grupo muestra su rama. Un repositorio con una sola copia abierta mantiene una pestaña normal.

- Haz clic en el encabezado para contraer o expandir el grupo, y arrástralo para mover el grupo entero.
- Haz clic derecho en el encabezado, o pulsa `Shift+F10` cuando tenga el foco, para ver **Rename group** y **Close group**. El nombre de un grupo se aplica solo a ese espacio de trabajo.
- La pestaña de un submódulo tiene un distintivo hexagonal y permanece junto a su worktree padre.

Desactiva Global Settings → **Appearance** → **Group worktree tabs** para mostrar las pestañas sin agrupar.

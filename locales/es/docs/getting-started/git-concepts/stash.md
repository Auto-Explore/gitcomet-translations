---
title: "Stash"
description: "Aprende qué guarda un stash de Git y cuándo es útil. Guarda en un stash todos los cambios o solo los archivos, fragmentos y líneas que elijas, y recupera tu trabajo con apply o pop en GitComet."
section: Getting Started
sectionTitle: "Primeros pasos"
reviewedVersion: "0.4.0"
sectionOrder: 3
order: 19
origin: ai
---

Stash es un lugar temporal donde guardar cambios sin commit, para poder trabajar en otra cosa sin hacer commit de un trabajo a medias.

Puedes imaginarlo como dejar tus ediciones locales en un estante para volver a ellas más tarde.

## Por qué se usa stash

Stash es útil cuando necesitas cambiar rápido de tarea.

Por ejemplo, puedes usar stash cuando:

- Empezaste una tarea, pero tienes que corregir algo urgente en otra rama.
- Quieres hacer [pull](../fetch-pull-and-push/) o [rebase](../rebase/), pero tus cambios sin commit lo impiden.
- Tu trabajo todavía no está listo para un [commit](../commit/) de verdad, pero no quieres perderlo.

Stash suele ser una herramienta cómoda para interrupciones breves.

## Qué se guarda en un stash

En general, stash guarda tus cambios locales sin commit para que el [worktree](../worktree/) vuelva a un estado más limpio.

Según cómo lo uses, puede incluir:

- Archivos con seguimiento que se modificaron.
- Cambios en stage.
- A veces, archivos sin seguimiento, si los incluyes de forma explícita.

Los detalles exactos dependen del comando de stash o de la acción de la interfaz que uses, pero la idea es la misma: tus cambios locales se apartan temporalmente.

## Qué pasa después de un stash

Después de un stash, tu worktree suele quedar más limpio, y así es más fácil cambiar de rama o hacer otras operaciones de Git.

El trabajo guardado sigue en la lista de stashes del repositorio hasta que lo apliques, lo extraigas o lo elimines.

## Recuperar el trabajo guardado

Más adelante puedes recuperar los cambios guardados.

Las acciones habituales son:

- **Apply**: recupera el stash, pero conserva la entrada.
- **Pop**: recupera el stash y lo quita de la lista si la recuperación funciona.

Si el repositorio cambió mucho desde que creaste el stash, aplicarlo puede causar conflictos que hay que resolver a mano.

## Cuándo no usar stash

Stash es útil, pero no siempre es el mejor lugar para guardar trabajo importante a largo plazo.

Si un cambio ya tiene sentido por sí mismo y quizá quieras conservarlo, un commit normal en una rama suele ser más fácil de entender y más seguro que dejarlo mucho tiempo en un stash.

## Stashes en GitComet

Elige **Stash** en la barra de herramientas, o pulsa `Cmd+Shift+S` / `Ctrl+Shift+S`, para abrir **Create stash** con todos los cambios marcados. Escribe un nombre, revisa los archivos y elige **Stash**. Los cambios marcados se guardan y se quitan del árbol de trabajo.

### Guardar en un stash parte de tus cambios

Desmarca los archivos en los que quieres seguir trabajando. Para empezar por archivos concretos, selecciónalos en la lista de cambios en stage o sin stage, haz clic derecho en la selección y elige **Stash selected changes**.

Haz clic en un archivo de texto con seguimiento en el cuadro de diálogo para elegir fragmentos o líneas cambiadas en su diff. Los archivos sin seguimiento se guardan enteros. Si un archivo aparece tanto en **Staged** como en **Unstaged**, marca las dos filas para incluir todas sus ediciones. Las ediciones sin marcar se quedan en el árbol de trabajo.

Si algún archivo cambia mientras el cuadro de diálogo está abierto, GitComet lo señala. **Refresh** vuelve a cargar la lista y conserva lo que elegiste en los archivos que no cambiaron.

### Recuperar o eliminar un stash

El menú contextual de un stash existente ofrece **Apply stash**, **Pop stash**, **Create branch from stash** y **Drop stash**. Apply conserva la entrada para reutilizarla; un pop correcto la quita después de recuperar los cambios. Drop elimina la entrada guardada sin recuperarla. Los detalles del stash enumeran sus archivos, incluidos los que no tenían seguimiento cuando se guardó.

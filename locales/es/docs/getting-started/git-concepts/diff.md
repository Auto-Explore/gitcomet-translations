---
title: "Diff"
description: "Aprende qué muestran los diffs en Git, desde los cambios sin stage y en stage hasta las comparaciones entre commits y ramas."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 9
origin: ai
---

Un diff es una comparación que muestra qué cambió entre dos versiones de un archivo o de un estado del repositorio.

En lugar de mostrar todo el archivo desde cero, un diff se centra en las partes añadidas, eliminadas o modificadas.

## Por qué importan los diffs

Los diffs son una de las formas principales de revisar el trabajo en Git.

Te ayudan a responder preguntas como:

- ¿Qué cambió exactamente en este archivo?
- ¿Qué cambié que todavía no está en stage?
- ¿Qué está ya en stage para el próximo commit?
- ¿Qué cambió entre dos commits o ramas?

Sin diffs, sería mucho más difícil examinar y revisar el historial de Git.

## Diffs sin stage

Un **diff sin stage** compara tu [worktree](../worktree/) actual con el estado en stage.

Muestra los cambios que hiciste en local y que todavía no están en el [área de stage](../staging-area/).

Usa un diff sin stage cuando quieras revisar tus ediciones actuales antes de decidir si hacer stage de ellas.

## Diffs en stage

Un **diff en stage** compara el estado en stage con el último commit de tu rama actual.

Muestra lo que entraría en el próximo [commit](../commit/) si lo hicieras ahora mismo.

Usa un diff en stage cuando quieras comprobar que el próximo commit contiene exactamente lo que querías.

## Diffs de commits y ramas

Los diffs no son solo para el trabajo sin commit.

Git también puede mostrar diferencias:

- Entre dos commits.
- Entre dos ramas.
- Entre tu rama local y una rama remota.

Por eso los diffs son útiles para revisar código, resolver problemas y entender qué cambió con el tiempo.

## Cómo leer un diff

En lo básico:

- Las líneas añadidas se muestran como contenido nuevo.
- Las líneas eliminadas se muestran como contenido borrado.
- Las líneas cercanas sin cambios suelen incluirse como contexto.

Los colores y el formato exactos dependen de la herramienta, pero la idea es la misma: un diff resalta lo que cambió entre dos estados.

## Usar diffs en GitComet

GitComet usa diffs para ayudarte a examinar los cambios con seguridad antes de hacer commit o sincronizar el trabajo.

Por ejemplo, puedes usar los diffs para:

- Revisar las ediciones locales archivo por archivo.
- Confirmar qué está en stage.
- Examinar el contenido de un commit.
- Entender por qué Git indica que un archivo cambió.

Cambia entre la vista en línea y la vista en paralelo con `Option+I` / `Alt+I` y `Option+S` / `Alt+S`. Para comparaciones que entienden la sintaxis, cambia el motor de diff a [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic). Busca con `Cmd+F` / `Ctrl+F`, con opciones de mayúsculas, palabra completa, expresiones regulares y varias líneas.

El botón **∞** de la barra de herramientas del diff muestra todos los archivos cambiados en una sola vista con desplazamiento, y **Panel position**, en el menú del engranaje, coloca el diff junto a History o en su propia ventana. Consulta [Leer y buscar en un diff](/getting-started/reviewing-changes/#read-and-search-a-diff).

Para comparar revisiones, haz clic derecho en un commit, una rama o una etiqueta, abre **Compare** y márcalo para la comparación. Después elige **Compare with …** en el menú **Compare** del segundo elemento. **Compare with working tree** compara esa revisión con tus archivos actuales y se actualiza cuando cambian.

Consulta [Revisar cambios](/getting-started/reviewing-changes/) para el stage, la edición de archivos, las vistas previas de Markdown e imágenes, y blame.

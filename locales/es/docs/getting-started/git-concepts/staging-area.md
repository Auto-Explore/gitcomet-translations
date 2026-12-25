---
title: "Área de stage"
description: "Entiende qué es el área de stage de Git, para qué sirve y cómo controla lo que entra en el próximo commit."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 8
origin: ai
---

El área de stage contiene los cambios que has seleccionado para el próximo commit.

A veces también se la llama **índice**.

## Por qué Git tiene un área de stage

Git no te obliga a meter en el próximo [commit](../commit/) todos los cambios de tu [árbol de trabajo](../worktree/).

En su lugar, te da un paso intermedio entre editar y hacer commit. Ese paso es el área de stage.

Es útil porque te permite:

- Revisar qué debe entrar en el próximo commit.
- Hacer commit de solo una parte de tu trabajo actual.
- Mantener en commits separados los cambios que no están relacionados.
- Construir un historial más limpio y claro.

Sin el área de stage, cada commit tendría que incluir de una vez todos los cambios del árbol de trabajo.

## Árbol de trabajo y área de stage

El árbol de trabajo contiene tus ediciones locales actuales en el disco.

El área de stage contiene los cambios exactos que Git usará para crear el próximo commit.

Es decir, un archivo puede estar:

- cambiado en el árbol de trabajo, pero aún sin stage
- en stage para el commit
- en stage solo en parte

Esta separación es una parte esencial del funcionamiento de Git.

## Stage de todos los cambios o de algunos

A veces quieres hacer stage de todo lo que cambiaste. Otras veces, solo de una parte.

Por ejemplo, puedes:

- Hacer stage de todos los archivos cuando una tarea está terminada y todo va junto.
- Hacer stage de un solo archivo si los demás no tienen relación.
- Hacer stage de una parte de un archivo si hiciste en él dos cambios distintos y quieres commits separados.

Los commits suelen entenderse mejor cuando cada uno contiene un solo cambio claro. El área de stage te ayuda a construirlos así.

## Qué pasa al hacer commit

Cuando creas un commit, Git usa el contenido en stage, no todo el árbol de trabajo.

Es decir:

- Los cambios en stage entran en el commit nuevo.
- Los cambios sin stage se quedan en tu árbol de trabajo.
- Puedes seguir trabajando después del commit sin perder esas ediciones sin stage.

## Stage en GitComet

GitComet te da controles para mover cambios dentro y fuera del área de stage.

Con ellos puedes:

- Hacer stage de un archivo completo.
- Hacer stage de fragmentos o líneas sueltas directamente desde el margen del diff.
- Quitar del stage un archivo que ya no quieres en el próximo commit.
- Quitar del stage fragmentos o líneas seleccionados sin perder esas ediciones en tu árbol de trabajo.
- Revisar el diff en stage antes de hacer commit.

Si no tienes claro qué entrará en el commit, lo más seguro es mirar el stage, porque es lo que Git usará al crearlo.

En un diff sin procesar del árbol de trabajo, `Space` hace stage del archivo actual, o lo deshace, y pasa a un archivo contiguo. Consulta [Revisar cambios](/getting-started/reviewing-changes/#stage-only-what-belongs-in-the-commit) para ver el flujo de trabajo completo.

---
title: "La bandeja de entrada de revisiones"
navTitle: "Revisión"
description: "Abre Review en GitComet Pro para ver las pull requests que te esperan, las revisiones que empezaste y las ramas y worktrees locales que puedes revisar."
section: pro-review
sectionTitle: "Revisión"
sectionOrder: 104
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

Review es una vista de la barra de acciones del repositorio, junto a History. Se abre en la bandeja de entrada de revisiones: todo lo que podrías revisar en este repositorio.

## Qué muestra la bandeja de entrada

El grupo **Inbox** de la barra lateral filtra la lista.

- **Your turn**: pull requests en las que se pide tu revisión, revisiones tuyas con commits nuevos y tus propias pull requests que te necesitan, por ejemplo después de una comprobación fallida o de una solicitud de cambios.
- **In progress**: revisiones que empezaste, tus propias pull requests en borrador y el trabajo local. El trabajo local es cada rama por delante de la rama base, el árbol de trabajo y cada worktree vinculado.
- **Waiting on others**: todas las demás pull requests abiertas.
- **Everything**: todo lo anterior.

Las pull requests vienen de todos los remotos aprobados de esta copia local, así que la bandeja de entrada necesita una [conexión con la plataforma](/pro/forge-connections/) y un [repositorio aprobado](/pro/forge-connections/approve-repositories/) para mostrarlas. Para ver solo un remoto, elígelo en lugar de **All remotes**.

Cada fila muestra **Status**, **Checks** y **Last activity**. Una revisión cuya pull request o rama ha avanzado desde que la leíste muestra **New commits**. Pulsa `/` para buscar en la lista.

Cuando no hay nada que revisar, la bandeja de entrada muestra **Nothing new to review**.

## Abrir una revisión

Selecciona una fila para verla en el panel de detalles. Elige **Start review**, o **Resume review** si ya la empezaste, o pulsa `Enter`.

## Revisar algo que no aparece en la lista

En **Start a review**, en la barra lateral:

- **Working tree** revisa los cambios en stage, sin stage y sin seguimiento respecto a `HEAD`.
- **A branch or range** compara una base y un head que tú eliges. La comparación empieza donde el head se separó de la base, igual que en una pull request.
- **PR by number**, o `Cmd+K` / `Ctrl+K`, abre una pull request que la lista no ha cargado.

## Revisiones sin plataforma

Las ramas, los worktrees y los rangos se revisan igual que las pull requests: marcas archivos, escribes notas y terminas con una decisión. Sin plataforma, los comentarios se guardan en el dispositivo como notas y **Record decision** guarda la decisión con el contenido que leíste. No se envía nada a ningún sitio.

## Siguiente

- [Revisar una pull request](/pro/review/review-a-pull-request/)
- [Comentarios, borradores e hilos](/pro/review/comments/)
- [Aprobar o solicitar cambios](/pro/review/verdicts/)
- [Comprobaciones y fusión](/pro/review/checks-and-merging/)

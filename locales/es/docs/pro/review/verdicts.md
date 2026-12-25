---
title: "Aprobar o solicitar cambios"
navTitle: "Aprobar y solicitar cambios"
description: "Termina una revisión en GitComet Pro con Comment, Approve o Request changes y mira qué veredictos acepta cada plataforma."
section: pro-review
sectionTitle: "Revisión"
sectionOrder: 104
order: 4
reviewedVersion: "1.1.0"
origin: ai
---

Cuando hayas leído una pull request, termina la revisión para enviar a la plataforma tu veredicto, tu resumen y todos tus borradores como una sola revisión.

## Terminar una revisión

1. Selecciona **Finish review** en la cabecera. También se abre cuando marcas tú el último archivo.
2. Comprueba el resumen: cuántos archivos quedan por revisar, cuántos hilos siguen abiertos y cuántos comentarios en borrador se publicarán.
3. Elige un veredicto: **Comment**, **Approve** o **Request changes**. Solo se ofrecen los veredictos que la plataforma acepta para esta pull request.
4. Escribe un resumen si quieres.
5. Selecciona **Finish review**. El veredicto, el resumen y tus borradores se publican en la plataforma.

El veredicto se aplica a la versión que estás leyendo. Enviar la revisión nunca fusiona; consulta [Comprobaciones y fusión](/pro/review/checks-and-merging/).

**Exit review** termina la revisión sin veredicto y no publica nada.

Al terminar, la pestaña **Discussion** muestra cómo acabó la revisión, por ejemplo **You approved this** o **You asked for changes**. **Open pull request page** abre la pull request en Explore, donde puedes fusionarla.

Para cambiar tu veredicto, termina la revisión otra vez con uno distinto.

## Veredictos por plataforma

Para conocer la compatibilidad de cada versión, consulta la [tabla de compatibilidad con plataformas](/gitcomet-pro/forge-support-matrix/).

| Plataforma | Veredictos disponibles |
| --- | --- |
| GitHub y GitHub Enterprise | Comment, Approve, Request changes |
| GitLab | Comment, Approve. Request changes en GitLab 18.11 y posteriores. |
| Azure DevOps | Comment, Approve |
| Bitbucket Cloud | Comment, Approve, Request changes |
| Bitbucket Data Center | Comment, Approve, Request changes, que se registra como **Needs work** |
| Gitea y Forgejo | Comment, Approve, Request changes |

En GitHub, quien creó una pull request solo puede comentarla, y una pull request en borrador solo admite comentarios. En ambos casos GitComet ofrece únicamente **Comment**. Sabe quién eres por la cuenta de la plataforma que usa la conexión, no por la etiqueta de la conexión.

## Sin plataforma

Una rama, un worktree o un rango no tienen una plataforma a la que enviar nada. **Finish review** ofrece las tres decisiones y **Record decision** guarda la decisión en el dispositivo con el contenido que leíste.

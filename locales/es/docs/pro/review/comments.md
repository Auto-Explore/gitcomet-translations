---
title: "Comentarios, borradores e hilos"
navTitle: "Comentarios, borradores e hilos"
description: "Comenta líneas en GitComet Pro, publica al momento o guarda un borrador para tu revisión, responde y resuelve hilos, y continúa una revisión pendiente."
section: pro-review
sectionTitle: "Revisión"
sectionOrder: 104
order: 3
reviewedVersion: "1.1.0"
origin: ai
---

Los comentarios de Review son los propios comentarios de la plataforma. Aparecen en el diff después de la línea a la que pertenecen y en la pestaña **Discussion**.

## Comentar líneas

1. Selecciona las líneas en el diff, o haz clic derecho en una, y elige **Comment**. La tecla `C` comenta las líneas seleccionadas.
2. Escribe el comentario.
3. Elige cómo enviarlo:
   - **Comment** lo publica ya en la pull request.
   - **Save as draft** lo guarda hasta que [termines la revisión](/pro/review/verdicts/). Los borradores se publican junto con tu veredicto.

Si la publicación falla, el cuadro de comentario sigue abierto con tu texto y explica el motivo. Si el repositorio no tiene conexión con la plataforma o no está aprobado, el comentario se guarda en el dispositivo como nota.

El margen del diff muestra las iniciales de quienes comentaron una línea y la lista **Changed files** muestra el número de comentarios de cada archivo. **Hide comment** oculta la tarjeta de un comentario en el diff; el marcador del margen la vuelve a mostrar.

## Hilos

Cada comentario es un hilo. Un hilo muestra quién lo escribió, un distintivo **Author** cuando es de quien creó la pull request, la hora, las reacciones y las respuestas.

- **Write a reply** responde en el hilo.
- **Resolve** lo resuelve y **Reopen** lo vuelve a abrir, en las plataformas que permiten resolver hilos.
- **Edit** y **Delete** cambian tus propios comentarios donde la plataforma lo permite.
- Un comentario cuyas líneas han cambiado después se marca como **Outdated**.

## Revisiones pendientes

En GitHub, Gitea, Forgejo y Bitbucket Data Center, una revisión que empezaste en el sitio web de la plataforma y no enviaste es tu revisión pendiente. GitComet la retoma: los borradores que guardas se añaden a ella y **Finish review** la envía con sus comentarios. Mientras hay una revisión pendiente, la plataforma no acepta otra a la vez, así que **Comment** espera y lo indica; **Save as draft** sigue funcionando.

En GitLab, los borradores son notas en borrador de GitLab, que también puedes ver en gitlab.com hasta que se publican.

## Extras de cada plataforma

Algunas plataformas añaden sus propias secciones a las pestañas de detalles:

- **Suggestions** en GitLab enumera los cambios sugeridos. Al aplicar uno, se crea un commit en la rama de origen después de que lo confirmes.
- **Tasks and blockers** en Bitbucket enumera las tareas de la pull request.
- **Merge train** en GitLab 17.11 y posteriores muestra el lugar de la pull request en el tren.

## Siguiente

[Aprobar o solicitar cambios](/pro/review/verdicts/).

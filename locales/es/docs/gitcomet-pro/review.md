---
title: "Revisión"
description: "Revisa archivo por archivo pull requests, ramas y trabajo sin commit en GitComet Pro. La bandeja de entrada muestra lo que te espera, las marcas recuerdan el contenido que leíste y Finish review publica tu decisión."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 6
reviewedVersion: "1.1.0"
origin: ai
---

Review te permite leer un cambio archivo por archivo en la lista de archivos y la vista de diff del propio GitComet, y recuerda lo que ya leíste. Ábrelo con la pestaña **Review**, junto a History.

Review lee el cambio de tu repositorio local de Git. Revisar nunca hace stage, commit ni fusión de nada.

## La bandeja de entrada de revisiones

Review se abre con una bandeja de entrada con todo lo que puedes revisar en este repositorio. El grupo **Inbox** de la barra lateral filtra la lista:

| Filtro | Qué muestra |
| --- | --- |
| **Everything** | Todas las filas de abajo. |
| **Your turn** | Las pull requests en las que se pide tu revisión, tus revisiones que tienen commits nuevos y tus propias pull requests que te necesitan, por ejemplo después de una comprobación fallida o de una solicitud de cambios. |
| **In progress** | Las revisiones que empezaste, tus pull requests en borrador y el trabajo local: las ramas que van por delante de la rama base, el árbol de trabajo y los worktrees vinculados. |
| **Waiting on others** | Todas las demás pull requests abiertas. |

Las pull requests vienen de todos los remotos aprobados de la copia local que tienen una [conexión con la plataforma](../forge-connections/). Elige un remoto en lugar de **All remotes** para mostrar solo ese. Las pull requests fusionadas no aparecen.

**Search reviews**, o `/`, filtra la lista. Los dos botones de icono de la cabecera de la lista la limitan a **Needs attention** o **Changed since review**. Una fila cuya pull request o rama avanzó desde que la leíste muestra **New commits** en la columna **Status**.

Selecciona una fila para ver su vista previa en el panel **Details** y después elige **Start review** o **Resume review**, o pulsa `Enter`.

### Empezar una revisión de otra cosa

En **Start a review**, en la barra lateral:

- **Working tree** revisa los cambios en stage, sin stage y sin seguimiento respecto a `HEAD`.
- **A branch or range** compara cualquier base y head. La comparación empieza donde el head se separó de la base, como en una pull request.
- **PR by number**, o `Cmd+K` / `Ctrl+K`, abre una pull request que la lista no ha cargado. En GitLab aparece como **MR by number**.

## Leer y marcar archivos

Selecciona un archivo para ver su diff. Marca cada archivo como revisado cuando lo hayas leído. La marca registra el contenido que leíste: si el archivo cambia después, muestra **Changed since review** y hay que revisarlo otra vez.

Con **Scroll through all files** activado en la barra de herramientas del diff, Review muestra todos los archivos en una sola vista con desplazamiento. La cabecera de cada archivo tiene una casilla que lo marca sin salir de ahí, y `R` marca el archivo actual sin desplazar la vista.

Con **Auto-mark** activado en la barra inferior del diff, un archivo se marca como revisado cuando has pasado por todos sus cambios. Global Settings → **Code Review** → **Automatically mark viewed files reviewed** decide si Auto-mark empieza activado.

En GitHub, los archivos que marcas como vistos también se sincronizan con la pull request. En las demás plataformas, las marcas se quedan en este dispositivo.

Si el autor hace push mientras lees, un aviso indica que hay una versión más nueva esperando. Sigues leyendo la versión que abriste hasta que eliges **Advance**; las marcas de los archivos sin cambios se conservan.

| Tecla | Acción |
| --- | --- |
| `J` | Archivo siguiente |
| `K` | Archivo anterior |
| `R` | Marcar el archivo como revisado, o quitar la marca |
| `U` | Marcar el archivo como no revisado |
| `C` | Comentar las líneas seleccionadas |
| `E` | Mostrar las comprobaciones |
| `Esc` | Volver a la bandeja de entrada |
| `?` | Mostrar estas teclas |

Las mismas acciones están en la paleta de comandos, en **Review:**. En la bandeja de entrada, `Up` / `Down` o `K` / `J` recorren las filas, y `Home` / `End` van a la primera o a la última.

## Pestañas de los detalles

El panel **Details** tiene estas pestañas para la revisión abierta:

- **Context**: de qué trata el cambio y por dónde empezar, los archivos relacionados y los propietarios del archivo seleccionado.
- **Evidence**: los **Checks** de la pull request y sus anotaciones.
- **Impact**: el entorno del archivo seleccionado, como llamadas nuevas, código que lo llama y pruebas relacionadas.
- **Hotspots**: con qué frecuencia ha cambiado hace poco el código modificado.
- **Discussion**: los hilos de comentarios de la pull request. Responde, resuelve, edita y elimina comentarios, y añade los tuyos en las líneas seleccionadas. Los comentarios cuyas líneas han cambiado se marcan como **Outdated**.
- **Activity**: otras acciones que ofrece la plataforma para la pull request, como sus notificaciones.

## Terminar una revisión

Elige **Finish review**. También se abre al marcar tú el último archivo. GitComet Pro muestra cuántos archivos te faltan por revisar, cuántos hilos siguen abiertos y cuántos borradores de comentario va a publicar. Elige **Comment**, **Approve** o **Request changes**, y después **Finish review** para publicar en la plataforma tu revisión y sus borradores de comentario.

**Exit review** termina la revisión sin veredicto y no publica nada.

Para una rama, un rango o trabajo sin commit no hay nada que publicar, así que el botón dice **Record decision** y la decisión se queda en este dispositivo.

Al terminar, **Discussion** muestra cómo acabó la revisión, por ejemplo **You approved this**, con **Open pull request page** para continuar en [Explore](../explore/).

## Revisar con IA

En una pull request, la pestaña **Report** contiene el informe de la IA: los agentes de programación que elijas revisan la pull request y un modelo coordinador combina sus respuestas en hallazgos. Consulta [Informes de revisión de la IA](../ai-features/#ai-review-reports).

## Pull requests apiladas

Cuando una pull request forma parte de una pila, Review muestra las pull requests relacionadas y ofrece acciones para mantener la pila, como **Rebase stack**, **Merge bottom PR** y **Open next PR**.

---
title: "Explore"
description: "Usa el espacio de trabajo Explore de GitComet Pro para ver, filtrar, crear y fusionar pull requests, trabajar con incidencias e iniciar, seguir y repetir ejecuciones de flujos de trabajo en los remotos aprobados de una copia local."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 5
reviewedVersion: "1.1.0"
origin: ai
---

Explore muestra lo que pasa en la plataforma con el repositorio abierto: sus pull requests, sus incidencias y las ejecuciones de sus flujos de trabajo. Ábrelo con la pestaña **Explore**, junto a History y Review.

Explore necesita una [conexión con la plataforma](../forge-connections/) del repositorio, y el repositorio debe estar aprobado en este dispositivo. Hasta entonces, Explore muestra **Repository approval required** con un botón para resolverlo.

Las acciones que ves dependen de tu versión de la aplicación y de la versión de la plataforma. Para versiones antiguas de GitHub Enterprise Server y las capacidades de cada plataforma, consulta la [Tabla de compatibilidad con plataformas](../forge-support-matrix/).

## Resumen

Explore se abre en **Overview**, que muestra las pull requests abiertas, las incidencias y las ejecuciones de todos los remotos aprobados de la copia local. La barra lateral enumera **Overview**, después **Pull requests**, **Issues** y **Actions**, cada uno con un contador. En GitLab aparecen como **Merge requests** y **Pipelines**.

- **Remotes**, en la barra lateral, limita todas las listas de **All remotes** a un solo remoto.
- **Saved groups** guarda un filtro que usas a menudo, como **Opened by me** o **Review requested**. Un grupo se queda en este dispositivo para este repositorio y esta cuenta.
- **New**, en la cabecera, crea una pull request o una incidencia.

Selecciona una fila para ver su vista previa en el panel **Details**. Elige **Open**, o pulsa `Enter`, para ver la página completa. Atrás y Adelante recorren las listas, búsquedas y páginas que abriste en Explore, Review e History.

### Buscar y filtrar una lista

**Search**, o `/`, filtra las filas que la lista ha cargado. **Search forge**, en la paleta de comandos, lleva al mismo campo. Un grupo guardado puede incluir un texto de búsqueda, que la propia plataforma busca cuando lo admite.

La lista de pull requests tiene un menú de vista en la cabecera con **Open**, **Yours**, **Review requested**, **Drafts**, **Merged** y **Closed**. El botón **Filters** limita las filas cargadas por **Author**, **Label**, **Milestone**, **Reviews** y **Assignee**, y **Clear filters** quita los filtros. Un filtro solo aparece cuando la lista de la plataforma incluye esa información.

Haz clic en el encabezado de una columna para ordenar las filas cargadas. Arrastra el borde de una columna para cambiar su ancho y haz doble clic en el borde para restablecerlo. La columna **Status** empieza con las comprobaciones superadas sobre el total; un `+` al final significa que todavía están llegando resultados.

## Pull requests

La página de una pull request tiene las pestañas **Overview**, **Commits** y **Checks**. Para leer los archivos cambiados, elige **Review**, que abre la pull request en [Review](../review/).

Las acciones disponibles dependen de tu plataforma, de los permisos y del estado de la pull request.

- comentar, y aprobar o solicitar cambios;
- fusionarla en la plataforma, que sigue aplicando sus comprobaciones obligatorias y sus reglas de rama;
- **Mark pull request ready** o **Convert pull request to draft**, **Close pull request** o **Reopen pull request**, y **Edit** para cambiar su título y su descripción;
- asignar etiquetas, editar las personas asignadas y solicitar revisiones desde listas con búsqueda;
- hacer checkout de la versión actual de la pull request con **Check out**; antes, haz commit o stash de los cambios locales;
- abrirla en el navegador con **Open on GitHub**, o con el nombre de tu plataforma.

En GitHub puedes pedir una revisión a un equipo. **Load teams** enumera los equipos cuando tu token puede leerlos; si no, escribe `@organization/team` en el campo de revisores.

### Crear una pull request

**New** → **Create a pull request** abre el formulario. En GitLab aparece como **Create a merge request**.

1. Elige las ramas en **From** e **Into**. Los archivos cambiados aparecen debajo del formulario, y al seleccionar uno se muestra su diff en **Details**.
2. Si la rama o sus commits más nuevos todavía no están en la plataforma, elige **Push branch** o **Push commits** en el formulario.
3. Escribe el título y la descripción. La descripción tiene las pestañas **Write** y **Preview**, botones de formato y las plantillas del repositorio en **Templates**.
4. Elige **Open draft pull request** u **Open pull request**. El menú junto al botón cambia entre **Draft** y **Ready for review**. El borrador es la opción predeterminada cuando la plataforma admite borradores.

Con la IA activada, una sola solicitud redacta el título y la descripción. Solo rellena los campos que están vacíos. Una pull request sin terminar se queda en **Draft**, en la barra lateral, hasta que la abras o la descartes.

### Después de una fusión

Después de fusionar, el cuadro de diálogo sigue abierto hasta que la plataforma confirma la fusión. Si la fusión está en cola, **Check again** consulta el resultado sin fusionar por segunda vez.

A continuación, **Clean up leftovers?** enumera lo que dejó la pull request, cada cosa con una casilla:

- la rama local, con la opción de cambiar antes a la rama base si es la rama actual;
- la rama remota;
- un worktree vinculado. Al quitar un worktree se elimina su carpeta, incluidos los archivos ignorados.

Elige **Delete leftovers**, o **Done** para conservarlo todo. Una notificación indica cuántas cosas se eliminaron o cuáles no se pudieron eliminar.

En GitHub, una pull request fusionada también ofrece **Delete branch**. Elimina la rama de la pull request en la plataforma después de una confirmación, y tu rama local se conserva. El token necesita **Contents: Read and write**.

## Incidencias

En GitHub, GitLab, Gitea y Forgejo, la sección **Issues** enumera las incidencias del repositorio. Abre una para leer y añadir comentarios, editarla, cambiar sus etiquetas y las personas asignadas, o cerrarla y volver a abrirla. **Create issue** crea una nueva.

## Acciones

**Actions** enumera las ejecuciones y, en **Workflows**, los flujos de trabajo disponibles para tu plataforma. Su menú de vista ofrece **All runs**, **In progress**, **Failed**, **Passed** y **Workflows**. Abre una ejecución para ver los trabajos, registros o artefactos que admite tu conexión. Mientras una ejecución sigue en marcha, Explore la sigue y la actualiza hasta que termina.

Un trabajo terminado se abre en su primer paso fallido o cancelado, y los demás pasos se cargan cuando los seleccionas. **Full log** muestra el trabajo entero. En GitHub Enterprise Server anterior a 3.23, Explore carga en su lugar el registro del trabajo completo.

Según la plataforma, puedes usar **Re-run**, **Re-run failed jobs**, **Re-run job** y **Cancel run** en una ejecución, y **Approve workflow** en una que espera aprobación.

### Iniciar una ejecución de un flujo de trabajo

1. En **Workflows**, selecciona un flujo de trabajo y elige **Run workflow**.
2. Elige la rama o etiqueta donde ejecutarlo y rellena las entradas del flujo de trabajo. El formulario lee las entradas del archivo del flujo de trabajo en la plataforma, en esa referencia, porque ese es el archivo que la plataforma va a ejecutar.
3. Confirma. GitComet Pro pregunta antes de cada ejecución, porque una ejecución no se puede deshacer, y nunca repite ninguna por su cuenta.

Cuando GitComet puede identificar la ejecución nueva, Explore la selecciona y la sigue. El formulario de ejecución está disponible en GitHub, GitLab, Gitea desde 1.25, Forgejo desde 15, Bitbucket Cloud y Azure DevOps para pipelines YAML. Con Bitbucket Data Center, usa el servicio de CI externo para iniciar una compilación.

La configuración que un archivo de flujo de trabajo incluye o importa de otro lugar no se lee, y el formulario lo indica.

## Lo que puede hacer Explore depende de tu token

Explore nunca puede hacer más de lo que permiten tu cuenta de la plataforma y su credencial. Si una acción falla o no aparece, revisa los permisos indicados para tu plataforma en [Conexiones con plataformas](../forge-connections/#forge-setup).

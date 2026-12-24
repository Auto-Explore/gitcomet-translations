# The headings of the first columns.
# origin: ai
matrix-operation = Operación
    .area = Área
    .release = Versión de GitComet Pro

# Above a table with a selection of operations.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-selected = Operaciones seleccionadas en Pro { $release }

# Above a table: the forge, the area, and the release of GitComet Pro.
# $forge: the name of a forge, such as GitHub.
# $area: an area, such as Pull requests.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-of-forge = { $forge } · { $area } en Pro { $release }

# Above a table that compares releases of GitComet Pro.
# origin: ai
matrix-private = Abrir una pull request privada aprobada

# In that table: a release of GitComet Pro and the day it came out.
# $release: a version number, such as 1.0.4.
# $date: a date, such as 10 November 2026.
# origin: ai
matrix-released = Pro { $release }, publicado el { $date }

# A GitHub Enterprise Server (GHES) whose version GitComet could not find out.
# origin: ai
matrix-ghes-undetected = GHES sin detectar
    .heading = GHES sin detectar

# $product: the name of a forge, such as Gitea.
# $version: a version number, such as 1.26.
# origin: ai
matrix-requires = Requiere { $product } { $version } o posterior.

# In the list of versions: a heading.
# $release: a forge and its version, such as Gitea 1.26.
# origin: ai
matrix-and-later = { $release } y posteriores

# A condition after either of the two texts above.
# origin: ai
matrix-condition =
    .if-enabled = El proyecto debe activar los merge trains.
    .licensed-feature = GitLab debe confirmar que el proyecto tiene la función con licencia.

# HTTP 405 is an error code. The text ends with a link.
# origin: ai
matrix-issue-threads = <strong>Gitea 1.23.0, 1.24.0 y 1.25.0 · Hilos de revisión.</strong> Al resolver o reabrir un hilo se devuelve HTTP 405 y su estado no cambia. Consulta con quien administra el servidor sobre Gitea 1.26 o posterior. Ambas acciones funcionaron en 1.26.0 y 1.27.1.
    .link = Rutas de revisión de Gitea

# HTTP 404 is an error code. Gitea Actions is a name. The text ends with a link.
# origin: ai
matrix-issue-runs = <strong>Gitea 1.27.1 · Ejecuciones de flujos de trabajo.</strong> Al cancelar una ejecución en cola o aprobar una ejecución retenida de un fork desde GitComet se devuelve HTTP 404. La ejecución sigue en cola o a la espera de aprobación. Abre la ejecución en Gitea Actions para comprobar su estado.
    .link = Rutas de Gitea Actions

# An area: signing in to a forge and choosing repositories.
# origin: ai
matrix-connection = Conexión

# An area: a repository on the forge.
# origin: ai
matrix-repository = Repositorio

# An area: Explore is GitComet Pro's view of pull requests and issues. The word is the name of that view.
# origin: ai
matrix-explore = Explore

# An area: issues in the issue tracker.
# origin: ai
matrix-issues = Incidencias

# An area: labels and assignees of issues.
# origin: ai
matrix-issues-and-labels = Incidencias y etiquetas

# An area: a pull request as a whole.
# origin: ai
matrix-pull-requests = Pull requests

# An area: the comments on a pull request.
# origin: ai
matrix-conversation = Conversación

# An area: reviewing the changes of a pull request.
# origin: ai
matrix-review = Revisión

# An area: a verdict is a reviewer's decision about a pull request.
# origin: ai
matrix-review-verdict = Veredicto de la revisión

# An area: tasks, suggested changes and attachments.
# origin: ai
matrix-review-tools = Herramientas de revisión

# An area: merging a pull request and what happens to its branch.
# origin: ai
matrix-merge-and-history = Fusión e historial

# An area: a stack is a chain of pull requests where each one builds on the one below. PR means pull request.
# origin: ai
matrix-pr-stacks = Pilas de PR

# An area: CI means continuous integration: automatic builds and tests.
# origin: ai
matrix-ci-workflows = Flujos de trabajo de CI

# An area: a run consists of jobs, and each job writes a log.
# origin: ai
matrix-ci-jobs-and-logs = Trabajos y registros de CI

# An area: what a person can do with a run.
# origin: ai
matrix-ci-run-actions = Acciones de ejecución de CI

# An operation in the area “Connection”.
# origin: ai
matrix-connect-with-a-token = Conectar con un token

# An operation in the area “Connection”.
# origin: ai
matrix-connect-using-browser-sign-in = Conectar iniciando sesión en el navegador

# An operation in the area “Connection”.
# origin: ai
matrix-discover-repositories-accessible-to-the-account = Descubrir los repositorios accesibles para la cuenta

# An operation in the area “Connection”. Approve: allow GitComet to work with the repository.
# origin: ai
matrix-approve-a-discovered-repository-on-this-device = Aprobar en este dispositivo un repositorio descubierto

# An operation in the area “Repository”.
# origin: ai
matrix-check-the-current-account-s-access-to-an-approved-repository = Comprobar el acceso de la cuenta actual a un repositorio aprobado

# An operation in the area “Repository”.
# origin: ai
matrix-publish-a-new-repository = Publicar un repositorio nuevo

# An operation in the area “Repository”.
# origin: ai
matrix-read-issue-and-pull-request-templates = Leer las plantillas de incidencias y pull requests

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-pull-requests-or-merge-requests = Listar y abrir pull requests o merge requests

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-issues = Listar y abrir incidencias

# An operation in the area “Explore”.
# origin: ai
matrix-search-pull-requests-and-supported-issue-lists = Buscar pull requests y listas de incidencias compatibles

# An operation in the area “Issues”.
# origin: ai
matrix-create-an-issue = Crear una incidencia

# An operation in the area “Issues”.
# origin: ai
matrix-edit-the-title-or-body-of-an-issue = Editar el título o el cuerpo de una incidencia

# An operation in the area “Issues”.
# origin: ai
matrix-close-or-reopen-an-issue = Cerrar o reabrir una incidencia

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-repository-labels = Listar las etiquetas del repositorio

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-labels-on-an-issue-or-pull-request = Asignar etiquetas a una incidencia o pull request

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-eligible-issue-assignees = Listar las personas a las que se puede asignar una incidencia

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-issue-assignees = Asignar una incidencia a alguien

# An operation in the area “Pull requests”.
# origin: ai
matrix-create-a-pull-request = Crear una pull request

# An operation in the area “Pull requests”.
# origin: ai
matrix-edit-a-pull-request = Editar una pull request

# An operation in the area “Pull requests”.
# origin: ai
matrix-close-or-decline-a-pull-request = Cerrar o rechazar una pull request

# An operation in the area “Pull requests”.
# origin: ai
matrix-reopen-a-closed-or-declined-pull-request = Reabrir una pull request cerrada o rechazada

# An operation in the area “Pull requests”.
# origin: ai
matrix-convert-a-pull-request-to-draft = Convertir una pull request en borrador

# An operation in the area “Pull requests”.
# origin: ai
matrix-mark-a-draft-pull-request-ready-for-review = Marcar una pull request en borrador como lista para revisar

# An operation in the area “Pull requests”. Head: the newest commit of the pull request. Worktree: a second working folder of a Git repository.
# origin: ai
matrix-check-out-the-reviewed-head-into-a-worktree = Hacer checkout del commit más reciente revisado en un worktree

# An operation in the area “Pull requests”. Either side: the old and the new version of a file.
# origin: ai
matrix-list-changed-files-and-read-either-side-of-a-change = Listar los archivos cambiados y leer cualquiera de los dos lados de un cambio

# An operation in the area “Pull requests”.
# origin: ai
matrix-list-commits-in-a-pull-request = Listar los commits de una pull request

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-a-single-commit-diff-from-the-forge = Leer el diff de un solo commit desde la plataforma

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-commit-checks-or-policy-status-for-a-pull-request = Leer las comprobaciones del commit o el estado de las políticas de una pull request

# An operation in the area “Pull requests”. Check: the result of an automatic test on a commit.
# origin: ai
matrix-read-check-summaries-for-several-pull-requests = Leer resúmenes de comprobaciones de varias pull requests

# An operation in the area “Pull requests”. Annotation: a note that an automatic check leaves on a line of code.
# origin: ai
matrix-read-individual-check-annotations = Leer anotaciones individuales de las comprobaciones

# An operation in the area “Pull requests”. Job log: the output of an automatic test.
# origin: ai
matrix-open-a-verified-check-s-matching-job-log = Abrir el registro del trabajo que corresponde a una comprobación verificada

# An operation in the area “Conversation”.
# origin: ai
matrix-read-the-pull-request-conversation = Leer la conversación de la pull request

# An operation in the area “Conversation”.
# origin: ai
matrix-post-a-comment = Publicar un comentario

# An operation in the area “Conversation”.
# origin: ai
matrix-edit-a-posted-comment = Editar un comentario publicado

# An operation in the area “Conversation”.
# origin: ai
matrix-delete-a-posted-comment = Eliminar un comentario publicado

# An operation in the area “Conversation”.
# origin: ai
matrix-add-or-remove-a-reaction = Añadir o quitar una reacción

# An operation in the area “Conversation”.
# origin: ai
matrix-read-pull-request-activity = Leer la actividad de la pull request

# An operation in the area “Conversation”. Subscription: whether the person gets notifications about it.
# origin: ai
matrix-read-or-change-a-pull-request-subscription = Leer o cambiar la suscripción a una pull request

# An operation in the area “Review”.
# origin: ai
matrix-read-review-threads-and-their-comments = Leer los hilos de revisión y sus comentarios

# An operation in the area “Review”.
# origin: ai
matrix-post-an-inline-review-comment = Publicar un comentario de revisión en una línea

# An operation in the area “Review”.
# origin: ai
matrix-reply-to-an-existing-review-thread = Responder a un hilo de revisión existente

# An operation in the area “Review”.
# origin: ai
matrix-resolve-or-reopen-a-review-thread = Resolver o reabrir un hilo de revisión

# An operation in the area “Review”. Pending review: comments that only their author sees until the review is submitted.
# origin: ai
matrix-keep-a-pending-review-until-submission = Mantener una revisión pendiente hasta enviarla

# An operation in the area “Review”.
# origin: ai
matrix-submit-an-existing-pending-review-on-the-forge = Enviar una revisión pendiente que ya existe en la plataforma

# An operation in the area “Review”.
# origin: ai
matrix-discard-an-existing-pending-review-on-the-forge = Descartar una revisión pendiente que ya existe en la plataforma

# An operation in the area “Review”.
# origin: ai
matrix-append-a-comment-to-an-existing-pending-review-on-the-forge = Añadir un comentario a una revisión pendiente que ya existe en la plataforma

# An operation in the area “Review”.
# origin: ai
matrix-read-or-submit-a-review = Leer o enviar una revisión

# An operation in the area “Review”.
# origin: ai
matrix-dismiss-a-submitted-review = Descartar una revisión enviada

# An operation in the area “Review”.
# origin: ai
matrix-mark-or-unmark-a-file-as-viewed = Marcar o desmarcar un archivo como visto

# An operation in the area “Review”.
# origin: ai
matrix-list-candidate-reviewers = Listar posibles revisores

# An operation in the area “Review”.
# origin: ai
matrix-request-or-remove-individual-reviewers = Solicitar o quitar revisores individuales

# An operation in the area “Review”.
# origin: ai
matrix-look-up-teams-and-request-or-remove-team-reviewers = Buscar equipos y solicitar o quitar equipos revisores

# An operation in the area “Review verdict”.
# origin: ai
matrix-comment-without-a-verdict = Comentar sin veredicto

# An operation in the area “Review verdict”. The verdict: the changes are good.
# origin: ai
matrix-approve = Aprobar

# An operation in the area “Review verdict”. The verdict: something has to change first.
# origin: ai
matrix-request-changes = Solicitar cambios

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-approval = Retirar la aprobación

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-a-request-for-changes = Retirar una solicitud de cambios

# An operation in the area “Review verdict”. A verdict of Azure DevOps. Shown there as “Approve with suggestions”.
# origin: ai
matrix-approve-with-suggestions = Aprobar con sugerencias

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the reviewer waits for the author. Shown there as “Wait for author”.
# origin: ai
matrix-vote-waiting-for-author = Votar a la espera del autor

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the changes are refused.
# origin: ai
matrix-reject = Rechazar

# An operation in the area “Review verdict”. Take a verdict back, on Azure DevOps.
# origin: ai
matrix-clear-the-review-vote = Borrar el voto de la revisión

# An operation in the area “Review tools”.
# origin: ai
matrix-list-structured-review-tasks = Listar tareas de revisión estructuradas

# An operation in the area “Review tools”.
# origin: ai
matrix-create-or-edit-a-review-task = Crear o editar una tarea de revisión

# An operation in the area “Review tools”.
# origin: ai
matrix-resolve-or-reopen-a-review-task = Resolver o reabrir una tarea de revisión

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-review-task = Eliminar una tarea de revisión

# An operation in the area “Review tools”.
# origin: ai
matrix-read-suggested-changes = Leer los cambios sugeridos

# An operation in the area “Review tools”.
# origin: ai
matrix-apply-a-suggested-change-to-the-pull-request = Aplicar un cambio sugerido a la pull request

# An operation in the area “Review tools”.
# origin: ai
matrix-list-pull-request-attachments = Listar los adjuntos de la pull request

# An operation in the area “Review tools”.
# origin: ai
matrix-upload-a-file-for-a-pull-request = Subir un archivo para una pull request

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-pull-request-attachment = Eliminar un adjunto de la pull request

# An operation in the area “Merge and history”.
# origin: ai
matrix-merge-a-pull-request-with-a-merge-commit = Fusionar una pull request con un commit de fusión

# An operation in the area “Merge and history”. Squash: combine all commits into one.
# origin: ai
matrix-squash-and-merge-a-pull-request = Hacer squash y fusionar una pull request

# An operation in the area “Merge and history”.
# origin: ai
matrix-rebase-and-merge-a-pull-request = Hacer rebase y fusionar una pull request

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-merging-the-base = Actualizar la rama de la PR fusionando la base

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-rebasing = Actualizar la rama de la PR con rebase

# An operation in the area “Merge and history”.
# origin: ai
matrix-enable-or-disable-auto-merge-or-auto-complete = Activar o desactivar la fusión automática o el completado automático

# An operation in the area “Merge and history”.
# origin: ai
matrix-join-a-github-merge-queue = Entrar en una cola de fusión de GitHub

# An operation in the area “Merge and history”.
# origin: ai
matrix-leave-a-github-merge-queue = Salir de una cola de fusión de GitHub

# An operation in the area “Merge and history”. Merge train: GitLab's queue of merge requests. MR means merge request.
# origin: ai
matrix-read-a-gitlab-merge-train-or-add-or-remove-an-mr = Leer un merge train de GitLab, o añadir o quitar una MR

# An operation in the area “Merge and history”.
# origin: ai
matrix-create-a-draft-revert-pull-request = Crear una pull request de reversión en borrador

# An operation in the area “Merge and history”.
# origin: ai
matrix-delete-a-merged-pull-request-s-branch = Eliminar la rama de una pull request fusionada

# An operation in the area “PR stacks”.
# origin: ai
matrix-discover-a-stack-of-prs-linked-by-their-branches = Descubrir una pila de PR enlazadas por sus ramas

# An operation in the area “PR stacks”.
# origin: ai
matrix-read-native-github-stack-metadata = Leer los metadatos nativos de pilas de GitHub

# An operation in the area “PR stacks”. Give a pull request in the stack another base branch.
# origin: ai
matrix-retarget-a-layer-in-a-stack = Cambiar el destino de una capa de la pila

# An operation in the area “PR stacks”.
# origin: ai
matrix-merge-the-bottom-pull-request-in-a-stack = Fusionar la pull request inferior de una pila

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-workflows-or-pipeline-definitions = Listar definiciones de flujos de trabajo o pipelines

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-and-open-repository-runs-or-builds = Listar y abrir ejecuciones o compilaciones del repositorio

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-runs-for-one-specific-workflow = Listar las ejecuciones de un flujo de trabajo concreto

# An operation in the area “CI workflows”.
# origin: ai
matrix-read-inputs-at-the-selected-ref-and-start-a-workflow = Leer las entradas en la referencia seleccionada e iniciar un flujo de trabajo

# An operation in the area “CI workflows”. workflow_dispatch is a name in GitHub's workflow files. Keep it as it is.
# origin: ai
matrix-maximum-github-workflow-dispatch-inputs = Máximo de entradas de workflow_dispatch de GitHub

# An operation in the area “CI workflows”.
# origin: ai
matrix-find-the-new-github-run-after-manual-dispatch = Encontrar la nueva ejecución de GitHub tras el lanzamiento manual

# An operation in the area “CI workflows”. spec:inputs is a name in GitLab's pipeline files. Keep it as it is.
# origin: ai
matrix-start-a-gitlab-pipeline-that-declares-spec-inputs = Iniciar un pipeline de GitLab que declara spec:inputs

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-the-jobs-or-steps-of-a-run = Listar los trabajos o pasos de una ejecución

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-a-completed-job-log = Leer el registro de un trabajo terminado

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-the-log-while-a-job-is-running = Leer el registro mientras se ejecuta un trabajo

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-and-download-run-artifacts = Listar y descargar los artefactos de una ejecución

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-whole-existing-run = Volver a ejecutar toda la ejecución existente

# An operation in the area “CI run actions”. Run again is a button in GitComet Pro.
# origin: ai
matrix-start-a-new-pipeline-at-the-same-commit-using-run-again = Iniciar un pipeline nuevo en el mismo commit con Run again

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-failed-jobs-of-a-run = Volver a ejecutar los trabajos fallidos de una ejecución

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-one-selected-job = Volver a ejecutar un trabajo seleccionado

# An operation in the area “CI run actions”.
# origin: ai
matrix-cancel-a-run = Cancelar una ejecución

# An operation in the area “CI run actions”. Held: the run waits until a person allows it.
# origin: ai
matrix-approve-a-held-workflow-run-from-a-fork = Aprobar una ejecución retenida de un flujo de trabajo de un fork

# In a cell: GitComet offers the action.
# origin: ai
matrix-yes = Sí

# In a cell: GitComet tries the action, and the server decides whether it works.
# origin: ai
matrix-best-effort = Mejor esfuerzo

# In a cell: the server has to offer version 7.1 of its programming interface, which is called REST.
# origin: ai
matrix-needs-rest-7-1 = Necesita REST 7.1

# In a cell: signing in needs GitComet to be registered with the forge.
# origin: ai
matrix-registered-app = Aplicación registrada

# In a cell: GitComet does not offer the action here.
# origin: ai
matrix-no = No

# In a cell: works on the forge's own website, such as Gitea.com, and not on servers that people run themselves.
# origin: ai
matrix-hosted-only = Solo alojado

# In a cell: the forge's server searches.
# origin: ai
matrix-server-search = Búsqueda del servidor

# In a cell: only what GitComet has already loaded is searched.
# origin: ai
matrix-loaded-rows = Filas cargadas

# In a cell: one request for several pull requests. GraphQL is a name.
# origin: ai
matrix-batched-graphql = GraphQL por lotes

# In a cell: one request for each pull request (PR). REST is a name.
# origin: ai
matrix-per-pr-rest = REST por PR

# In a cell: the action does not work at the moment. The word leads to an explanation.
# origin: ai
matrix-known-issue = Problema conocido

# In a cell: the forge itself keeps the review until it is submitted.
# origin: ai
matrix-native-review = Revisión nativa

# In a cell: GitLab keeps each comment as a draft until it is published.
# origin: ai
matrix-draft-notes = Notas en borrador

# In a cell: kept only on this device.
# origin: ai
matrix-local = Local

# In a cell: kept in step with the forge.
# origin: ai
matrix-synced = Sincronizado

# In a cell: needs a paid plan of GitLab.
# origin: ai
matrix-licensed-feature = Función con licencia

# In a cell: the file becomes an upload of the GitLab project.
# origin: ai
matrix-project-upload = Subida al proyecto

# In a cell: a part of GitComet can do it, but the action is not offered. An adapter is the part that talks to one forge.
# origin: ai
matrix-adapter-only = Solo adaptador

# In a cell: works when the project has turned it on.
# origin: ai
matrix-if-enabled = Si está activado

# In a cell: works for pipelines that are written in YAML files.
# origin: ai
matrix-yaml-only = Solo YAML

# In a cell: a number that GitComet assumes, because the server does not say.
# origin: ai
matrix-25-assumed = 25 (supuesto)

# In a cell: not applicable: the row is about another product.
# origin: ai
matrix-n-a = N/A

# In a cell: the server answers with the number (ID) of the new run.
# origin: ai
matrix-run-id = ID de ejecución

# In a cell: it depends on the server.
# origin: ai
matrix-server-dependent = Depende del servidor

# In a cell: GitComet searches for the new run.
# origin: ai
matrix-run-lookup = Búsqueda de la ejecución

# In a cell: works for pipelines that ask for no input values.
# origin: ai
matrix-no-inputs = Sin entradas

# In a cell: GitComet opens the forge's website for this action.
# origin: ai
matrix-browser = Navegador

# In a cell: the action is available.
# origin: ai
matrix-enabled = Activado

# In a cell: Explore, a view of GitComet Pro, does not open.
# origin: ai
matrix-explore-unavailable = Explore no disponible

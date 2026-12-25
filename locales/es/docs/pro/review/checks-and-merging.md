---
title: "Comprobaciones y fusión"
navTitle: "Comprobaciones y fusión"
description: "Lee las comprobaciones y anotaciones de una pull request en Review y después fusiona, actualiza o usa la fusión automática o una cola de fusión desde Explore en GitComet Pro."
section: pro-review
sectionTitle: "Revisión"
sectionOrder: 104
order: 5
reviewedVersion: "1.1.0"
origin: ai
---

Review muestra si pasaron las comprobaciones de una pull request. La fusión se hace en Explore, donde están las acciones de la pull request.

## Comprobaciones en Review

Abre la pestaña **Evidence** o pulsa `E`. **Checks** muestra cada comprobación como **Passed**, **Failed**, **Running** o **Waiting**. **Annotations** agrupa las anotaciones de las comprobaciones por archivo y línea; elige una comprobación para ver las suyas.

Las comprobaciones pertenecen a una versión. Si estás leyendo una versión anterior, Evidence indica que las comprobaciones son de la más reciente de la plataforma. Las ramas y los worktrees sin pull request no tienen comprobaciones.

## Fusionar desde Explore

Abre Explore desde la barra de acciones, selecciona **Pull requests** y abre la pull request. Después de terminar una revisión, **Open pull request page**, en la pestaña **Discussion** de Review, también te lleva allí. Las acciones disponibles dependen de la plataforma, de los ajustes del repositorio y de tus permisos; una acción que no puedes usar explica el motivo en su descripción emergente.

Para conocer la compatibilidad de cada versión, consulta la [tabla de compatibilidad con plataformas](/gitcomet-pro/forge-support-matrix/).

| Plataforma | Métodos de fusión | Además |
| --- | --- | --- |
| GitHub | Fusión, squash, rebase | Fusión automática, cola de fusión en github.com, actualización con fusión o rebase |
| GitLab | Fusión, squash | Fusión automática, merge trains en GitLab 17.11 y posteriores, actualización con rebase |
| Azure DevOps | Fusión, squash, rebase | Completado automático |
| Bitbucket Cloud | Fusión, squash | |
| Bitbucket Data Center | Fusión, squash, rebase | |
| Gitea y Forgejo | Fusión, squash, rebase | Actualización con fusión o rebase |

**Join merge queue** y **Leave merge queue** aparecen cuando el repositorio de GitHub usa una cola de fusión. **Enable auto-merge** (en Azure DevOps, **Enable auto-complete**) fusiona la pull request cuando se cumplen sus requisitos.

## Limpiar después de una fusión

Después de una fusión, **Clean up leftovers?** enumera la rama local, la rama remota y el worktree vinculado que dejó la pull request. Elige cuáles eliminar. Consulta [Después de una fusión](/gitcomet-pro/explore/#after-a-merge).

## Actions y ejecuciones

Explore → **Actions** enumera las ejecuciones de CI del repositorio. Donde la plataforma lo permite, puedes leer los registros de los trabajos y usar **Re-run**, **Re-run failed jobs** y **Cancel run**. Un trabajo terminado se abre en su primer paso fallido; los demás pasos se cargan cuando los seleccionas.

## Conflictos

Una pull request con conflictos muestra **Conflicts** en la cabecera de Review. **Resolve merge** elige o añade un worktree local con la rama de la pull request y fusiona en él la base, para que puedas resolver allí los conflictos con la herramienta de fusión de GitComet. No se hace push de nada hasta que tú lo hagas. [Herramientas de diff y fusión](/diff-and-merge-tools/) trata la herramienta de fusión y [Qué se envía y cómo desactivar la IA](/pro/ai/) trata **Resolve using AI**.

---
title: "Tabla de compatibilidad con plataformas"
navTitle: "Tabla de compatibilidad con plataformas"
description: "Compara las operaciones de la aplicación de escritorio GitComet Pro por plataforma y versión del servidor, incluidas las versiones autoalojadas más antiguas."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

Compara las acciones de cada plataforma disponibles en **GitComet Pro 1.0.5**. La tabla se comprobó el 25 de noviembre de 2026. La columna **GHE.com** describe Pro 1.0.6 y se comprobó el 8 de diciembre de 2026: Pro 1.0.5 no se conecta a GitHub Enterprise Cloud con residencia de datos. La fila **Eliminar la rama de una pull request fusionada** describe Pro 1.1.0. Si usas Pro 1.0.4 con GitHub Enterprise Server, consulta la [comparación de versiones](#opening-a-private-pull-request-on-github-enterprise-server).

Una versión con enlace, como **1.26+**, indica la primera versión de la plataforma en la que GitComet ofrece esa acción. Pasa el cursor por encima de la versión o selecciónala para ver los detalles.

<a href="./forge-support-matrix.csv" download>Descargar la tabla completa (CSV, en inglés)</a>. En una hoja de cálculo, inmoviliza la fila de encabezado y las columnas **Area** y **Operation**.

## Problemas conocidos

{% include "forge-support/known-issues.njk" %}

## Comparar las operaciones habituales

{% include "forge-support/common-operations.njk" %}

## Todas las operaciones por plataforma

Abre tu plataforma y elige un área de funciones. «Pull request» incluye las merge requests de GitLab. Para cuentas de GitHub Enterprise Cloud en `github.com`, usa **GitHub.com**. Para una dirección de empresa que termina en `.ghe.com`, usa **GHE.com**, que necesita Pro 1.0.6 o posterior. Para Gitea.com y Codeberg, usa la versión de Gitea o Forgejo detectada.

{% include "forge-support/all-operations.njk" %}

## Abrir una pull request privada en GitHub Enterprise Server

En **Pro 1.0.4**, Explore comprueba la versión de GitHub Enterprise Server (GHES) antes de cargar las pull requests. Pro 1.0.5 intenta la lectura aunque Global Settings muestre una advertencia de versión. La tabla supone que has conectado la instancia correcta, has aprobado el repositorio privado en este dispositivo y has dado acceso de lectura a la credencial. El perfil **3.23.0-rc.1** de la tabla completa describe la versión candidata. [Configuración de la conexión](../forge-connections/#approve-repositories) · [Notas de la versión Pro 1.0.4](https://gitcomet.dev/pro/changelog/#v1.0.4)

{% include "forge-support/private-pull-requests.njk" %}

## Cómo leer las celdas

{% from "forge-support/macros.njk" import status with context %}

| Celda | Significado |
| --- | --- |
| {{ status("Yes") }} | GitComet ofrece esta operación para el producto y la versión seleccionados. Pueden influir tu licencia, la aprobación local del repositorio, el acceso de la cuenta, los alcances del token, los ajustes del repositorio y el estado de la pull request o de la ejecución. |
| {{ status("No") }} | Esta versión de GitComet no tiene una acción nativa para la operación en esta plataforma y versión. Puede que la plataforma la ofrezca en su sitio web o mediante su API. |
| [1.26+](#from-gitea-1-26) | Esta acción necesita una versión más reciente de la misma plataforma. En este ejemplo, GitComet ofrece la acción a partir de Gitea 1.26. |
| {{ status("Known issue") }} | GitComet ofrece la acción, pero su solicitud entra en conflicto con la API del proveedor o falló en un servidor configurado. Selecciona la celda resaltada para ver las versiones afectadas y qué hacer. |
| **{{ "Browser" | supportLabel }}** / **{{ "N/A" | supportLabel }}** | «Navegador» abre el sitio web de la plataforma para esta acción. «N/A» significa que la fila es específica de otro producto, como el límite de datos de entrada de GitHub. |
| **{{ "Best effort" | supportLabel }}** | La versión de GHES es anterior a la 3.20, que es la base de Pro 1.0.5, o se desconoce. GitComet intenta la operación y el servidor decide si funciona. Los modos y límites indicados para estas versiones también llevan esta salvedad. |
| **{{ "Adapter only" | supportLabel }}** | GitComet puede construir la solicitud, pero Explore necesita un permiso explícito para esta pull request antes de ofrecer la acción. La conexión no proporciona aquí ese permiso. Usa el sitio web de la plataforma. |
| **{{ "If enabled" | supportLabel }}** / **{{ "Licensed feature" | supportLabel }}** | El repositorio debe tener activada la fusión automática, la cola de fusión de GitHub o el merge train de GitLab, según corresponda. GitLab también debe confirmar su función con licencia antes de que GitComet ofrezca el veredicto de revisión correspondiente. |
| **{{ "Local" | supportLabel }}** / **{{ "Synced" | supportLabel }}** | Los borradores locales o las marcas de archivos vistos se quedan en este dispositivo. Las marcas sincronizadas usan la API de archivos vistos de GitHub, con progreso local cuando el servidor no tiene los campos necesarios. |
| **{{ "Native review" | supportLabel }}** / **{{ "Draft notes" | supportLabel }}** | Una revisión nativa pendiente permanece en la plataforma hasta que se envía. GitLab guarda notas en borrador sueltas hasta que las publicas. |
| **{{ "Server search" | supportLabel }}** / **{{ "Loaded rows" | supportLabel }}** | «Búsqueda del servidor» consulta la plataforma. «Filas cargadas» busca solo en los resultados que GitComet ya ha obtenido. |
| **{{ "Registered app" | supportLabel }}** / **{{ "Hosted only" | supportLabel }}** | El inicio de sesión en el navegador necesita que la versión de escritorio tenga una aplicación registrada. Para Gitea y Forgejo está disponible en Gitea.com y Codeberg, respectivamente. Las instancias autoalojadas usan un token. |
| **{{ "Per-PR REST" | supportLabel }}** / **{{ "Batched GraphQL" | supportLabel }}** | GitComet obtiene los resúmenes de las comprobaciones de una pull request cada vez o de varias pull requests en una sola consulta. |
| **{{ "Run ID" | supportLabel }}** / **{{ "Run lookup" | supportLabel }}** / **{{ "Server dependent" | supportLabel }}** | Después de iniciar un flujo de trabajo de GitHub, GitComet abre la ejecución con el ID devuelto o busca la ejecución nueva. «Depende del servidor» significa que admite cualquiera de las dos respuestas. Se supone que un GHES sin versión detectada permite 25 datos de entrada manuales. |
| **{{ "No inputs" | supportLabel }}** / **{{ "YAML only" | supportLabel }}** / **{{ "Project upload" | supportLabel }}** | **Run again** de Bitbucket Cloud necesita un pipeline anterior con datos de entrada conocidos y vacíos. En Azure, los pipelines YAML se inician en la aplicación y los clásicos se abren en el sitio web. GitLab devuelve una referencia de Markdown para una subida al proyecto. |
| **{{ "Needs REST 7.1" | supportLabel }}** | GitComet envía solicitudes REST 7.1. Microsoft indica REST 7.0 para Azure DevOps Server 2022 y 7.1 para Server 2022.1. [Tabla de versiones de la API de Microsoft](https://learn.microsoft.com/en-us/rest/api/azure/devops/#api-and-tfs-version-mapping) |

## Versiones mínimas de cada plataforma

{% include "forge-support/versions.njk" %}

## Qué cubren las pruebas

La tabla describe las acciones de la aplicación de escritorio. Las pruebas del adaptador comprueban qué acciones anuncia por producto y versión. Otras pruebas comprueban que el cliente detiene las escrituras no compatibles antes de enviarlas. Esas comprobaciones por sí solas no pueden establecer qué servicios implementa un proveedor.

- **GitHub.com.** Una sesión real de la aplicación cubrió la conexión con token y la aprobación de repositorios. Una prueba con un repositorio real cubrió la lectura de pull requests, el paso entre borrador y lista para revisión, una actualización de rama y una fusión. La CI de Pro 1.0.5 también comprueba las dos solicitudes de la cola de fusión con el esquema GraphQL de GitHub. Pro 1.0.4 envía datos incorrectos al salir de una cola. En esa versión, abre la pull request en GitHub para salir de la cola. [Datos de entrada de GitHub para salir de la cola](https://docs.github.com/en/graphql/reference/pulls#dequeuepullrequestinput)
- **GitHub Enterprise Cloud con residencia de datos (GHE.com).** Una sesión real de la aplicación en una empresa de prueba, con un token de permisos detallados y un repositorio privado, cubrió la conexión con token, la aprobación de repositorios, las listas de pull requests, incidencias y Actions, la apertura de una pull request, y crear, comentar, etiquetar, asignar, cerrar y reabrir una incidencia. Las pruebas de la aplicación reproducen las grabaciones de esas sesiones. Las escrituras en pull requests, las ejecuciones de flujos de trabajo, los registros y los artefactos no se probaron allí, y esas celdas siguen a GitHub.com. Un token con permisos detallados no puede leer las ejecuciones de comprobación de una pull request en ningún host de GitHub. [Permisos del token](../forge-connections/github/#token-permissions)
- **GitHub Enterprise Server.** Unas pruebas específicas de cada versión compararon las solicitudes REST y GraphQL con los esquemas publicados por GitHub para 3.18, 3.19, 3.20, 3.21, 3.22 y 3.23.0-rc.1. Las pruebas cubren operaciones seleccionadas, incluida la lectura de una pull request privada aprobada. Se ejecutaron con simulaciones. La versión 3.6 y las instalaciones no detectadas tienen pruebas basadas en datos fijos. Por ejemplo, GitHub documenta una cola de fusión en GHES 3.20, mientras que GitComet no ofrece allí los controles de la cola. [Colas de fusión de GHES 3.20](https://docs.github.com/en/enterprise-server@3.20/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue)
- **Gitea y Forgejo.** La CI ejecuta el adaptador de escritorio con Gitea 1.25.0, 1.26.0 y 1.27.1 y con Forgejo 17.0.2. Comprueba el descubrimiento de repositorios, la lectura de pull requests privadas aprobadas y la escritura de una incidencia con una lectura independiente posterior. En Gitea también comprueba el error al resolver hilos en 1.25.0 y los dos cambios de estado en las dos versiones más recientes. Unas pruebas directas de la API añadieron y quitaron reacciones en pull requests en las nueve versiones mostradas, aunque la aplicación no tiene un control de reacciones. [API de Gitea](https://docs.gitea.com/api/1.27/) · [API de Forgejo](https://forgejo.org/docs/latest/user/api/usage/)
- **GitLab y Azure DevOps.** La CI comprueba la búsqueda de proyectos, la lista de merge requests y la lista de trabajos de pipeline del adaptador de GitLab con el esquema de GitLab 19.5.1. Otras pruebas directas de la API descargaron artefactos de compilación de GitLab autoalojado y Azure DevOps Services. GitComet no ofrece descargas nativas de artefactos en ninguno de los dos. El servidor real de GitLab no reveló su versión. Los requisitos de Azure DevOps Server proceden de las solicitudes de la aplicación y de la tabla de versiones de Microsoft. [API de artefactos de trabajos de GitLab](https://docs.gitlab.com/api/job_artifacts/#download-job-artifacts-by-job-id) · [API de artefactos de compilación de Azure](https://learn.microsoft.com/en-us/rest/api/azure/devops/build/artifacts/list?view=azure-devops-rest-7.1)
- **Bitbucket.** La CI comprueba la búsqueda de repositorios, la lista de pull requests y la edición con versión de una pull request con los esquemas de Data Center 8.18 y 10.2. Otras simulaciones comprobaron la lista de pull requests de Cloud y aceptaron una solicitud de creación de repositorio de Data Center 10.2 que la aplicación no ofrece. Un repositorio real de Cloud devolvió HTTP 410 para su gestor de incidencias retirado, mientras que los detalles del repositorio devolvieron 200. [Retirada del gestor de incidencias de Cloud](https://developer.atlassian.com/cloud/bitbucket/changelog/#CHANGE-3401) · [OpenAPI de Data Center 10.2](https://dac-static.atlassian.com/server/bitbucket/10.2.swagger.v3.json)

Las demás celdas describen la implementación de la aplicación y sus comprobaciones de versión. Las pruebas cubren solicitudes seleccionadas, datos fijos e instalaciones reales. No establecen si un proveedor admite o rechaza cada operación en cada versión.

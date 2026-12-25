---
title: "GitHub"
description: "Conecta GitComet Pro a github.com, GitHub Enterprise Cloud con residencia de datos (GHE.com) o GitHub Enterprise Server. Indica los permisos detallados del token que necesita cada función y cómo es una dirección de GHE.com."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 2
origin: ai
---

GitComet Pro funciona con **github.com**, **GitHub Enterprise Cloud con residencia de datos** (una dirección que termina en `.ghe.com`) y **GitHub Enterprise Server**. El que uses determina cómo te conectas:

| Tu GitHub | Su dirección | Qué usar |
| --- | --- | --- |
| github.com, incluidas las organizaciones de Enterprise Cloud alojadas allí | `github.com` | Inicio de sesión en el navegador o un [token de acceso personal](#create-a-fine-grained-token) |
| GitHub Enterprise Cloud con residencia de datos (GHE.com) | `SUBDOMAIN.ghe.com`, como `octocorp.ghe.com` | Un [token de acceso personal](#connect-to-ghe-com). Necesita GitComet Pro 1.0.6 o posterior. |
| GitHub Enterprise Server | la dirección de tu propio servidor | Un token de acceso personal. Consulta las [versiones compatibles](../../forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server). |

¿No sabes cuál usas? Mira la dirección de un repositorio en el navegador. Si empieza por `https://github.com/`, usa github.com, aunque tu empresa pague GitHub Enterprise. Si termina en `.ghe.com`, sigue [Conectarse a GHE.com](#connect-to-ghe-com).

## Iniciar sesión en el navegador

El inicio de sesión en el navegador solo funciona con github.com.

1. Abre Global Settings (`Cmd+,` en macOS, `Ctrl+,` en Windows y Linux) y elige **Forge connections**.
2. Elige **Create connection**, después **GitHub** y después **Connect GitHub**.
3. GitComet Pro muestra un código. Abre GitHub cuando quieras, introduce el código y autoriza GitComet Pro.
4. Vuelve a GitComet Pro. La conexión queda guardada y muestra tus repositorios.

El acceso de la GitHub App y la aprobación local son independientes. **Choose repositories on GitHub** cambia a qué repositorios puede llegar la aplicación, y tú sigues aprobando cada uno en este dispositivo.

## Crear un token con permisos detallados

Un token de acceso personal con permisos detallados se limita a los repositorios y permisos que elijas. GitComet Pro funciona con uno en github.com, GHE.com y las versiones de GitHub Enterprise Server que los ofrecen.

1. En GitComet Pro, elige **Create connection**, después **GitHub** y después **Use a token**. Para GHE.com o GitHub Enterprise Server, introduce antes tu dirección en **Instance URL (HTTPS)**.
2. Elige **Create token in browser**. Se abre la página **New fine-grained personal access token** de GitHub en esa dirección. También puedes llegar desde tu foto de perfil de GitHub: **Settings → Developer settings → Personal access tokens → Fine-grained tokens**.
3. Introduce un nombre, como `GitComet Pro`, y una fecha de caducidad.
4. En **Resource owner**, elige la cuenta u organización propietaria de los repositorios. Un token con permisos detallados llega a los repositorios de un solo propietario. Una organización puede exigir que uno de sus propietarios apruebe el token antes de que funcione.
5. En **Repository access**, elige **All repositories** o **Only select repositories**.
6. En **Permissions → Repository permissions**, define los permisos de la sección siguiente. Deja todas las demás filas en **No access**.
7. Elige **Generate token** y copia el token enseguida. GitHub solo lo muestra una vez.

### Permisos del token

| Permiso de repositorio | Acceso | Para qué lo usa GitComet Pro |
| --- | --- | --- |
| **Metadata** | **Read-only** | Listar tus repositorios y leer sus ajustes. GitHub lo selecciona por ti. |
| **Contents** | **Read and write** | Leer archivos, commits, ramas y diffs. El acceso de escritura permite fusionar, actualizar la rama de una pull request, aplicar un cambio sugerido y eliminar la rama de una pull request fusionada. |
| **Pull requests** | **Read and write** | Listar y abrir pull requests, revisiones e hilos de revisión. El acceso de escritura permite crear y editar pull requests, comentarios, revisiones, etiquetas y solicitudes de revisores. |
| **Issues** | **Read and write** | Listar y abrir incidencias, etiquetas y personas asignadas. El acceso de escritura permite crear, editar y cerrar incidencias, y también comentarios, etiquetas y personas asignadas. |
| **Actions** | **Read and write** | Listar flujos de trabajo, ejecuciones, trabajos, registros y artefactos. El acceso de escritura permite iniciar, volver a lanzar y cancelar ejecuciones. |
| **Commit statuses** | **Read-only** | Mostrar los estados que otros servicios comunican en los commits de una pull request. |

Añade un permiso más solo si lo necesitas:

- **Workflows: Read and write**: necesario cuando un cambio que haces desde GitComet Pro afecta a un archivo de `.github/workflows`, por ejemplo al aplicar un cambio sugerido a un flujo de trabajo. Sin él, GitHub rechaza esos cambios.
- **Administration: Read-only**: ofrece los equipos del repositorio al solicitar revisores. Sin él, puedes escribir tú el nombre de un equipo.
- **Administration: Read and write**: además, publica un repositorio local como repositorio nuevo en GitHub.

Elige un conjunto más reducido si necesitas menos:

- **Solo consultar:** pon **Contents**, **Pull requests**, **Issues** y **Actions** en **Read-only**. Puedes ver pull requests, incidencias y ejecuciones, pero cualquier acción que cambie algo falla con un error de permisos de GitHub.

Un token nunca te da más permisos de los que ya tienes en GitHub. Si no puedes fusionar una pull request en el navegador, un token con **Contents: Read and write** tampoco te lo permitirá.

### Comprobaciones con un token de permisos detallados

GitHub no ofrece un permiso **Checks** para los tokens de acceso personal con permisos detallados, así que rechaza un token de este tipo que pide una ejecución de comprobación. GitComet Pro 1.0.6 y posteriores leen las comprobaciones de una pull request mediante el permiso **Actions**:

- **Los trabajos de GitHub Actions** aparecen en la pestaña **Checks** con su estado, duración y registros, igual que con cualquier otro token.
- **Los estados de los commits** aparecen como siempre.
- **Las comprobaciones de otras GitHub Apps**, como un servicio de análisis de código o de despliegue, no se pueden listar. La pestaña **Checks** lo indica cuando una pull request tiene alguna.
- **Las anotaciones de las comprobaciones** no están disponibles en Review.

Si necesitas las comprobaciones de otras aplicaciones o las anotaciones, conéctate con un [token clásico](#use-a-classic-token).

GitComet Pro 1.0.5 y anteriores muestran un error en la pestaña **Checks** con un token de permisos detallados.

## Usar un token clásico

Un **personal access token (classic)** funciona siempre que tu organización o empresa permita los tokens clásicos. Crea uno en **Settings → Developer settings → Personal access tokens → Tokens (classic)** con estos alcances:

| Alcance | Para qué lo usa GitComet Pro |
| --- | --- |
| `repo` | Todo lo que figura en la [tabla de permisos](#token-permissions), incluidas las ejecuciones de comprobación, para todos los repositorios a los que llega tu cuenta. |
| `workflow` | Cambiar archivos de `.github/workflows`. Añádelo solo si lo necesitas. |

Si tu organización usa el inicio de sesión único SAML, elige **Configure SSO** junto al token en GitHub y autorízalo para la organización. Hasta que lo hagas, GitHub oculta al token los repositorios de esa organización.

## Conectarse con el token

1. En **Forge connections**, elige **Create connection**, después **GitHub** y después **Use a token**.
2. Rellena el formulario:
   - **Instance URL (HTTPS):** déjalo en blanco para github.com. Para GHE.com, introduce la dirección de tu empresa, como `https://octocorp.ghe.com`. Para GitHub Enterprise Server, introduce la dirección de tu servidor.
   - **Personal / API / access token:** pega el token.
   - **Repository URL (optional):** déjalo en blanco.
3. Elige **Connect with token**.

GitComet Pro comprueba el token preguntando a GitHub a quién pertenece y después lo guarda en el llavero del sistema operativo. El token nunca sale de tu dispositivo, salvo para ir a GitHub.

Cuando se guarda la conexión, su lista **Repository access** muestra tus repositorios. Selecciona cada repositorio que quieras usar en GitComet Pro para aprobarlo en este dispositivo.

## Conectarse a GHE.com

GitHub Enterprise Cloud con residencia de datos da a tu empresa su propia dirección, `SUBDOMAIN.ghe.com`. GitComet Pro 1.0.6 y posteriores se conectan a ella con un token.

1. Inicia sesión en tu empresa en el navegador, en `https://SUBDOMAIN.ghe.com`.
2. [Crea allí un token con permisos detallados](#create-a-fine-grained-token) o un [token clásico](#use-a-classic-token). Un token de github.com no funciona en GHE.com: son dos servicios distintos con cuentas distintas.
3. [Conéctate con el token](#connect-with-the-token) e introduce `https://SUBDOMAIN.ghe.com` como **Instance URL (HTTPS)**. Escribe la dirección que ves en el navegador, sin ninguna ruta. GitComet Pro encuentra por sí mismo la API en `api.SUBDOMAIN.ghe.com`.

Qué cambia en GHE.com:

- **El inicio de sesión en el navegador no está disponible.** El botón para conectar está desactivado y el formulario dice **Browser sign-in is unavailable for this host in this build**. Usa un token.
- **Tu empresa gestiona las cuentas.** Tu nombre de usuario lleva el código corto de tu empresa, como `mona_octocorp`. Puedes llegar a los repositorios que tu empresa da a esa cuenta.
- **Las pilas de pull requests nativas de GitHub** solo se leen en github.com.
- Todo lo demás coincide con la columna **GitHub.com** de la [Tabla de compatibilidad con plataformas](../../forge-support-matrix/).

Si tu red solo permite los hosts de una lista, GitComet Pro necesita llegar a `SUBDOMAIN.ghe.com` y `api.SUBDOMAIN.ghe.com` por HTTPS.

Nada de esto afecta al propio Git. Clonar, hacer fetch y hacer push a un repositorio de GHE.com usa tus credenciales de Git o tu clave SSH, con o sin una conexión con la plataforma.

## Cuando el token caduca o se revoca

GitHub rechaza un token caducado o revocado y la conexión muestra **Reconnect required**. Para solucionarlo:

1. Crea un token nuevo con los mismos permisos o elige **Regenerate token** junto al anterior en GitHub.
2. En GitComet Pro, abre el menú de la conexión y elige **Reconnect**.
3. Elige **Use a token**, pega el token nuevo y elige **Reconnect with token**.
4. Aprueba de nuevo tus repositorios. Al reconectar se borran las aprobaciones.

## Solución de problemas

**«This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration.»** GitComet Pro 1.0.5 rechazaba todas las direcciones `.ghe.com`, incluidas las conexiones hechas con 1.0.4. Actualiza a GitComet Pro 1.0.6 o posterior. Una conexión guardada antes vuelve a funcionar sin reconectar.

**El token se rechaza de inmediato.** Comprueba que el token se creó en la misma dirección que has introducido. Un token de github.com no funciona en GHE.com ni en GitHub Enterprise Server, y a la inversa.

**Falta un repositorio en la lista.** Un token con permisos detallados solo lista los repositorios de su **Resource owner** que seleccionaste en **Repository access**. Edita el token en GitHub y después elige **Refresh repositories**. Si el propietario es una organización, puede que uno de sus propietarios aún tenga que aprobar el token. Si es un token clásico, autorízalo para el inicio de sesión único de tu organización.

**La pestaña Checks dice que no se muestran algunas comprobaciones.** GitHub no tiene un permiso Checks para los tokens con permisos detallados, así que no se pueden listar las comprobaciones de aplicaciones distintas de GitHub Actions. Consulta [Comprobaciones con un token de permisos detallados](#checks-with-a-fine-grained-token).

**La pestaña Checks muestra un error de permisos que menciona Actions.** Al token le falta **Actions: Read-only** o superior. Edita el token en GitHub y añádelo. No hace falta reconectar.

**Las pull requests se cargan, pero falla comentar, etiquetar o crear.** El token tiene **Pull requests** o **Issues** en **Read-only**. Ponlos en **Read and write**.

**Falla fusionar o actualizar una rama.** El token necesita **Contents: Read and write**, y tu cuenta necesita permiso para hacer lo mismo en GitHub.

**Falla iniciar, volver a lanzar o cancelar una ejecución.** El token necesita **Actions: Read and write**.

**Se rechaza un cambio en un archivo de flujo de trabajo.** Añade **Workflows: Read and write** a un token con permisos detallados o el alcance `workflow` a un token clásico.

**Un error menciona la versión del servidor.** A las versiones antiguas de GitHub Enterprise Server les falta parte de lo que pide GitComet Pro. Consulta la [Tabla de compatibilidad con plataformas](../../forge-support-matrix/).

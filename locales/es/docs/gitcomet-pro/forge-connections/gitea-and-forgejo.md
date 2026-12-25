---
title: "Gitea y Forgejo"
description: "Conecta GitComet Pro a Gitea, Forgejo, Codeberg o tu propio servidor con un inicio de sesión en el navegador o un token de acceso. Indica los permisos exactos que el token necesita para cada función y dónde crearlo."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 5
origin: ai
---

GitComet Pro funciona con **Gitea** y **Forgejo**, incluidos **gitea.com**, **Codeberg** y tus propios servidores. Puedes revisar pull requests, aprobar o solicitar cambios, fusionar y gestionar etiquetas. Explore permite iniciar flujos de trabajo a partir de Gitea 1.25 o Forgejo 15. Permite volver a ejecutarlos en Gitea a partir de la versión 1.26. Para volver a ejecutar en Forgejo, abre la ejecución en tu plataforma. [Tabla de compatibilidad con plataformas](../../forge-support-matrix/)

| Tu servidor | Qué usar |
| --- | --- |
| gitea.com o codeberg.org | Inicio de sesión en el navegador o un token de acceso |
| Tu propio servidor de Gitea o Forgejo | Un [token de acceso](#create-an-access-token) |

## Iniciar sesión en el navegador

1. Abre Global Settings (`Cmd+,` en macOS, `Ctrl+,` en Windows y Linux) y elige **Forge connections**.
2. Elige **Create connection** y después **Gitea / Forgejo**.
3. Selecciona **Gitea.com** o **Codeberg** y después el botón para conectar. El navegador abre la página de inicio de sesión. Inicia sesión y autoriza GitComet Pro.
4. Vuelve a GitComet Pro. La conexión queda guardada y muestra tus repositorios.

En gitea.com, GitComet Pro pide `read:user`, `read:organization`, `write:repository` y `write:issue`. Son los permisos del token que se indican más abajo, más acceso de lectura a tus organizaciones. Codeberg autoriza toda la cuenta de una vez.

Si el botón para conectar está desactivado y el formulario dice **Browser sign-in is unavailable for this host in this build**, esta versión no tiene una aplicación registrada para ese servicio. Usa un [token de acceso](#create-an-access-token) en su lugar.

## Crear un token de acceso

1. En tu servidor, abre **Settings → Applications** (`https://<server>/user/settings/applications`). En GitComet Pro, **Create token in browser** abre esta página una vez que has introducido la dirección del servidor.
2. En **Generate New Token**, introduce un nombre, como `GitComet Pro`.
3. En **Repository and Organization Access**, elige **All (public, private, and limited)**. Con **Public only**, el token no puede ver tus repositorios privados ni los de tus organizaciones.
4. Define los permisos de la sección siguiente. Deja todas las demás filas en **No Access**.
5. Elige **Generate Token** y copia el token enseguida. El servidor solo lo muestra una vez.

Si la página dice **You must select at least one permission to create a token**, todavía no hay ninguna fila por encima de **No Access**.

### Permisos del token

| Permiso | Acceso | Para qué lo usa GitComet Pro |
| --- | --- | --- |
| **repository** | **Read and Write** | Listar repositorios y leer pull requests, archivos, commits, ramas, etiquetas y estados de commits. El acceso de escritura permite crear, editar y fusionar pull requests, enviar y descartar revisiones, solicitar revisores y usar los controles de Actions disponibles para tu versión. |
| **issue** | **Read and Write** | Leer incidencias, conversaciones de pull requests, cronologías y etiquetas. El acceso de escritura permite comentarios, etiquetas, suscripciones y, en las versiones compatibles, archivos adjuntos. Gitea trata la conversación de una pull request como una incidencia, así que este permiso es necesario además de **repository**. |
| **user** | **Read** | Identificar la cuenta a la que pertenece el token al conectarte y marcar tus propios comentarios y revisiones. |

Añade un permiso más solo si lo necesitas:

- **organization: Read and Write**: publicar un repositorio local como repositorio nuevo propiedad de una organización. Publicar en tu propia cuenta no lo necesita.

Elige un conjunto más reducido si necesitas menos:

- **Solo consultar:** **repository: Read**, **issue: Read** y **user: Read**. Puedes ver pull requests, conversaciones y ejecuciones de Actions, pero cualquier acción que cambie algo falla con un error de permisos del servidor.

GitComet Pro no usa **activitypub**, **misc**, **notification** ni **package**. Déjalos en **No Access**.

Un token nunca te da más permisos de los que ya tienes en el servidor. Si no puedes fusionar una pull request en el navegador, un token con **repository: Read and Write** tampoco te lo permitirá.

Para saber qué abarca cada permiso, consulta [Alcance de los tokens de acceso](https://forgejo.org/docs/latest/user/authentication/token-scope/) de Forgejo y [Generar un token de acceso](https://docs.codeberg.org/advanced/access-token/) de Codeberg.

## Conectarse con el token

1. En **Forge connections**, elige **Create connection**, después **Gitea / Forgejo** y después **Use a token**.
2. Rellena el formulario:
   - **Instance URL (HTTPS):** la dirección de tu servidor, como `https://git.example.com`. Para los servicios alojados, introduce `https://gitea.com` o `https://codeberg.org`.
   - **Personal / API / access token:** pega el token.
   - **Repository URL (optional):** déjalo en blanco.
3. Elige **Connect with token**.

GitComet Pro comprueba el token preguntando al servidor a quién pertenece y después lo guarda en el llavero del sistema operativo. El token nunca sale de tu dispositivo, salvo para ir a tu servidor.

Cuando se guarda la conexión, su lista **Repository access** muestra tus repositorios. Selecciona cada repositorio que quieras usar en GitComet Pro para aprobarlo en este dispositivo.

## Cuando el token caduca o se elimina

El servidor rechaza un token eliminado y la conexión muestra **Reconnect required**. Para solucionarlo:

1. Genera un token nuevo con los mismos permisos.
2. En GitComet Pro, abre el menú de la conexión y elige **Reconnect**.
3. Elige **Use a token**, pega el token nuevo y elige **Reconnect with token**.
4. Aprueba de nuevo tus repositorios. Al reconectar se borran las aprobaciones.

## Solución de problemas

**El token se rechaza de inmediato.** Comprueba que **user** esté en **Read**. Sin ese permiso, GitComet Pro no puede identificar al propietario del token.

**«Connected, but repositories could not be loaded.»** El token no tiene acceso a **repository**. Pon **repository** en **Read** o superior y después elige **Refresh repositories**.

**Faltan repositorios privados.** El token se creó con **Public only**. Crea uno con **All (public, private, and limited)** y vuelve a conectarte.

**Las pull requests se cargan, pero la conversación está vacía o no se puede comentar.** Al token le falta **issue**, o lo tiene en **Read** cuando comentar necesita **Read and Write**.

**Falla fusionar, revisar o ejecutar un flujo de trabajo.** El token solo tiene **repository: Read**. Crea uno con **Read and Write** y vuelve a conectarte.

**Falla publicar en una organización.** El token necesita **organization: Read and Write**, y tu cuenta necesita permiso para crear repositorios en esa organización.

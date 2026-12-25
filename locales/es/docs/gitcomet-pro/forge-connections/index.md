---
title: "Conexiones con plataformas"
navTitle: "Conexiones con plataformas"
description: "Conecta GitComet Pro a GitHub, GitLab, Azure DevOps, Bitbucket, Gitea o Forgejo con un inicio de sesión en el navegador o un token de acceso personal, y aprueba los repositorios que sus funciones de plataforma pueden usar en este dispositivo."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

Una conexión vincula GitComet Pro con tu cuenta en un servicio de alojamiento de código. Con ella, GitComet Pro puede mostrar las pull requests, los hilos de revisión y las ejecuciones de pipelines de tus repositorios, y te permite comentar, votar y fusionar sin salir de la aplicación.

GitComet Pro es compatible con estas plataformas:

| Plataforma | Servicio alojado | Servicio autoalojado |
| --- | --- | --- |
| GitHub | github.com y GitHub Enterprise Cloud con residencia de datos (`*.ghe.com`) | GitHub Enterprise Server |
| GitLab | gitlab.com | GitLab autoalojado |
| Azure DevOps | dev.azure.com | Azure DevOps Server |
| Bitbucket | bitbucket.org | Bitbucket Data Center |
| Gitea y Forgejo | gitea.com, codeberg.org | tu propia instancia |

Para comprobar una versión concreta del servidor o comparar las acciones entre plataformas, consulta la [Tabla de compatibilidad con plataformas](../forge-support-matrix/).

## Las conexiones se quedan en tu dispositivo

GitComet Pro se comunica con la plataforma directamente desde tu equipo. La credencial de la plataforma se guarda en el llavero del sistema operativo y nunca llega a los servidores de GitComet Pro. Las conexiones no se sincronizan entre dispositivos, así que debes conectarte de nuevo en cada equipo.

Una conexión no abre por sí sola tus repositorios a GitComet Pro. Cada repositorio debe estar antes **aprobado en este dispositivo**. Hasta entonces, GitComet Pro no carga nada sobre él desde la plataforma, aunque tu token pudiera leerlo. La aprobación solo afecta a las funciones de plataforma: hacer fetch, pull y push con Git funciona como siempre.

Una conexión con la plataforma no se usa para el propio Git. Para hacer fetch y push por SSH, añade una clave SSH a tu cuenta de la plataforma como se describe en [Claves SSH para plataformas de Git](/getting-started/ssh-keys-for-git-hosts/).

## Crear una conexión

1. Abre Global Settings (`Cmd+,` en macOS, `Ctrl+,` en Windows y Linux) y elige **Forge connections**.
2. Elige **Create connection** y después tu plataforma.
3. Conéctate de una de estas dos formas:
   - **Inicio de sesión en el navegador.** Elige **Connect** seguido del nombre de la plataforma. GitComet Pro abre la página de inicio de sesión de la plataforma o muestra un código para introducirlo allí. Esta forma solo está disponible para los servicios alojados en los que GitComet Pro tiene una aplicación registrada. Cuando no está disponible para tu servidor, el botón para conectar está desactivado y el formulario dice **Browser sign-in is unavailable for this host in this build**. Usa un token en su lugar; todas las plataformas permiten conectarse con uno.
   - **Un token.** Elige **Use a token** y rellena el formulario. **Create token in browser** te abre la página de tokens de la plataforma. Pega el token y elige **Connect with token**.
4. Cuando se guarda la conexión, aparece la lista de repositorios. Selecciona cada repositorio que quieras usar para aprobarlo en este dispositivo.

Cada formulario de configuración tiene un botón **Setup guide** que abre las instrucciones de esa plataforma en este sitio.

### El formulario del token

| Campo | Qué introducir |
| --- | --- |
| **Instance URL (HTTPS)** | Déjalo en blanco para el servicio alojado. Para un servidor autoalojado, introduce su dirección, como `https://git.example.com`. Para GitHub Enterprise Cloud con residencia de datos, introduce la dirección de tu empresa, como `https://octocorp.ghe.com`. |
| **Organisation or workspace** | Solo Azure DevOps y Bitbucket: la organización, la colección o el espacio de trabajo al que pertenecen tus repositorios. |
| **Email or server username (optional)** | Solo Bitbucket. Introduce el correo de tu cuenta de Atlassian para un token de API. Déjalo en blanco para un token que Bitbucket acepta por sí solo, como un token de acceso HTTP de Data Center. |
| **Personal / API / access token** | El token que has creado. En GitLab, este campo se llama **Personal access token (Legacy token in GitLab)**. |
| **Repository URL (optional)** | Para tokens que no pueden identificar a su propietario, como un token de acceso de proyecto. En ese caso, GitComet Pro comprueba el token con este repositorio. Comprobar un repositorio no lo aprueba. |

Crea el token con los permisos mínimos que necesites. Un token nunca puede hacer más de lo que permiten sus alcances, ofrezca lo que ofrezca GitComet Pro.

## Aprobar repositorios

Abre una conexión para ver su lista **Repository access**. Selecciona un repositorio para aprobarlo y vuelve a seleccionarlo para quitar la aprobación. Si falta algún repositorio, elige **Refresh repositories**, o elige **Verify repository URL** y pega su URL de clonación.

Los permisos propios de la plataforma y la aprobación local son independientes. Un permiso de la plataforma por sí solo nunca aprueba un repositorio, y una aprobación no te da nada que tu cuenta de la plataforma no pueda hacer ya.

## Reconectar, desactivar o eliminar una conexión

- **Reconnect** (en el menú de la conexión) sustituye la credencial. Hazlo cuando un token haya caducado o se haya revocado. Al reconectar se borran las aprobaciones de repositorios de la conexión, así que aprueba los repositorios de nuevo después.
- El interruptor **Enabled** apaga una conexión sin borrar nada. Su credencial, sus aprobaciones y las revisiones locales se conservan hasta que la vuelvas a activar.
- **Remove connection** borra la credencial de tu llavero junto con las aprobaciones de la conexión. No revoca el token en la plataforma. Revócalo también allí si ya no lo necesitas.

## Configuración de cada plataforma

### GitHub

Elige **Connect GitHub** para iniciar sesión. GitComet Pro muestra primero un código, y tú decides cuándo abrir GitHub e introducirlo. El acceso de la GitHub App y la aprobación local son independientes: **Choose repositories on GitHub** cambia a qué repositorios puede llegar la aplicación, y tú sigues aprobando cada uno en este dispositivo.

El inicio de sesión en el navegador solo funciona con github.com. GitHub Enterprise Server y GitHub Enterprise Cloud con residencia de datos (GHE.com) siempre se conectan con un token.

Para una conexión con token, deja **Instance URL** en blanco para github.com. En otro caso, introduce la dirección de tu GitHub Enterprise Server o tu dirección de GHE.com, como `https://octocorp.ghe.com`. Una dirección de GHE.com necesita GitComet Pro 1.0.6 o posterior.

Un **token de acceso personal con permisos detallados** necesita estos permisos de repositorio:

| Permiso de repositorio | Acceso |
| --- | --- |
| **Contents**, **Pull requests**, **Issues**, **Actions** | **Read and write** |
| **Metadata**, **Commit statuses** | **Read-only** |

GitHub no tiene un permiso Checks para los tokens con permisos detallados. Con uno de ellos, GitComet Pro muestra las comprobaciones de GitHub Actions y los estados de los commits de una pull request; las comprobaciones de otras aplicaciones y sus anotaciones necesitan un **personal access token (classic)** con el alcance `repo`, si tu organización o tu servidor permiten los tokens clásicos. Con cualquiera de los dos tipos de token, tu cuenta necesita acceso al repositorio y debes completar la autorización de SSO que exija tu organización. Una vez conectado, aprueba el repositorio en este dispositivo.

Consulta [GitHub](./github/) para ver todos los pasos, para qué se usa cada permiso, los permisos opcionales y cómo conectarte a GHE.com. Instrucciones de GitHub: [Crear un token de acceso personal con permisos detallados](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token) y [Crear un token de acceso personal clásico en GitHub Enterprise Server](https://docs.github.com/en/enterprise-server@3.20/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-personal-access-token-classic).

### GitLab

Elige **Connect GitLab** para iniciar sesión en gitlab.com desde el navegador. Si el navegador no puede volver a GitComet Pro, **Use device sign-in** en el formulario del token muestra en su lugar un código para introducir.

Para usar un token, crea un token de acceso personal con el alcance `api`. GitLab lo llama token heredado, y el campo del formulario se llama **Personal access token (Legacy token in GitLab)**. **Create token in browser** abre la página de tokens de GitLab con ese alcance ya elegido. GitLab autoalojado siempre se conecta con un token. Un token de acceso de proyecto también funciona si además introduces una **Repository URL**. Instrucciones de GitLab: [Tokens de acceso personal](https://docs.gitlab.com/user/profile/personal_access_tokens/) y [Tokens de acceso de proyecto](https://docs.gitlab.com/user/project/settings/project_access_tokens/).

### Azure DevOps

En Azure DevOps Services, elige **Connect Azure DevOps** para iniciar sesión con una cuenta profesional o educativa si la versión que usas incluye una aplicación de Microsoft registrada. **Use a token** también funciona en Services y es obligatorio para las cuentas personales de Microsoft y Azure DevOps Server. [Configuración de Azure DevOps y alcances del token](./azure-devops/) · [Guía de Microsoft sobre tokens de acceso personal](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate)

### Bitbucket

Bitbucket se conecta solo con un token. Para Bitbucket Cloud, elige **Create token in browser**, después **Create API token with scopes**, elige **Bitbucket** como aplicación y selecciona los alcances que GitComet Pro necesita. Un token creado con el simple **Create API token** no tiene alcances y no funciona con Bitbucket. Las contraseñas de aplicación no son compatibles.

Para Bitbucket Data Center, introduce la dirección de tu servidor y usa un token de acceso HTTP. Los tokens de Data Center no pueden identificar a su propietario, así que introduce también una **Repository URL**.

Consulta [Bitbucket](./bitbucket/) para ver todos los pasos y los alcances exactos, y las páginas de Atlassian [Crear un token de API](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/) y [Tokens de acceso HTTP](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html).

### Gitea y Forgejo

Elige **Gitea / Forgejo**, después **Gitea.com** o **Codeberg**, e inicia sesión en el navegador. Para tu propio servidor de Gitea o Forgejo, elige **Use a token**, introduce la dirección del servidor y crea un token de acceso en **Settings → Applications** en ese servidor. En **Repository and Organization Access**, elige **All**, y define **repository** e **issue** como **Read and Write** y **user** como **Read**. Añade **organization: Read and Write** solo para publicar repositorios nuevos en una organización.

Consulta [Gitea y Forgejo](./gitea-and-forgejo/) para ver todos los pasos y para qué se usa cada permiso, y también [Alcance de los tokens de acceso](https://forgejo.org/docs/latest/user/authentication/token-scope/) de Forgejo y [Generar un token de acceso](https://docs.codeberg.org/advanced/access-token/) de Codeberg.

## Solución de problemas

**«Browser sign-in is unavailable for this host in this build.»** Esta versión no tiene una aplicación de inicio de sesión registrada para ese servidor, así que el botón para conectar está desactivado. Siempre es así con los servidores autoalojados. Elige **Use a token**.

**«This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration.»** GitComet Pro 1.0.5 rechazaba todas las direcciones `.ghe.com`. Actualiza a GitComet Pro 1.0.6 o posterior, que se conecta a GHE.com con un token. Consulta [Conectarse a GHE.com](./github/#connect-to-ghe-com).

**«Connected, but repositories could not be loaded.»** El token se aceptó, pero no puede listar los repositorios. Normalmente falta un alcance. Consulta la sección de tu plataforma más arriba y después elige **Refresh repositories**.

**Un error sugiere actualizar un servidor autoalojado.** Para algunas acciones de Gitea y Forgejo, Pro 1.0.5 indica la versión instalada y la versión que admite la acción en GitComet. Si un GitHub Enterprise Server antiguo rechaza un campo de GraphQL, el mensaje indica la versión 3.20, a partir de la cual GitComet es compatible. Pregunta a quien administra el servidor por una versión compatible. Mientras tanto, puedes abrir el repositorio en la plataforma. Después de actualizar, elige **Refresh repositories** en Forge connections. [Tabla de compatibilidad con plataformas](../forge-support-matrix/)

**«Reconnect required.»** La plataforma rechazó la credencial guardada, normalmente porque el token caducó o se revocó. Crea un token nuevo y elige **Reconnect** en el menú de la conexión.

**«This credential belongs to a different connection.»** El token pertenece a una cuenta que ya está conectada en otra conexión. Añádela como conexión nueva o reconecta esa otra conexión.

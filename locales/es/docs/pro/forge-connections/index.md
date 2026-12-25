---
title: "Conectar una plataforma"
navTitle: "Conexiones con plataformas"
description: "Conecta GitHub, GitLab, Azure DevOps, Bitbucket, Gitea o Forgejo a GitComet Pro con un inicio de sesión en el navegador o un token. Funciona con servicios alojados y servidores autoalojados."
section: pro-forge-connections
sectionTitle: "Conexiones con plataformas"
sectionOrder: 103
order: 1
reviewedVersion: "1.0.0"
origin: ai
---

Una conexión con una plataforma permite a GitComet Pro leer pull requests, incidencias y ejecuciones de CI de tus repositorios y actuar sobre ellas. Las conexiones se crean en el dispositivo y sus credenciales se guardan en el llavero de tu sistema operativo. Nada de la conexión se guarda en tu cuenta de GitComet.

## Plataformas compatibles

| Plataforma | Servicio alojado | Servicio autoalojado |
| --- | --- | --- |
| GitHub | github.com y GitHub Enterprise Cloud con residencia de datos en `*.ghe.com` ([configuración](/gitcomet-pro/forge-connections/github/#connect-to-ghe-com)) | GitHub Enterprise Server ([versiones compatibles](/gitcomet-pro/forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server)) |
| GitLab | gitlab.com | GitLab autoalojado |
| Azure DevOps | Azure DevOps Services | Azure DevOps Server |
| Bitbucket | Bitbucket Cloud | Bitbucket Data Center |
| Gitea | gitea.com | Tu propio servidor de Gitea |
| Forgejo | Codeberg | Tu propio servidor de Forgejo |

Las funciones disponibles dependen de la plataforma y de la versión del servidor. Consulta la [tabla de compatibilidad con plataformas](/gitcomet-pro/forge-support-matrix/) para ver el detalle por versión.

## Crear una conexión

1. Abre Global Settings → **Forge connections** y selecciona **Create connection**.
2. Elige la plataforma.
3. Elige el inicio de sesión en el navegador o **Use a token**. Para un servidor autoalojado, usa un token.
4. Sigue los pasos de la opción que elegiste, más abajo. Cuando la conexión está hecha, GitComet carga los repositorios que puede ver.
5. [Aprueba los repositorios](/pro/forge-connections/approve-repositories/) que quieras usar en este dispositivo. Una conexión nueva empieza sin ninguno aprobado.

### Inicio de sesión en el navegador

En GitHub, GitComet muestra un código antes de abrir nada. Selecciona **Copy code**, después **Open sign-in page**, y escribe allí el código. El código sigue visible mientras GitComet espera; **Cancel** detiene el intento.

El acceso a GitHub se hace a través de la GitHub App de GitComet Pro. Después de iniciar sesión, selecciona **Choose repositories on GitHub**, elige la cuenta u organización y **Only select repositories**, y luego vuelve a GitComet y selecciona **Refresh repositories**. Puede que una organización necesite que un propietario apruebe antes la instalación.

GitLab.com, Azure DevOps Services, gitea.com y Codeberg abren la página de inicio de sesión de la plataforma en tu navegador y vuelven a GitComet cuando lo autorizas. Si el navegador no se abre, selecciona **Open sign-in page** otra vez o escribe la dirección a mano. Azure DevOps usa tu cuenta de Microsoft profesional o educativa.

Cuando el inicio de sesión en el navegador no está disponible para un host, GitComet lo indica; elige entonces **Use a token**.

### Token

Selecciona **Use a token** y después **Create token in browser** para abrir los ajustes de tokens de la plataforma, o pega un token que ya tengas. Concede solo lo que necesites:

| Plataforma | Token |
| --- | --- |
| GitHub | Un token de acceso personal con permisos detallados, limitado a los repositorios seleccionados |
| GitLab | Un token de API con el alcance `api`. Un token de acceso de proyecto puede verificar la URL de un repositorio. |
| Azure DevOps | Un token de acceso personal con permisos de Code y Build para las acciones que uses |
| Bitbucket Cloud | Un token de API o de acceso de Atlassian. Añade el correo de tu cuenta de Atlassian para usarlo con autenticación Basic. Las contraseñas de aplicación no son compatibles. |
| Bitbucket Data Center | Un nombre de usuario y un token de acceso HTTP |
| Gitea y Forgejo | Un token de acceso |

Para un servidor autoalojado, escribe su dirección HTTPS, con el puerto o la ruta si los tiene, como `https://git.example.com:8443/bitbucket`. Azure DevOps también necesita la organización o la colección, y Bitbucket Cloud, el espacio de trabajo. Los servidores a los que llegas por una VPN funcionan, porque la aplicación de escritorio se conecta a ellos directamente.

## Gestionar conexiones

Global Settings → **Forge connections** enumera cada conexión con su plataforma, cuenta, host y estado.

- **Enabled** pausa o reanuda una conexión. Al desactivarla se cancela su trabajo pendiente, pero se conservan su credencial, sus aprobaciones y las revisiones locales.
- **Reconnect**, en el menú contextual o de acciones de la conexión, vuelve a iniciar sesión. Al reconectar no hay ningún repositorio aprobado.
- **Remove connection** elimina de este dispositivo su credencial, sus aprobaciones y los datos de revisión locales, incluidos los borradores sin enviar. No revoca el token en la plataforma; hazlo en los ajustes de la plataforma.

Si vuelves a iniciar sesión con la misma cuenta de la plataforma, se reutiliza su conexión. Las cuentas y los hosts distintos se mantienen separados, y GitComet nunca pasa de una cuenta a otra por su cuenta.

En Linux, las conexiones necesitan un llavero desbloqueado que ofrezca Secret Service, como GNOME Keyring. Si el llavero está bloqueado, GitComet no puede crear una conexión.

---
title: "Bitbucket"
description: "Conecta GitComet Pro a Bitbucket Cloud con un token de API de Atlassian con alcances, o a Bitbucket Data Center con un token de acceso HTTP. Indica los alcances exactos que necesita cada función y dónde crear el token."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

GitComet Pro funciona con **Bitbucket Cloud** (`bitbucket.org`) y **Bitbucket Data Center**. En ambos puedes revisar, aprobar, solicitar cambios y fusionar pull requests. Explore muestra las tareas de revisión en Cloud y en Data Center 8.0 y posteriores. En Cloud puedes seguir, iniciar y detener Bitbucket Pipelines. En Data Center puedes leer los estados de compilación de los commits y abrir tu servicio externo de CI para ver trabajos y registros. [Tabla de compatibilidad con plataformas](../../forge-support-matrix/)

Bitbucket se conecta solo con un token; no hay inicio de sesión en el navegador. Las contraseñas de aplicación no son compatibles.

| Tu servidor | Token |
| --- | --- |
| Bitbucket Cloud (bitbucket.org) | Un [token de API de Atlassian con alcances](#create-an-api-token-with-scopes) |
| Bitbucket Data Center | Un [token de acceso HTTP](#bitbucket-data-center) |

## Crear un token de API con alcances

Los tokens de Bitbucket Cloud se crean en tu cuenta de Atlassian, no en Bitbucket. Atlassian ofrece allí dos botones: **Create API token** y **Create API token with scopes**. Elige siempre **Create API token with scopes**. Bitbucket solo acepta tokens con alcances para su API y para Git, así que un token sin alcances no consigue conectarse.

1. Abre [id.atlassian.com/manage-profile/security/api-tokens](https://id.atlassian.com/manage-profile/security/api-tokens). Desde Bitbucket, selecciona tu avatar, después **Account settings**, la pestaña **Security** y **Create and manage API tokens**.

   En GitComet Pro, **Create token in browser** abre esta página.
2. Elige **Create API token with scopes**.
3. Introduce un nombre, como `GitComet Pro`, y una fecha de caducidad, y elige **Next**. Cuando el token caduca, creas uno nuevo y vuelves a conectarte.
4. Elige **Bitbucket** como aplicación y después **Next**.
5. Selecciona los alcances de la sección siguiente y después **Next**.
6. Revisa el token y elige **Create token**. Cópialo enseguida: Atlassian solo lo muestra una vez.

Atlassian documenta los mismos pasos en [Crear un token de API](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/).

### Alcances del token

Los alcances de Bitbucket no se incluyen unos a otros. Un alcance `write` no implica `read`, y los alcances de pull requests no dan acceso al código del repositorio, así que selecciona todos los alcances de la tabla.

| Alcance | Para qué lo usa GitComet Pro |
| --- | --- |
| `read:user:bitbucket` | Identificar la cuenta a la que pertenece el token al conectarte y marcar tus propios comentarios y revisiones. |
| `read:repository:bitbucket` | Listar los repositorios de tu espacio de trabajo, comprobar tu permiso en un repositorio y leer ramas, archivos, diffs, bases de fusión y estados de commits. |
| `read:pullrequest:bitbucket` | Leer pull requests, sus commits, archivos modificados, comentarios y tareas. También permite añadir comentarios, resolver hilos y gestionar tareas. |
| `write:pullrequest:bitbucket` | Crear y editar pull requests, añadir revisores, aprobar o solicitar cambios, y fusionar o rechazar. |
| `read:pipeline:bitbucket` | Leer ejecuciones de pipelines, pasos y registros. |
| `write:pipeline:bitbucket` | Iniciar y detener pipelines. **Run again** inicia un pipeline nuevo en el mismo commit cuando GitComet sabe que la ejecución anterior no tenía datos de entrada. |

Añade un alcance más solo si lo necesitas:

- `admin:repository:bitbucket`: publicar un repositorio local como repositorio nuevo de Bitbucket Cloud. Nada más lo necesita.

Elige un conjunto más reducido si necesitas menos:

- **Solo consultar:** los tres alcances `read:` de usuario, repositorio y pull request, más `read:pipeline:bitbucket` si quieres ver los pipelines. Puedes leer pull requests, comentarlas y ver pipelines, pero aprobar, fusionar y ejecutar pipelines falla con un error de permisos de Bitbucket.
- **Sin pipelines:** no selecciones los dos alcances de pipelines. Las funciones de pull requests siguen funcionando; las vistas de pipelines muestran un error de permisos de Bitbucket.

GitComet Pro no necesita alcances de espacio de trabajo, proyecto, incidencia, webhook, snippet, runner, clave SSH ni clave GPG, ni ningún alcance `delete:`. Para conocer los detalles de cada alcance, consulta [Permisos de los tokens de API](https://support.atlassian.com/bitbucket-cloud/docs/api-token-permissions/) de Atlassian.

Un token nunca te da más permisos de los que ya tienes en Bitbucket. Si no puedes fusionar una pull request en el navegador, un token con `write:pullrequest:bitbucket` tampoco te lo permitirá.

### Usar el mismo token para Git por HTTPS

GitComet Pro no usa el token para Git: hacer fetch, pull y push funciona con tu propia configuración de Git. Si quieres hacer push por HTTPS con un token de API, Bitbucket necesita `read:repository:bitbucket` y `write:repository:bitbucket` en ese token. Puedes usar otro token para eso o usar SSH; consulta [Claves SSH para plataformas de Git](/getting-started/ssh-keys-for-git-hosts/#bitbucket).

## Conectarse con el token

1. Abre Global Settings (`Cmd+,` en macOS, `Ctrl+,` en Windows y Linux) y elige **Forge connections**.
2. Elige **Create connection**, después **Bitbucket** y después **Use a token**.
3. Rellena el formulario:
   - **Instance URL (HTTPS):** déjalo en blanco para bitbucket.org.
   - **Organisation or workspace:** el ID de tu espacio de trabajo, la primera parte de la ruta en `https://bitbucket.org/<workspace>/<repository>`.
   - **Email or server username (optional):** el correo de tu cuenta de Atlassian. Un token de API con alcances se usa junto con el correo de la cuenta que lo creó, así que no funciona sin él. Si el campo está en blanco, GitComet Pro envía el token por sí solo como token de portador (bearer).
   - **Personal / API / access token:** pega el token.
   - **Repository URL (optional):** déjalo en blanco.
4. Elige **Connect with token**.

GitComet Pro comprueba el token preguntando a Bitbucket a quién pertenece y después lo guarda en el llavero del sistema operativo. El token nunca sale de tu dispositivo, salvo para ir a Bitbucket.

Cuando se guarda la conexión, su lista **Repository access** muestra los repositorios del espacio de trabajo a los que perteneces. Selecciona cada repositorio que quieras usar en GitComet Pro para aprobarlo en este dispositivo.

## Bitbucket Data Center

Bitbucket Data Center usa un **token de acceso HTTP**, creado en tu propio servidor.

1. En Bitbucket Data Center, selecciona tu avatar, después **Manage account → HTTP access tokens** y elige **Create token**. La dirección es `https://<server>/plugins/servlet/access-tokens/manage`, y **Create token in browser** en GitComet Pro la abre.
2. Introduce un nombre y define los permisos:
   - **Project permissions:** **Read**.
   - **Repository permissions:** **Write**, para comentar, aprobar y fusionar pull requests. **Read** basta para solo consultar.
3. Define una fecha de caducidad y elige **Create**. Copia el token enseguida.
4. En GitComet Pro, elige **Use a token** e introduce:
   - **Instance URL (HTTPS):** la dirección de tu servidor, como `https://bitbucket.example.com`.
   - **Organisation or workspace:** déjalo en blanco.
   - **Email or server username (optional):** déjalo en blanco. Un token de acceso HTTP se envía por sí solo.
   - **Personal / API / access token:** pega el token.
   - **Repository URL:** la URL de clonación de uno de tus repositorios. Los tokens de Data Center no pueden identificar a su propietario, así que GitComet Pro comprueba el token con este repositorio. Comprobar un repositorio no lo aprueba.

En Data Center, crea primero el repositorio en el servidor. La acción **Publish repository** de GitComet Pro está disponible para Bitbucket Cloud.

Atlassian documenta la página de tokens en [Tokens de acceso HTTP](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html).

## Cuando el token caduca

Bitbucket rechaza un token caducado o revocado y la conexión muestra **Reconnect required**. Para solucionarlo:

1. Crea un token nuevo con los mismos alcances o permisos.
2. En GitComet Pro, abre el menú de la conexión y elige **Reconnect**.
3. Elige **Use a token**, pega el token nuevo y elige **Reconnect with token**.
4. Aprueba de nuevo tus repositorios. Al reconectar se borran las aprobaciones.

## Solución de problemas

**El token se rechaza de inmediato.** Comprueba que lo creaste con **Create API token with scopes** y elegiste **Bitbucket** como aplicación, que **Email or server username** es el correo de la cuenta de Atlassian que lo creó y que no ha caducado.

**«Connected, but repositories could not be loaded.»** El token es válido, pero no puede listar los repositorios. Asegúrate de que tiene `read:repository:bitbucket` y de que el ID del espacio de trabajo es correcto, y después elige **Refresh repositories**.

**Las pull requests se cargan, pero el diff o los archivos están vacíos.** El token tiene `read:pullrequest:bitbucket`, pero no `read:repository:bitbucket`. Los alcances de pull requests no incluyen el código del repositorio.

**Falla aprobar o fusionar.** Al token le falta `write:pullrequest:bitbucket`, o tu cuenta no puede fusionar en la rama de destino por las restricciones de rama.

**Los pipelines no se cargan o falla ejecutar un pipeline.** Al token le falta `read:pipeline:bitbucket`, o lo tiene sin `write:pipeline:bitbucket`, que hace falta para ejecutar y detener.

**Falla publicar un repositorio nuevo.** El token necesita `admin:repository:bitbucket`, y tu cuenta necesita permiso para crear repositorios en el espacio de trabajo.

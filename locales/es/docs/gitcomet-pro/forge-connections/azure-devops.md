---
title: "Azure DevOps"
description: "Conecta GitComet Pro a Azure DevOps Services o Azure DevOps Server con un token de acceso personal o un inicio de sesión de Microsoft. Indica los alcances exactos del token que necesita cada función y dónde crearlo."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 3
origin: ai
---

GitComet Pro funciona con repositorios de Git en **Azure DevOps Services** (`dev.azure.com`, incluidas las direcciones antiguas `*.visualstudio.com`) y **Azure DevOps Server** con la API REST 7.1. Una vez conectado, puedes revisar pull requests y sus hilos, votar, completar y abandonar pull requests, e iniciar pipelines YAML. Para activar el completado automático o iniciar un pipeline clásico, abre Azure DevOps en el navegador. [Tabla de compatibilidad con plataformas](../../forge-support-matrix/)

Los elementos de trabajo de Azure DevOps no se muestran. GitComet Pro funciona solo con Azure Repos y Azure Pipelines, y no es compatible con los repositorios de Team Foundation Version Control (TFVC).

## Elegir cómo conectarse

| Tu cuenta | Qué usar |
| --- | --- |
| Cuenta profesional o educativa (Microsoft Entra ID) en dev.azure.com | [Inicio de sesión de Microsoft](#sign-in-with-a-work-or-school-account) o un token |
| Cuenta personal de Microsoft (outlook.com, hotmail.com, live.com) | Un [token de acceso personal](#create-a-personal-access-token) |
| Azure DevOps Server | Un [token de acceso personal](#create-a-personal-access-token) |

El inicio de sesión de Microsoft solo funciona con cuentas profesionales y educativas, así que una cuenta personal de Microsoft necesita un token. Una versión sin una aplicación de Microsoft registrada también necesita un token. En ese caso, el formulario dice **Browser sign-in is unavailable for this host in this build**.

## Encontrar el nombre de tu organización

Tu organización es la primera parte de la ruta en tu dirección de Azure DevOps:

```text
https://dev.azure.com/contoso/Website/_git/website
                      ^^^^^^^ organization
```

Para una dirección antigua como `https://contoso.visualstudio.com`, la organización es `contoso`.

En Azure DevOps Server, introduce en su lugar la **colección**, normalmente `DefaultCollection`. Si tu servidor está en un directorio virtual como `https://devops.example.com/tfs/DefaultCollection`, introduce `tfs/DefaultCollection` como colección.

## Iniciar sesión con una cuenta profesional o educativa

1. Abre Global Settings (`Cmd+,` en macOS, `Ctrl+,` en Windows y Linux) y elige **Forge connections**.
2. Elige **Create connection** y después **Azure DevOps**.
3. Introduce tu organización en **Organisation or server collection**.
4. Elige **Connect Azure DevOps**. El navegador abre la página de inicio de sesión de Microsoft. Inicia sesión y acepta la solicitud de permisos.
5. Vuelve a GitComet Pro. La conexión queda guardada y muestra tus repositorios.

Si el navegador no puede volver a GitComet Pro, abre el formulario del token con **Use a token** y elige **Use device sign-in**. GitComet Pro muestra un código: abre la página de inicio de sesión, introduce el código y aprueba la solicitud.

Puede que quien administra Microsoft Entra en tu organización tenga que permitir GitComet Pro antes de que puedas iniciar sesión. Si Microsoft pide la aprobación de un administrador, envíale la solicitud o usa un token de acceso personal.

## Crear un token de acceso personal

Los tokens de acceso personal se crean para cada usuario, dentro de tu organización. Microsoft documenta los mismos pasos en [Usar tokens de acceso personal](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate).

1. Inicia sesión en [dev.azure.com](https://dev.azure.com) y abre tu organización.
2. Abre **User settings** (el icono de una persona con un engranaje, arriba a la derecha junto a tu avatar) y elige **Personal access tokens**.

   También puedes ir directamente allí:

   ```text
   https://dev.azure.com/<organization>/_usersSettings/tokens
   ```

   En Azure DevOps Server, la dirección es `https://<server>/<collection>/_usersSettings/tokens`.

   En GitComet Pro, **Create token in browser** abre esta página una vez que has introducido tu organización.
3. Elige **New Token**.
4. Rellena el formulario:
   - **Name:** `GitComet Pro` o cualquier cosa que te ayude a reconocerlo después.
   - **Organization:** la organización en la que están tus repositorios. Evita **All accessible organizations**: un token para una sola organización es más seguro, y GitComet Pro usa una organización por conexión.
   - **Expiration (UTC):** tanto como permita la política de tu organización. El máximo es un año. Cuando el token caduca, creas uno nuevo y vuelves a conectarte.
   - **Scopes:** elige **Custom defined** y selecciona los alcances de la sección siguiente. No elijas **Full access**.
5. Elige **Create** y copia el token enseguida. Azure DevOps solo lo muestra una vez.

### Alcances del token

GitComet Pro necesita tres alcances. El nivel de acceso de cada uno decide qué funciones están disponibles.

| Alcance | Acceso | Para qué lo usa GitComet Pro |
| --- | --- | --- |
| **Code** | **Read & write** | Leer repositorios, pull requests, archivos modificados, hilos de comentarios y resultados de las políticas de rama. Con acceso de escritura también puede comentar, responder, resolver hilos, votar, añadir revisores, crear, editar y completar pull requests, y adjuntar archivos. |
| **Build** | **Read & execute** | Leer pipelines, ejecuciones, fases, trabajos y registros. Con acceso de ejecución también puede ejecutar un pipeline, cancelar una ejecución y reintentar las fases que fallaron. |
| **Project and Team** | **Read** | Listar los proyectos de tu organización, que es como GitComet Pro encuentra tus repositorios, y listar los miembros del equipo cuando añades revisores. |

**Project and Team** no está en la primera lista de alcances. Elige **Show all scopes** al final del formulario para encontrarlo.

Elige un conjunto más reducido si necesitas menos:

- **Solo consultar:** Code **Read**, Build **Read**, Project and Team **Read**. Puedes ver pull requests, hilos y pipelines, pero cualquier acción que cambie algo falla con un error de permisos de Azure DevOps.
- **Publicar repositorios nuevos:** usa Code **Read, write, & manage** en lugar de **Read & write**. Solo lo necesita publicar un repositorio local en un repositorio nuevo de Azure Repos.
- **Sin pipelines:** no selecciones **Build**. Las funciones de pull requests siguen funcionando; las vistas de pipelines muestran un error de permisos de Azure DevOps.

GitComet Pro no necesita **Work Items**, **Release**, **Test Management**, **Packaging**, **Identity**, ni los niveles **Full** y **Status** de Code.

Un token nunca te da más permisos de los que ya tienes en Azure DevOps. Si no puedes completar una pull request en el navegador, un token con acceso de escritura tampoco te lo permitirá.

## Conectarse con el token

1. En **Forge connections**, elige **Create connection**, después **Azure DevOps** y después **Use a token**.
2. Rellena el formulario:
   - **Instance URL (HTTPS):** déjalo en blanco para dev.azure.com. Para Azure DevOps Server, introduce la dirección del servidor, como `https://devops.example.com`.
   - **Organisation or workspace:** tu organización o la colección de tu servidor.
   - **Personal / API / access token:** pega el token.
   - **Repository URL (optional):** déjalo en blanco.
3. Elige **Connect with token**.

GitComet Pro comprueba el token preguntando a Azure DevOps a quién pertenece y después lo guarda en el llavero del sistema operativo. El token nunca sale de tu dispositivo, salvo para ir a Azure DevOps.

## Aprobar repositorios

Cuando se guarda la conexión, su lista **Repository access** muestra los repositorios de Git de todos los proyectos de la organización que puedes leer. Selecciona cada repositorio que quieras usar en GitComet Pro para aprobarlo en este dispositivo. No se carga nada de Azure DevOps sobre un repositorio hasta que lo apruebas.

GitComet Pro relaciona tu clon local con Azure DevOps mediante la URL de su remoto. Se reconocen todas estas formas:

```text
https://dev.azure.com/contoso/Website/_git/website
https://contoso@dev.azure.com/contoso/Website/_git/website
https://contoso.visualstudio.com/Website/_git/website
git@ssh.dev.azure.com:v3/contoso/Website/website
```

## Cuando el token caduca

Azure DevOps rechaza un token caducado o revocado y la conexión muestra **Reconnect required**. Para solucionarlo:

1. Crea un token nuevo con los mismos alcances, o abre el anterior en **Personal access tokens** y elige **Regenerate**.
2. En GitComet Pro, abre el menú de la conexión y elige **Reconnect**.
3. Elige **Use a token**, pega el token nuevo y elige **Reconnect with token**.
4. Aprueba de nuevo tus repositorios. Al reconectar se borran las aprobaciones.

## Solución de problemas

**«Enter an Azure DevOps organisation or collection.»** El campo **Organisation** está vacío. Introduce el nombre que aparece en tu dirección de Azure DevOps.

**«Connected, but repositories could not be loaded.»** El token es válido, pero no puede listar proyectos ni repositorios. Asegúrate de que tiene **Project and Team: Read** y **Code: Read**, y de que se creó para esta organización y no para otra. Después elige **Refresh repositories**.

**El token se rechaza de inmediato.** Comprueba que la **Organization** del token coincide con la organización que introdujiste y que no ha caducado. Quienes administran tu organización también pueden restringir los tokens de acceso personal mediante una política. Pregúntales si se permiten los tokens.

**Las pull requests se cargan, pero falla comentar o votar.** El token solo tiene Code **Read**. Crea uno con Code **Read & write** y vuelve a conectarte.

**Los pipelines no se cargan o falla ejecutar un pipeline.** Al token le falta **Build**, o tiene Build **Read** cuando ejecutar necesita **Read & execute**.

**Falta un repositorio en la lista.** La lista muestra los repositorios de Git que puedes leer en proyectos en buen estado. Asegúrate de que eres miembro del proyecto y después elige **Refresh repositories**. También puedes elegir **Verify repository URL** y pegar la URL de clonación.

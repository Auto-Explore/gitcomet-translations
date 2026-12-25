---
title: "Claves SSH para plataformas de Git"
navTitle: "Claves SSH para plataformas de Git"
description: "Crea una clave SSH para GitHub, GitLab, Azure DevOps, Bitbucket, Gitea o Forgejo, añádela a tu cuenta, indica a SSH que la use con ~/.ssh/config y prueba la conexión antes de usarla en GitComet o GitComet Pro."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 4
origin: ai
---

Esta página explica cómo configurar una clave SSH para cada servicio de alojamiento de Git (plataforma) con el que funciona GitComet. Los pasos son los mismos en GitComet y en GitComet Pro: ambos usan tu configuración local de Git y OpenSSH para clonar y hacer fetch, pull y push por SSH.

Una [conexión con una plataforma](/gitcomet-pro/forge-connections/) de GitComet Pro es independiente de SSH. Usa un inicio de sesión en el navegador o un token para mostrar pull requests y pipelines, y no cambia cómo se autentica Git. Para hacer fetch y push sigues necesitando una clave SSH o credenciales HTTPS.

Para saber más sobre los pares de claves y cómo verlas, guardar una copia o eliminarlas, consulta [Claves SSH](/getting-started/ssh-keys/). En Windows, ejecuta los comandos siguientes en Git Bash.

## Resumen

Para cada plataforma:

1. Crea una clave, normalmente una por plataforma y equipo.
2. Añade la clave **pública** (`.pub`) a tu cuenta en la plataforma.
3. Añade una entrada `Host` a `~/.ssh/config` para que SSH use esa clave con esa plataforma.
4. Prueba la conexión con `ssh -T`.
5. Clona con la URL SSH de la plataforma o cambia un remoto existente a esa URL.

Una clave distinta por plataforma permite revocar una sin tocar las demás. Con varias claves, es importante una entrada en `~/.ssh/config` con `IdentitiesOnly yes`: sin ella, SSH ofrece todas las claves que encuentra y algunos servidores cortan la conexión tras demasiados intentos fallidos.

## Crear una clave

Ed25519 funciona con GitHub, GitLab, Bitbucket, Gitea y Forgejo:

```bash
ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab
```

Azure DevOps solo acepta claves RSA, tanto en Azure DevOps Services como en Azure DevOps Server:

```bash
ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops
```

`-f` elige el nombre del archivo, así que la clave nueva no sobrescribe tu `~/.ssh/id_ed25519` predeterminada. `-C` es un comentario que te ayuda a reconocer la clave más adelante en la lista de claves de la plataforma.

Cuando `ssh-keygen` pida una frase de contraseña, pon una. GitComet la solicita en la aplicación cuando necesita la clave. Para no escribirla cada vez, carga la clave en tu agente SSH con `ssh-add ~/.ssh/id_gitlab`. Para añadir o cambiar la frase de contraseña de una clave existente, ejecuta `ssh-keygen -p -f ~/.ssh/id_gitlab`.

Muestra la clave pública para copiarla:

```bash
cat ~/.ssh/id_gitlab.pub
```

Pega la línea completa, desde el tipo de clave (`ssh-ed25519` o `ssh-rsa`) hasta el comentario. Nunca pegues la clave privada, que es el archivo sin `.pub`.

## Indicar a SSH qué clave usar

Añade una entrada por plataforma a `~/.ssh/config`. Crea el archivo si no existe y haz que solo tú puedas leerlo (`chmod 600 ~/.ssh/config`).

```text
Host github.com
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_github
    IdentitiesOnly yes

Host gitlab.com
    HostName gitlab.com
    User git
    IdentityFile ~/.ssh/id_gitlab
    IdentitiesOnly yes

Host ssh.dev.azure.com
    HostName ssh.dev.azure.com
    User git
    IdentityFile ~/.ssh/id_azuredevops
    IdentitiesOnly yes

Host ssh.bitbucket.org
    HostName ssh.bitbucket.org
    User git
    IdentityFile ~/.ssh/id_bitbucket
    IdentitiesOnly yes

Host gitea.com
    HostName gitea.com
    User git
    IdentityFile ~/.ssh/id_gitea
    IdentitiesOnly yes

Host codeberg.org
    HostName codeberg.org
    User git
    IdentityFile ~/.ssh/id_codeberg
    IdentitiesOnly yes
```

Deja solo las plataformas que uses. En un servidor autoalojado, usa su nombre de host en `Host` y `HostName`, y añade una línea `Port` si su servicio SSH no escucha en el puerto 22.

La primera vez que te conectas, SSH te pide confirmar la huella de la clave del host del servidor. Compárala con la que publica la plataforma antes de aceptarla: [GitHub](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints), [GitLab.com](https://docs.gitlab.com/user/gitlab_com/#ssh-host-keys-fingerprints), [Azure DevOps](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate), [Bitbucket Cloud](https://bitbucket.org/site/ssh) y [Codeberg](https://docs.codeberg.org/security/ssh-fingerprint/). En un servidor autoalojado, pregunta a quien lo administra.

## GitHub

1. Crea una clave: `ssh-keygen -t ed25519 -C "you@example.com (github)" -f ~/.ssh/id_github`
2. En GitHub, abre **Settings → SSH and GPG keys** ([github.com/settings/keys](https://github.com/settings/keys)) y elige **New SSH key**.
3. Deja **Key type** en **Authentication Key**, pega la clave pública y elige **Add SSH key**.
4. Prueba la conexión:

   ```bash
   ssh -T git@github.com
   ```

   Si la clave funciona, la respuesta es `Hi <username>! You've successfully authenticated, but GitHub does not provide shell access.`

Formato de la URL SSH: `git@github.com:owner/repository.git`

Si tu organización usa el inicio de sesión único con SAML, abre **Configure SSO** junto a la clave en GitHub y autorízala para esa organización. Hasta entonces, las operaciones de Git en los repositorios de esa organización fallan aunque `ssh -T` funcione.

Documentación oficial de GitHub:

- [Generar una clave SSH nueva y añadirla al ssh-agent](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)
- [Añadir una clave SSH nueva a tu cuenta de GitHub](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)
- [Probar la conexión SSH](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection)
- [Autorizar una clave SSH para el inicio de sesión único](https://docs.github.com/en/enterprise-cloud@latest/authentication/authenticating-with-single-sign-on/authorizing-an-ssh-key-for-use-with-single-sign-on)

## GitLab

1. Crea una clave: `ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab`
2. En GitLab, selecciona tu avatar y después **Preferences → SSH Keys** ([gitlab.com/-/user_settings/ssh_keys](https://gitlab.com/-/user_settings/ssh_keys)), y elige **Add new key**.
3. Pega la clave pública. Deja **Usage type** en **Authentication & Signing** o elige **Authentication**. Pon una fecha de caducidad si tu política lo exige y elige **Add key**.
4. Prueba la conexión:

   ```bash
   ssh -T git@gitlab.com
   ```

   Si la clave funciona, la respuesta es `Welcome to GitLab, @<username>!`

Formato de la URL SSH: `git@gitlab.com:group/project.git`

En GitLab Self-Managed, usa el nombre de host de tu servidor en lugar de `gitlab.com` en los pasos, en la prueba y en `~/.ssh/config`. Cuando una clave caduca, GitLab deja de aceptarla, así que añade una nueva antes de esa fecha.

Documentación oficial de GitLab: [Usar claves SSH para comunicarse con GitLab](https://docs.gitlab.com/user/ssh/).

## Azure DevOps

1. Crea una clave RSA: `ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops`
2. En Azure DevOps, abre **User settings** (el icono junto a tu avatar) y después **SSH public keys**. También puedes ir directamente a `https://dev.azure.com/<organization>/_usersSettings/keys`.
3. Elige **+ New Key**, escribe un nombre, pega la clave pública y elige **Add**.
4. Prueba la conexión:

   ```bash
   ssh -T git@ssh.dev.azure.com
   ```

   Si la clave funciona, la respuesta es `remote: Shell access is not supported.` Significa que la clave se aceptó. Una clave rechazada muestra `Permission denied (publickey)`.

Formato de la URL SSH de Azure DevOps Services:

```text
git@ssh.dev.azure.com:v3/<organization>/<project>/<repository>
```

Por ejemplo, el repositorio de `https://dev.azure.com/contoso/Website/_git/website` se clona con `git@ssh.dev.azure.com:v3/contoso/Website/website`. El botón **Clone** del repositorio muestra la URL exacta en **SSH**.

Las organizaciones antiguas de `*.visualstudio.com` usan `vs-ssh.visualstudio.com` como host SSH. Si tus URL lo usan, añade una entrada `Host vs-ssh.visualstudio.com` a `~/.ssh/config` con la misma clave.

En Azure DevOps Server, la URL SSH tiene la forma `ssh://devops.example.com:22/<collection>/<project>/_git/<repository>`. Usa la URL del botón **Clone**: el puerto y la colección dependen de tu servidor.

Quien administra la organización puede desactivar la autenticación SSH. Si no ves **SSH public keys** en tus ajustes de usuario, pregúntale o usa HTTPS con un token de acceso personal.

Documentación oficial de Microsoft: [Usar la autenticación con clave SSH](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate).

Si también usas las funciones de GitComet Pro para Azure DevOps, consulta [Azure DevOps](/gitcomet-pro/forge-connections/azure-devops/) para la conexión con la plataforma.

## Bitbucket

1. Crea una clave: `ssh-keygen -t ed25519 -C "you@example.com (bitbucket)" -f ~/.ssh/id_bitbucket`
2. En Bitbucket Cloud, selecciona el engranaje de ajustes y después **Personal Bitbucket settings → SSH keys** ([bitbucket.org/account/settings/ssh-keys](https://bitbucket.org/account/settings/ssh-keys/)), y elige **Add key**.
3. Escribe una etiqueta, pega la clave pública y elige **Add key**.
4. Prueba la conexión:

   ```bash
   ssh -T git@ssh.bitbucket.org
   ```

   Si la clave funciona, la respuesta dice que te has autenticado con una clave SSH y que el acceso a la shell está desactivado.

Formato de la URL SSH: `git@ssh.bitbucket.org:workspace/repository.git`

En un remoto SSH de Bitbucket Cloud que ya tengas, sustituye `bitbucket.org` por `ssh.bitbucket.org` en la URL del remoto y deja igual la ruta del repositorio. [Atlassian retirará SSH en `bitbucket.org` el 10 de diciembre de 2026](https://community.atlassian.com/forums/discussion/3234032/). Los remotos HTTPS no se ven afectados.

En Bitbucket Data Center, añade la clave desde tu avatar → **Manage account → SSH keys**. Su servicio SSH suele escuchar en el puerto 7999, así que usa la URL del cuadro de diálogo **Clone** del repositorio, como `ssh://git@bitbucket.example.com:7999/project/repository.git`.

Documentación oficial de Atlassian:

- Bitbucket Cloud: configurar claves SSH personales en [Linux](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-linux/), [macOS](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-macos/) o [Windows](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-windows/)
- Bitbucket Data Center: [Claves SSH de usuario para uso personal](https://confluence.atlassian.com/bitbucketserver/ssh-user-keys-for-personal-use-776639793.html)

## Gitea y Forgejo

Los pasos son los mismos para Gitea, Forgejo y los servicios alojados gitea.com y Codeberg, que funciona con Forgejo. Usa el nombre de host de tu servicio en cada paso:

| Servicio | Host | Página de claves SSH |
| --- | --- | --- |
| gitea.com | `gitea.com` | [gitea.com/user/settings/keys](https://gitea.com/user/settings/keys) |
| Codeberg | `codeberg.org` | [codeberg.org/user/settings/keys](https://codeberg.org/user/settings/keys) |
| Tu propio servidor | su nombre de host | `https://<server>/user/settings/keys` |

1. Crea una clave. Para gitea.com:

   ```bash
   ssh-keygen -t ed25519 -C "you@example.com (gitea)" -f ~/.ssh/id_gitea
   ```

2. Añade una entrada `Host` para el servicio a `~/.ssh/config`, como se explica en [Indicar a SSH qué clave usar](#point-ssh-at-the-key).
3. Abre tu avatar y después **Settings → SSH / GPG Keys** (la página de claves SSH de la tabla), y elige **Add key** en **Manage SSH keys**.
4. Escribe un nombre, pega la clave pública y elige **Add key**.
5. Si quieres, elige **Verify** junto a la clave y sigue las instrucciones para demostrar que es tuya.
6. Prueba la conexión:

   ```bash
   ssh -T git@gitea.com
   ```

   Si la clave funciona, la respuesta es un saludo con el nombre de tu cuenta y el de la clave, como `Hi there, <username>! You've successfully authenticated with the SSH key named <name>.`, seguido de `Gitea does not provide shell access.` Los servidores de Forgejo dicen Forgejo en lugar de Gitea.

   La primera conexión te pide confirmar la clave del host del servidor. gitea.com ofrece una clave de host RSA con la huella `SHA256:Fo6Tm/SLyse8uglFB1JShqQWchU0kcPzSRueD1O9K0I`.

Formato de la URL SSH: `git@gitea.com:owner/repository.git`, o `git@codeberg.org:owner/repository.git` en Codeberg.

Los servidores autoalojados pueden usar otro usuario o puerto SSH. Usa la URL SSH que aparece en la página del repositorio y haz que `User` y `Port` en `~/.ssh/config` coincidan con ella.

Gitea no tiene una guía de usuario sobre las claves SSH. La documentación oficial de Codeberg también sirve para servidores de Gitea y Forgejo: [Añadir una clave SSH a tu cuenta](https://docs.codeberg.org/security/ssh-key/).

Si también usas las funciones de GitComet Pro para Gitea y Forgejo, consulta [Gitea y Forgejo](/gitcomet-pro/forge-connections/gitea-and-forgejo/) para la conexión con la plataforma.

## Usar la clave en GitComet

Clona con la URL SSH de la plataforma o cambia a SSH un remoto HTTPS existente:

```bash
git remote set-url origin git@gitlab.com:group/project.git
```

A partir de ahí, GitComet usa la clave para fetch, pull y push. Si la clave tiene frase de contraseña y no está cargada en tu agente, GitComet te la pide. El fetch automático no abre solicitudes, así que carga la clave con `ssh-add` o ejecuta **Fetch all** una vez para escribir la frase de contraseña.

## Solución de problemas

**`Permission denied (publickey)`.** La plataforma no aceptó ninguna de las claves que ofreció SSH. Comprueba que añadiste el archivo `.pub` de la misma clave que indica `IdentityFile` y que la entrada `Host` coincide exactamente con el host de la URL del remoto. Ejecuta `ssh -vT git@<host>` para ver qué archivos de clave prueba SSH.

**`Too many authentication failures`.** SSH ofreció varias claves antes de la correcta. Añade `IdentitiesOnly yes` a la entrada del host en `~/.ssh/config`.

**Funciona en la terminal, pero no en GitComet.** GitComet debe tener acceso al mismo agente SSH y al mismo `~/.ssh/config` que tu terminal. En Linux y macOS, inicia GitComet desde una sesión donde `SSH_AUTH_SOCK` esté definido. En Windows, asegúrate de que Git y GitComet usan el mismo cliente SSH.

**`Host key verification failed`.** La clave del host del servidor no está en `~/.ssh/known_hosts` o ha cambiado. Ejecuta `ssh -T git@<host>` en una terminal, compara la huella con la que publica la plataforma y acéptala. Si la clave del host ha cambiado y la plataforma no ha anunciado ningún cambio, no la aceptes.

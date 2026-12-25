---
title: "Claves SSH"
description: "Aprende cómo las claves SSH ofrecen autenticación segura para repositorios remotos de Git y cómo gestionarlas."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 4
origin: ai
---

Las claves SSH son una forma segura de autenticarte en repositorios remotos de Git sin escribir tu contraseña en cada operación.

En lugar de enviar una contraseña por la red, SSH usa claves criptográficas para demostrar que tu equipo tiene permiso para acceder al servicio remoto.

## SSH en GitComet

GitComet usa tu configuración local de Git y SSH para los remotos SSH. Al clonar o hacer fetch, pull y push, la aplicación puede mostrar solicitudes de autenticación, de la frase de contraseña de la clave privada y de verificación del host. Cada solicitud aparece como una notificación que permanece hasta que respondas.

Usa una URL de remoto SSH como `git@github.com:example/project.git` cuando quieras autenticarte con claves. Una URL HTTPS usa la autenticación HTTPS de tu plataforma de Git y el ayudante de credenciales. Cambiar una clave SSH no cambia las credenciales que usa un remoto HTTPS.

Para configurarlas paso a paso en GitHub, GitLab, Azure DevOps, Bitbucket, Gitea y Forgejo, consulta [Claves SSH para plataformas de Git](/getting-started/ssh-keys-for-git-hosts/).

Los comandos siguientes gestionan claves con OpenSSH en tu terminal. En Windows, ejecuta los ejemplos en Git Bash o usa las rutas y los comandos equivalentes de tu instalación de SSH.

## Conceptos básicos de las claves SSH

La autenticación SSH usa un par de claves:

- una **clave privada** guardada en tu equipo, como `~/.ssh/id_ed25519`
- una **clave pública** añadida a un servicio de alojamiento de Git como GitHub

La extensión `.pub` indica que un archivo de clave es la clave pública. Por ejemplo, `~/.ssh/id_ed25519.pub` es la clave pública que corresponde a `~/.ssh/id_ed25519`.

La clave privada solo debe estar en dispositivos de confianza.

La clave pública se puede compartir con el servicio de Git en el que quieres autenticarte.

## Gestión de claves SSH

### Ver tus claves

Empieza por comprobar si ya tienes claves SSH en tu equipo.

En la mayoría de los sistemas, las claves SSH se guardan en el directorio `~/.ssh/`.

Consulta el tipo, la huella y el comentario de una clave pública existente con:

```bash
ssh-keygen -lf ~/.ssh/id_ed25519.pub
```

### Generar una clave nueva

Genera una clave nueva cuando aún no tengas ninguna o cuando quieras una clave distinta para otro equipo u otra cuenta.

Ed25519 es una opción moderna y habitual para la autenticación en Git.

```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

### Importar una clave existente

Si ya tienes un par de claves SSH de otra configuración, puedes importarlo en lugar de crear uno nuevo.

Asegúrate de que la clave privada sigue protegida y de que la clave pública correspondiente está añadida al servicio de Git que usas.

```bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
cp /path/to/id_ed25519 ~/.ssh/id_ed25519
cp /path/to/id_ed25519.pub ~/.ssh/id_ed25519.pub
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
```

### Copiar la clave pública

Cuando un servicio de alojamiento de Git pide tu clave SSH, espera el contenido del archivo de la clave **pública**.

```bash
cat ~/.ssh/id_ed25519.pub
```

Añade esa clave pública a las claves SSH de tu cuenta en el servicio de alojamiento de Git. Si tu clave está protegida con una frase de contraseña, puedes cargarla en un agente SSH en ejecución:

```bash
ssh-add ~/.ssh/id_ed25519
```

Si GitComet sigue pidiendo datos o la autenticación falla, confirma que tiene acceso al mismo agente SSH y a la misma configuración de claves que tu terminal. En la primera conexión, compara la huella del host con la que publica tu servicio de alojamiento de Git antes de aceptarla.

### Exportar una clave

Exporta una clave solo cuando necesites llevarla a otro sistema de confianza o crear una copia de seguridad.

Trata las claves privadas exportadas como secretos sensibles.

```bash
cp ~/.ssh/id_ed25519 /path/to/backup/id_ed25519
cp ~/.ssh/id_ed25519.pub /path/to/backup/id_ed25519.pub
```

### Eliminar una clave

Elimina las claves que ya no uses, sobre todo si un dispositivo se ha retirado o si hay que quitar el acceso.

Al eliminar una clave, quita también la clave pública correspondiente de todos los servicios de alojamiento de Git donde la registraste.

```bash
rm ~/.ssh/id_ed25519 ~/.ssh/id_ed25519.pub
```

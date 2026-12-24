---
title: "Clonar"
description: "Descubre qué hace la clonación, qué copia y en qué se diferencia de git init."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 5
origin: ai
---

Clonar crea una nueva copia local de un repositorio de Git existente, normalmente desde un servicio como GitHub o desde otro equipo.

Si otra persona ya creó el repositorio, clonarlo es la forma habitual de llevar ese proyecto a tu equipo.

## Qué copia la clonación

Cuando clonas un [repositorio](../repository/), Git crea un repositorio local nuevo en tu equipo y copia en esa carpeta los datos que necesita.

Normalmente incluye:

- Los archivos actuales del proyecto.
- El historial de commits.
- Las referencias de [ramas](../branch/) y etiquetas.
- Una conexión remota con el repositorio de origen, que suele llamarse `origin`.

Después de clonar tienes tu propia copia local del repositorio. En ella puedes consultar el historial, editar archivos, crear ramas y hacer commits.

## Por qué es útil clonar

Clonar es la manera de empezar a trabajar en un proyecto existente.

Por ejemplo, clonas cuando:

- Quieres contribuir a un proyecto alojado en GitHub o en otro servidor de Git.
- Quieres tu propia copia local de un repositorio que creó alguien de tu equipo.
- Quieres descargar un repositorio para ver su código y su historial en local.

Una vez clonado el repositorio, GitComet puede abrir esa copia local y mostrar su historial, sus ramas, los archivos cambiados y los remotos.

## Clonar o inicializar

Clonar e inicializar crean un repositorio en tu equipo, pero parten de situaciones distintas.

Usa `git clone` cuando el repositorio ya existe en otro lugar y quieres una copia local.

Usa [`git init`](../init/) cuando empiezas un repositorio totalmente nuevo a partir de una carpeta existente o creas un proyecto que aún no tiene historial de Git.

En resumen:

- `git clone` copia un repositorio existente.
- `git init` crea un repositorio nuevo en la propia carpeta.

## Qué pasa después de clonar

Después de clonar un repositorio, tu copia local suele saber de dónde viene. Ese repositorio de origen se guarda como un remoto, a menudo llamado `origin`.

Eso permite a Git más adelante:

- Hacer fetch de los cambios nuevos del repositorio original.
- Hacer push de tus commits a un repositorio que tengas permiso para actualizar.
- Comparar tus ramas locales con las ramas remotas.

Clonar te da la copia inicial. [Fetch, pull y push](../fetch-pull-and-push/) son los comandos que se usan después para mantener las copias sincronizadas.

## URL de clonación HTTPS y SSH

Para clonar un repositorio, Git necesita saber dónde está el repositorio de origen. Esa ubicación suele darse como una URL.

Hay dos tipos habituales de URL de clonación:

- **HTTPS**, como `https://github.com/example/project.git`
- **SSH**, como `git@github.com:example/project.git`

HTTPS suele ser más sencillo para empezar, sobre todo si inicias sesión en un navegador o usas un gestor de credenciales.

SSH es habitual entre quienes han configurado claves SSH y quieren acceso autenticado sin contraseña desde la línea de comandos.

Ambas apuntan al mismo repositorio. La diferencia está sobre todo en cómo te conectas y te autenticas.

## Clonar en GitComet

Elige **Clone repository** en el menú de la aplicación, en el menú **+** que hay después de las pestañas o en la paleta de comandos. Introduce la URL remota y el destino, e inicia la clonación. GitComet muestra el progreso en directo y ofrece una acción para cancelar.

Las solicitudes de autenticación y de verificación del host SSH aparecen en la aplicación cuando hacen falta. Para configurar SSH, consulta [Claves SSH](/getting-started/ssh-keys/).

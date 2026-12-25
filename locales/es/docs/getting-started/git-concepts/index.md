---
title: "Conceptos básicos de Git"
description: "Esta sección de la documentación está pensada para quienes empiezan con Git. Te dará una visión general de qué es Git y cómo funciona."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 3
origin: ai
---

## ¿Qué es Git?

En pocas palabras, Git es un sistema de control de versiones distribuido (DVCS). ¿Qué significa eso? Que Git registra los cambios de los archivos a lo largo del tiempo y que cada clon de un repositorio contiene el historial completo del proyecto. Por eso puedes consultar el historial, hacer commits y revisar cambios anteriores en local, sin depender de un servidor central. Aun así, servicios como GitHub o GitLab siguen siendo útiles, porque ofrecen un lugar central compartido donde los equipos pueden publicar repositorios, intercambiar cambios y colaborar en el mismo proyecto.

## Temas

- [Repositorio](./repository/)
- [Clonar](./clone/)
- [Init](./init/)
- [Worktree](./worktree/)
- [Estados de los archivos](./file-states/)
- [Área de stage](./staging-area/)
- [Diff](./diff/)
- [Commit](./commit/)
- [Historial y HEAD](./history-and-head/)
- [Rama](./branch/)
- [Fetch, pull y push](./fetch-pull-and-push/)
- [Fusión](./merge/)
- [Conflictos de fusión](./merge-conflicts/)
- [Rebase](./rebase/)
- [Cherry-pick](./cherry-pick/)
- [Stash](./stash/)
- [Submódulos](./submodules/)

## Términos habituales de Git

| Término | Significado |
| --- | --- |
| [Rama](./branch/) | Una línea de desarrollo con nombre. En la práctica, una rama es una etiqueta móvil que apunta al último commit de esa línea de trabajo. |
| [Cherry-pick](./cherry-pick/) | El comando `git cherry-pick` aplica los cambios de un commit existente en tu rama actual como un commit nuevo, sin fusionar toda la rama de la que procede. |
| [Checkout](./history-and-head/) | El comando de Git que se usa para cambiar a otra rama o commit. En flujos de trabajo de Git más antiguos, `git checkout` también se usa para crear una rama nueva y cambiar a ella. |
| [Clonar](./clone/) | El comando `git clone` crea una copia local nueva de un repositorio existente, con su historial y la información del remoto. |
| [Commit](./commit/) | Un commit es una instantánea de los cambios en stage guardada en el historial del repositorio, junto con un mensaje y metadatos. Normalmente se crea con el comando `git commit`. |
| Hash de commit | El identificador único que Git asigna a un commit y que permite referirse a un punto exacto del historial del proyecto. |
| Gestor de credenciales | Una herramienta que guarda y proporciona de forma segura las credenciales de autenticación, como tokens o contraseñas, para las operaciones de Git. |
| [Diff](./diff/) | Una comparación que muestra qué ha cambiado entre dos versiones de un archivo, commit o rama. En la línea de comandos suele consultarse con `git diff`. |
| Fast-forward | Un tipo de fusión en el que Git solo tiene que avanzar el puntero de la rama, porque no hay un historial de rama separado que combinar. |
| [Fetch](./fetch-pull-and-push/) | El comando `git fetch` descarga los commits y la información de ramas remotas más recientes sin cambiar automáticamente tu rama o worktree actual. |
| [Estados de los archivos](./file-states/) | El estado actual de un archivo en Git: sin seguimiento, modificado, en stage o ya incluido en un commit. |
| Fork de un repositorio | Una copia independiente de un repositorio, creada normalmente en otra cuenta, para que puedas trabajar en ella sin depender del original. |
| [HEAD](./history-and-head/) | El nombre que da Git a tu posición actual en el historial del repositorio, normalmente la rama o el commit en el que has hecho checkout. |
| [Historial](./history-and-head/) | El registro de los commits guardados en un repositorio a lo largo del tiempo, que muestra cómo ha cambiado el proyecto. |
| HTTPS | Un protocolo web que Git puede usar para conectarse a repositorios remotos y transferir datos por la red. |
| [Init](./init/) | El comando `git init` crea un repositorio de Git nuevo en un directorio. |
| Large File Storage | Una extensión, conocida como Git LFS, que guarda los archivos grandes fuera del almacenamiento normal de objetos de Git y deja referencias ligeras en el repositorio. |
| [Repositorio local](./repository/) | La copia de un repositorio de Git en tu propio equipo, con su historial, sus ramas y los commits locales. |
| [Fusión](./merge/) | El comando `git merge` combina otra línea de desarrollo con tu rama actual, ya sea avanzando con fast-forward o creando un commit de fusión. |
| [Conflicto de fusión](./merge-conflicts/) | Una situación en la que Git no puede combinar automáticamente dos conjuntos de cambios y necesita que decidas el resultado final. |
| Commit de fusión | Un commit que Git crea cuando combina dos líneas de historial en una, normalmente al fusionar una rama con otra. |
| [Pull](./fetch-pull-and-push/) | El comando `git pull` trae los cambios remotos a tu rama local actual: primero los descarga con fetch y después los integra. |
| Pull request | Una solicitud para revisar y fusionar los cambios de una rama o un fork en otra rama compartida, habitual en plataformas como GitHub. |
| [Push](./fetch-pull-and-push/) | El comando `git push` envía tus commits locales a un repositorio remoto para que otras personas puedan acceder a ellos. |
| [Rebase](./rebase/) | El comando `git rebase` vuelve a aplicar commits sobre un commit base distinto, lo que reescribe el historial de esa rama con commits nuevos. |
| [Repositorio](./repository/) | El proyecto de Git completo, con los archivos de trabajo que ves en el disco y el historial de Git que registra los cambios guardados. |
| [Repositorio remoto](./repository/) | Otra copia del repositorio alojada en otro lugar, con la que puedes hacer fetch, pull o push. |
| Secure Shell (SSH) | Un método de conexión seguro que Git puede usar para autenticarse y comunicarse con repositorios remotos, normalmente con claves SSH. |
| Squash de commits | Combinar varios commits en uno solo para que el historial sea más corto y claro. |
| Fusión con squash | Un tipo de fusión que toma todos los cambios de una rama y los registra como un único commit nuevo en la rama de destino. |
| [Stage](./staging-area/) | El proceso de elegir qué cambios entran en el próximo commit, en lugar de incluir todas las ediciones actuales a la vez. |
| [Stash](./stash/) | El comando `git stash` guarda temporalmente los cambios sin commit para que puedas cambiar de tarea y recuperarlos después. |
| [Submódulo](./submodules/) | Un repositorio de Git independiente, seguido dentro de otro repositorio en un commit concreto. |
| Rama de seguimiento | Una rama local configurada para seguir la rama remota correspondiente, lo que facilita hacer fetch y pull y comparar cambios. |
| Rama principal | La rama compartida principal de un repositorio, a menudo llamada `main` o `master`, donde se mantiene el historial principal del proyecto. |
| Upstream | La rama remota que tu rama local sigue por defecto. Una vez configurada, comandos como `git pull` y `git push` suelen usar esa rama upstream automáticamente. |
| [Worktree](./worktree/) | Los archivos del checkout actual que puedes ver y editar en tu disco. |

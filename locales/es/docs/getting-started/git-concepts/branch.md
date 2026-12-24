---
title: "Rama"
description: "Entiende qué son las ramas de Git, cómo se mueven y cómo funciona el seguimiento entre ramas locales y remotas. Actualiza o envía una rama sin hacer checkout y usa Git Flow en GitComet."
section: Getting Started
sectionTitle: "Primeros pasos"
reviewedVersion: "0.4.0"
sectionOrder: 3
order: 12
origin: ai
---

Una rama es una línea de desarrollo con nombre dentro de un [repositorio](../repository/). En la práctica, una rama es una etiqueta que apunta a un commit y, a medida que añades commits en esa rama, la etiqueta avanza con ellos.

Las ramas son una de las ideas centrales de Git porque te permiten trabajar en un cambio sin afectar a otro. El trabajo compartido y estable suele estar en `main`, mientras que las funciones nuevas pueden ir en `feature/login` y las correcciones en `fix/startup-crash`. Cada rama da a ese trabajo su propio lugar en el historial de commits.

## Por qué existen las ramas

Con las ramas es más fácil:

- trabajar en funciones, correcciones o experimentos de forma independiente
- mantener el trabajo incompleto separado del código estable
- colaborar sin que todas las personas hagan commit directamente en la misma línea del historial
- revisar los cambios antes de fusionarlos en una rama compartida

Sin ramas, todos los cambios tendrían que ocurrir en un único historial continuo. Eso se vuelve difícil de manejar muy pronto, sobre todo cuando varias personas trabajan en el mismo repositorio.

## Cómo pensar en una rama

Ayuda pensar en una rama como un nombre que se mueve y que está unido al último commit de una línea de trabajo.

```text
A --- B --- C  main
            ^
            HEAD
```

En este ejemplo, `main` nombra el commit `C`, y `HEAD` muestra que `main` es la rama con checkout en este momento.

La misma idea se aplica cuando añades un commit en la rama con checkout. Por ejemplo, si `main` apunta al commit `A` y creas encima un nuevo commit `B`, entonces:

- `A` es el commit padre de `B`
- `B` pasa a ser el nuevo commit al que apunta la rama `main`
- `HEAD` se mueve con `main` y ahora apunta a `B`

```text
Before:

A  main
^
HEAD

After committing B on main:

A --- B  main
      ^
      HEAD
```

Por ejemplo:

1. Empiezas en `main`.
2. Creas una rama nueva llamada `feature/login`.
3. Al principio, los dos nombres de rama apuntan al mismo commit.
4. Haces dos commits nuevos en `feature/login`.
5. `feature/login` avanza hasta esos commits nuevos, mientras que `main` se queda donde estaba.

```text
Before new work:

A --- B  main, feature/login

After two commits on feature/login:

A --- B  main
       \
        C --- D  feature/login
                 ^
                 HEAD
```

Por eso las ramas son ligeras en Git. Git no copia todo el repositorio cuando creas una. En esencia, crea otro puntero dentro del mismo grafo de commits.

## La rama actual

En cada momento sueles trabajar en una rama actual. Es la rama a la que se añadirán los commits nuevos.

Si cambias de una rama a otra, Git actualiza tu worktree para que coincida con la rama a la que cambiaste. Por eso, al cambiar de rama, pueden cambiar los archivos que ves en tu equipo.

```text
HEAD -> main

or after switching:

HEAD -> feature/login
```

La relación entre la rama actual y `HEAD` se explica en [Historial y HEAD](../history-and-head/); en resumen, `HEAD` suele apuntar a la rama que tienes con checkout.

## Crear ramas y cambiar de rama

Un flujo de trabajo habitual es este:

1. Partir de una rama como `main`.
2. Crear una rama nueva para el trabajo que vas a hacer.
3. Hacer commit de tus cambios en esa rama.
4. Hacer después una fusión o un rebase de ese trabajo, según el flujo de trabajo del equipo.

Cuando creas una rama, parte del commit actual, a menos que indiques otro punto de partida. Ese punto importa, porque determina en qué historial empieza tu rama.

Cambiar de rama no borra tus commits. Cambia la línea de desarrollo que estás viendo y ampliando. Si Git impide cambiar de rama, suele ser porque se sobrescribirían cambios sin commit, y antes hay que hacer commit, guardarlos en un stash o descartarlos.

## Ramas después de clonar

Cuando [clonas](../clone/) un repositorio, Git crea en tu equipo una copia local del historial y hace checkout de una rama para que trabajes en ella.

En una clonación típica:

- obtienes una rama local actual, a menudo `main`
- Git también registra la información de las ramas del repositorio remoto
- ese remoto suele llamarse `origin`

Es decir, clonar no te deja para siempre con una sola rama posible. Te da una rama local de partida y acceso al resto de las ramas del repositorio.

## Ramas locales

Una rama local es una rama que existe en tu copia del repositorio.

Es la rama:

- a la que cambias cuando pasas a otra tarea
- en la que haces commit directamente en tu equipo
- que usas para trabajar en local en funciones, correcciones o experimentos

Si creas `feature/login` en local, esa rama existe solo en tu equipo hasta que haces push a un repositorio remoto.

## Ramas remotas y seguimiento

Los repositorios que se comparten en un servicio como GitHub también tienen ramas remotas. En el uso diario de Git las verás normalmente con nombres como `origin/main` u `origin/feature/login`.

Esos nombres te ayudan a responder preguntas como:

- qué rama existe en el remoto
- si tu rama local va por delante o por detrás
- a dónde irá tu próximo push o de dónde vendrá tu próximo pull

Una rama de seguimiento es una rama local configurada para seguir una rama de un remoto. Por ejemplo, tu rama local `main` puede seguir a `origin/main`.

```text
Local repository           Remote repository

main  ------------------>  origin/main
feature/login ---------->  origin/feature/login
experiment                 (no remote branch yet)
```

Las flechas de arriba representan relaciones de seguimiento, no copias de todo el repositorio.

Cuando una rama local sigue a una rama remota, Git sabe que:

- `git pull` debe traer los cambios de esa rama remota a tu rama local
- `git push` debe enviar tus commits locales a esa rama remota
- los contadores de adelanto y atraso deben compararse con esa rama remota

Gracias a esta relación de seguimiento, el trabajo diario con Git parece automático después de la primera configuración.

## Rama local y rama de seguimiento

Son términos relacionados, pero no significan lo mismo:

- Una rama local es cualquier rama de tu repositorio local.
- Una rama de seguimiento es una rama local que tiene configurada una rama remota como upstream.

Es decir:

- toda rama de seguimiento es una rama local
- no toda rama local es una rama de seguimiento

Por ejemplo, puedes crear una rama de pruebas solo local que no siga a ninguna, o una rama pensada expresamente para seguir a `origin/feature/login`.

Esta página se centra en el modelo de ramas. Para la parte de red, consulta [Repositorio](../repository/) y [Fetch, pull y push](../fetch-pull-and-push/).

## Ramas en GitComet

En GitComet, la información de las ramas te ayuda a responder rápido algunas preguntas importantes:

- en qué rama estás
- si estás viendo la línea principal de trabajo o una rama lateral
- cómo se relaciona tu trabajo actual con otras ramas y con el historial compartido
- si tu rama local está conectada a una rama remota

Esto importa porque muchas acciones de Git dependen de la rama actual. Commits, pulls, pushes, fusiones y rebases se hacen siempre desde una rama concreta.

### Actualizar o enviar una rama sin hacer checkout

Haz clic derecho en una rama local que no sea la actual y abre **Update or push**:

| Acción | Qué hace |
| --- | --- |
| **Fast-forward to upstream** | Mueve la rama hasta su upstream, tal como estaba en el último fetch. |
| **Fetch and fast-forward** | Hace fetch solo de esa rama upstream y después mueve la rama hasta ella. |
| **Push branch** | Envía los commits de la rama a su upstream. Si no tiene upstream, un cuadro de diálogo pide el remoto y la rama. |
| **Set upstream branch** o **Change upstream branch** | Vincula la rama a una rama remota. |

Las dos actualizaciones solo hacen fast-forward, así que nunca crean un commit de fusión ni descartan commits locales. Una rama con checkout en un worktree vinculado se actualiza en ese worktree, que debe estar limpio. La paleta de comandos ofrece **Fetch and Fast-Forward Branch** y **Push Branch**.

Para traer otra rama a la actual, usa **Pull into current** en el menú de esa rama; consulta [Fetch, pull y push](../fetch-pull-and-push/#pull-from-another-branch).

### Eliminar una rama

Cuando Git se niega a eliminar una rama, por ejemplo porque no está fusionada, una notificación titulada **Delete branch anyway?** muestra el comando forzado y ofrece **Delete anyway** y **Cancel**.

### Git Flow

GitComet ejecuta Git Flow por sí mismo, sin instalar nada, y funciona con repositorios configurados con git-flow AVH, git-flow-next o Sourcetree.

1. Abre **Repository Settings** → **Git Flow**, elige una configuración predefinida como **Classic**, **GitHub flow** o **GitLab flow**, revisa las ramas y elige **Set up**.
2. Usa el distintivo **Git Flow** de la barra de acciones para iniciar, terminar o actualizar una rama. Su menú pone primero la siguiente acción recomendada. `Cmd+Option+F` en macOS o `Shift+Alt+F` en Windows y Linux abre el mismo menú.

Cada comando hace fetch primero y muestra los conflictos antes de ejecutarse. Terminar una rama puede fusionarla, etiquetarla, hacer push y eliminarla en un solo paso. Si un conflicto detiene un comando, la barra de acciones ofrece **Continue** y **Abort**. Después de terminar, se ofrece **Undo** mientras no se haya hecho push de nada ni se haya quitado ningún worktree.

Consulta la [guía de Git Flow](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-flow.md) para ver las configuraciones predefinidas, los tipos de rama, los hooks y el archivo compartido `.gitflow`.

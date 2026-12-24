---
title: "Repositorio"
reviewedVersion: "0.3.3"
description: "Descubre qué contiene un repositorio de Git y en qué se diferencia del árbol de trabajo."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 4
origin: ai
---

Un repositorio de Git es una carpeta de proyecto que Git sigue, junto con el historial de cambios de ese proyecto.

Cuando alguien dice «repositorio» o «repo», normalmente se refiere al proyecto de Git completo: los archivos en los que trabajas ahora, más el historial de commits, las ramas, las etiquetas y otros datos de Git que pertenecen a ese proyecto.

## Qué contiene un repositorio

Un repositorio típico con árbol de trabajo incluye dos partes muy relacionadas:

- Los archivos del proyecto que puedes ver y editar.
- Los datos de Git que guardan el historial y la estructura del proyecto.

Esos datos de Git incluyen, por ejemplo:

- [Commits](../commit/), que registran instantáneas guardadas del proyecto.
- [Ramas](../branch/), que apuntan a distintas líneas de desarrollo.
- Etiquetas, que dan nombre a commits concretos.
- La configuración y las referencias que Git usa para llevar el control del repositorio.

En la mayoría de los repositorios, los datos de Git se guardan en una carpeta oculta `.git` dentro del directorio del proyecto. Normalmente no necesitas tocarla, pero es lo que convierte la carpeta en un repositorio de Git y no en un simple directorio de archivos.

## Repositorio y árbol de trabajo

Conviene separar la idea de repositorio de los archivos que hay ahora mismo en el disco.

El repositorio es el proyecto de Git completo, con su historial. El [árbol de trabajo](../worktree/) es el conjunto de archivos del checkout actual que estás editando. Cuando cambias un archivo, cambias el árbol de trabajo. Cuando haces stage y commit de esos cambios, Git los registra en el historial del repositorio.

## Repositorios bare

Un **repositorio bare** guarda el historial y la configuración de Git sin un árbol de trabajo activo. GitComet puede abrirlo para explorar el historial, el reflog, los archivos de los commits, los diffs y blame; hacer fetch y push; y gestionar ramas, remotos y worktrees vinculados.

La insignia **Git Bare** identifica este modo. Las acciones que necesitan archivos de trabajo, como stage, commit, un pull normal de Git, checkout y merge, están desactivadas con una explicación. La barra lateral Files muestra el commit seleccionado o HEAD en lugar de archivos de trabajo. Puedes crear un [worktree vinculado](../worktree/#linked-worktrees) para trabajar en un checkout.

Para convertir el repositorio sin moverlo, elige **Git Bare → Disable bare mode**. GitComet comprueba primero la estructura y pide confirmación si se trata realmente de un repositorio bare. La conversión mantiene la ruta de la carpeta, mueve los datos de Git a `.git` y crea los archivos de trabajo a partir de HEAD. Antes de confirmar, detén otras herramientas de Git y tareas del servidor que usen el repositorio o sus worktrees, y mantenlas detenidas hasta que termine la conversión.

Algunas estructuras no se pueden convertir con seguridad; GitComet explica el motivo sin modificarlas. Si la conversión se interrumpe, al volver a abrir el repositorio se reanuda la recuperación. Conserva las rutas de copia de seguridad o recuperación que aparezcan en un error. Consulta la [referencia de repositorios bare](https://github.com/Auto-Explore/GitComet/blob/main/docs/bare-repositories.md) para conocer las restricciones, la recuperación y el soporte de archivos grandes.

## Repositorio local y repositorio remoto

Un **repositorio local** es la copia del repositorio en tu propio equipo. Es la copia con la que GitComet trabaja directamente.

Un **repositorio remoto** es otra copia del mismo repositorio alojada en otro lugar, como GitHub, GitLab o un servidor de la empresa. Los remotos sirven sobre todo para compartir trabajo y sincronizar cambios entre quienes colaboran.

Como Git es distribuido, tu repositorio local ya contiene el historial que necesita para el trabajo normal. Puedes consultar commits, crear ramas, hacer stage de cambios y crear commits en local. Solo necesitas un remoto cuando quieres intercambiar cambios con otra copia del repositorio.

## Qué abres en GitComet

En GitComet normalmente abres el repositorio local de tu equipo. Es decir, seleccionas la carpeta del proyecto que contiene el repositorio de Git.

Con el repositorio abierto, GitComet puede mostrarte:

- Los archivos cambiados en tu árbol de trabajo.
- Qué cambios están en stage y cuáles no.
- El historial de commits y las ramas guardadas en el repositorio.
- Los remotos conectados a ese repositorio.

Si una carpeta aún no es un repositorio de Git, GitComet no puede mostrar su historial de Git hasta que se [inicialice](../init/) Git en ella o se [clone](../clone/) el proyecto desde un repositorio existente.

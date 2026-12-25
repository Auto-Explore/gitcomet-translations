---
title: "Init"
description: "Entiende qué hace git init."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 6
origin: ai
---

`git init` crea un repositorio de Git nuevo en un directorio existente.

Es el punto de partida habitual cuando ya tienes una carpeta de proyecto en tu equipo y quieres que Git empiece a seguirla.

## Qué hace `git init`

Cuando ejecutas `git init`, Git prepara en ese directorio los metadatos que necesita el repositorio.

Eso suele significar:

- Crear el directorio oculto `.git`.
- Preparar el repositorio para que Git pueda seguir commits, ramas y otros datos del historial.
- Convertir una carpeta normal en un [repositorio](../repository/) de Git.

No crea un remoto automáticamente, no descarga historial ni publica nada en línea.

## Cuándo usar `git init`

Usa `git init` cuando:

- Empezaste un proyecto en local y quieres que Git empiece a seguirlo.
- Recibiste una carpeta de archivos que aún no es un repositorio de Git.
- Quieres crear un repositorio totalmente nuevo antes del primer [commit](../commit/).

Si el repositorio ya existe en otro lugar, normalmente te conviene [clonarlo](../clone/).

## Clonar o inicializar

Ambos comandos crean un repositorio local utilizable, pero resuelven problemas distintos.

- `git init` crea un repositorio nuevo a partir del directorio que ya tienes.
- [Clonar](../clone/) copia un repositorio existente, con su historial y la información del remoto.

En resumen, usa `git init` para empezar un repositorio y clona para copiar uno que ya existe.

## Qué viene después

Después de inicializar un repositorio, los siguientes pasos habituales son:

1. Revisar qué archivos hay en tu [árbol de trabajo](../worktree/).
2. Hacer stage de los archivos que quieras incluir primero.
3. Crear el primer [commit](../commit/).
4. Opcionalmente, añadir más tarde un remoto si quieres hacer [push](../fetch-pull-and-push/) del repositorio a otro lugar.

Cuando la carpeta ya es un repositorio de Git, GitComet puede abrirla y mostrar su historial, sus ramas y el estado de los archivos como en cualquier otro repositorio local.

Desde un terminal en la carpeta de tu proyecto:

```bash
git init
gitcomet .
```

También puedes abrir la carpeta desde GitComet con `Cmd+O` / `Ctrl+O`. Sigue [Primeros pasos](/getting-started/#make-your-first-commit) para revisar, hacer stage y crear el primer commit.

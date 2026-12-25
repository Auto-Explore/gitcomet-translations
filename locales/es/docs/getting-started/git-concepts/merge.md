---
title: "Fusión"
description: "Entiende cómo la fusión en Git combina ramas, cuándo hay fast-forward y cómo pueden aparecer conflictos."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 15
origin: ai
---

Fusionar combina los cambios de una línea de desarrollo con otra, normalmente llevando los commits de una [rama](../branch/) a tu rama actual.

Al fusionar, Git conserva los commits y los historiales existentes y registra que las dos líneas de trabajo se unen ahí. Es una de las principales diferencias entre la fusión y el [rebase](../rebase/), que reescribe los commits al reproducirlos en otro lugar.

## Qué hace una fusión

Supón que `main` y `feature/login` avanzaron por separado.

Cuando fusionas `feature/login` en `main`, Git intenta combinar esas líneas de trabajo para que `main` contenga los dos conjuntos de cambios.

En pocas palabras:

- Te quedas en la rama que quieres actualizar.
- Fusionas en ella la otra rama.
- Git combina los historiales en lugar de sustituir uno por el otro.

```text
A --- B --- C  main
       \
        D --- E  feature/login
```

Después de fusionar `feature/login` en `main`, el historial puede quedar así:

```text
A --- B --- C ------- F  main
       \             /
        D --------- E  feature/login
```

Aquí, `F` es un commit de fusión. Une las dos líneas del [historial](../history-and-head/).

## Fast-forward y commits de fusión

No todas las fusiones crean un commit de fusión.

Si tu rama actual no se ha movido desde que se separó la otra, Git puede hacer una fusión con fast-forward. En ese caso, Git simplemente mueve el nombre de la rama hasta el [commit](../commit/) más nuevo.

Si las dos ramas tienen commits nuevos, Git normalmente crea un commit de fusión. Ese commit tiene dos padres y marca el punto en que se unieron los historiales.

## Por qué es útil la fusión

La fusión se usa habitualmente para:

- Llevar una rama de función terminada a `main`.
- Devolver una rama de corrección a una rama de versión.
- Integrar el trabajo de otra rama sin reescribir los commits existentes.

Esa es una de las razones por las que la fusión suele ser una opción cómoda para el trabajo compartido: mantiene visible la estructura original de las ramas.

## Una fusión puede causar conflictos

Si las dos líneas de trabajo cambiaron el mismo código de forma incompatible, Git puede detenerse y pedirte que resuelvas un [conflicto de fusión](../merge-conflicts/).

Un conflicto durante la fusión no significa que el repositorio esté dañado. Significa que Git necesita ayuda para decidir el contenido final del archivo.

## Cancelar o deshacer una fusión

Mientras hay una fusión en curso, GitComet muestra un botón rojo **Abort merge** junto a **MERGING** en la barra de acciones del repositorio. Al confirmarlo, se cancela la fusión y se descarta el trabajo de resolución de conflictos.

Cuando la fusión ya terminó, aunque fuera con fast-forward, usa las acciones de reset del historial para devolver la rama actual a su commit anterior, o crea una rama nueva desde ese commit para mantener disponible la original. Consulta [Cancelar o deshacer una fusión](/getting-started/undoing-a-merge/) para ver los pasos, los modos de reset y qué hacer con las fusiones que ya se enviaron con push.

## Fusión y rebase

Tanto la fusión como el [rebase](../rebase/) combinan el trabajo de distintas ramas, pero lo hacen de forma diferente.

- La fusión conserva la estructura de ramas existente y puede crear un commit de fusión.
- El rebase reescribe los commits sobre una base nueva y cambia sus identidades.

Ninguna opción es siempre mejor. Cada equipo elige según su flujo de trabajo, pero la fusión suele ser más fácil de entender cuando varias personas ya dependen del historial existente.

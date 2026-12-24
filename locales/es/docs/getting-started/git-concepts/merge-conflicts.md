---
title: "Conflictos de fusión"
description: "Aprende por qué se producen los conflictos de fusión en Git y cómo resolverlos con seguridad."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 16
origin: ai
---

Hay un conflicto de fusión cuando Git no puede combinar automáticamente dos conjuntos de cambios.

Para configurar e integrar una herramienta de fusión, consulta [Herramientas de diff y fusión](/diff-and-merge-tools/).

## Por qué hay conflictos

Git puede fusionar muchos cambios automáticamente, pero no todos.

Los conflictos suelen aparecer cuando dos líneas de trabajo cambiaron la misma parte de un archivo de forma incompatible y Git no puede decidir con seguridad cuál es el resultado correcto.

Por ejemplo, suelen aparecer conflictos cuando:

- Dos ramas editan las mismas líneas de forma distinta.
- Una rama elimina un archivo que otra modifica.
- Un [rebase](../rebase/) intenta reproducir un commit sobre código que cambió demasiado.
- Un [cherry-pick](../cherry-pick/) aplica un commit cuyo contexto ya no coincide.

## Los conflictos son normales

Un conflicto no significa que el [repositorio](../repository/) esté roto ni que alguien haya cometido un error.

Normalmente significa que Git necesita que una persona decida cómo deben encajar dos cambios. En el trabajo en equipo es completamente normal.

Lo importante es resolver el conflicto con cuidado, sin alarmarse ni adivinar.

## Qué significa resolver un conflicto

Resolver un conflicto significa decidir cómo debe quedar el archivo final.

A veces eso significa:

- Conservar un lado y descartar el otro.
- Combinar los dos conjuntos de cambios.
- Reescribir la sección afectada en una versión final nueva.

Después de resolver el contenido del archivo, haz stage del resultado para que Git sepa que el conflicto está resuelto.

## Marcadores de conflicto

Cuando Git no puede fusionar un archivo automáticamente, puede poner marcadores de conflicto dentro del propio archivo.

Esos marcadores muestran las versiones en conflicto para que puedas examinarlas y decidir el contenido final. Hasta que el conflicto se resuelva y esté en stage, Git considera que el archivo sigue sin resolver.

## Resolver conflictos en GitComet

GitComet abre un resolutor interactivo para los archivos en conflicto. Alinea las entradas base, local y remota, aplica al abrir las resoluciones automáticas de alta confianza y deja las decisiones restantes en un resultado editable.

Un flujo típico de resolución de conflictos es:

1. Selecciona un archivo en conflicto y revisa los bloques resueltos automáticamente y los que faltan por resolver.
2. Recorre los conflictos sin resolver con `Shift+F2` y `Shift+F3`.
3. Elige una entrada, conserva las dos o edita el resultado hasta resolver todos los conflictos.
4. Elige **Save & stage** para escribir el resultado y marcar el archivo como resuelto en Git.
5. Continúa la [fusión](../merge/), el [rebase](../rebase/) o el [cherry-pick](../cherry-pick/) que se interrumpió.

Consulta la [resolución interactiva de conflictos](/diff-and-merge-tools/#interactive-conflict-resolution) para ver las teclas de selección de dos y tres vías, la alineación manual de líneas y la diferencia entre guardar y hacer stage. La misma guía explica cómo usar GitComet como `git mergetool` desde la línea de comandos.

Para abandonar una fusión en curso, usa **Abort merge** junto a **MERGING** en la barra de acciones del repositorio y confirma. Se perderá todo el trabajo de resolución de conflictos. Consulta [Cancelar o deshacer una fusión](/getting-started/undoing-a-merge/) para ver los detalles y cómo volver atrás en una fusión ya terminada.

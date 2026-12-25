---
title: "Estados de los archivos"
description: "Conoce los principales estados de los archivos en Git: sin seguimiento, modificado, en stage y con commit."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 7
origin: ai
---

Git sigue los archivos mediante unos pocos estados, como sin seguimiento, modificado, en stage y con commit.

Estos estados te ayudan a entender en qué punto del flujo de trabajo de Git está un archivo y qué pasará si haces commit ahora mismo.

## Los estados principales

Estos son los estados más importantes:

- **Sin seguimiento**: Git ve el archivo en tu [árbol de trabajo](../worktree/), pero todavía no forma parte del historial del repositorio.
- **Modificado**: Git ya sigue el archivo y lo has cambiado en el árbol de trabajo.
- **En stage**: has seleccionado los cambios actuales del archivo para el próximo commit.
- **Con commit**: la versión actual del archivo ya está guardada en el historial del repositorio.

En la práctica, un archivo puede pasar de un estado a otro mientras trabajas.

## Un recorrido sencillo

Un recorrido habitual es este:

1. Creas un archivo nuevo, así que empieza sin seguimiento.
2. Haces stage de él para que Git sepa que debe incluirlo en el próximo commit.
3. Haces commit y pasa a formar parte del historial.
4. Lo editas más tarde y pasa a estar modificado.
5. Haces stage de los cambios nuevos y vuelves a hacer commit.

Los archivos con seguimiento suelen moverse entre modificado, en stage y con commit.

## Archivos con y sin seguimiento

La primera gran distinción es si Git ya sigue un archivo.

Si un archivo está **sin seguimiento**, Git todavía no lo ha registrado en el historial del repositorio. Es decir, Git aún no lleva la cuenta de los cambios en ese archivo.

Si un archivo tiene **seguimiento**, Git ya lo conoce por un commit anterior. A partir de ahí, las ediciones suelen aparecer como cambios modificados y no como archivos sin seguimiento.

Un archivo con seguimiento no deja de tenerlo solo porque lo edites. Lo conserva hasta que se elimina del repositorio.

## Modificado y en stage

Este es uno de los conceptos de Git más importantes al empezar.

Un archivo **modificado** tiene ediciones locales en el árbol de trabajo que aún no están seleccionadas para el próximo commit.

Un archivo **en stage** tiene cambios listos para entrar en el próximo commit.

Es decir:

- Modificado no significa automáticamente «entrará en el próximo commit».
- En stage significa «seleccionado ahora para el próximo commit».

Un mismo archivo también puede tener cambios en stage y sin stage si solo haces stage de una parte.

## Archivos eliminados y renombrados

El estado de Git también refleja cambios como eliminaciones y renombrados.

Por ejemplo:

- Si eliminas un archivo con seguimiento, Git lo indica como un cambio.
- Si renombras un archivo, Git suele reconocerlo al comparar versiones.

La idea general es la misma: Git te dice en qué se diferencia el árbol de trabajo del stage o del último commit.

## Estados de los archivos en GitComet

GitComet usa estos estados para mostrarte qué necesita atención en un repositorio.

Así ves rápidamente:

- Qué archivos son nuevos.
- Qué archivos con seguimiento se editaron.
- Qué cambios están en stage.
- Qué se incluiría en el próximo commit.

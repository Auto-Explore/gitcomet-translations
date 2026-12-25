---
title: "Historial y HEAD"
reviewedVersion: "0.4.0"
description: "Entiende el historial de Git, HEAD y cómo se relaciona tu rama o commit actual con el grafo de commits."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 11
origin: ai
---

El historial de Git es la cadena de commits de un repositorio, y HEAD indica tu posición actual en ese historial.

Estas dos ideas son fundamentales en Git, porque casi todas las acciones consisten en moverse por el historial o en añadirle commits nuevos.

## Qué es el historial de Git

El historial de Git es el registro de los commits guardados en un repositorio a lo largo del tiempo.

Cada [commit](../commit/) registra un estado del proyecto y normalmente apunta a un commit padre. El primer commit no tiene padre y un commit de fusión tiene dos o más. Cuando hay [ramas](../branch/), el historial se entiende mejor como un grafo que como una línea recta, pero al empezar ayuda pensar en él como una secuencia de estados guardados del proyecto.

El historial te ayuda a:

- Ver qué cambió con el tiempo.
- Entender cuándo se introdujo un cambio.
- Comparar versiones antiguas y nuevas del proyecto.
- Volver a un commit anterior si hace falta.

## Qué significa HEAD

`HEAD` es el nombre que da Git a tu posición actual en el historial del repositorio.

La mayoría de las veces, `HEAD` apunta a la rama que tienes con checkout. Eso significa que los commits nuevos se añaden a esa rama y que `HEAD` avanza con ella.

Por ejemplo:

```text
A --- B --- C  main
            ^
            HEAD
```

En este ejemplo, `HEAD` está en `main` y `main` apunta al commit `C`.

## HEAD y la rama actual

Cuando cambias de rama, `HEAD` se mueve a la rama a la que cambiaste.

```text
Before switching:

A --- B --- C  main
       \
        D --- E  feature
                ^
                HEAD

After switching to main:

A --- B --- C  main
            ^
            HEAD
       \
        D --- E  feature
```

Por eso, al cambiar de rama puede cambiar:

- El commit que estás viendo.
- Los archivos que aparecen en el worktree.
- La rama que ampliarán los commits nuevos.

También por eso se suele describir `HEAD` como «el lugar donde estás» en el repositorio.

## HEAD separado

A veces `HEAD` apunta directamente a un commit en lugar de a una rama. Es el estado de **HEAD separado** (detached HEAD).

Puede ocurrir si haces checkout de un commit concreto en lugar del extremo de una rama.

Un HEAD separado no es necesariamente un error ni un peligro, pero significa que los commits que hagas ahí no quedan unidos a un nombre de rama normal, a menos que crees una.

## Historial y HEAD en GitComet

GitComet te ayuda a ver tanto el historial del repositorio como tu lugar actual en él.

Eso incluye:

- La lista o el grafo de commits.
- La rama actual.
- El commit con checkout en este momento.
- Cómo se relaciona tu rama local con las ramas remotas.

Cuando entiendes el historial y `HEAD`, muchas otras acciones de Git se vuelven más claras, sobre todo cambiar de [rama](../branch/), hacer [rebase](../rebase/) y [resolver conflictos](../merge-conflicts/).

## Filtrar y examinar el historial

GitComet ofrece modos de historial para todo lo accesible, el historial del primer padre, sin fusiones, solo fusiones y todas las ramas. Usa el filtro de autor o la [pestaña de historial de archivo](/getting-started/reviewing-changes/#file-history) para acotar los resultados. Al seleccionar un commit puedes examinar sus archivos sin hacer checkout. Con el foco en la lista del historial, `Up` / `Down`, `PageUp` / `PageDown` y `Home` / `End` mueven la selección.

En el grafo, las ramas locales y remotas con el mismo nombre comparten el color del carril. Los commits que aún no están en ninguna rama remota tienen carriles discontinuos y puntos huecos. Con Global Settings → **Git log** → **Highlight selected commit lane** activado, seleccionar una fusión también resalta cada uno de sus padres.

Haz clic derecho en una fila del historial para abrir el menú del commit. Las ramas y etiquetas de ese commit aparecen como grupos encima de las acciones propias del commit; despliega un grupo para ver las acciones de esa referencia. Las acciones del commit incluyen estos submenús:

| Submenú | Acciones |
| --- | --- |
| **Compare** | Marcar el commit para compararlo, o compararlo con el árbol de trabajo o con la revisión marcada. |
| **Rebase** | Rebase normal e interactivo sobre el commit. |
| **Merge** | Fusión predeterminada y sin fast-forward; en otra rama, también **Squash into current**. |
| **Export** | **Patch**, **Patch multiple commits** para una selección, y **Copy changes to clipboard**. |
| **Reset** | **Reset soft**, **Reset mixed** y **Reset hard**. |

Haz clic derecho en una rama local, una rama remota, un remoto o una etiqueta y elige **Focus** para mostrar el historial accesible desde ahí. Puedes enfocar varias entradas a la vez; el modo de historial actual se sigue aplicando. Elige **Stop focus** en una entrada para quitarla, o borra el enfoque desde el menú de filtro del historial.

El menú contextual de un remoto también ofrece **Hide from history graph**. Si enfocas un remoto oculto o una de sus ramas, ese historial vuelve a ser visible.

### Referencias de herramientas ocultas

Global Settings → **Git log** → **Hidden refs** controla **Hide tool and bookkeeping refs**, activado de forma predeterminada. En **All branches**, oculta el historial al que solo se llega por referencias como los puntos de control de agentes de programación, las referencias de pull requests, las notas de Git y las referencias de mantenimiento. HEAD y los commits accesibles desde las ramas mostradas siguen visibles.

Desactiva el interruptor principal para incluir esas referencias, o cambia los interruptores de cada espacio de nombres. Para añadir un espacio de nombres, escribe un valor como `refs/review` y pulsa Intro o **Add**. No se admiten comodines. Para ocultar ramas remotas, usa el menú contextual del remoto. Estos ajustes se aplican a todas las ventanas de espacios de trabajo. Consulta la [referencia de referencias ocultas](https://github.com/Auto-Explore/GitComet/blob/main/docs/hidden-refs.md) para ver los espacios de nombres integrados.

Global Settings → **Git log** → **Show graph gradient** activa o desactiva el degradado con el color del carril junto al grafo.

Para ver los cambios entre dos puntos del historial, usa la [comparación de revisiones](/getting-started/reviewing-changes/#compare-commits-branches-and-tags).

## Distintivos de firma de los commits

La verificación de firmas está **desactivada de forma predeterminada**, también después de actualizar, porque puede ralentizar el registro de Git. Activa Global Settings → **Git log** → **Verify commit signatures** para comprobar los commits visibles y el commit seleccionado. GitComet pide a Git que verifique las firmas con tu configuración de firma local; no verifica en segundo plano el historial que queda fuera de la pantalla.

De forma predeterminada, Git usa `gpg` para las firmas OpenPGP, `gpgsm` para las firmas X.509 y `ssh-keygen` para las firmas SSH. Global Settings → **Executables** muestra el estado de **GPG** y **ssh-keygen**. Para usar un verificador propio en los distintivos, configura su programa en los ajustes de Git de tu usuario o del sistema.

El verificador necesita acceso a la clave pública de quien firmó y a la configuración de confianza necesaria. La configuración de firma de commits con SSH es independiente de la autenticación en un remoto SSH.

| Distintivo | Significado |
| --- | --- |
| Verified | Firma válida de una clave de confianza. |
| Untrusted key | Firma válida, pero la clave no es de confianza en este equipo. |
| Expired | La firma ha caducado. |
| Expired key | La clave de firma ha caducado. |
| Bad signature | La firma no coincide con el commit. |
| Revoked key | La clave de firma se ha revocado. |
| Sin distintivo | La verificación está desactivada, el commit no está firmado o la verificación no pudo completarse, por ejemplo porque falta una clave o un verificador. |

Después de importar una clave o cambiar la confianza, elige Global Settings → **Executables** → **Recheck** con la verificación activada, o vuelve a abrir el repositorio para actualizar los resultados guardados. Para ver directamente el resultado de Git, ejecuta esto dentro del repositorio y sustituye `COMMIT` por su SHA o revisión:

```bash
git log -1 --format='%G? %GK %GS' COMMIT
```

## Reflog

El reflog registra los movimientos locales de las referencias, incluidos los cambios de rama y las reescrituras del historial. Abre la paleta de comandos y elige **Show Reflog** para examinar estas entradas en el panel inferior de GitComet.

Un reflog puede ayudarte a encontrar un commit anterior después de un reset o un rebase. Es local a tu repositorio y no sustituye al historial compartido ni a una copia de seguridad.

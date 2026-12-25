---
title: "Submódulos"
description: "Entiende qué son los submódulos de Git, por qué los usan los proyectos y cómo GitComet mantiene la copia de un submódulo al día con su repositorio padre."
section: Getting Started
sectionTitle: "Primeros pasos"
reviewedVersion: "0.4.0"
sectionOrder: 3
order: 20
origin: ai
---

Un submódulo es un [repositorio](../repository/) de Git independiente al que se hace seguimiento en una revisión concreta dentro de un repositorio padre.

Dicho de otro modo, un repositorio puede incluir otro como dependencia anidada sin fusionar sus historiales en uno solo.

## Por qué los proyectos usan submódulos

Los proyectos usan submódulos cuando quieren incluir otro repositorio y mantenerlo como un proyecto de Git independiente.

Puede ser útil cuando:

- Un proyecto depende de otro repositorio que se mantiene por separado.
- Un componente compartido se reutiliza en varios repositorios.
- El proyecto padre quiere controlar exactamente qué revisión del repositorio anidado usa.

Los submódulos son una forma de conectar repositorios, pero suelen ser más avanzados que los flujos de trabajo básicos de Git.

## Qué guarda el repositorio padre

El repositorio padre no copia todo el historial del submódulo en su propio historial de archivos.

En su lugar, registra una referencia a un commit concreto del repositorio del submódulo. Es como si el repositorio padre dijera: «Usa aquí exactamente esa versión del repositorio anidado».

Cuando el submódulo se actualiza, el repositorio padre registra una referencia nueva a un commit más nuevo del submódulo.

## Por qué los submódulos pueden confundir

Los submódulos son potentes, pero añaden otra capa de estado de Git que hay que seguir.

Al trabajar con submódulos conviene recordar que:

- El repositorio padre y el submódulo son repositorios distintos.
- Cada uno tiene su propio historial y su propio estado.
- Actualizar el contenido del submódulo no es lo mismo que hacer commit de la referencia a él en el repositorio padre.

## En qué fijarse

Si un repositorio usa submódulos, conviene fijarse en lo siguiente:

- Clonar el repositorio de forma que también se inicialicen los submódulos.
- Notar cuándo el repositorio padre apunta a un commit del submódulo distinto del que está en checkout.
- Acordarse de hacer commit tanto de los cambios del submódulo como de la referencia actualizada en el repositorio padre cuando haga falta.

Si estás empezando con Git, basta con entender que un submódulo es un repositorio vinculado dentro de otro y que hay que gestionarlo con algo más de cuidado que los archivos normales.

## Submódulos en GitComet

La barra lateral muestra los submódulos y su estado, como **2 ahead**, **1 behind**, **changes** o **head mismatch**. Usa **Open submodule** para trabajar con el repositorio anidado, **Load submodule** si no está inicializado o **Change pointer** para elegir la revisión a la que hace seguimiento el padre.

GitComet muestra resúmenes de diff y diffs en línea de los submódulos cuyo puntero cambió. Pide confianza en el repositorio antes de ejecutar comandos de submódulos. Después de cambiar un puntero, revisa la referencia actualizada y haz commit de ella en el repositorio padre.

### Mantener los submódulos al día con el padre

El repositorio padre registra un commit para cada submódulo. GitComet mantiene la copia de un submódulo de primer nivel en ese commit cuando el padre lo mueve. Los submódulos más profundos quedan a cargo de Git.

- **Después de un checkout, un pull, una fusión, un reset hard o la recuperación de un stash**, GitComet hace checkout de cada submódulo cuyo commit registrado se movió, si el submódulo estaba en el commit antiguo. Un submódulo con cambios sin commit se queda donde está, y un aviso lo indica. Para desactivarlo, desmarca Global Settings → **Change tracking** → **Move submodules to their new commits**.
- **Para devolver un submódulo movido al commit registrado**, haz clic derecho en él y elige **Update to recorded commit**, o elige **Use recorded** en sus detalles.
- **Descartar la fila de un submódulo** en la lista de cambios sin stage recupera el puntero y hace checkout del submódulo en ese commit.

Cuando una actualización o un descarte puede hacer perder trabajo en el submódulo, GitComet se detiene y pregunta primero. Puedes guardar los cambios del submódulo en un stash, guardar su commit en una rama nueva `gitcomet/kept-<commit>` o dejar el trabajo donde está.

### Commit y push con submódulos

Un commit en el padre no registra los cambios sin commit de dentro de un submódulo. Cuando un submódulo tiene cambios sin commit en archivos con seguimiento, **Commit** pregunta si quieres **Shelve and commit**, que primero los guarda en un stash del submódulo, o **Leave and commit**.

Cuando el padre está abierto en otra pestaña, el cuadro de commit de la pestaña de un submódulo muestra **Record in** con el nombre del padre, activado de forma predeterminada: el commit también registra el nuevo commit del submódulo en el repositorio padre. **Commit & Push** envía primero el submódulo.

Antes de cada push, GitComet comprueba que los commits de submódulos que se van a publicar estén en el remoto del submódulo. Si falta alguno, el push se detiene y un aviso ofrece enviar primero el submódulo o **Push anyway**. Consulta los detalles en las [secciones sobre submódulos de la guía de push](https://github.com/Auto-Explore/GitComet/blob/main/docs/appearance-and-push.md#unpushed-submodule-commits).

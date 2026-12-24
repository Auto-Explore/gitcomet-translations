---
title: "Cancelar o deshacer una fusión"
description: "Cancela una fusión en curso, deshaz con un reset una fusión terminada o crea una rama desde el commit anterior a una fusión en GitComet."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 5
origin: ai
---

Si fusionaste la rama equivocada o cambiaste de idea, el siguiente paso depende de si la fusión sigue en curso. Usa **Abort merge** mientras Git espera a que termine la fusión. Cuando la fusión ya terminó, usa un reset o crea una rama nueva desde el commit anterior.

## Cancelar una fusión en curso

1. Abre el repositorio afectado en GitComet. La barra de acciones del repositorio muestra **MERGING** mientras hay una fusión en curso, también cuando se detuvo por conflictos.
2. Elige el botón rojo **Abort merge** junto a **MERGING**. En la disposición compacta, el botón se llama **Abort**.
3. Revisa la confirmación y elige **Abort merge** para cancelar la operación.

GitComet ejecuta el equivalente a `git merge --abort` y actualiza el estado del repositorio. Se pierde todo el trabajo de resolución de conflictos hecho durante la fusión. Si necesitas conservar esas ediciones, cópialas en otro lugar antes de confirmar.

Git intenta recuperar el estado anterior a la fusión. Si empezaste la fusión con cambios sin commit, puede que no logre reconstruirlos por completo; consulta [cómo cancela Git una fusión](https://git-scm.com/docs/git-merge).

## Deshacer una fusión local terminada

Una fusión que termina sin conflictos puede crear de inmediato un commit de fusión o avanzar la rama con fast-forward. Entonces ya no hay ninguna fusión en curso que cancelar. Para deshacer la última fusión antes de hacer push:

1. Haz checkout de la rama que recibió la fusión. El reset actúa sobre la **rama actual**, aunque hagas clic derecho en un commit de otra rama.
2. En el historial, busca el commit al que apuntaba esta rama antes de la fusión. En un commit de fusión es su **primer padre**, en la rama que recibió la fusión. En un fast-forward, elige el último commit original de la rama; no hay commit de fusión.
3. Haz clic derecho en ese commit anterior, abre **Reset** y elige uno de los modos siguientes.
4. Comprueba el destino y el modo en el cuadro de diálogo de confirmación y elige **Reset**.

- **Reset soft** mueve la rama al commit seleccionado y deja igual el área de stage y los archivos. Si la copia de trabajo estaba limpia antes del reset, los cambios de la fusión siguen en stage.
- **Reset mixed** mueve la rama y restablece el área de stage al commit seleccionado. Los archivos no cambian, así que los cambios de la fusión quedan en la copia de trabajo para revisarlos.
- **Reset hard** mueve la rama y devuelve los archivos con seguimiento y el área de stage al commit seleccionado, descartando los cambios locales de los archivos con seguimiento. También puede eliminar los archivos sin seguimiento que impidan recuperar rutas con seguimiento.

Usa **hard** cuando quieras descartar los cambios de archivos de la fusión además de devolver la rama a su sitio. Antes, haz commit o [stash](/getting-started/git-concepts/stash/) del trabajo local que necesites, o cópialo. El reset también quita del historial de la rama actual los commits posteriores, así que comprueba bien el destino. Consulta los [modos de reset de Git](https://git-scm.com/docs/git-reset) para conocer el comportamiento de fondo.

## Continuar desde una rama nueva

Para mantener disponible la rama original con su fusión y continuar desde el estado anterior:

1. Haz clic derecho en el commit al que apuntaba la rama antes de la fusión.
2. Elige **Create branch from this commit**.
3. Escribe el nombre de la rama nueva y activa **Checkout** para cambiar a ella al crearla. También puedes crearla primero y después hacer clic derecho en ella y elegir **Checkout**.

La rama nueva empieza antes de la fusión. La rama original sigue conteniendo la fusión, así que puedes volver a ella o comparar las dos ramas. Conserva la rama original hasta tener la seguridad de que ya no necesitas su trabajo.

Si la rama nueva debe seguir la misma rama remota, haz checkout de ella, haz clic derecho en esa rama remota en la barra lateral y elige **Set as tracking upstream**. Esto configura el [upstream](/getting-started/git-concepts/branch/#remote-branches-and-tracking) de la rama nueva; no cambia el historial de la rama remota.

## Qué hacer con una fusión ya enviada

El reset cambia tu rama local. Crear una rama nueva tampoco modifica el remoto. Ninguna de las dos acciones deshace por sí sola una fusión que ya se envió con push.

Sustituir el historial remoto después de un reset requiere un **Force Push**, y la protección de ramas o las normas del repositorio pueden prohibirlo. GitComet usa `git push --force-with-lease`, pero la operación reescribe de todos modos el historial publicado. Acuerda esa reescritura con todas las personas que comparten la rama antes de seguir; consulta [cómo funciona el push forzado en Git](https://git-scm.com/docs/git-push).

En una rama compartida, considera [revertir la fusión](https://git-scm.com/docs/git-revert) con un commit nuevo. Una reversión conserva el historial publicado, aunque revertir una fusión influye en lo que traerán las fusiones futuras desde la misma rama.

Conversación relacionada: [cancelar una fusión y deshacer una fusión terminada](https://github.com/Auto-Explore/GitComet/issues/576).

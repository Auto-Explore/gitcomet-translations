---
title: "Rebase"
description: "Aprende cómo git rebase reescribe los commits sobre una base nueva y cuándo usarlo con cuidado."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 17
origin: ai
---

Un rebase reescribe una rama al reproducir sus commits sobre otro commit base.

Es decir, Git toma los commits de una línea de trabajo y los vuelve a aplicar como commits nuevos en otro lugar del historial.

## Qué cambia un rebase

Supón que tu rama de función partió de un commit antiguo, pero `main` avanzó con trabajo nuevo.

Cuando haces rebase de tu rama de función sobre el `main` más nuevo, Git reproduce tus commits encima de esa base más nueva. La rama suele quedar más lineal, como si el trabajo hubiera empezado desde el punto más nuevo.

Eso puede hacer que el historial sea más fácil de leer, pero también significa que los commits resultantes son nuevos, no exactamente los mismos de antes.

## Fusión y rebase

Tanto la [fusión](../merge/) como el rebase combinan líneas de desarrollo, pero lo hacen de forma diferente.

La **[fusión](../merge/)** conserva los historiales de las ramas y los une, a menudo con un commit de fusión.

El **rebase** reescribe una rama para reproducir sus commits sobre otra base.

En la práctica:

- La fusión conserva la estructura original de las ramas.
- El rebase crea un historial más limpio y lineal.
- El rebase cambia la identidad de los commits porque crea commits de reemplazo.

Ninguna opción es correcta en todos los casos. Cada equipo elige según su flujo de trabajo y sus preferencias.

## Por qué el rebase reescribe el historial

Esta es la advertencia más importante sobre el rebase.

Como Git reproduce los commits como commits nuevos, la rama ya no tiene exactamente el mismo historial que antes. Aunque el contenido de los archivos acabe siendo igual, los hashes de los commits cambian.

Por eso se dice que el rebase reescribe el historial.

## Cuándo se usa el rebase

El rebase se usa a menudo para:

- Mover una rama de función sobre el `main` más reciente.
- Ordenar el historial local antes de compartirlo.
- Evitar commits de fusión innecesarios en el historial de una rama.

Hacer rebase de commits locales que solo existen en tu propio repositorio suele ser sencillo. Hacerlo con commits de los que ya dependen otras personas requiere más cuidado.

## Cuidado con el historial compartido

Como regla general, hacer rebase de trabajo local sin publicar es mucho más seguro que hacerlo con commits que ya se enviaron con push y que usan otras personas.

Si reescribes historial compartido, otras personas pueden encontrarse de pronto trabajando sobre un historial de rama que ya no coincide con el tuyo.

Eso no significa que nunca se pueda hacer rebase de trabajo enviado, pero sí que debes entender las consecuencias antes de hacerlo.

## Rebase interactivo en GitComet

1. Haz checkout de la rama que quieres editar y haz commit o stash del trabajo sin terminar.
2. En el historial, haz clic derecho en el commit **anterior** a los que quieres reescribir, abre **Rebase** y elige **Interactive rebase …**. La base seleccionada no se incluye. Para editar solo el último commit, empieza desde su padre.
3. Arrastra los commits para reordenarlos y elige una acción para cada entrada.
4. Revisa el orden y los mensajes resultantes y elige **Start Rebase**.

| Acción | Resultado |
| --- | --- |
| Pick | Reproduce el commit. |
| Reword | Lo reproduce con un mensaje de commit editado. |
| Squash | Lo combina con el commit anterior y une sus mensajes. |
| Fixup | Lo combina con el commit anterior y descarta su mensaje. |
| Drop | Lo deja fuera del historial reescrito. |

**Auto Squash** agrupa los commits por su asunto y reconoce los prefijos `fixup!`, `squash!` y `amend!` al buscar los commits que coinciden. Revisa el resultado agrupado antes de empezar el rebase. GitComet también ofrece **Squash … commits** para selecciones contiguas válidas del historial, con una vista previa del mensaje resultante.

Si el rebase se detiene por un conflicto, [resuelve los archivos afectados y haz stage de ellos](/diff-and-merge-tools/#interactive-conflict-resolution), y después continúa el rebase. Usa la acción de cancelar el rebase para volver al estado anterior a la operación.

Para mover una rama a otra base sin editar su lista de commits, usa **Rebase Onto** en la paleta de comandos o la acción de rebase en la rama o el commit de destino.

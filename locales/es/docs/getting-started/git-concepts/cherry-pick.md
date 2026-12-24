---
title: "Cherry-pick"
description: "Aprende cuándo usar git cherry-pick para copiar un commit concreto en otra rama."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 18
origin: ai
---

Cherry-pick aplica los cambios de un [commit](../commit/) existente en otra rama como un commit nuevo.

Es una forma de copiar un cambio concreto sin fusionar toda la [rama](../branch/) de la que procede.

## Cuándo es útil cherry-pick

Cherry-pick es útil cuando quieres un commit en particular, pero no toda la línea de desarrollo que hay detrás.

Por ejemplo, puedes usar cherry-pick cuando:

- Una corrección de una rama también hace falta en otra.
- Quieres copiar un cambio pequeño y aislado en una rama de versión.
- Alguien de tu equipo hizo un commit que necesitas, pero el resto de su rama no está listo para fusionarse.

## En qué se diferencia cherry-pick de la fusión

Una [fusión](../merge/) combina el historial de ramas enteras.

Cherry-pick es más limitado. Toma el cambio que introdujo un commit concreto y lo vuelve a aplicar en tu rama actual.

Es decir:

- La fusión trabaja con ramas.
- Cherry-pick trabaja con commits.

Si solo necesitas uno o dos commits concretos, cherry-pick puede ser más sencillo que fusionar una rama entera.

## Cherry-pick crea un commit nuevo

Aunque cherry-pick parte de un commit existente, el resultado en tu rama actual es un commit nuevo con su propia identidad.

Esto importa porque el commit original y el que crea cherry-pick no son la misma entrada del historial. Pueden representar el mismo cambio lógico, pero son commits distintos en el historial de Git.

## Riesgo de conflictos

Cherry-pick puede causar conflictos si la rama de destino ha cambiado demasiado respecto al contexto en el que se creó el commit original.

Por ejemplo, Git puede tener problemas si:

- Las mismas líneas ya se editaron de otra manera.
- El código de alrededor ya no coincide.
- La rama de destino no contiene cambios anteriores que el commit necesitaba.

En ese caso, el conflicto se resuelve casi igual que en una fusión o un rebase.

## Un consejo práctico

Cherry-pick es potente, pero usado sin cuidado también puede producir un historial duplicado o solapado.

Si más adelante el mismo cambio lógico también se fusiona a través de la rama original, el repositorio puede acabar con dos commits distintos que representan un trabajo parecido. No siempre es un error, pero conviene tenerlo en cuenta al elegir entre cherry-pick y fusión.

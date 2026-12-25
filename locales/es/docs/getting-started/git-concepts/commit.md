---
title: "Commit"
description: "Entiende qué contiene un commit de Git, qué relación tiene con el área de stage y cuándo pasa a ser compartido."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 10
origin: ai
---

Un commit es una instantánea guardada de los cambios en stage de un repositorio, junto con un mensaje que describe ese cambio.

Los commits son las piezas básicas del [historial](../history-and-head/) de Git. Cada commit registra un punto nuevo en la historia del proyecto.

## Qué contiene un commit

Un commit suele incluir:

- La instantánea del repositorio que Git guarda en ese momento.
- Un mensaje de commit escrito por su autor.
- Metadatos como el autor, la hora y el commit padre.
- Un identificador único llamado hash del commit.

Aunque se suele pensar en un commit como «las líneas cambiadas», Git también lo trata como un estado guardado del proyecto, creado a partir del contenido en stage.

## Los commits salen del área de stage

Git crea un commit con lo que hay en ese momento en el [área de stage](../staging-area/), no con todos los cambios del [worktree](../worktree/).

Es decir:

- Los cambios en stage entran en el commit.
- Los cambios sin stage no entran.
- Puedes mantener ediciones locales en el worktree y hacer commit solo de la parte que está lista.

Por eso es tan importante comprobar lo que está en stage antes de hacer commit.

## Por qué importan los mensajes de commit

Un buen mensaje de commit ayuda a otras personas, y a ti en el futuro, a entender por qué se hizo un cambio.

El mensaje no tiene que ser largo, pero debe describir el propósito del commit con la claridad suficiente para que quien lea el historial entienda qué pasó.

Con buenos mensajes de commit es más fácil:

- Revisar más tarde el historial del proyecto.
- Entender cuándo y por qué cambió un comportamiento.
- Encontrar el commit que introdujo o corrigió algo.

## Commits locales y commits enviados

Una idea importante de Git es que hacer un commit no es lo mismo que compartirlo.

Cuando creas un commit, primero se guarda solo en tu **repositorio local**.

Tus colaboradores lo ven solo después de que hagas [push](../fetch-pull-and-push/) a un repositorio remoto compartido.

Esta separación es útil porque puedes:

- Hacer commits en local mientras sigues puliendo tu trabajo.
- Revisar o reorganizar el historial local antes de compartirlo.
- Trabajar sin conexión de red y hacer push más tarde.

## Historial de commits

Cada commit apunta a uno o varios commits anteriores, y así construye Git el historial de un proyecto.

A medida que añades commits, la rama actual avanza hasta el más nuevo. Por eso los commits, el [historial](../history-and-head/) y las [ramas](../branch/) están tan relacionados.

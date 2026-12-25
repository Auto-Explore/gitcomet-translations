---
title: "Aprobar repositorios"
navTitle: "Aprobar repositorios"
description: "Elige qué repositorios pueden usar en este dispositivo las funciones de plataforma de GitComet Pro, y qué restringe y qué no restringe una aprobación."
section: pro-forge-connections
sectionTitle: "Conexiones con plataformas"
sectionOrder: 103
order: 2
reviewedVersion: "1.0.0"
origin: ai
---

Una conexión con una plataforma suele ver muchos repositorios. GitComet Pro solo usa los que apruebas en este dispositivo. Ningún repositorio está aprobado al principio, y al reconectar una conexión se borran sus aprobaciones.

## Aprobar un repositorio

1. Abre Global Settings → **Forge connections** y selecciona la conexión.
2. En **Repository access**, GitComet enumera los repositorios que ofrece la plataforma. Usa **Filter repositories** o **Load more repositories** para encontrar uno.
3. Selecciona el repositorio para aprobarlo. Aparece como **Approved**.

Si el repositorio no está en la lista, selecciona **Verify repository URL** y pega su dirección. La verificación comprueba que la conexión puede llegar a él; no lo aprueba. Selecciónalo después para aprobarlo.

**Refresh repositories** vuelve a cargar la lista, por ejemplo después de cambiar a qué repositorios tiene acceso la GitHub App. Conserva tus aprobaciones.

Para quitar una aprobación, selecciona un repositorio aprobado y confirma **Remove approval for this repository?**.

## Cuando un repositorio no está aprobado

En la lista de repositorios de la conexión, un repositorio no aprobado muestra **Not approved on this device**. Pull requests, Issues y Actions, en Explore, explican lo mismo para una copia local que coincida con él, con un acceso directo a los ajustes de la conexión, y Review no muestra sus pull requests. No se pide nada a la plataforma sobre ese repositorio hasta que lo apruebes.

Cuando los remotos de una copia local coinciden con repositorios aprobados en más de una cuenta, GitComet te pide que elijas uno en el menú del repositorio o en **Choose repository**.

## Qué abarca una aprobación

Las aprobaciones limitan lo que hacen las funciones de plataforma de GitComet Pro: mostrar pull requests, leer revisiones y comprobaciones, publicar comentarios y veredictos, y fusionar. No cambian:

- los permisos del token o de la aplicación en la plataforma,
- las credenciales que usa Git para fetch, pull y push,
- a qué tienen acceso los agentes de programación que ejecutas tú.

Para más protección, restringe también el acceso en la plataforma: instala la GitHub App solo en los repositorios seleccionados o usa tokens con permisos detallados o limitados a un proyecto.

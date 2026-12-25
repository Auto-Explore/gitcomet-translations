---
title: "Proyectos y perfiles"
navTitle: "Proyectos y perfiles"
description: "Agrupa repositorios en proyectos, ábrelos juntos y elige el nombre y el correo de Git con los que GitComet Pro crea los commits en cada proyecto o perfil. Comparte un proyecto con un archivo de proyecto."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 3
origin: ai
---

Un **proyecto** es un grupo de repositorios con nombre que abres a la vez. Un **perfil** es un conjunto de proyectos con su propia identidad de Git predeterminada; por ejemplo, un perfil para el trabajo y otro para los repositorios personales, o uno por cliente.

Los proyectos y perfiles se gestionan en Global Settings (`Cmd+,` en macOS, `Ctrl+,` en Windows y Linux) → **Pro** → **Projects and profiles**.

## Crear un proyecto

1. Elige **New project** y escribe un **Project name**.
2. Añade repositorios con **Add repository folder**, o escribe una carpeta en **Scan folder (absolute path)** y elige **Scan and add repositories** para añadir todos los repositorios que contiene.
3. Si quieres, elige un **Profile**, una identidad de Git, un **Default editor** y una **Forge connection** para el proyecto. **Use GitComet editor** e **Inherit connection** mantienen los valores predeterminados.
4. Elige **Save project**.

Un repositorio del proyecto se puede marcar como **Primary repository** con **Make primary**. **Remove from project** saca un repositorio del proyecto sin tocarlo en el disco.

Elige **Open project** para abrir todos los repositorios del proyecto en la ventana actual.

## Identidad de Git

Los commits que haces en GitComet Pro usan la identidad del proyecto en el que trabajas:

1. los valores **Git name** y **Git email** del propio proyecto, si están definidos;
2. si no, los valores **Default Git name** y **Default Git email** de su perfil;
3. si no, tu configuración de Git, sin cambios.

Deja los campos en blanco para heredar los valores. La barra inferior muestra la identidad que usarán los commits de la ventana actual.

## Perfiles

Elige **New profile**, escribe un **Profile name**, su identidad de Git predeterminada y, si quieres, una **Forge connection**, y elige **Save profile**. Explore y Review empiezan con la conexión del proyecto, o con la del perfil cuando el proyecto la hereda, y allí puedes elegir otra cuenta. Asigna un proyecto al perfil desde el editor del proyecto, o déjalo como **Unassigned**.

Eliminar un perfil o un proyecto pide confirmación. Al eliminar un proyecto se conservan sus repositorios en el disco, y al eliminar un perfil se conservan sus proyectos.

## Compartir un proyecto

**Export** guarda un proyecto como archivo de proyecto de GitComet. **Import project** lee uno. Antes de guardar la importación, GitComet Pro muestra las rutas, el perfil y la identidad de Git que usará, para que puedas comprobarlos.

Las rutas de los repositorios cambian de un equipo a otro. Para corregirlas de una vez, usa **Move paths from folder**: escribe la carpeta con la que empiezan las rutas y, en **To folder**, la carpeta con la que deberían empezar, y elige **Update matching paths**. El archivo guarda la URL de origin de cada repositorio para ayudar a volver a ubicarlo.

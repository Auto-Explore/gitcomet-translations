---
title: "Fetch, pull y push"
reviewedVersion: "0.4.0"
description: "Entiende en qué se diferencian fetch, pull y push al intercambiar cambios entre tu repositorio local y un remoto."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 14
origin: ai
---

Fetch, pull y push son las acciones principales que usa Git para intercambiar cambios entre tu [repositorio](../repository/) local y un [remoto](../repository/).

Suenan parecido, pero hacen cosas distintas. Es importante entender la diferencia, porque una solo lee, otra integra el trabajo remoto en tu [rama](../branch/) actual y otra publica tus propios [commits](../commit/).

## Fetch

**Fetch** descarga información nueva de un repositorio remoto, como commits nuevos o ramas remotas actualizadas, pero no cambia automáticamente tus archivos de trabajo.

Fetch es útil cuando quieres ver qué cambió en el remoto antes de decidir qué hacer.

Después de un fetch puedes:

- Examinar los commits recién descargados.
- Comparar tu rama local con la rama remota.
- Decidir si hacer una [fusión](../merge/), un [rebase](../rebase/) o esperar.

Fetch es la forma más segura de actualizar lo que sabes del remoto, porque no modifica directamente tu rama actual.

## Pull

**Pull** trae los cambios remotos a tu rama local actual.

En muchas configuraciones, pull significa:

1. Hacer fetch de los cambios del remoto.
2. Integrar esos cambios en tu rama actual.

Esa integración puede hacerse como una [fusión](../merge/) o, en algunas configuraciones, como un [rebase](../rebase/).

Pull es cómodo, pero tiene más efecto que fetch, porque cambia tu rama local actual y también puede actualizar tu worktree.

En GitComet, pull requiere que la rama actual tenga una rama upstream, ya descargada con fetch, en un remoto con nombre. Configura primero el upstream si pull no está disponible; su descripción emergente explica el motivo. Pull hace fetch de esa rama upstream y la integra, sin hacer antes fetch de todas las ramas ni limpiar referencias. Usa **Fetch all** para actualizar las demás ramas remotas y aplicar tus preferencias de limpieza.

### Pull desde otra rama

**Pull from remote branch…**, en el menú **Pull**, abre una lista con búsqueda de las ramas remotas descargadas. Al elegir una, se fusiona en la rama con checkout, con fast-forward cuando es posible. **Pull into current**, en el menú de una rama de la barra lateral, hace lo mismo con esa rama. Ambas necesitan una rama con checkout, y ninguna necesita un upstream.

Para actualizar una rama sin hacer checkout, consulta [Actualizar o enviar una rama sin hacer checkout](../branch/#update-or-push-a-branch-without-checking-it-out).

### Progreso y cancelación

La tarjeta de progreso muestra la operación actual. **Details** abre **Git activity** y **Stop** cancela la operación. Cancelar no deshace el trabajo que Git ya terminó, así que examina el repositorio antes de continuar. Consulta la [solución de problemas de operaciones remotas](/troubleshooting/#fetch-pull-push-or-clone-fails) si un comando se queda parado.

## Push

**Push** envía tus commits locales a un repositorio remoto.

Normalmente haces push cuando quieres compartir tu trabajo o guardar una copia en un remoto compartido como GitHub.

Push solo envía commits que existen en local y están listos para publicarse. No incluye automáticamente los cambios sin commit del worktree.

Para publicar solo una parte de la rama actual en GitComet, haz clic derecho en uno de sus commits en el historial y elige **Push up to here**. GitComet envía ese commit y sus antecesores, y deja en local los commits más nuevos.

En un repositorio con submódulos, un push se detiene cuando publicaría un commit de submódulo que el remoto del submódulo no tiene. Consulta [Commit y push con submódulos](../submodules/#commit-and-push-with-submodules).

## Una forma sencilla de recordarlos

- **Fetch**: «Descargar las novedades del remoto sin cambiar mi rama actual».
- **Pull**: «Traer las novedades del remoto a mi rama actual».
- **Push**: «Enviar mis commits locales al remoto».

## Un flujo de trabajo habitual

Un flujo típico de colaboración es este:

1. Haz fetch para ver si hay trabajo nuevo en el remoto.
2. Haz pull cuando quieras integrar esos cambios remotos.
3. Haz cambios locales, haz stage de ellos y crea commits.
4. Haz push de tus commits para compartirlos.

En la práctica, los equipos pueden usar flujos algo distintos, pero el propósito básico de estas tres acciones es el mismo.

## Cómo aparece en GitComet

GitComet muestra si tu rama va por delante o por detrás de su equivalente remota, en la barra lateral y en cada [pestaña de repositorio](#pull-and-push-marks-on-tabs).

Eso te ayuda a saber si probablemente necesitas:

- Hacer fetch para actualizar la información del remoto.
- Hacer pull para traer los cambios del upstream.
- Hacer push para publicar tus commits locales.

GitComet ofrece políticas de pull con fusión, con rebase, solo con fast-forward o con fast-forward cuando es posible. Elige la que corresponda al flujo de trabajo de tu equipo. Un pull solo con fast-forward se detiene cuando los historiales local y remoto divergen, en lugar de crear un commit de fusión.

**Commit & Push**, en el cuadro de commit, hace commit y push en un solo paso. En macOS, `Cmd+Option+Down` hace pull y `Cmd+Option+Up` hace push. Los push desde la barra de herramientas siempre ejecutan el hook `pre-push` del repositorio; solo **Commit & Push** con **Skip hooks** activado lo omite. Consulta [Enmendar y omitir hooks](/getting-started/#amend-and-skip-hooks).

El push forzado usa un lease para comprobar el estado esperado del remoto antes de sobrescribirlo. Reescribir una rama publicada sigue afectando a tus colaboradores, así que revisa la rama y el remoto antes de usarlo.

Para las solicitudes de autenticación y los remotos SSH, consulta [Claves SSH](/getting-started/ssh-keys/).

## Fetch automático

Activa **Automatically fetch repositories** en Global Settings → **Remotes** para mantener al día la información remota de los repositorios abiertos. Está desactivado de forma predeterminada. **Fetch interval (minutes)** es 30 por defecto y acepta números enteros de 5 a 1,440. El fetch automático usa la selección de remotos y las preferencias de limpieza de **Fetch all**; no hace pull, fusión, rebase ni checkout de archivos.

El ajuste se aplica a todas las ventanas abiertas de espacios de trabajo, incluidas las pestañas de repositorio inactivas, y el fetch continúa mientras GitComet está minimizado. Las ventanas cerradas no participan. Los worktrees vinculados con la misma configuración de fetch comparten el mismo calendario. Los repositorios inactivos sin cambios remotos nuevos se comprueban con menos frecuencia.

Abre el menú desplegable **Pull** para ver el resultado del fetch automático, la hora del último fetch correcto y la información de cualquier fallo o del próximo intento. El fetch automático usa las credenciales guardadas y las claves SSH desbloqueadas, sin abrir solicitudes de inicio de sesión. Si un remoto necesita autenticación, usa **Fetch all** para completarla. Los servidores inaccesibles se reintentan tras una espera; los remotos que piden inicio de sesión quedan en pausa hasta que un fetch manual funcione.

Consulta la [referencia del fetch automático](https://github.com/Auto-Explore/GitComet/blob/main/docs/automatic-fetch.md) para ver los detalles de calendario y recuperación.

## Marcas de pull y push en las pestañas

Una pestaña de repositorio muestra una marca en lugar de sus iniciales cuando la rama actual y su upstream son distintos:

| Marca | Significado |
| --- | --- |
| **↓N** | N commits pendientes de pull. |
| **↑N** | N commits pendientes de push. |
| **↓↑** | Commits pendientes de pull y de push. |

Las cantidades superiores a 99 se muestran como **99+**. Pasa el cursor por la pestaña para ver la rama, su upstream y la cantidad en cada dirección. Una marca gris es la última información conocida y puede estar desactualizada.

Las marcas aparecen en cualquier pestaña, seleccionada o no, con el fetch automático activado o desactivado. GitComet las lee de las ramas en disco, sin contactar con ningún remoto, así que los commits nuevos del remoto aparecen después de un fetch.

## Enviar etiquetas

El menú Push ofrece dos acciones distintas para etiquetas:

- **Push with annotated tags** publica la rama y las etiquetas anotadas accesibles desde sus commits, con el comportamiento `--follow-tags` de Git.
- **Push with all tags** publica todas las etiquetas locales, incluidas las etiquetas ligeras y las que están fuera de la rama actual, con `--tags`.

Revisa la confirmación antes de hacer push: enumera las etiquetas nuevas y los conflictos con las etiquetas remotas. Estas acciones no sobrescriben a la fuerza una etiqueta remota existente. La vista previa es una simulación; el push real usa tu autenticación normal de Git.

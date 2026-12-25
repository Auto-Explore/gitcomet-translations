---
title: "Revisar una pull request"
navTitle: "Revisar una pull request"
description: "Lee los archivos modificados de una pull request en GitComet Pro, márcalos como revisados y usa las pestañas Context, Evidence, Discussion y Activity."
section: pro-review
sectionTitle: "Revisión"
sectionOrder: 104
order: 2
reviewedVersion: "1.1.0"
origin: ai
---

Selecciona una pull request en la [bandeja de entrada de revisiones](/pro/review/) y elige **Start review**. También puedes abrirla desde su página en Explore con el botón **Review**.

GitComet lee la pull request desde tu Git local. Si el repositorio ya tiene el commit head de la pull request, se abre al momento; si no, GitComet descarga primero ese único commit. La plataforma aporta los detalles de la pull request, los archivos vistos y la conversación, nunca el contenido de los archivos.

## La disposición

- La cabecera muestra el título, su estado (**Draft**, **Merged** o **Closed**, por ejemplo), una marca **Conflicts** cuando corresponde, las acciones principales y qué se está comparando. En la cabecera están también **Finish review** y la pestaña **Report**, para un [informe de revisión de la IA](/gitcomet-pro/ai-features/#ai-review-reports).
- La pestaña **Changed files** de la barra lateral enumera los archivos, con la marca de revisión y el número de comentarios de cada uno. Agrupa y ordena la lista desde su cabecera.
- El diff muestra el archivo seleccionado, en línea o en paralelo, como cualquier otro diff de GitComet. Activa **Scroll through all files** en la barra de herramientas del diff para leer todos los archivos en una sola vista con desplazamiento.
- Las pestañas de detalles contienen **Context** (la descripción y los propietarios del código), **Evidence** (comprobaciones y anotaciones), **Discussion** (hilos y borradores) y **Activity** (quién hizo qué y cuándo). También están **Impact** y **Hotspots**.

**Open locally** abre el worktree que tiene activa la rama de la pull request, para que puedas compilarla y ejecutarla. Si ningún worktree tiene esa rama, el botón dice **Open as worktree** y añade uno.

## Marcar archivos como revisados

Selecciona **Mark reviewed** en la barra inferior del diff o pulsa `R`. Si ves los archivos de uno en uno, se abre el siguiente. Si te desplazas por todos los archivos, la cabecera de cada uno tiene una casilla y al marcarla te quedas donde estabas.

Con **Auto-mark** activado en la barra inferior del diff, un archivo se marca como revisado cuando has pasado por todos sus cambios.

La marca registra el contenido que leíste, no solo el nombre del archivo. Si el mismo contenido aparece después de un rebase o en otra rama, sigue revisado.

Si el archivo cambia después de marcarlo, su marca pasa a ser **Changed since review**. Lee el cambio y selecciona **Mark reviewed again**.

En GitHub, las marcas se sincronizan en segundo plano con las casillas **Viewed** de la pull request, así que coinciden con lo que ves en github.com. En las demás plataformas, las marcas se guardan en el dispositivo.

## Atajos de teclado

Funcionan mientras Review tiene el foco y ningún campo de texto lo tiene. Pulsa `?` en Review para verlos.

| Tecla | Acción |
| --- | --- |
| `J` | Archivo siguiente |
| `K` | Archivo anterior |
| `R` | Marcar el archivo como revisado, o quitar la marca |
| `U` | Marcar el archivo como no revisado |
| `C` | Comentar las líneas seleccionadas |
| `E` | Mostrar las comprobaciones |
| `Esc` | Volver a la bandeja de entrada |

## Versiones más recientes

Si quien creó la pull request hace push mientras lees, un aviso dice que hay una versión más reciente y GitComet sigue mostrando la que abriste. Tus marcas, borradores y veredicto se aplican a la versión que estás leyendo. Elige **Advance** para pasar a la más reciente; se conservan las marcas de los archivos sin cambios. **Later** reduce el aviso a una marca **Newer revision waiting**.

## Siguiente

[Comentarios, borradores e hilos](/pro/review/comments/).

---
title: "Revisar cambios"
reviewedVersion: "0.4.0"
description: "Revisa diffs, haz stage de líneas y fragmentos concretos, compara revisiones, edita archivos y sigue los cambios con blame en GitComet."
section: Getting Started
sectionTitle: "Primeros pasos"
sectionOrder: 3
order: 2
origin: ai
---

Selecciona un archivo cambiado para abrir su diff. Un diff sin stage compara el árbol de trabajo con el área de stage; un diff en stage compara el área de stage con el commit actual.

## Buscar un commit

Con la lista del historial activa, pulsa `Cmd+F` o `Ctrl+F`. La búsqueda encuentra resúmenes de commit o autores en todo el historial, también en filas que aún no se han cargado. Una búsqueda de texto con al menos cuatro caracteres hexadecimales encuentra además el comienzo de un SHA de commit. Usa **Match Case**, **Whole Word** o **Regex** para afinar la búsqueda; los prefijos de SHA solo se buscan con Regex desactivado.

Usa `Enter` / `Shift+Enter` en la barra de búsqueda, o `F3` / `F2`, para moverte entre resultados. `Escape` cierra la barra. Para saltar directamente a un SHA, una rama, una etiqueta o una revisión como `HEAD~3`, usa `Cmd+G` o `Ctrl+G`.

`Option+Shift+Up` / `Option+Shift+Down` en macOS, o `Alt+Shift+Up` / `Alt+Shift+Down` en Windows y Linux, selecciona el commit anterior o el siguiente. Los botones ↑ y ↓ del encabezado **Commit details** hacen lo mismo. Un diff de commit abierto sigue la selección y muestra el mismo archivo en el otro commit.

## Organizar los archivos cambiados

El botón de disposición alterna entre **Flat list**, **Tree** y **Groups**; haz clic derecho en él para elegir directamente. Groups reúne los archivos bajo encabezados contraíbles según el tipo de cambio. El menú **Sort** incluye **Edits: Repeated first**, que junta los archivos con las mismas líneas eliminadas y añadidas. Ese orden no está disponible para los archivos sin seguimiento, porque no tienen diff de líneas.

Global Settings → **Change tracking** define la disposición y el orden predeterminados de los archivos cambiados. Cambiar un valor predeterminado sustituye lo elegido en cada lista.

## Leer y buscar en un diff

Usa `Option+I` / `Alt+I` para un diff en línea o `Option+S` / `Alt+S` para un diff en paralelo. Global Settings → **Diff** controla el motor de diff predeterminado, la disposición, la comparación de espacios y de mayúsculas, los espacios visibles, el ajuste de línea, los números de línea, el estilo de los comentarios y la sincronización del desplazamiento. El menú del engranaje en la barra de herramientas del diff cambia las mismas opciones para el diff abierto.

Pulsa `Cmd+F` o `Ctrl+F` para buscar. El cuadro de búsqueda admite **Match Case**, **Whole Word** y **Regex**, y `Shift+Enter` inserta un salto de línea para buscar en varias líneas. Con la búsqueda abierta, `F2` y `F3` recorren los resultados; si no, recorren los cambios.

`Option+W` / `Alt+W` muestra u oculta los espacios en blanco; es distinto de ignorarlos al comparar el contenido.

**Ignore case**, desactivado de forma predeterminada, muestra como iguales las líneas que solo se diferencian en mayúsculas y minúsculas. Un fragmento contraído que no contiene nada más muestra **Only letter case differs.** y ofrece **Show changes**. La opción no está disponible mientras se muestra un resultado de Difftastic, y es independiente de **Match Case** en la búsqueda.

**Render comments as italic**, desactivado de forma predeterminada, pone en cursiva los comentarios del código en todos los lugares donde GitComet resalta código.

El mapa de marcadores es la columna estrecha junto al diff. Muestra dónde están los cambios en todo el archivo y enmarca la parte que estás viendo; haz clic en él para saltar. Desactívalo con **Show marker map** en el menú del engranaje.

Haz clic en la ruta del archivo en la barra de herramientas del diff para ver las acciones del archivo, o en el icono de copiar que hay al lado para copiar la ruta absoluta.

### Desplazarse por todos los archivos

El botón **∞** de la barra de herramientas del diff alterna entre un archivo cada vez y **Scroll through all files**, que muestra todos los archivos del commit, la comparación o la lista de cambios seleccionados en una sola vista desplazable. GitComet recuerda la elección. Cada archivo conserva sus propios controles de contexto y disposición; elegir **Full** o **Collapsed**, o **Inline** o **Split**, en la barra de herramientas del diff lo aplica a todos los archivos.

### Colocar el panel del diff

De forma predeterminada, el diff ocupa el lugar del historial. Para ver los dos, abre el menú del engranaje en la barra de herramientas del diff y elige **Panel position**:

- **Full screen** muestra el diff en lugar del historial.
- **Split above**, **Split below**, **Split left** y **Split right** ponen el diff junto al historial.
- **Left edge** y **Right edge** lo ponen por fuera de la barra lateral o del panel de detalles.
- **External window** abre el diff en su propia ventana, por ejemplo en una segunda pantalla.

Arrastra un divisor para cambiar el tamaño del panel. Cada espacio de trabajo recuerda su posición y sus tamaños. Al cerrar la ventana externa se cierra el diff. Con esa ventana abierta, `Enter` en un archivo cambiado lleva el teclado al diff y `Escape` lo devuelve a la ventana principal.

## Moverse por archivos y cambios

Con el foco en el diff, las teclas de flecha recorren los cambios del archivo abierto:

| Teclas | En un diff con el foco |
| --- | --- |
| `Up` / `Down` | Marca el bloque de cambios anterior o siguiente. Más allá del primero o del último se abre el archivo anterior o el siguiente. |
| `PageUp` / `PageDown` | Desplaza el diff una página. |
| `Home` / `End` | Marca el primer o el último bloque de cambios del archivo. |
| `Option+Up` / `Option+Down` (`Alt+Up` / `Alt+Down` en Windows y Linux) | Abre el archivo anterior o el siguiente de la lista de la que procede el diff, como un commit, una comparación o la lista de estado. |
| `F1` / `F4` | Abre el archivo anterior o el siguiente de la copia de trabajo. |
| `Escape` | Devuelve el foco a la lista de archivos. Antes cierra la búsqueda o sale del editor de archivos. |

Con el foco en una lista de archivos, `Up` / `Down`, `PageUp` / `PageDown` y `Home` / `End` seleccionan archivos y abren cada uno en el diff, hasta el primero o el último. `Enter` lleva el foco al diff, o expande y contrae una carpeta o un grupo; `Left` y `Right` también los contraen y expanden. `Cmd+F` o `Ctrl+F` filtra la lista con el foco, y `Shift+F10` abre el menú del archivo seleccionado. `Escape` vuelve al grafo del historial.

En la lista del historial, `Enter` lleva el foco a los archivos del commit seleccionado. `F6` y `Shift+F6` mueven el foco hacia delante y hacia atrás entre la barra lateral, el panel principal (historial o diff) y las listas de archivos visibles. El resolutor de conflictos tiene su propia navegación; consulta los [Atajos de teclado](/keyboard-shortcuts/#diff-conflict).

Los archivos añadidos y eliminados muestran el archivo completo en un solo lado, también en las vistas previas de imágenes. Estos cambios no tienen un panel opuesto vacío.

## Diffs que entienden la sintaxis con Difftastic

GitComet tiene dos motores de diff. **Line by line**, el predeterminado, compara las líneas y las palabras cambiadas. **Difftastic** analiza las dos versiones y resalta solo los elementos que cambiaron, de modo que el código con otro formato o con otros saltos de línea produce menos ruido. Elige el predeterminado en Global Settings → **Diff** → **Diff engine**. Para cambiar un solo visor de diff, abre el menú del engranaje en su barra de herramientas y elige **Use default**, **Line by line** o **Difftastic**; esa elección dura hasta que se cierra el visor.

Difftastic funciona en las disposiciones dividida y en línea, con las zonas sin cambios contraídas o completas. Cuando dos versiones solo se diferencian en el formato, la vista contraída muestra **No syntactic changes; text differs** y ofrece **Show full text** y **Show line changes**. Ignorar los espacios no está disponible mientras se muestra un resultado de Difftastic; tu ajuste de espacios guardado se conserva.

Si Difftastic no puede comparar un archivo, por ejemplo por un lenguaje no admitido, un error de análisis, un código fuente de más de 1 MB o una comparación que tarda más de cinco segundos, el visor muestra el diff de líneas y el motivo. Las vistas de imágenes, binarios y conflictos no cambian.

El stage parcial sigue funcionando: selecciona líneas enteras, o usa la acción del margen en un bloque de cambios, para hacer stage de ellas, quitarlas del stage o descartarlas. No se pueden seleccionar elementos sueltos. Consulta los detalles en la [guía de Difftastic](https://github.com/Auto-Explore/GitComet/blob/main/docs/difftastic.md).

## Hacer stage solo de lo que corresponde al commit

GitComet permite hacer stage y quitar del stage en tres niveles:

| Alcance | Cómo se usa |
| --- | --- |
| Archivo completo | Usa la acción del archivo para hacer stage o quitarlo del stage, o pulsa `Cmd+S` / `Ctrl+S` en un diff sin stage y `Cmd+U` / `Ctrl+U` en uno en stage. En el diff sin formato del árbol de trabajo, `Space` también avanza a un archivo contiguo. |
| Fragmento | Usa la acción de un bloque de cambios en el margen del diff, o marca el bloque con `Up` / `Down` y pulsa `S` para hacer stage de él. |
| Líneas concretas | Usa los controles de stage por línea del margen, o selecciona líneas y pulsa `S`. En un diff en stage, `U` quita la selección del stage; en un diff sin stage, `U` la descarta. |

Revisa el diff en stage después de un stage parcial. Un archivo puede aparecer en la lista en stage y en la lista sin stage, porque solo algunos de sus cambios están elegidos para el próximo commit.

Descartar un fragmento elimina esas ediciones del árbol de trabajo. Quitarlo del stage conserva las ediciones en disco y las saca del próximo commit. GitComet pide confirmación antes de hacer stage de contenido que todavía tiene marcadores de conflicto. `Cmd+U` / `Ctrl+U` en un diff o una lista sin stage descarta el archivo completo después de una confirmación. En una lista de archivos con el foco, `Delete` hace lo mismo que `Cmd+U` / `Ctrl+U`: quita del stage los archivos seleccionados en la lista en stage y pregunta si descartarlos en la lista sin stage. En macOS también funciona `Backspace`.

Para eliminar del disco un archivo cambiado, haz clic derecho en él y elige **Delete file** y después **Move to Trash**. El contenido del archivo que ya estaba en stage sigue en stage.

Cuando al hacer stage, quitar del stage o descartar el archivo abierto se queda sin cambios en su lista, el diff abre el siguiente archivo de esa lista, o el anterior si era el último. Para quedarte en el archivo, desactiva Global Settings → **Change tracking** → **Automatically open the next file when the current one has no changes left**. Con el ajuste desactivado, descartar un archivo completo cierra su diff. `Space` y el botón Stage/Unstage pasan al archivo siguiente en ambos casos.

## Abrir un diff en otra herramienta

Haz clic derecho en un archivo con commit, en stage, sin stage o comparado y elige **View diff in external tool**. GitComet entrega a la herramienta copias temporales de las dos versiones y no modifica tu copia local. Un archivo en conflicto ofrece **Open in external merge tool** junto a **Resolve conflicts**.

GitComet usa las herramientas de tu configuración de Git: `diff.guitool` y después `diff.tool` para los diffs, y `merge.tool` o `merge.guitool` para las fusiones. Para usar otra herramienta, escribe un comando en Global Settings → **Diff** → **External diff command**, como `meld $1 $2`, o en **External merge command**, como `kdiff3 $1 $2 $3 -o $4`.

## Archivos cifrados y filtrados

Los archivos que Git guarda de otra forma, como los cifrados con git-crypt o transcrypt, muestran un diff legible cuando su controlador de diff tiene un comando `textconv`, igual que `git diff`. Estos archivos solo se pueden poner en stage, quitar del stage y descartar enteros, y **Blame** no está disponible para ellos. En un repositorio git-crypt bloqueado, los archivos aparecen como binarios. Consulta la [guía de archivos filtrados](https://github.com/Auto-Explore/GitComet/blob/main/docs/filtered-files.md).

## Revisar archivos grandes

Los archivos de Git LFS y git-annex tienen etiquetas de estado en las listas de archivos cambiados y en los detalles del commit. Sus tarjetas de diff muestran información del objeto y si el contenido real está disponible en local. Instala `git-lfs` o `git-annex` para habilitar sus comandos; Global Settings → **Executables** muestra si GitComet los encuentra.

En los archivos LFS, **Download content** en una tarjeta de diff descarga las revisiones mostradas sin cambiar los archivos de trabajo. La acción de descarga en la fila del archivo cambiado descarga ese archivo y hace checkout de él. Los archivos LFS se ponen en stage y se quitan del stage enteros; las acciones de líneas y fragmentos no están disponibles porque Git guarda un puntero al contenido completo. La [guía de LFS](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-lfs.md) trata el seguimiento, los bloqueos y las transferencias.

En los archivos de git-annex, usa **Get content** para obtener el contenido y **Where is it?** para ver las ubicaciones registradas. La barra lateral de git-annex y los menús de archivo ofrecen acciones para copiar, mover, soltar y trabajar con remotos especiales. Consulta la [guía de git-annex](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-annex.md) para ver las protecciones del número de copias, las ramas ajustadas y los ajustes de sincronización.

## Comparar commits, ramas y etiquetas

1. Haz clic derecho en el primer commit, rama o etiqueta, abre **Compare** y elige **Mark … for comparison**.
2. Haz clic derecho en el segundo elemento, abre **Compare** y elige **Compare with …**.
3. Selecciona un archivo cambiado para ver su diff.

Cuando termines, elige **Clear comparison mark** en el mismo menú. Para comparar una revisión con tus archivos actuales, elige allí **Compare with working tree**. Esa comparación se actualiza cuando cambian los archivos del árbol de trabajo.

Para llevar cambios de archivos seleccionados a la rama actual, selecciona archivos en un commit o en una comparación que lo permita, haz clic derecho y elige **Apply change** o **Apply changes**. La confirmación pregunta si quieres hacer commit de inmediato: **Yes** aplica los cambios y hace commit; **No** los aplica sin crear un commit, para que puedas revisar antes el resultado. Se aplican los cambios seleccionados, no se sustituye cada archivo por una instantánea completa del historial.

## Editar un mensaje de commit

Selecciona un commit y haz clic en el lápiz que hay junto a su mensaje en **Commit details**. Edita **Summary** y **Description**, que funcionan como en el [cuadro de commit](/getting-started/#write-the-commit-message), y elige **Update commit** o pulsa `Cmd+Enter` / `Ctrl+Enter`. **Cancel** o `Escape` descarta las ediciones del mensaje.

La descripción emergente del lápiz explica por qué no se puede editar. Los commits antiguos deben estar en el historial lineal cargado de la rama actual, sin una fusión posterior que impida la reescritura; antes, haz commit o stash de los cambios con seguimiento. Los commits de fusión y el commit raíz solo se pueden editar cuando son HEAD.

Actualizar un mensaje reescribe el commit y puede reescribir sus descendientes. Cuando GitComet detecta que el commit ya está en el upstream configurado, pide confirmación antes de actualizarlo. Coordina los cambios en el historial publicado con tus colaboradores; enviar la rama reescrita puede requerir un push forzado con lease. Usa el [editor de rebase interactivo](/getting-started/git-concepts/rebase/) cuando también necesites reordenar, hacer squash o quitar commits.

## Editar un archivo del árbol de trabajo

Pulsa `Option+E` / `Alt+E` para entrar en el editor integrado o salir de él, o haz clic derecho en un diff de texto y elige **Edit file**. Un punto junto a la ruta del archivo indica una edición sin guardar. El editor tiene resaltado de sintaxis, y `Cmd+S` / `Ctrl+S` guarda mientras el editor está abierto, esté donde esté el foco. Puedes activar **Auto-save edits** en Global Settings → **File editing**.

Guardar cambia el archivo en disco. Revisa esas ediciones y haz stage de ellas por separado antes del commit. Fuera del editor, el mismo atajo hace stage del archivo actual.

Usa `Cmd+Shift+E` / `Ctrl+Shift+E` para abrir el repositorio activo en tu editor de código externo configurado. `Cmd+Shift+L` / `Ctrl+Shift+L` muestra el archivo abierto en la barra lateral **Files** de GitComet.

## Gestionar archivos y documentos

La barra lateral **Files** admite New File, New Folder, Cut, Copy, Paste, Duplicate, Rename, Trash y la eliminación permanente. Las operaciones con archivos cambian el árbol de trabajo sin hacer stage de los cambios. Con el foco en el explorador, usa `F2` para cambiar el nombre y `Cmd+Z` / `Ctrl+Z` para deshacer una operación compatible. La eliminación permanente requiere confirmación y no se puede deshacer; el historial de Deshacer de las operaciones con archivos no se conserva al reiniciar la aplicación.

El botón **Documents** de la barra inferior abre un selector de archivos recientes y sin guardar, con las acciones **Open File** y **Save All**. Puedes abrir y editar documentos que están fuera de un repositorio. Los archivos que pertenecen a un repositorio se abren en la pestaña de ese repositorio. Consulta la [guía de gestión de archivos](https://github.com/Auto-Explore/GitComet/blob/main/docs/file-management.md) para ver cómo funcionan el portapapeles, arrastrar y soltar, y la recuperación.

Escribe en Documents una ruta absoluta o una ruta que empiece por `~/` para abrir un archivo directamente. El selector recuerda hasta 50 rutas recientes entre ventanas y sesiones; quitar una entrada reciente no elimina el archivo. Los búferes sin guardar siguen disponibles cuando cambias de pestaña o cierras su visor, pero guárdalos antes de salir de la aplicación.

La barra lateral Files muestra los archivos ocultos de forma predeterminada, oculta los ignorados y excluye `.git`. Sus controles de visibilidad te permiten cambiar lo que se muestra. Arrastrar archivos dentro del explorador los mueve de forma predeterminada; mantén pulsado `Option` en macOS o `Ctrl` en Windows/Linux para copiarlos. Soltar archivos desde otra aplicación los copia de forma predeterminada; mantén pulsado `Shift` para moverlos. Cuando los nombres coinciden, GitComet ofrece opciones como conservar los dos, reemplazar u omitir.

## Vista previa de imágenes y Markdown

GitComet muestra imágenes, SVG, Markdown y diagramas Mermaid, tanto en archivos sueltos como en diffs. Vuelve al modo de código fuente para la navegación del diff y los controles de stage.

### Imágenes

Los archivos de imagen, los diffs de imágenes y las vistas previas de conflictos de imágenes permiten zoom y desplazamiento. La barra inferior ofrece **Fit**, **Actual size**, niveles de zoom del 1% al 6400% y un menú de muestreo. Arrastra o desplaza para moverte, mantén pulsado `Cmd` o `Ctrl` mientras desplazas para hacer zoom en torno al puntero y haz doble clic para ajustar. Al 100%, un píxel de la imagen ocupa un píxel físico de la pantalla, sea cual sea la escala de la interfaz.

El modo de muestreo **Auto** suaviza la imagen por debajo del 300% y muestra píxeles nítidos a partir del 300%; **Smooth** y **Pixels** mantienen un solo método en todos los niveles de zoom. La elección se aplica a todas las ventanas y se conserva después de reiniciar. Los SVG siempre se muestran como vectores y no tienen menú de muestreo.

Cuando las dos revisiones tienen una imagen, la barra inferior ofrece tres vistas de comparación:

| Vista | Qué se ve |
| --- | --- |
| **Side by side** | Las imágenes antigua y nueva en paneles separados. Es la vista predeterminada. Los paneles comparten el zoom y el desplazamiento; desactiva **Linked zoom & pan** para que cada imagen tenga sus propios controles. |
| **Swipe** | La imagen antigua a la izquierda de un divisor y la nueva a la derecha. Arrastra el divisor o pulsa `Left` / `Right`. |
| **Transparency** | Una mezcla de las dos imágenes. Arrastra el control deslizante o pulsa `Left` / `Right` para cambiar cuánto se ve de la imagen nueva. |

`Tab` lleva el foco al divisor o al control deslizante, `Home` y `End` lo mueven a cada extremo, y un doble clic lo devuelve al 50%. **Transparency grid** dibuja un tablero de ajedrez detrás de los píxeles transparentes. GitComet recuerda la vista y el ajuste de la cuadrícula.

En un GIF o WebP animado, **Pause to inspect** congela el fotograma actual con todo el detalle.

### Markdown

Las vistas previas de Markdown también muestran HTML habitual, como encabezados, énfasis, enlaces, listas, citas, código, tablas e imágenes. Una sección `<details>` empieza cerrada salvo que tenga el atributo `open`; haz clic en su encabezado, o pon el foco en él y pulsa `Enter` o `Space`, para abrirla o cerrarla. Las vistas previas de los diffs muestran todas las secciones abiertas.

Arrastra para seleccionar texto, haz doble clic para seleccionar una palabra o triple clic para seleccionar una fila, y copia con `Cmd+C` / `Ctrl+C`. Haz clic en un enlace para abrir su menú, o haz `Cmd`-clic / `Ctrl`-clic para seguirlo directamente. `Cmd+F` / `Ctrl+F` busca en el texto mostrado y abre cualquier sección contraída que contenga el resultado actual.

### Diagramas Mermaid

Las vistas previas de Markdown muestran diagramas Mermaid, y GitComet también ofrece vista previa de archivos `.mmd` y `.mermaid` independientes. En Markdown, usa un bloque de código delimitado con la etiqueta `mermaid` o `mmd`:

````markdown
```mermaid
flowchart LR
    Review --> Stage --> Commit
```
````

Los diagramas se dibujan en local, sin navegador ni servicio de red. Mantén pulsado `Cmd` o `Ctrl` mientras desplazas para hacer zoom del 50% al 400%, y haz doble clic para volver al 100%. Arrastra el diagrama, o usa las barras de desplazamiento que aparecen cuando se sale de su recuadro, para moverte. En Markdown, el desplazamiento normal sigue moviendo el documento.

Cada diagrama de una vista previa de Markdown tiene un selector **Preview | Code** que muestra su código. Un diagrama de más de 320 px de alto tiene una barra **Collapse diagram**, y **Show full diagram** lo vuelve a expandir. GitComet recuerda las dos elecciones durante el resto de la sesión.

El renderizador nativo admite 23 familias de diagramas, como los de flujo, los de secuencia y GitGraph. Admite una parte de la sintaxis y la configuración de mermaid.js: la configuración no admitida genera diagnósticos, y una entrada mal formada muestra su código y el error. El código de un diagrama tiene un límite de 1 MiB.

Los diffs y el editor tienen resaltado de sintaxis para muchos lenguajes de programación, configuración y marcado. Los lenguajes admitidos aumentan con las versiones; consulta las novedades en el [registro de cambios](https://gitcomet.dev/changelog/).

## Seguir una línea con blame

Usa **Blame / Annotate** en un archivo abierto para ver qué commits introdujeron sus líneas. GitComet sombrea las anotaciones según su antigüedad y distingue los cambios locales en stage y sin stage. Selecciona una anotación para ir al commit asociado, o usa el [historial del archivo](#file-history) para revisar los cambios a lo largo del tiempo.

## Historial de archivo

**File history** abre una pestaña **History** en la barra lateral izquierda, junto a Branches y Files. Ábrela con `Ctrl+H` en el diff (también en macOS), con **File history** en el menú contextual del diff o de un archivo, con el distintivo de revisión **Working tree** en el diff o con la paleta de comandos, que te permite elegir cualquier archivo con seguimiento.

La pestaña enumera los commits que cambiaron el archivo, siguiendo los cambios de nombre. Selecciona un commit, o usa `Up` / `Down` en el filtro de la pestaña, para mostrarlo en el diff principal. El selector **Diff / File** del encabezado de la pestaña elige entre los cambios de ese commit y el archivo completo en ese commit. Filtra por SHA, resumen o autor; `Escape` borra el filtro y el botón **×** cierra la pestaña. El menú contextual de una fila puede abrir la revisión o su padre, mostrar los cambios del archivo, mostrar el commit en el historial principal o copiar su SHA. Un archivo renombrado se abre con el nombre que tenía en ese commit.

Para la referencia completa de teclas, consulta los [Atajos de teclado](/keyboard-shortcuts/). Para archivos en conflicto, continúa con la [resolución interactiva de conflictos](/diff-and-merge-tools/#interactive-conflict-resolution).

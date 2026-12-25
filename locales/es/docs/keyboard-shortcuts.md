---
title: "Atajos de teclado"
reviewedVersion: "0.4.0"
description: "Referencia de los atajos de teclado disponibles en GitComet. Encuentra las teclas de macOS, Windows y Linux para la navegación, el stage, los commits, los diffs y la resolución de conflictos."
section: Keyboard Shortcuts
sectionTitle: "Atajos de teclado"
sectionOrder: 5
order: 1
origin: ai
---

`Cmd` y `Option` son teclas modificadoras de macOS; en Windows y Linux se usan `Ctrl` y `Alt`. Los atajos dependen de dónde esté el foco: los campos de texto, el terminal, el editor de archivos y la salida de conflictos conservan sus propias teclas de edición. Los menús contextuales y la paleta de comandos muestran los atajos de sus acciones disponibles.

Pulsa `Cmd+/` en macOS o `Ctrl+/` en Windows y Linux para abrir una guía rápida de atajos de teclado con búsqueda. La barra de estado también tiene un botón para abrirla.

## Aplicación

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Nueva ventana | `Cmd+N`, `Cmd+Shift+N` | `Ctrl+N`, `Ctrl+Shift+N` |
| Ajustes globales | `Cmd+,` | `Ctrl+,` |
| Paleta de comandos | `Cmd+P`, `Cmd+Shift+P` | `Ctrl+P`, `Ctrl+Shift+P` |
| Guía rápida de atajos de teclado | `Cmd+/` | `Ctrl+/` |
| Buscar en la vista actual | `Cmd+F` | `Ctrl+F` |
| Abrir un repositorio | `Cmd+O` | `Ctrl+O` |
| Atrás / adelante | `Option+Left`, `Option+Right` | `Alt+Left`, `Alt+Right` |
| Abrir un espacio de trabajo | `Cmd+Shift+R` | `Ctrl+Shift+R` |
| Ir a un commit, una rama, una etiqueta o una revisión | `Cmd+G` | `Ctrl+G` |
| Abrir el remoto del repositorio en un navegador | `Cmd+K` | `Ctrl+K` |
| Repositorios abiertos y cerrados recientemente | `Cmd+Shift+O`, `Option+Cmd+O`, `Cmd+Shift+A` | `Ctrl+Shift+O`, `Ctrl+Shift+A` |
| Abrir el repositorio activo en el editor de código externo | `Cmd+Shift+E` | `Ctrl+Shift+E` |
| Mostrar el archivo abierto en la barra lateral Files de GitComet | `Cmd+Shift+L` | `Ctrl+Shift+L` |
| Abrir la pestaña de historial del archivo que está en el diff | `Ctrl+H` | `Ctrl+H` |
| Cerrar la pestaña del repositorio activo, o la ventana si no se puede cerrar ninguna pestaña de repositorio | `Cmd+W` | `Ctrl+W` |
| Cerrar la ventana activa | `Cmd+Shift+W` | `Ctrl+Shift+W` |
| Pestaña de repositorio anterior | `Cmd+PageUp`, `Cmd+{`, `Option+Cmd+Left` | `Ctrl+PageUp`, `Ctrl+Shift+Tab` |
| Pestaña de repositorio siguiente | `Cmd+PageDown`, `Cmd+}`, `Option+Cmd+Right` | `Ctrl+PageDown`, `Ctrl+Tab` |
| Aumentar la escala de la interfaz | `Cmd++`, `Cmd+=` | `Ctrl++`, `Ctrl+=` |
| Reducir / restablecer la escala de la interfaz | `Cmd+-`, `Cmd+0` | `Ctrl+-`, `Ctrl+0` |
| Alternar pantalla completa | `Ctrl+Cmd+F` | `F11` |
| Minimizar la ventana | `Cmd+M` | `-` |
| Ocultar GitComet | `Cmd+H` | `-` |
| Ocultar las demás aplicaciones | `Option+Cmd+H` | `-` |
| Salir | `Cmd+Q` | `Ctrl+Q` |

En Windows y Linux, `Ctrl` + desplazamiento también cambia la escala de la interfaz de una ventana principal. En macOS, usa las teclas; desplazar con `Cmd` pulsado desplaza el contenido.

## Repositorio y disposición

Ejecutan los mismos comandos que la paleta de comandos. No se aplican cuando el foco está en el terminal, en un menú contextual o en un cuadro de diálogo.

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Recargar el repositorio | `Cmd+R`, `F5` | `Ctrl+R`, `F5` |
| Hacer fetch de todo | `Cmd+Shift+F` | `Ctrl+Shift+F` |
| Pull | `Cmd+Option+Down` | `-` |
| Push | `Cmd+Option+Up` | `-` |
| Hacer commit de los cambios | `Cmd+Option+Enter` | `Ctrl+Alt+Enter` |
| Hacer stage de todos los cambios | `Cmd+Option+S` | `Ctrl+Alt+S` |
| Quitar todos los cambios del stage | `Cmd+Option+U` | `Ctrl+Alt+U` |
| Crear una rama | `Cmd+Option+N` | `Ctrl+Alt+N` |
| Hacer checkout de una rama | `Cmd+Option+C` | `Ctrl+Alt+C` |
| Git Flow: siguiente acción | `Cmd+Option+F` | `Shift+Alt+F` |
| Hacer stash de los cambios | `Cmd+Shift+S` | `Ctrl+Shift+S` |
| Alternar la barra lateral | `Cmd+B` | `Ctrl+B` |
| Alternar el panel de detalles | `Cmd+Option+B`, `Cmd+Shift+B` | `Ctrl+Alt+B`, `Ctrl+Shift+B` |
| Alternar el terminal | `Cmd+J` | `Ctrl+J`, `Ctrl+Shift+J` |
| Abrir en un terminal externo | `Cmd+Option+T` | `-` |

En Windows, `AltGr` llega a las aplicaciones como `Ctrl+Alt`. Una combinación que escribe un carácter en tu distribución de teclado, como `AltGr+S` en una distribución polaca, escribe ese carácter en lugar de ejecutar el atajo.

## Navegación de revisión

Mueven el foco entre el historial, las listas de archivos cambiados y el diff. Consulta [Moverse por archivos y cambios](/getting-started/reviewing-changes/#move-through-files-and-changes).

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Panel siguiente / anterior | `F6`, `Shift+F6` | `F6`, `Shift+F6` |
| Desde la lista del historial, llevar el foco a los archivos del commit | `Enter` | `Enter` |
| Desde una lista de archivos, llevar el foco al diff | `Enter` | `Enter` |
| Desde el diff, volver a la lista de archivos | `Escape` | `Escape` |
| Desde una lista de archivos, volver al historial | `Escape` | `Escape` |
| Expandir / contraer una carpeta o un grupo en una lista de archivos | `Right`, `Left` o `Enter` | `Right`, `Left` o `Enter` |
| Filtrar la lista de archivos con el foco | `Cmd+F` | `Ctrl+F` |
| Commit anterior / siguiente | `Option+Shift+Up`, `Option+Shift+Down` | `Alt+Shift+Up`, `Alt+Shift+Down` |
| Abrir el menú del commit o archivo seleccionado | `Shift+F10` | `Shift+F10` |

Al pasar al commit anterior o al siguiente, un diff de commit abierto se queda en el mismo archivo. Con el diff en una [ventana externa](/getting-started/reviewing-changes/#place-the-diff-panel), `Enter` en un archivo cambiado lleva el teclado a esa ventana y `Escape` lo devuelve a la ventana principal.

## Moverse entre campos y controles

Pulsa `Tab` para avanzar por los campos de texto, los botones y los demás controles. Pulsa `Shift+Tab` para retroceder. El foco da la vuelta dentro de la ventana, del cuadro de diálogo o del panel emergente. `Tab` pasa de un campo a otro sin escribir un carácter de tabulación; en el [cuadro de commit](#commit-composer) recorre Summary y Description antes de salir.

En el terminal integrado, el shell usa `Tab` para autocompletar. En el editor de archivos del diff, el editor de Documents y el editor de la salida de conflictos, `Tab` inserta un carácter de tabulación cuando el texto se puede editar. `Shift+Tab` pasa al control anterior. Si el texto de estos editores es de solo lectura, `Tab` pasa al control siguiente.

## Campos de texto

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Atajos de edición estándar | `Cmd+A`, `Cmd+C`, `Cmd+V`, `Cmd+X`, `Cmd+Z`, `Cmd+Shift+Z` | `Ctrl+A`, `Ctrl+C`, `Ctrl+V`, `Ctrl+X`, `Ctrl+Z`, `Ctrl+Shift+Z` |
| Paleta de caracteres | `Ctrl+Cmd+Space` | `-` |
| Mover o seleccionar | `Arrows`, `Shift+Arrows` | `Arrows`, `Shift+Arrows` |
| Ir al principio/final de la línea | `Cmd+Left`, `Cmd+Right`, `Home`, `End` | `Home`, `End` |
| Seleccionar hasta el principio/final de la línea | `Cmd+Shift+Left`, `Cmd+Shift+Right`, `Shift+Home`, `Shift+End` | `Shift+Home`, `Shift+End` |
| Ir al principio/final del documento | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| Navegación por páginas | `PageUp`, `PageDown`, `Shift+PageUp`, `Shift+PageDown` | `PageUp`, `PageDown`, `Shift+PageUp`, `Shift+PageDown` |
| Moverse por palabras | `Option+Left`, `Option+Right` | `Ctrl+Left`, `Ctrl+Right` |
| Seleccionar por palabras | `Option+Shift+Left`, `Option+Shift+Right` | `Ctrl+Shift+Left`, `Ctrl+Shift+Right` |
| Eliminar la palabra de la izquierda/derecha | `Option+Backspace`, `Option+Delete` | `Ctrl+Backspace`, `Ctrl+Delete` |
| Eliminar hasta el principio/final de la línea | `Cmd+Backspace`, `Cmd+Delete` | `Ctrl+Shift+Backspace`, `Ctrl+Shift+Delete` |
| Alias de compatibilidad | `Ctrl+A`, `Ctrl+C`, `Ctrl+V`, `Ctrl+X` también funcionan en los campos de texto; también se aceptan algunos atajos de palabras con el otro modificador | `-` |

## Editor de commit

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Hacer commit de los cambios en stage | `Cmd+Enter` | `Ctrl+Enter` |
| Hacer commit y push | `Cmd+Shift+Enter` | `Ctrl+Shift+Enter` |
| De Summary a Description | `Tab`, `Enter`, `Down` en la última fila | `Tab`, `Enter`, `Down` en la última fila |
| De Description a Summary | `Shift+Tab`, `Backspace` al principio, `Up` en la primera fila | `Shift+Tab`, `Backspace` al principio, `Up` en la primera fila |

Las teclas de commit solo se aplican mientras el campo del mensaje de commit tiene el foco y solo cuando el botón está habilitado. Con **Amend previous commit** o **Skip hooks** activado, las mismas teclas enmiendan u omiten los hooks, como indican los botones.

## Editor del mensaje de commit

Se aplican al editar el mensaje de un commit existente en **Commit details**. Sus campos Summary y Description se recorren igual que en el cuadro de commit.

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Actualizar el commit | `Cmd+Enter` | `Ctrl+Enter` |
| Cancelar la edición | `Escape` | `Escape` |

La actualización solo se ejecuta cuando **Update commit** está habilitado. Si el commit ya está en el upstream, la primera pulsación pide confirmación. Consulta [Editar un mensaje de commit](/getting-started/reviewing-changes/#edit-a-commit-message).

## Terminal integrado

Se aplican cuando el terminal integrado tiene el foco. `Ctrl+C`, `Ctrl+V` y `Ctrl+A` sin más teclas pasan al shell y GitComet no las procesa.

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Copiar la selección del terminal | `Cmd+C` | `Ctrl+Shift+C` |
| Pegar el texto del portapapeles | `Cmd+V` | `Ctrl+Shift+V` |
| Seleccionar todo el búfer del terminal | `Cmd+A` | `Ctrl+Shift+A` |
| Desplazar el historial del terminal | `Shift+PageUp`, `Shift+PageDown`, `Shift+Home`, `Shift+End` | `Shift+PageUp`, `Shift+PageDown`, `Shift+Home`, `Shift+End` |
| Ocultar el terminal | `Cmd+J` | `Ctrl+Shift+J` |
| Guía rápida de atajos de teclado | `Cmd+/` | `Ctrl+Shift+/` |

En Windows y Linux, `Ctrl+J` y `Ctrl+/` sin más teclas van al shell mientras el terminal tiene el foco.

## History

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Commit anterior / siguiente | `Up`, `Down` | `Up`, `Down` |
| Página anterior / siguiente | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| Primer / último commit | `Home`, `End` | `Home`, `End` |
| Buscar un commit | `Cmd+F` | `Ctrl+F` |
| Resultado siguiente | `Enter`, `F3` | `Enter`, `F3` |
| Resultado anterior | `Shift+Enter`, `F2` | `Shift+Enter`, `F2` |
| Cerrar la barra de búsqueda | `Escape` | `Escape` |

La navegación por filas se aplica mientras la lista del historial tiene el foco y muestra los detalles del commit seleccionado. Si no hay nada seleccionado, `PageUp` / `PageDown` seleccionan el primer commit.

La búsqueda del historial encuentra resúmenes, autores y prefijos de SHA en texto normal de al menos cuatro caracteres hexadecimales en todo el historial. Admite Match Case, Whole Word y Regex. `Enter` y `Shift+Enter` se aplican mientras la barra de búsqueda tiene el foco. Consulta [Buscar un commit](/getting-started/reviewing-changes/#find-a-commit).

## Barra lateral

Se aplican mientras la lista Branches de la barra lateral tiene el foco.

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Encabezado, carpeta o elemento anterior / siguiente | `Up`, `Down` | `Up`, `Down` |
| Primera / última fila | `Home`, `End` | `Home`, `End` |
| Contraer una sección o carpeta, o mostrar los detalles de un elemento | `Space` | `Space` |
| Expandir / contraer la fila con el foco | `Right`, `Left` | `Right`, `Left` |
| Mostrar el commit del elemento en el historial | `Enter` | `Enter` |

## Selectores

Se aplican mientras el campo de búsqueda de un selector tiene el foco. En los selectores independientes, en la paleta de comandos y en la búsqueda de Home, `Shift+Tab` y `Tab` también recorren los resultados. En cuadros de diálogo como **Create branch** y **Add worktree**, esas teclas recorren los campos.

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Resultado anterior / siguiente | `Up`, `Down` | `Up`, `Down` |
| Primer / último resultado | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| Página anterior / siguiente | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| Abrir el resultado seleccionado | `Enter` | `Enter` |
| Cerrar el menú contextual y después el selector | `Escape` | `Escape` |

## Pestaña de historial de archivo

Se aplican mientras tiene el foco el campo de filtro de la pestaña de historial de archivo de la barra lateral. Al seleccionar un commit, se muestra enseguida en el diff principal.

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Commit anterior / siguiente | `Up`, `Down` | `Up`, `Down` |
| Página anterior / siguiente | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| Primer / último commit | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| Borrar el filtro | `Escape` | `Escape` |

Abre la pestaña con `Ctrl+H` en el diff, también en macOS; `Cmd+H` oculta la aplicación. El atajo no sustituye las teclas de edición de los campos de texto. Consulta [Historial de archivo](/getting-started/reviewing-changes/#file-history).

## Explorador de archivos

Estos atajos se aplican mientras la barra lateral Files tiene el foco. Los editores de texto y el terminal conservan sus propias teclas de edición.

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Copiar / cortar / pegar | `Cmd+C`, `Cmd+X`, `Cmd+V` | `Ctrl+C`, `Ctrl+X`, `Ctrl+V` |
| Mover aquí los archivos copiados antes | `Option+Cmd+V` | Cortar y después pegar |
| Duplicar | `Cmd+D` | `Ctrl+D` |
| Seleccionar todos los elementos visibles | `Cmd+A` | `Ctrl+A` |
| Mover la selección | `Up`, `Down`, `Home`, `End` | `Up`, `Down`, `Home`, `End` |
| Ampliar la selección | `Shift` + tecla de navegación | `Shift` + tecla de navegación |
| Mover el foco sin cambiar la selección | `Cmd` + tecla de navegación | `Ctrl` + tecla de navegación |
| Expandir la carpeta / contraerla o ir a la carpeta superior | `Right`, `Left` | `Right`, `Left` |
| Cambiar el nombre | `F2` | `F2` |
| Expandir o contraer una carpeta | `Enter`, `Space` | `Enter`, `Space` |
| Abrir el archivo con el foco | `Enter` | `Enter` |
| Deshacer / rehacer una operación con archivos | `Cmd+Z`, `Cmd+Shift+Z` | `Ctrl+Z`, `Ctrl+Shift+Z` o `Ctrl+Y` |
| Mover a la papelera / eliminar permanentemente | `Delete`, `Shift+Delete` | `Delete`, `Shift+Delete` |
| Cancelar la entrada en línea, o un corte o una transferencia pendientes | `Escape` | `Escape` |

La eliminación permanente no se puede deshacer. Consulta [Gestionar archivos y documentos](/getting-started/reviewing-changes/#manage-files-and-documents).

## Diff / conflicto

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Buscar en el diff | `Cmd+F` | `Ctrl+F` |
| Insertar un salto de línea en la búsqueda del diff | `Shift+Enter` | `Shift+Enter` |
| Resultado de búsqueda anterior / siguiente | `F2`, `F3` | `F2`, `F3` |
| Cerrar la búsqueda, volver a la lista de archivos o cerrar el diff actual | `Escape` | `Escape` |
| Archivo anterior / siguiente de la copia de trabajo | `F1`, `F4` | `F1`, `F4` |
| Archivo anterior / siguiente de la lista de la que procede el diff | `Option+Up`, `Option+Down` | `Alt+Up`, `Alt+Down` |
| Bloque de cambios anterior / siguiente | `Up`, `Down` | `Up`, `Down` |
| Desplazar el diff una página | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| Primer / último bloque de cambios del archivo | `Home`, `End` | `Home`, `End` |
| Cambio anterior | `F2`, `Shift+F7` | `F2`, `Shift+F7` |
| Cambio siguiente | `F3`, `F7` | `F3`, `F7` |
| Diff en línea | `Option+I` | `Alt+I` |
| Diff dividido | `Option+S` | `Alt+S` |
| Mostrar u ocultar los espacios en blanco | `Option+W` | `Alt+W` |
| Entrar en el editor de archivos o salir de él | `Option+E` | `Alt+E` |
| Guardar mientras el editor de archivos está abierto | `Cmd+S` | `Ctrl+S` |
| Hacer stage del archivo actual (diff sin stage) | `Cmd+S` | `Ctrl+S` |
| Quitar del stage el archivo actual (diff en stage) | `Cmd+U` | `Ctrl+U` |
| Descartar el archivo actual, después de confirmar (diff sin stage) | `Cmd+U` | `Ctrl+U` |
| Quitar del stage (lista en stage) o descartar, después de confirmar (lista sin stage), los archivos seleccionados | `Delete`, `Backspace` | `Delete` |
| Hacer stage del archivo actual del árbol de trabajo, o quitarlo del stage, y avanzar | `Space` | `Space` |
| Hacer stage de las líneas seleccionadas o del bloque de cambios marcado | `S` | `S` |
| Quitar del stage (diff en stage) o descartar (diff sin stage) las líneas seleccionadas o el bloque de cambios marcado | `U` | `U` |
| Copiar la ruta relativa del archivo (diff del árbol de trabajo) | `Cmd+Shift+C` | `Ctrl+Shift+C` |
| Abrir el archivo en el editor de código externo | `Cmd+E` | `Ctrl+E` |
| Alternar blame | `Option+B` | `Alt+B` |
| Seleccionar todo / copiar el texto seleccionado del diff | `Cmd+A`, `Cmd+C` | `Ctrl+A`, `Ctrl+C` |
| Opciones de un conflicto de tres vías | `A` base, `B` la nuestra (ours), `C` la suya (theirs), `D` ambas | `A` base, `B` la nuestra (ours), `C` la suya (theirs), `D` ambas |
| Opciones de un conflicto de dos vías | `A` local, `B` remota, `C` ambas | `A` local, `B` remota, `C` ambas |
| Elegir la primera, segunda o tercera fuente para el conflicto activo | `Cmd+1`, `Cmd+2`, `Cmd+3` | `Ctrl+1`, `Ctrl+2`, `Ctrl+3` |
| Elegir la primera, segunda o tercera fuente para todos los conflictos | `Cmd+Shift+1`, `Cmd+Shift+2`, `Cmd+Shift+3` | `Ctrl+Shift+1`, `Ctrl+Shift+2`, `Ctrl+Shift+3` |
| Volver a dejar sin resolver el conflicto activo | `U` | `U` |
| Conflicto sin resolver anterior / siguiente | `Shift+F2`, `Shift+F3` | `Shift+F2`, `Shift+F3` |
| Primera / última diferencia (resolutor de conflictos) | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| Alinear manualmente las líneas seleccionadas (resolutor de conflictos) | `Cmd+Y` | `Ctrl+Y` |
| Borrar todas las alineaciones manuales | `Cmd+Shift+Y` | `Ctrl+Shift+Y` |

La búsqueda admite Match Case, Whole Word y Regex. Con la búsqueda abierta, `F2` / `F3` recorren los resultados en lugar de los cambios. En una vista previa de Markdown, la búsqueda abarca el texto mostrado y abre las secciones contraídas que contienen el resultado actual.

En un diff con el foco, `Up` / `Down` marcan un bloque de cambios cada vez y continúan en el archivo anterior o siguiente más allá del primer o del último bloque. `Option+Up` / `Alt+Up` y `Option+Down` / `Alt+Down` saltan directamente al archivo contiguo. En las listas de commit, comparación, árbol de trabajo y estado, `Up` / `Down`, `PageUp` / `PageDown` y `Home` / `End` seleccionan archivos y se detienen en el primero o en el último.

`S` y `U` actúan sobre las líneas seleccionadas o, si no hay nada seleccionado, sobre el bloque de cambios marcado. En un diff sin stage, `U` descarta esas líneas del árbol de trabajo sin preguntar. El atajo del editor externo está disponible cuando hay un editor configurado en Global Settings.

Las opciones numeradas siguen las columnas del resolutor: base, la nuestra y la suya en una fusión de tres vías; local, remota y ambas en una de dos vías. También funcionan mientras el editor del resultado resuelto tiene el foco.

Con el editor de archivos abierto, `Cmd+S` / `Ctrl+S` guarda esté donde esté el foco; fuera del editor, ese atajo hace stage del archivo actual. Las letras sueltas de los conflictos no eligen ninguna versión mientras escribes en un editor o en un campo de búsqueda. `Shift+F2` / `Shift+F3` siguen recorriendo los conflictos sin resolver mientras el editor del resultado resuelto tiene el foco. Los atajos de primera/última diferencia siguen moviendo el cursor en ese editor.

Los cambios entre vista en línea y dividida y el stage con `Space` se aplican a los diffs de archivo sin formato. Vuelve de la vista previa al modo de código fuente para usar los controles del diff.

En una lista de archivos en stage o sin stage que tiene el foco, `Space` también actúa sobre el único archivo seleccionado y avanza al siguiente. El foco se queda en la lista, así que otra pulsación de `Space` actúa sobre el archivo siguiente. `Up` / `Down`, `PageUp` / `PageDown` y `Home` / `End` recorren los archivos de la lista y abren cada uno en el diff. En esas listas, `Cmd+A` / `Ctrl+A` selecciona todos los archivos, `Cmd+S` / `Ctrl+S` hace stage de la selección y `Cmd+U` / `Ctrl+U` la quita del stage en la lista en stage o la descarta, después de confirmar, en una lista sin stage.

## Vistas previas de imágenes y diagramas

Se aplican cuando una imagen tiene el foco, también en los diffs de imágenes y en las vistas previas de conflictos de imágenes.

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Acercar / alejar | `+`, `-` | `+`, `-` |
| Ajustar | `0` o doble clic | `0` o doble clic |
| Tamaño real (100%) | `1` | `1` |
| Hacer zoom en torno al puntero | `Cmd` + desplazamiento | `Ctrl` + desplazamiento |
| Desplazar la imagen | Arrastrar o desplazar | Arrastrar o desplazar |
| Llevar el foco al divisor de Swipe o al control deslizante de Transparency | `Tab` | `Tab` |
| Mover el divisor o el control deslizante | `Left`, `Right` | `Left`, `Right` |
| Mover el divisor o el control deslizante a uno de los extremos | `Home`, `End` | `Home`, `End` |

Sobre un diagrama Mermaid, `Cmd` + desplazamiento / `Ctrl` + desplazamiento hace zoom en el diagrama y un doble clic lo devuelve al 100%. En el resto de lugares, en Windows y Linux, `Ctrl` + desplazamiento cambia la escala de la interfaz; en macOS, `Cmd` + desplazamiento no lo hace. Consulta [Vista previa de imágenes y Markdown](/getting-started/reviewing-changes/#preview-images-and-markdown).

## Menús contextuales

| Acción | Todas las plataformas |
| --- | --- |
| Mover la selección | `Up`, `Down`, `Tab`, `Shift+Tab` |
| Primer / último elemento habilitado | `Home`, `End` |
| Abrir un submenú | `Right`, `Enter`, `Space` |
| Volver al menú superior | `Left`, `Escape` |
| Activar la selección o el primer elemento habilitado | `Enter`, `Space` |
| Cerrar el menú | `Escape` |
| Activar una entrada con etiqueta | El atajo de una letra que aparece al lado |

En los menús del historial, `Right` también expande un grupo de ramas o etiquetas y `Left` lo contrae. El menú de un commit acepta `B` e `I` para el rebase normal y el interactivo, y `M` y `N` para la fusión predeterminada y la fusión sin fast-forward, sin abrir sus submenús.

## Ventana de diff independiente

| Acción | Mac | Windows/Linux |
| --- | --- | --- |
| Cerrar | `Cmd+W`, `Ctrl+W`, `Escape`, `Q` | `Ctrl+W`, `Escape`, `Q` |
| Cambio anterior | `F2`, `Shift+F7` | `F2`, `Shift+F7` |
| Cambio siguiente | `F3`, `F7` | `F3`, `F7` |

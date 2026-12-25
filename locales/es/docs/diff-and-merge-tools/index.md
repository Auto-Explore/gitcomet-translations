---
title: "Herramientas de diff y fusión"
description: "Usa GitComet como difftool o mergetool independiente de Git, sin interfaz o con interfaz gráfica. Configura la integración con Git, compara archivos y resuelve conflictos de forma interactiva."
section: Diff and Merge Tools
sectionTitle: "Herramientas de diff y fusión"
sectionOrder: 4
order: 1
origin: ai
---

## Usar GitComet como difftool / mergetool de Git

GitComet se puede usar como herramienta independiente de diff y fusión, invocada por `git difftool` y `git mergetool`.

Admite tanto el modo **sin interfaz**, para flujos de trabajo en la línea de comandos, como el modo con **interfaz gráfica**, que abre una ventana interactiva. También puedes resolver conflictos directamente en el explorador del repositorio.

## Resolución interactiva de conflictos

1. Selecciona un archivo en conflicto en tu repositorio, o ejecuta `git mergetool --gui` después de completar la configuración que se describe más abajo.
2. Revisa las entradas alineadas y la salida editable. En una vista de tres vías, **Base** es el antecesor común, **Ours** es la entrada local y **Theirs** es la entrada que llega. Durante un rebase, mira con atención las etiquetas de los paneles: los papeles ours/theirs de Git dependen de la operación de rebase.
3. GitComet resuelve automáticamente las ediciones idénticas y otros casos de alta confianza cuando se abre el archivo. El resumen de estado indica el total de bloques, los resueltos automáticamente y los que quedan sin resolver.
4. Usa `Shift+F2` y `Shift+F3` para recorrer los conflictos sin resolver. Elige una entrada, conserva las dos o edita el resultado. **Both** pone primero la nuestra y después la suya, así que revisa el orden resultante.
5. En el explorador del repositorio, elige **Save & stage** para escribir el archivo resuelto y marcarlo como resuelto en Git. **Save** escribe el resultado sin hacer stage. El mergetool independiente usa **Save & close** para escribir la salida fusionada y terminar.
6. Continúa la fusión, el rebase o el cherry-pick interrumpido cuando todos los archivos en conflicto estén resueltos.

Las acciones de guardar siguen deshabilitadas mientras la salida tenga conflictos sin resolver. Las opciones del teclado dependen de la vista:

| Vista | Teclas de selección | Opciones numeradas |
| --- | --- | --- |
| Tres vías | `A` Base, `B` Ours, `C` Theirs, `D` Both | `Cmd+1` / `Ctrl+1` Base, `Cmd+2` / `Ctrl+2` Ours, `Cmd+3` / `Ctrl+3` Theirs |
| Dos vías | `A` Local, `B` Remote, `C` Both | `Cmd+1` / `Ctrl+1` Local, `Cmd+2` / `Ctrl+2` Remote, `Cmd+3` / `Ctrl+3` Both |

Las opciones numeradas coinciden con las de KDiff3 y también funcionan mientras editas el resultado. Añade `Shift`, por ejemplo `Cmd+Shift+2` / `Ctrl+Shift+2`, para aplicar esa entrada a todos los conflictos del archivo. `U` vuelve a dejar sin resolver el conflicto activo. Cuando un movimiento grande necesite alineación manual, selecciona las líneas de origen correspondientes y pulsa `Cmd+Y` / `Ctrl+Y`. Borra las alineaciones manuales con `Cmd+Shift+Y` / `Ctrl+Shift+Y`. Consulta los [Atajos de teclado](/keyboard-shortcuts/) para ver las reglas de navegación y foco.

La columna estrecha junto al resolutor es el mapa de marcadores: muestra dónde están los conflictos y los cambios en todo el archivo, y un clic lleva hasta allí.

Para resolver un archivo en otra herramienta de fusión, haz clic derecho en el archivo en conflicto y elige **Open in external merge tool**. Consulta [Abrir un diff en otra herramienta](/getting-started/reviewing-changes/#open-a-diff-in-another-tool) para saber cómo elige GitComet la herramienta.

Para abandonar una fusión en el explorador del repositorio, elige **Abort merge** junto a **MERGING** en la barra de acciones del repositorio y confirma. Esto descarta el trabajo de resolución de conflictos de esa fusión. Consulta [Cancelar o deshacer una fusión](/getting-started/undoing-a-merge/) para cancelar una fusión en curso o dar marcha atrás en una terminada.

## Configuración / desinstalación

La forma recomendada de integrar GitComet con Git es dejar que GitComet configure por ti las entradas de las herramientas.

Usa el comando `gitcomet` instalado, o la ruta completa de tu ejecutable si instalaste manualmente una AppImage, un archivo portátil o una imagen de disco de macOS.

```bash
# Configure Git globally to use GitComet for both difftool and mergetool
gitcomet setup

# Remove GitComet integration safely
gitcomet uninstall
```

Usa `--local` para aplicarlo solo al repositorio actual en lugar de a la configuración global de Git.

Usa `--dry-run` para mostrar los comandos antes de aplicar los cambios.

`setup` registra las dos variantes, sin interfaz y con interfaz gráfica, con `guiDefault=auto`, de modo que Git elige la interfaz gráfica cuando hay una pantalla disponible y, si no, recurre a la variante sin interfaz.

`setup` y `uninstall` están diseñados para poder repetirse sin cambiar el resultado.

`uninstall` quita la integración con Git, no la aplicación. La configuración guarda una copia de los ajustes de Git compartidos cuando es necesario; la desinstalación los restaura solo si conservan el valor que puso la configuración, y respeta los ajustes que cambiaste después.

Después de la configuración, ejecuta estos comandos dentro de un repositorio:

```bash
# Review unstaged changes in a window
git difftool --gui

# Review staged changes in a window
git difftool --gui --cached

# Resolve files left conflicted by a merge, rebase, or cherry-pick
git mergetool --gui
```

## Modo difftool

Usa el modo difftool cuando GitComet deba comparar dos versiones de un archivo.

```bash
gitcomet difftool --local <path> --remote <path> [--path <display_name>] [--label-left <label>] [--label-right <label>]
```

Cuando Git invoca GitComet como difftool, GitComet también puede leer `LOCAL` y `REMOTE` del entorno como alternativa.

Sin `--gui`, la invocación directa de difftool escribe un diff en la salida estándar. Para comparar archivos cualesquiera en una ventana:

```bash
gitcomet difftool --gui --local before.txt --remote after.txt
```

La ventana admite los dos motores de diff: usa el menú del engranaje en la barra de herramientas del diff para cambiar a [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic). Los directorios, los archivos binarios y los que no son UTF-8, los enlaces simbólicos y los archivos demasiado grandes conservan la vista de parche.

## Modo mergetool

Usa el modo mergetool cuando GitComet deba ayudar a resolver un conflicto de fusión en el archivo de salida fusionado.

```bash
gitcomet mergetool --local <path> --remote <path> --merged <path> [--base <path>] [--label-local <label>] [--label-remote <label>] [--label-base <label>]
```

GitComet también lee `LOCAL`, `REMOTE`, `MERGED` y `BASE` del entorno cuando lo invoca Git.

`--base` es opcional en los conflictos en los que las dos partes añadieron el archivo (add/add).

Añade `--gui` para abrir la ventana de fusión interactiva en lugar de resolver en la línea de comandos. Si la ventana no puede escribir el archivo fusionado, se queda abierta y ofrece **Retry** y **Save As…**. No se acepta un enlace simbólico como archivo de salida.

### Opciones de fusión

| Opción | Efecto |
| --- | --- |
| `--conflict-style <STYLE>` | `merge` (predeterminado), `diff3` o `zdiff3` |
| `--diff-algorithm <ALGORITHM>` | `myers` (predeterminado) o `histogram` |
| `--marker-size <N>` | Ancho de los marcadores de conflicto. Debe ser mayor que 0. Valor predeterminado: `7` |

Las opciones explícitas tienen prioridad. Si no están, GitComet lee `merge.conflictstyle` y `diff.algorithm` de la configuración de Git antes de recurrir a los valores predeterminados anteriores.

## Resolución automática

`gitcomet mergetool --auto` intenta resolver todos los conflictos sin abrir una ventana. Después de la fusión inicial de tres vías, ejecuta una serie de pasadas heurísticas:

- **detección de lados idénticos**: los dos lados hicieron el mismo cambio, así que cualquiera es correcto
- **detección de cambios en un solo lado**: un lado sigue coincidiendo con la base y el otro cambió
- **normalización de diferencias solo de espacios**: los lados solo se diferencian en los espacios
- **división en subfragmentos**: un bloque grande en conflicto se divide en trozos de líneas, que a menudo se fusionan limpiamente por separado

Si se resuelven todos los conflictos, GitComet escribe una salida limpia y **termina con 0**. Si queda algún conflicto, escribe marcadores de conflicto y **termina con 1**, que es la convención que `git mergetool` ya espera. Por eso la opción sirve en scripts y en CI, donde el estado de salida es toda la respuesta.

Combínala con `--conflict-style diff3` o `zdiff3`. Las heurísticas comparan cada lado con el antecesor común, así que, sin el contenido de la base en el archivo, tienen mucho menos con lo que trabajar.

`--auto-merge` se acepta como alias compatible con Meld.

La ventana interactiva aplica reglas de alta confianza al abrir un archivo y deja que decidas sobre las diferencias que son solo de espacios. El modo `--auto` de la línea de comandos activa también la normalización de espacios, que puede ocultar cambios de sangrado importantes. Revisa su salida antes del commit, sobre todo en lenguajes sensibles al sangrado.

### Estado de salida

| Código | Significado |
| --- | --- |
| `0` | La operación terminó correctamente; en una fusión, se escribió la salida resuelta. |
| `1` | Quedan conflictos de fusión, o la fusión interactiva se canceló sin un resultado completo. |
| `2` | Un error de argumentos, de entrada/salida o interno impidió terminar. |

## Compatibilidad

GitComet admite formas de invocación al estilo de KDiff3 y Meld, entre ellas:

- `--L1`, `--L2` y `--L3`
- `-o`, `--output` y `--out`
- `--base`
- argumentos posicionales

Por eso GitComet puede sustituir directamente a otras herramientas en configuraciones existentes de difftool y mergetool.

## Consulta también

- [La herramienta de fusión de GitComet](https://gitcomet.dev/merge-tool/): cómo funciona la resolución asistida de conflictos y qué ofrece la vista de tres vías.
- [GitComet frente a KDiff3](https://gitcomet.dev/compare/kdiff3/): la compatibilidad de los argumentos y lo que se conserva al cambiar.

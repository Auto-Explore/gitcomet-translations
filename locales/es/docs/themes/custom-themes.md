---
title: "Temas personalizados"
description: "Conoce el formato JSON de los temas personalizados de GitComet, los campos admitidos y la ubicación de los archivos. Crea esquemas de color, carga paquetes de temas y migra a la versión 2 del esquema."
section: Themes
sectionTitle: "Temas"
sectionOrder: 6
order: 5
origin: ai
---

GitComet carga los temas personalizados de archivos de paquete JSON que están en tu directorio de temas de usuario.

Los archivos de temas usan la **versión 2 del esquema**. Un archivo sin `schema_version` se rechaza directamente; consulta [Migrar desde el formato anterior](#migrating-from-the-older-format) si creaste un tema antes de que existiera este esquema.

## Ubicación de los archivos de temas

GitComet crea el directorio de temas de usuario al iniciarse y solo carga archivos `.json` personalizados desde esa ubicación:

| Plataforma | Directorio de temas |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` o `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` o `%APPDATA%\gitcomet\themes` |

Los temas integrados están incluidos en el binario de GitComet y no se escriben en este directorio, así que es solo tuyo.

Usa **Open custom theme folder** en Global Settings → **Appearance** para encontrarlo desde la aplicación.

## Esquema JSON

Aviso: el formato JSON de los temas puede cambiar, porque la interfaz de GitComet sigue en desarrollo activo.

Cada archivo de tema es un paquete con un nombre de paquete y uno o más temas. El ejemplo siguiente incluye todos los campos admitidos actualmente. Puedes guardarlo directamente como archivo `.json`; los campos opcionales se explican más abajo.

```json
{
  "schema_version": 2,
  "name": "My Theme Pack",
  "author": "Example Author",
  "themes": [
    {
      "key": "my_theme_dark",
      "name": "My Theme Dark",
      "appearance": "dark",
      "graph_fade_opacity": 0.10,
      "colors": {
        "surface": {
          "canvas": "#10131aff",
          "chrome": "#171b24ff",
          "panel": "#171b24ff",
          "raised": "#1d2230ff",
          "input": "#202633ff"
        },
        "foreground": {
          "primary": "#edf1f7ff",
          "secondary": "#9ea7b8ff",
          "disabled": { "hex": "#9ea7b8ff", "alpha": 0.62 },
          "placeholder": "#ffffff59",
          "emphasis": "#ffffffff"
        },
        "stroke": {
          "subtle": "#ffffff14",
          "default": "#2c3445ff",
          "control": "#556176ff"
        },
        "interaction": {
          "hover_overlay": { "hex": "#edf1f7ff", "alpha": 0.07 },
          "pressed_overlay": { "hex": "#edf1f7ff", "alpha": 0.11 },
          "hover_background": "#222839ff",
          "pressed_background": "#3a4560d9",
          "selected_background": "#262c3bff",
          "selected_foreground": "#edf1f7ff",
          "selected_indicator": "#59b7ffff",
          "focus_ring": "#59b7ffff",
          "focus_background": { "hex": "#59b7ffff", "alpha": 0.16 }
        },
        "accent": {
          "foreground": "#59b7ffff",
          "solid": "#59b7ffff",
          "on_solid": "#08111cff",
          "subtle_background": "#183246ff"
        },
        "status": {
          "info": { "foreground": "#59b7ffff", "background": "#183246ff", "border": "#387ba7ff" },
          "success": { "foreground": "#9edb63ff", "background": "#20351fff", "border": "#59823fff" },
          "warning": { "foreground": "#ffc06aff", "background": "#3b2d1bff", "border": "#98713eff" },
          "danger": { "foreground": "#f16b73ff", "background": "#3b1d24ff", "border": "#95434aff" }
        },
        "editor": {
          "background": "#10131aff",
          "foreground": "#edf1f7ff",
          "gutter_background": "#10131aff",
          "line_number": "#9ea7b8ff",
          "cursor": "#edf1f7c7",
          "selection_background": "#59b7ff47",
          "search_match_background": "#3b2d1bff",
          "search_match_foreground": "#ffc06aff",
          "bracket_match_background": "#ffffff26",
          "occurrence_highlight_background": "#59b7ff26",
          "indent_guide": "#ffffff14"
        },
        "diff": {
          "added": { "foreground": "#b9f2c0ff", "background": "#163322ff", "word_background": "#b9f2c038", "focused_background": "#b9f2c033" },
          "removed": { "foreground": "#ffc4ccff", "background": "#40171dff", "word_background": "#ffc4cc38", "focused_background": "#ffc4cc33" },
          "modified": { "foreground": "#ffc06aff", "background": "#3b2d1bff", "word_background": "#ffc06a38", "focused_background": "#ffc06a33" }
        },
        "tooltip": { "background": "#0b0e14ff", "foreground": "#f5f7fbff" },
        "scrollbar": {
          "thumb": { "hex": "#9ea7b8ff", "alpha": 0.30 },
          "thumb_hover": { "hex": "#9ea7b8ff", "alpha": 0.42 },
          "thumb_pressed": { "hex": "#9ea7b8ff", "alpha": 0.52 }
        },
        "notice": {
          "background": "#1b2330ff",
          "border": "#39475cff",
          "foreground": "#edf1f7ff",
          "secondary": "#9ea7b8ff"
        },
        "interstitial": {
          "text": "#f6f7fbff",
          "muted": "#a8b1c6ff",
          "primary": {
            "text": "#04172bff",
            "background": "#5ac1feff",
            "background_hover": "#72c7ffff",
            "background_active": "#48b6eeff",
            "border": "#5ac1feff",
            "border_hover": "#72c7ffff",
            "border_active": "#48b6eeff"
          },
          "secondary": {
            "text": "#f6f7fbff",
            "background": "#ffffff26",
            "background_hover": "#ffffff33",
            "background_active": "#ffffff40",
            "border": "#ffffff47",
            "border_hover": "#ffffff66",
            "border_active": "#ffffff80"
          }
        },
        "shadow": "#000000ff",
        "graph_lane_palette": [
          "#ff6b6bff",
          "#ffd166ff",
          "#06d6a0ff",
          "#4dabf7ff"
        ],
        "graph_lane_hues": [
          0.00,
          0.18,
          0.42,
          0.63
        ]
      },
      "syntax": {
        "comment": "#7f8aa1ff",
        "comment_doc": "#91a0b8ff",
        "string": "#ffd27aff",
        "string_escape": "#8ce3b4ff",
        "string_regex": "#ff9b8dff",
        "string_special": "#ffc776ff",
        "keyword": "#7ec5ffff",
        "keyword_control": "#8fd8ffff",
        "preproc": "#71d8ffff",
        "number": "#9edb63ff",
        "boolean": "#b4e07aff",
        "function": "#78c4ffff",
        "function_method": "#87d0ffff",
        "function_special": "#96dbffff",
        "constructor": "#5cd7c7ff",
        "type": "#ffc06aff",
        "type_builtin": "#ffce87ff",
        "type_interface": "#ffd9a3ff",
        "namespace": "#9cc1ffff",
        "variable": "#f3f6fbff",
        "variable_parameter": "#c7d0deff",
        "variable_special": "#70c5ffff",
        "variable_builtin": "#78d8cbff",
        "property": "#66c2ffff",
        "label": "#c1b4ffff",
        "constant": "#9edb63ff",
        "constant_builtin": "#bfe68bff",
        "operator": "#c5ceddff",
        "punctuation": "#b4beceff",
        "punctuation_bracket": "#c2cadaff",
        "punctuation_delimiter": "#a9b4c7ff",
        "punctuation_special": "#8fd8ffff",
        "punctuation_list_marker": "#ff9b8dff",
        "tag": "#ffc06aff",
        "attribute": "#74caffff",
        "markup_heading": "#8fd8ffff",
        "markup_link": "#7ec5ffff",
        "text_literal": "#ffd27aff",
        "diff_plus": "#9edb63ff",
        "diff_minus": "#ff9b8dff",
        "diff_delta": "#7ec5ffff",
        "lifetime": "#80d2ffff"
      },
      "radii": {
        "panel": 12.0,
        "pill": 999.0,
        "row": 8.0,
        "control": 8.0,
        "popover": 10.0,
        "window": 12.0
      }
    }
  ]
}
```

En el uso normal, indica `graph_lane_palette` o `graph_lane_hues`. El ejemplo muestra los dos solo para que todos los campos admitidos estén a la vista en un mismo lugar.

Un archivo puede definir varios temas. Las claves de los temas deben ser únicas dentro del archivo.

## Campos obligatorios del tema

Cada entrada de `themes` debe incluir:

| Campo | Tipo | Notas |
| --- | --- | --- |
| `key` | cadena | Identificador interno estable que se usa en los ajustes y al guardar |
| `name` | cadena | Nombre que se muestra en la interfaz |
| `appearance` | cadena | Debe ser `light` o `dark` |
| `colors` | objeto | Definiciones de los colores del tema |
| `radii` | objeto | Valores de radio de las superficies de la interfaz |

La raíz del paquete admite:

| Campo | Tipo | Notas |
| --- | --- | --- |
| `schema_version` | número | Obligatorio. Debe ser `2` |
| `name` | cadena | Obligatorio. Nombre del paquete |
| `author` | cadena | Opcional |
| `themes` | array | Obligatorio. Una o más entradas de tema |

## Degradado del grafo

Cada entrada de tema acepta un número opcional `graph_fade_opacity` de `0` a `1` para el degradado del color de los carriles junto al grafo de commits. Si se omite, se usa el valor predeterminado `0.10`. Con `0`, el grafo tiene un fondo liso; se conservan las líneas del grafo, los puntos de los commits, los colores de los carriles y los bordes de color de los commits. Un valor fuera de ese intervalo hace que se rechace el tema, y Global Settings → **Appearance** indica el motivo.

La opacidad solo se aplica mientras Global Settings → **Git log** → **Show graph gradient** está activado. Al desactivar ese ajuste se quita el degradado de todos los temas, también de los temas propios de los espacios de trabajo. El valor es independiente de `colors.shadow`.

## Esquema de colores

La versión 2 del esquema agrupa los colores por su significado. Define todos los grupos y campos siguientes: si falta un color en tu archivo, se toma del tema incluido que corresponde a tu `appearance` (`gitcomet_dark` o `gitcomet_light`). Así los archivos antiguos se siguen cargando cuando se añaden colores, pero el color omitido no queda bajo tu control. Un nombre mal escrito sigue siendo un error: el archivo se rechaza en lugar de aplicarse a medias.

- `surface`: `canvas`, `chrome`, `panel`, `raised`, `input`
- `foreground`: `primary`, `secondary`, `disabled`, `placeholder`, `emphasis`
- `stroke`: `subtle`, `default`, `control`
- `interaction`: `hover_overlay`, `pressed_overlay`, `hover_background`, `pressed_background`, `selected_background`, `selected_foreground`, `selected_indicator`, `focus_ring`, `focus_background`
- `accent`: `foreground`, `solid`, `on_solid`, `subtle_background`
- `status`: `info`, `success`, `warning`, `danger`; cada uno contiene `foreground`, `background` y `border`
- `editor`: `background`, `foreground`, `gutter_background`, `line_number`, `cursor`, `selection_background`, `search_match_background`, `search_match_foreground`, `bracket_match_background`, `occurrence_highlight_background`, `indent_guide`
- `diff`: `added`, `removed`, `modified`; cada uno contiene `foreground`, `background`, `word_background` y `focused_background`
- `tooltip`: `background`, `foreground`
- `scrollbar`: `thumb`, `thumb_hover`, `thumb_pressed` (se acepta por compatibilidad; al arrastrar, la barra usa `accent.foreground`)
- `notice`: `background`, `border`, `foreground`, `secondary`, para los avisos integrados como «File changed on disk»
- `interstitial`: `text`, `muted` y los colores de los botones `primary` y `secondary` (`text`, `background`, `background_hover`, `background_active`, `border`, `border_hover`, `border_active`), para las pantallas de carga, de Home y de Git no disponible
- `shadow`
- `graph_lane_palette` y `graph_lane_hues` son opcionales

`surface.canvas` es la zona central del contenido. `surface.chrome` es la franja que la rodea: título, acciones, cuerpo de la barra lateral y estado. El encabezado de la barra lateral usa el mismo color que la barra de herramientas del diff: `surface.canvas` en los temas oscuros y `surface.raised` en los claros. Los contornos necesarios de campos y botones deben usar `stroke.control`; `stroke.subtle` es para separadores decorativos.

### Formato de los valores de color

La mayoría de los campos de color aceptan una de estas formas:

- una cadena RGBA hexadecimal, como `#0d1016ff`
- un objeto con `hex` y `alpha`, por ejemplo `{ "hex": "#5ac1feff", "alpha": 0.60 }`

Usa `graph_lane_palette` para una lista explícita de colores, o `graph_lane_hues` para una lista de matices que GitComet convierte automáticamente en colores de los carriles del grafo.

Los colores de sintaxis, los carriles del grafo y los campos opcionales de radio tienen sus propios valores alternativos: si se omiten `graph_lane_palette` y `graph_lane_hues`, los colores de los carriles se generan para tu `appearance` en lugar de copiarse del tema incluido. Los demás colores semánticos de la interfaz se toman del tema incluido para tu `appearance`. Aun así, escríbelos todos: un componente nunca deduce un color de estado, editor, selección o control a partir de otro sin relación, así que uno omitido es un color del tema incluido dentro de tu tema, no un tono derivado de él.

`editor.occurrence_highlight_background` colorea las demás apariciones de un nombre en el que se ha hecho clic. Es independiente de los resultados de búsqueda y de la correspondencia de paréntesis. Los paquetes personalizados antiguos pueden omitirlo y heredar el color incluido para su apariencia, como los demás colores semánticos de la interfaz.

## Esquema de sintaxis

El objeto `syntax` es opcional. Las claves admitidas son:

`comment`, `comment_doc`, `string`, `string_escape`, `string_regex`, `string_special`, `keyword`, `keyword_control`, `preproc`, `number`, `boolean`, `function`, `function_method`, `function_special`, `constructor`, `type`, `type_builtin`, `type_interface`, `namespace`, `variable`, `variable_parameter`, `variable_special`, `variable_builtin`, `property`, `label`, `constant`, `constant_builtin`, `operator`, `punctuation`, `punctuation_bracket`, `punctuation_delimiter`, `punctuation_special`, `punctuation_list_marker`, `tag`, `attribute`, `markup_heading`, `markup_link`, `text_literal`, `diff_plus`, `diff_minus`, `diff_delta`, `lifetime`

En JSON, usa `type` para el color principal de los nombres de tipos.

## Esquema de radios

El objeto `radii` es obligatorio y debe incluir:

- `panel`: tarjetas y paneles
- `pill`: distintivos y etiquetas redondeados
- `row`: filas de listas

También puede incluir (si se omiten, se usan los valores predeterminados integrados):

- `control`: botones, campos y pestañas (valor predeterminado: `8.0`)
- `popover`: menús, paneles emergentes y cuadros de diálogo (valor predeterminado: `10.0`)
- `window`: el marco de la ventana con decoraciones del lado del cliente (valor predeterminado: `12.0`)

Estos valores son numéricos y controlan el radio de las esquinas de los elementos principales de la interfaz.

## Migrar desde el formato anterior

Los archivos de temas anteriores a la versión 2 del esquema usaban un único objeto `colors` plano (`window_bg`, `text_muted`, `diff_add_bg`, etc.). Esos archivos ya no se cargan. Cambiaron dos cosas:

1. **Ahora `schema_version` es obligatorio.** Sin él, GitComet muestra `missing schema_version; expected 2` y omite el archivo. Esta comprobación se ejecuta antes que ninguna otra, así que es el primer error que verás, aunque el resto del archivo también necesite cambios.
2. **Los colores pasaron a grupos semánticos.** Más que cambiar de nombre, cada color plano se sustituyó por otro más específico, y varios se convirtieron en objetos.

Los equivalentes más cercanos en la versión 2:

| Color en la versión 1 | Ubicación en la versión 2 |
| --- | --- |
| `window_bg` | `surface.canvas` |
| `surface_bg` | `surface.chrome` y `surface.panel` |
| `surface_bg_elevated` | `surface.raised` |
| `active_section` | `interaction.selected_background` |
| `border` | `stroke.default` |
| `hover` | `interaction.hover_background` |
| `active` | `interaction.pressed_background` |
| `focus_ring` | `interaction.focus_ring` |
| `focus_ring_bg` | `interaction.focus_background` |
| `text` | `foreground.primary` |
| `text_muted` | `foreground.secondary` |
| `input_placeholder` | `foreground.placeholder` |
| `emphasis_text` | `foreground.emphasis` |
| `accent` | `accent.foreground` y `accent.solid` |
| `accent_text` | `accent.on_solid` |
| `danger`, `warning`, `success` | `status.danger`, `status.warning`, `status.success`; ahora cada uno es un objeto con `foreground`, `background` y `border` |
| `diff_add_bg`, `diff_add_text` | `diff.added.background`, `diff.added.foreground` |
| `diff_remove_bg`, `diff_remove_text` | `diff.removed.background`, `diff.removed.foreground` |
| `tooltip_bg`, `tooltip_text` | `tooltip.background`, `tooltip.foreground` |
| `scrollbar_thumb` | `scrollbar.thumb` |
| `scrollbar_thumb_hover` | `scrollbar.thumb_hover` |
| `scrollbar_thumb_active` | `scrollbar.thumb_pressed` |

Los grupos y colores sin ningún equivalente en la versión 1 (`editor`, `diff.modified`, `status.info`, `stroke.subtle`, `stroke.control`, `interaction.hover_overlay`, `interaction.pressed_overlay`, `interaction.selected_foreground`, `interaction.selected_indicator`, `accent.subtle_background` y `shadow`) hay que elegirlos, no se pueden convertir. Hasta entonces, se toman del tema incluido para tu `appearance`.

## Sustituciones y validación

- Los temas de sistema integrados permanecen en el binario de GitComet y no se cargan del directorio de temas personalizados.
- GitComet carga archivos `.json` personalizados del directorio de temas, pero ignora aquellos cuyo nombre base coincide con el de un tema de sistema incluido, como `gitcomet.json`, `github.json`, `nord.json` o `catppuccin.json`. Cambia el nombre de un archivo personalizado que coincida para poder cargarlo.
- Los temas personalizados pueden añadir claves de tema nuevas, pero no pueden sustituir las claves de los temas de sistema integrados. Se ignora cualquier entrada de tema en tiempo de ejecución que reutilice una clave integrada.
- Un archivo que no se puede leer o analizar se ignora y se notifica con su ruta y su motivo. Global Settings → **Appearance** enumera estos problemas, incluidos los nombres de archivo reservados y las claves de tema que coinciden con las de los temas integrados.
- GitComet valida la estructura y los tipos de los temas personalizados, pero no mide, advierte, rechaza ni modifica sus colores en función del contraste.
- GitComet no ofrece por ahora un archivo JSON Schema independiente y legible por máquina; la referencia es la [implementación de los temas](https://github.com/Auto-Explore/GitComet/blob/main/crates/gitcomet-ui-kit/src/theme.rs).

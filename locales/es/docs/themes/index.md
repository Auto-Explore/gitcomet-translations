---
title: "Temas"
description: "Elige un tema de GitComet y descubre dónde se guardan los archivos de temas."
section: Themes
sectionTitle: "Temas"
sectionOrder: 6
order: 1
origin: ai
---

GitComet admite temas integrados y temas personalizados que aporta cada usuario.

Los temas integrados están incluidos en el binario de GitComet. Los temas personalizados son archivos de paquete JSON que colocas en tu directorio de temas de usuario.

## Elegir un tema

1. Abre la ventana Global Settings con `Cmd+,` en macOS o `Ctrl+,` en Windows y Linux.
2. Abre **Appearance** y elige un tema.
3. Elige `Automatic` para seguir la apariencia clara u oscura actual de la ventana, o cualquier tema por su nombre para mantenerlo sea cual sea la apariencia.

El cambio se aplica en cuanto eliges un tema.

Para dar a un espacio de trabajo su propio tema, abre Global Settings → **Workspaces**, selecciona el espacio de trabajo y elige su tema propio. Los demás espacios de trabajo siguen usando su propia elección o el tema global.

## Temas integrados actuales

| Familia | Oscuro | Claro |
| --- | --- | --- |
| GitComet | GitComet Dark, Amber Dark | GitComet Light, Sunset Veil |
| Grove | Grove Dark | Grove Light |
| Ocean | Ocean Dark | Ocean Light |
| Ember | Ember Dark | Ember Light |
| Iris | Iris Dark | Iris Light |
| Rose | Rose Dark | Rose Light |
| Tokyo Night | Tokyo Night, Tokyo Night Storm | Tokyo Night Light |
| GitHub | GitHub Dark | GitHub Light |
| One Dark Pro | One Dark Pro | — |
| Solarized | Solarized Dark | Solarized Light |
| Gruvbox | Gruvbox Dark | Gruvbox Light |
| Nord | Nord | — |
| Monokai | Monokai | — |
| Catppuccin | Catppuccin Frappé, Catppuccin Mocha | Catppuccin Latte |
| Night Owl | Night Owl | Night Owl Light |
| Eldritch | Eldritch Cthulhu, Eldritch Abyss | Eldritch Dusk |

**Automatic** cambia entre GitComet Light y GitComet Dark según la apariencia del sistema.

Estos temas se definen en los [recursos de temas](https://github.com/Auto-Explore/GitComet/tree/main/crates/gitcomet-ui-kit/assets/themes) de la aplicación y se compilan en el binario.

## Degradado del grafo del registro de Git

Global Settings → **Git log** → **Show graph gradient** controla el degradado del color de los carriles junto al grafo de commits. Está activado de forma predeterminada; al desactivarlo se conservan las líneas del grafo, los colores de los carriles y los bordes de color de los commits. El degradado sigue el tema de cada ventana; quienes crean temas pueden ajustarlo o desactivarlo con [`graph_fade_opacity`](/themes/custom-themes/#graph-gradient).

## Fuentes, densidad y zoom

Global Settings → **Appearance** te permite elegir la densidad **Compact**, **Comfortable** o **Spacious** y tamaños distintos para el texto de la interfaz, el texto del editor y el Markdown mostrado. La densidad cambia el espaciado, no el tamaño de la fuente.

Cambia el zoom con `Cmd++`, `Cmd+-` y `Cmd+0` en macOS, o con `Ctrl++`, `Ctrl+-` y `Ctrl+0` en Windows/Linux. El zoom se aplica a la ventana actual. Global Settings → **Appearance** → **Interface** → **Default UI scale** define la escala inicial de las ventanas nuevas y el valor que usa Reset Zoom.

## Dónde se guardan los archivos de temas

Coloca los archivos `.json` de temas personalizados en tu directorio de temas de usuario. Global Settings → **Appearance** incluye **Open custom theme folder** para abrirlo directamente.

| Plataforma | Directorio de temas |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` o `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` o `%APPDATA%\gitcomet\themes` |

Los temas integrados no se escriben aquí, porque están dentro del binario, así que este directorio contiene solo los temas que añades. GitComet también ignora los archivos cuyo nombre coincide con un tema incluido, como `gitcomet.json`, `github.json`, `nord.json`, `catppuccin.json` o `eldritch.json`. Las claves de los temas personalizados también deben ser distintas de las integradas. Global Settings → **Appearance** enumera los archivos y temas omitidos con sus motivos.

Para ver el formato JSON admitido y la lista de campos, consulta [Temas personalizados](/themes/custom-themes/). Los archivos de temas deben declarar `"schema_version": 2`; un archivo sin esa declaración se omite.

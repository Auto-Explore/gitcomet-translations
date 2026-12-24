---
title: Themes
description: Choose a GitComet theme and find where theme files are stored.
section: Themes
sectionTitle: Themes
sectionOrder: 6
order: 1
---

GitComet supports built-in themes and user-provided custom themes.

Built-in themes are embedded in the GitComet binary. Custom themes are JSON bundle
files you place in your per-user themes directory.

## Choose A Theme

1. Open the Global Settings window with `Cmd+,` on macOS or `Ctrl+,` on Windows and Linux.
2. Open **Appearance** and choose a theme.
3. Choose `Automatic` to follow your current light or dark window appearance, or
   pick any theme by name to keep it regardless of appearance.

The change applies immediately after you choose a theme.

To give a workspace its own theme, open Global Settings → **Workspaces**, select the workspace, and choose its theme override. Other workspaces continue to use their own selection or the global theme.

## Current Built-In Themes

| Family | Dark | Light |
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

**Automatic** switches between GitComet Light and GitComet Dark with your system appearance.

These themes are defined in the app's [theme assets](https://github.com/Auto-Explore/GitComet/tree/main/crates/gitcomet-ui-kit/assets/themes) and compiled into the binary.

## Git Log Graph Gradient

Global Settings → **Git log** → **Show graph gradient** controls the lane-colored fade beside the commit graph. It is on by default, and turning it off keeps the graph lines, lane colors and commit color borders. The gradient follows each window's theme; theme authors can adjust or disable it with [`graph_fade_opacity`](/themes/custom-themes/#graph-gradient).

## Fonts, Density And Zoom

Global Settings → **Appearance** lets you choose **Compact**, **Comfortable** or **Spacious** density and separate sizes for interface text, editor text and rendered Markdown. Density changes spacing; it does not change font size.

Zoom with `Cmd++`, `Cmd+-` and `Cmd+0` on macOS, or `Ctrl++`, `Ctrl+-` and `Ctrl+0` on Windows/Linux. Zoom applies to the current window. Global Settings → **Appearance** → **Interface** → **Default UI scale** sets the starting scale for new windows and the value used by Reset Zoom.

## Where Theme Files Live

Place custom theme `.json` files in your per-user themes directory. Global Settings → **Appearance** includes **Open custom theme folder** to open it directly.

| Platform | Themes directory |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` or `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` or `%APPDATA%\gitcomet\themes` |

Built-in themes are not written here — they live inside the binary — so this
directory contains only the themes you add. GitComet also ignores any file whose
name matches a bundled theme, such as `gitcomet.json`, `github.json`, `nord.json`, `catppuccin.json` or `eldritch.json`. Custom theme keys must also differ from built-in keys. Global Settings → **Appearance** lists skipped files and themes with their reasons.

For the supported JSON format and field list, see [Custom Themes](/themes/custom-themes/).
Theme files must declare `"schema_version": 2`; a file without it is skipped.

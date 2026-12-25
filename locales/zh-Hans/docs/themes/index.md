---
title: "主题"
description: "选择 GitComet 主题，并了解主题文件的存放位置。"
section: Themes
sectionTitle: "主题"
sectionOrder: 6
order: 1
origin: ai
---

GitComet 支持内置主题和用户提供的自定义主题。

内置主题嵌入在 GitComet 的二进制文件中。自定义主题是你放入个人主题目录的 JSON 主题包文件。

## 选择主题

1. 在 macOS 上按 `Cmd+,`，或在 Windows 和 Linux 上按 `Ctrl+,`，打开 Global Settings 窗口。
2. 打开 **Appearance** 并选择一个主题。
3. 选择 `Automatic` 可跟随当前的浅色或深色窗口外观；也可以按名称选择任意主题，使其不随外观变化。

选择主题后，更改会立即生效。

要为某个工作空间设置单独的主题，请打开 Global Settings → **Workspaces**，选择该工作空间，然后选择它的主题覆盖。其他工作空间继续使用各自的选择或全局主题。

## 当前的内置主题

| 系列 | 深色 | 浅色 |
| --- | --- | --- |
| GitComet | GitComet Dark、Amber Dark | GitComet Light、Sunset Veil |
| Grove | Grove Dark | Grove Light |
| Ocean | Ocean Dark | Ocean Light |
| Ember | Ember Dark | Ember Light |
| Iris | Iris Dark | Iris Light |
| Rose | Rose Dark | Rose Light |
| Tokyo Night | Tokyo Night、Tokyo Night Storm | Tokyo Night Light |
| GitHub | GitHub Dark | GitHub Light |
| One Dark Pro | One Dark Pro | — |
| Solarized | Solarized Dark | Solarized Light |
| Gruvbox | Gruvbox Dark | Gruvbox Light |
| Nord | Nord | — |
| Monokai | Monokai | — |
| Catppuccin | Catppuccin Frappé、Catppuccin Mocha | Catppuccin Latte |
| Night Owl | Night Owl | Night Owl Light |
| Eldritch | Eldritch Cthulhu、Eldritch Abyss | Eldritch Dusk |

**Automatic** 会随系统外观在 GitComet Light 和 GitComet Dark 之间切换。

这些主题在应用的[主题资源](https://github.com/Auto-Explore/GitComet/tree/main/crates/gitcomet-ui-kit/assets/themes)中定义，并编译到二进制文件中。

## Git 日志图的渐变

Global Settings → **Git log** → **Show graph gradient** 控制提交图旁边按泳道着色的渐变。它默认开启；关闭后，图中的线条、泳道颜色和提交的彩色边框会保留。渐变会跟随每个窗口的主题；主题作者可以用 [`graph_fade_opacity`](/themes/custom-themes/#graph-gradient) 调整或关闭它。

## 字体、密度和缩放

在 Global Settings → **Appearance** 中，可以选择 **Compact**、**Comfortable** 或 **Spacious** 密度，并分别设置界面文本、编辑器文本和渲染后 Markdown 的字号。密度改变的是间距，不改变字号。

在 macOS 上使用 `Cmd++`、`Cmd+-` 和 `Cmd+0` 缩放，在 Windows/Linux 上使用 `Ctrl++`、`Ctrl+-` 和 `Ctrl+0`。缩放只作用于当前窗口。Global Settings → **Appearance** → **Interface** → **Default UI scale** 设置新窗口的初始比例，也是 Reset Zoom 使用的值。

## 主题文件的存放位置

将自定义主题的 `.json` 文件放入个人主题目录。Global Settings → **Appearance** 中的 **Open custom theme folder** 可直接打开该目录。

| 平台 | 主题目录 |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` 或 `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` 或 `%APPDATA%\gitcomet\themes` |

内置主题位于二进制文件内，不会写入这里，因此该目录只包含你添加的主题。GitComet 还会忽略名称与内置主题相同的文件，例如 `gitcomet.json`、`github.json`、`nord.json`、`catppuccin.json` 或 `eldritch.json`。自定义主题的键也必须与内置主题的键不同。Global Settings → **Appearance** 会列出被跳过的文件和主题及其原因。

有关支持的 JSON 格式和字段列表，请参阅[自定义主题](/themes/custom-themes/)。主题文件必须声明 `"schema_version": 2`；没有该声明的文件会被跳过。

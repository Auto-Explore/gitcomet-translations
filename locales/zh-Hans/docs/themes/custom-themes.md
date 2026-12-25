---
title: "自定义主题"
description: "了解 GitComet 自定义主题的 JSON 格式、支持的字段和文件位置。创建配色方案、加载主题包，并迁移到架构版本 2。"
section: Themes
sectionTitle: "主题"
sectionOrder: 6
order: 5
origin: ai
---

GitComet 从你的个人主题目录中的 JSON 主题包文件加载自定义主题。

主题文件使用**架构版本 2**。没有 `schema_version` 的文件会被直接拒绝；如果你在该架构推出之前编写过主题，请参阅[从旧格式迁移](#migrating-from-the-older-format)。

## 主题文件的位置

GitComet 在启动时创建用户主题目录，并且只从该位置加载自定义的 `.json` 文件：

| 平台 | 主题目录 |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` 或 `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` 或 `%APPDATA%\gitcomet\themes` |

内置主题嵌入在 GitComet 的二进制文件中，不会写入该目录，因此这个目录完全归你使用。

使用 Global Settings → **Appearance** 下的 **Open custom theme folder**，可从应用中找到它。

## JSON 架构

免责声明：GitComet 的界面仍在积极开发中，因此主题的 JSON 格式可能会变化。

每个主题文件都是一个主题包，包含包名称和一个或多个主题。下面的示例包含当前支持的所有字段。你可以直接将此示例保存为 `.json` 文件；可选字段在下文说明。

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

正常使用时，提供 `graph_lane_palette` 或 `graph_lane_hues` 其中之一即可。示例同时列出两者，只是为了在一处展示所有支持的字段。

一个文件可以定义多个主题。主题键在文件内必须唯一。

## 必需的主题字段

`themes` 中的每个条目都必须包含：

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| `key` | 字符串 | 用于设置和持久保存的稳定内部标识符 |
| `name` | 字符串 | 界面中显示给用户的名称 |
| `appearance` | 字符串 | 必须是 `light` 或 `dark` |
| `colors` | 对象 | 主题的颜色定义 |
| `radii` | 对象 | 界面表面的圆角半径 |

主题包的根级支持：

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| `schema_version` | 数字 | 必需。必须为 `2` |
| `name` | 字符串 | 必需。主题包的名称 |
| `author` | 字符串 | 可选 |
| `themes` | 数组 | 必需。一个或多个主题条目 |

## 图的渐变

每个主题条目都可以包含可选的 `graph_fade_opacity` 数字，取值从 `0` 到 `1`，用于提交图旁边按泳道着色的渐变。省略时使用默认值 `0.10`。设为 `0` 时，图的背景为纯色；线条、提交圆点、泳道颜色和提交的彩色边框仍会保留。超出该范围的值会使主题被拒绝，原因会列在 Global Settings → **Appearance** 中。

只有当 Global Settings → **Git log** → **Show graph gradient** 开启时，不透明度才起作用。关闭该设置会移除所有主题的渐变，包括工作空间的主题覆盖。该值与 `colors.shadow` 无关。

## 颜色架构

架构版本 2 按语义对颜色分组。请定义下面的每个分组和字段：文件中省略的颜色项会回退到与你的 `appearance` 对应的内置主题（`gitcomet_dark` 或 `gitcomet_light`）。这样，在新增颜色项后旧文件仍可加载，但也意味着省略的颜色项不受你控制。拼写错误的颜色项仍然是错误：文件会被拒绝，而不是只应用一部分。

- `surface`: `canvas`, `chrome`, `panel`, `raised`, `input`
- `foreground`: `primary`, `secondary`, `disabled`, `placeholder`, `emphasis`
- `stroke`: `subtle`, `default`, `control`
- `interaction`: `hover_overlay`, `pressed_overlay`, `hover_background`, `pressed_background`, `selected_background`, `selected_foreground`, `selected_indicator`, `focus_ring`, `focus_background`
- `accent`: `foreground`, `solid`, `on_solid`, `subtle_background`
- `status`：`info`、`success`、`warning`、`danger`；每项都包含 `foreground`、`background` 和 `border`
- `editor`: `background`, `foreground`, `gutter_background`, `line_number`, `cursor`, `selection_background`, `search_match_background`, `search_match_foreground`, `bracket_match_background`, `occurrence_highlight_background`, `indent_guide`
- `diff`：`added`、`removed`、`modified`；每项都包含 `foreground`、`background`、`word_background` 和 `focused_background`
- `tooltip`: `background`, `foreground`
- `scrollbar`：`thumb`、`thumb_hover`、`thumb_pressed`（为兼容而接受；拖动中的滑块使用 `accent.foreground`）
- `notice`：`background`、`border`、`foreground`、`secondary`，用于内嵌通知，例如“File changed on disk”
- `interstitial`：`text`、`muted`，以及 `primary` 和 `secondary` 按钮颜色（`text`、`background`、`background_hover`、`background_active`、`border`、`border_hover`、`border_active`），用于加载、Home 和 Git 不可用的界面
- `shadow`
- `graph_lane_palette` 和 `graph_lane_hues` 是可选的

`surface.canvas` 是中央的内容区域。`surface.chrome` 是周围的标题栏、操作栏、侧边栏主体和状态栏。侧边栏标题与差异工具栏使用相同的颜色：深色主题中为 `surface.canvas`，浅色主题中为 `surface.raised`。必要的输入框和按钮轮廓应使用 `stroke.control`；`stroke.subtle` 用于装饰性分隔线。

### 颜色值的格式

大多数颜色字段接受以下任一形式：

- 十六进制 RGBA 字符串，例如 `#0d1016ff`
- 包含 `hex` 和 `alpha` 的对象，例如 `{ "hex": "#5ac1feff", "alpha": 0.60 }`

使用 `graph_lane_palette` 可直接指定颜色列表；使用 `graph_lane_hues` 可指定色相值列表，GitComet 会自动将其转换为图的泳道颜色。

语法颜色、图的泳道和可选的半径字段有各自的回退方式：省略 `graph_lane_palette` 和 `graph_lane_hues` 时，会根据你的 `appearance` 生成泳道颜色，而不是复制内置主题的颜色。其他所有语义界面颜色都会回退到与你的 `appearance` 对应的内置主题。不过仍请把它们全部写出：组件绝不会从无关的颜色项推断状态、编辑器、选中或控件的颜色，因此省略的颜色在你的主题中就是一个内置颜色，而不是由你的主题衍生的色调。

`editor.occurrence_highlight_background` 为所点击名称的其他出现位置着色。它与搜索匹配和括号匹配分开。较早的自定义主题包可以省略它，并像其他语义界面颜色一样，继承其外观对应的内置颜色。

## 语法架构

`syntax` 对象是可选的。支持的键为：

`comment`, `comment_doc`, `string`, `string_escape`, `string_regex`, `string_special`, `keyword`, `keyword_control`, `preproc`, `number`, `boolean`, `function`, `function_method`, `function_special`, `constructor`, `type`, `type_builtin`, `type_interface`, `namespace`, `variable`, `variable_parameter`, `variable_special`, `variable_builtin`, `property`, `label`, `constant`, `constant_builtin`, `operator`, `punctuation`, `punctuation_bracket`, `punctuation_delimiter`, `punctuation_special`, `punctuation_list_marker`, `tag`, `attribute`, `markup_heading`, `markup_link`, `text_literal`, `diff_plus`, `diff_minus`, `diff_delta`, `lifetime`

主要类型名称的颜色在 JSON 中使用 `type`。

## 圆角半径架构

`radii` 对象是必需的，并且必须包含：

- `panel`：卡片和面板
- `pill`：圆形徽标和标签
- `row`：列表行

还可以包含（省略时回退到内置默认值）：

- `control`：按钮、输入框和标签页（默认 `8.0`）
- `popover`：菜单、弹出框和对话框（默认 `10.0`）
- `window`：使用客户端窗口装饰时的窗口边框（默认 `12.0`）

这些值是数字，控制主要界面元素的圆角半径。

## 从旧格式迁移

在架构版本 2 之前编写的主题文件使用单层的 `colors` 对象（`window_bg`、`text_muted`、`diff_add_bg` 等）。这些文件不再能加载。有两处变化：

1. **现在必须提供 `schema_version`。**没有它，GitComet 会报告 `missing schema_version; expected 2` 并跳过该文件。这项检查最先执行，因此即使文件的其余部分也需要更新，你首先看到的也会是这个错误。
2. **颜色移到了按语义划分的分组中。**单层的颜色项与其说是重命名，不如说是被更具体的颜色项取代，其中有几个变成了对象。

版本 2 中最接近的对应项：

| 版本 1 的颜色项 | 版本 2 的位置 |
| --- | --- |
| `window_bg` | `surface.canvas` |
| `surface_bg` | `surface.chrome` 和 `surface.panel` |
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
| `accent` | `accent.foreground` 和 `accent.solid` |
| `accent_text` | `accent.on_solid` |
| `danger`, `warning`, `success` | `status.danger`、`status.warning`、`status.success`；现在每个都是包含 `foreground`、`background` 和 `border` 的对象 |
| `diff_add_bg`, `diff_add_text` | `diff.added.background`, `diff.added.foreground` |
| `diff_remove_bg`, `diff_remove_text` | `diff.removed.background`, `diff.removed.foreground` |
| `tooltip_bg`, `tooltip_text` | `tooltip.background`, `tooltip.foreground` |
| `scrollbar_thumb` | `scrollbar.thumb` |
| `scrollbar_thumb_hover` | `scrollbar.thumb_hover` |
| `scrollbar_thumb_active` | `scrollbar.thumb_pressed` |

在版本 1 中完全没有对应项的分组和颜色项（`editor`、`diff.modified`、`status.info`、`stroke.subtle`、`stroke.control`、`interaction.hover_overlay`、`interaction.pressed_overlay`、`interaction.selected_foreground`、`interaction.selected_indicator`、`accent.subtle_background` 和 `shadow`）需要自行选定，而不能转换。在你选定之前，它们来自与你的 `appearance` 对应的内置主题。

## 覆盖与验证行为

- 内置系统主题始终嵌入在 GitComet 的二进制文件中，不会从自定义主题目录加载。
- GitComet 会从主题目录加载自定义的 `.json` 文件，但会忽略基本名称与内置系统主题文件相同的文件，例如 `gitcomet.json`、`github.json`、`nord.json` 或 `catppuccin.json`。要加载有冲突的自定义文件，请将其重命名。
- 自定义主题可以添加新的主题键，但不能覆盖内置系统主题的键。任何重复使用内置键的运行时主题条目都会被忽略。
- 无法读取或解析的文件会被忽略，并报告其路径和原因。Global Settings → **Appearance** 会列出这些问题，包括保留的文件名和与内置主题冲突的主题键。
- GitComet 会验证自定义主题的结构和类型，但不会根据对比度来测量、警告、拒绝或更改其颜色。
- GitComet 目前没有提供单独的机器可读 JSON Schema 文件；以[主题实现](https://github.com/Auto-Explore/GitComet/blob/main/crates/gitcomet-ui-kit/src/theme.rs)为准。

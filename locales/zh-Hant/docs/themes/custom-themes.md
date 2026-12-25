---
title: "自訂主題"
description: "了解 GitComet 自訂主題的 JSON 格式、支援的欄位和檔案位置。建立配色方案、載入主題套件，並移轉到結構描述版本 2。"
section: Themes
sectionTitle: "主題"
sectionOrder: 6
order: 5
origin: ai
---

GitComet 從你的個人主題目錄中的 JSON 主題套件檔案載入自訂主題。

主題檔案使用**結構描述版本 2**。沒有 `schema_version` 的檔案會被直接拒絕；如果你在該結構描述推出之前編寫過主題，請參閱[從舊格式移轉](#migrating-from-the-older-format)。

## 主題檔案的位置

GitComet 在啟動時建立使用者主題目錄，並且只從該位置載入自訂的 `.json` 檔案：

| 平台 | 主題目錄 |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` 或 `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` 或 `%APPDATA%\gitcomet\themes` |

內建主題內嵌在 GitComet 的二進位檔案中，不會寫入該目錄，因此這個目錄完全歸你使用。

使用 Global Settings → **Appearance** 下的 **Open custom theme folder**，可從應用程式中找到它。

## JSON 結構描述

免責聲明：GitComet 的介面仍在積極開發中，因此主題的 JSON 格式可能會變動。

每個主題檔案都是一個主題套件，包含套件名稱和一個或多個主題。下面的範例包含目前支援的所有欄位。你可以直接將此範例儲存為 `.json` 檔案；選用欄位在下文說明。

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

正常使用時，提供 `graph_lane_palette` 或 `graph_lane_hues` 其中之一即可。範例同時列出兩者，只是為了在一處展示所有支援的欄位。

一個檔案可以定義多個主題。主題鍵在檔案內必須唯一。

## 必要的主題欄位

`themes` 中的每個項目都必須包含：

| 欄位 | 類型 | 說明 |
| --- | --- | --- |
| `key` | 字串 | 用於設定和持久儲存的穩定內部識別碼 |
| `name` | 字串 | 介面中顯示給使用者的名稱 |
| `appearance` | 字串 | 必須是 `light` 或 `dark` |
| `colors` | 物件 | 主題的顏色定義 |
| `radii` | 物件 | 介面表面的圓角半徑 |

主題套件的根層級支援：

| 欄位 | 類型 | 說明 |
| --- | --- | --- |
| `schema_version` | 數字 | 必要。必須為 `2` |
| `name` | 字串 | 必要。主題套件的名稱 |
| `author` | 字串 | 選用 |
| `themes` | 陣列 | 必要。一個或多個主題項目 |

## 圖的漸層

每個主題項目都可以包含選用的 `graph_fade_opacity` 數字，值從 `0` 到 `1`，用於提交圖旁邊按線道著色的漸層。省略時使用預設值 `0.10`。設為 `0` 時，圖的背景為純色；線條、提交圓點、線道顏色和提交的彩色邊框仍會保留。超出該範圍的值會使主題被拒絕，原因會列在 Global Settings → **Appearance** 中。

只有當 Global Settings → **Git log** → **Show graph gradient** 開啟時，不透明度才起作用。關閉該設定會移除所有主題的漸層，包括工作空間的主題覆寫。該值與 `colors.shadow` 無關。

## 顏色結構描述

結構描述版本 2 按語意對顏色分組。請定義下面的每個群組和欄位：檔案中省略的顏色項目會退回到與你的 `appearance` 對應的內建主題（`gitcomet_dark` 或 `gitcomet_light`）。這樣，在新增顏色項目後舊檔案仍可載入，但也意味著省略的顏色項目不受你控制。拼寫錯誤的顏色項目仍然是錯誤：檔案會被拒絕，而不是只套用一部分。

- `surface`: `canvas`, `chrome`, `panel`, `raised`, `input`
- `foreground`: `primary`, `secondary`, `disabled`, `placeholder`, `emphasis`
- `stroke`: `subtle`, `default`, `control`
- `interaction`: `hover_overlay`, `pressed_overlay`, `hover_background`, `pressed_background`, `selected_background`, `selected_foreground`, `selected_indicator`, `focus_ring`, `focus_background`
- `accent`: `foreground`, `solid`, `on_solid`, `subtle_background`
- `status`：`info`、`success`、`warning`、`danger`；每項都包含 `foreground`、`background` 和 `border`
- `editor`: `background`, `foreground`, `gutter_background`, `line_number`, `cursor`, `selection_background`, `search_match_background`, `search_match_foreground`, `bracket_match_background`, `occurrence_highlight_background`, `indent_guide`
- `diff`：`added`、`removed`、`modified`；每項都包含 `foreground`、`background`、`word_background` 和 `focused_background`
- `tooltip`: `background`, `foreground`
- `scrollbar`：`thumb`、`thumb_hover`、`thumb_pressed`（為相容而接受；拖曳中的滑塊使用 `accent.foreground`）
- `notice`：`background`、`border`、`foreground`、`secondary`，用於內嵌通知，例如「File changed on disk」
- `interstitial`：`text`、`muted`，以及 `primary` 和 `secondary` 按鈕顏色（`text`、`background`、`background_hover`、`background_active`、`border`、`border_hover`、`border_active`），用於載入、Home 和 Git 無法使用的畫面
- `shadow`
- `graph_lane_palette` 和 `graph_lane_hues` 是選用的

`surface.canvas` 是中央的內容區域。`surface.chrome` 是周圍的標題列、動作列、側邊欄主體和狀態列。側邊欄標題與差異工具列使用相同的顏色：深色主題中為 `surface.canvas`，淺色主題中為 `surface.raised`。必要的輸入框和按鈕外框應使用 `stroke.control`；`stroke.subtle` 用於裝飾性分隔線。

### 顏色值的格式

大多數顏色欄位接受以下任一形式：

- 十六進位 RGBA 字串，例如 `#0d1016ff`
- 包含 `hex` 和 `alpha` 的物件，例如 `{ "hex": "#5ac1feff", "alpha": 0.60 }`

使用 `graph_lane_palette` 可直接指定顏色清單；使用 `graph_lane_hues` 可指定色相值清單，GitComet 會自動將其轉換為圖的線道顏色。

語法顏色、圖的線道和選用的半徑欄位有各自的退回方式：省略 `graph_lane_palette` 和 `graph_lane_hues` 時，會根據你的 `appearance` 產生線道顏色，而不是複製內建主題的顏色。其他所有語意介面顏色都會退回到與你的 `appearance` 對應的內建主題。不過仍請把它們全部寫出：元件絕不會從無關的顏色項目推斷狀態、編輯器、選取或控制項的顏色，因此省略的顏色在你的主題中就是一個內建顏色，而不是由你的主題衍生的色調。

`editor.occurrence_highlight_background` 為所按名稱的其他出現位置著色。它與搜尋相符項目和括號配對分開。較早的自訂主題套件可以省略它，並像其他語意介面顏色一樣，繼承其外觀對應的內建顏色。

## 語法結構描述

`syntax` 物件是選用的。支援的鍵為：

`comment`, `comment_doc`, `string`, `string_escape`, `string_regex`, `string_special`, `keyword`, `keyword_control`, `preproc`, `number`, `boolean`, `function`, `function_method`, `function_special`, `constructor`, `type`, `type_builtin`, `type_interface`, `namespace`, `variable`, `variable_parameter`, `variable_special`, `variable_builtin`, `property`, `label`, `constant`, `constant_builtin`, `operator`, `punctuation`, `punctuation_bracket`, `punctuation_delimiter`, `punctuation_special`, `punctuation_list_marker`, `tag`, `attribute`, `markup_heading`, `markup_link`, `text_literal`, `diff_plus`, `diff_minus`, `diff_delta`, `lifetime`

主要類型名稱的顏色在 JSON 中使用 `type`。

## 圓角半徑結構描述

`radii` 物件是必要的，並且必須包含：

- `panel`：卡片和面板
- `pill`：圓形徽章和標籤
- `row`：清單列

還可以包含（省略時退回到內建預設值）：

- `control`：按鈕、輸入框和分頁（預設 `8.0`）
- `popover`：選單、彈出框和對話框（預設 `10.0`）
- `window`：使用用戶端視窗裝飾時的視窗邊框（預設 `12.0`）

這些值是數字，控制主要介面元素的圓角半徑。

## 從舊格式移轉

在結構描述版本 2 之前編寫的主題檔案使用單層的 `colors` 物件（`window_bg`、`text_muted`、`diff_add_bg` 等）。這些檔案不再能載入。有兩處變化：

1. **現在必須提供 `schema_version`。**沒有它，GitComet 會回報 `missing schema_version; expected 2` 並略過該檔案。這項檢查最先執行，因此即使檔案的其餘部分也需要更新，你首先看到的也會是這個錯誤。
2. **顏色移到了按語意劃分的群組中。**單層的顏色項目與其說是重新命名，不如說是被更具體的顏色項目取代，其中有幾個變成了物件。

版本 2 中最接近的對應項目：

| 版本 1 的顏色項目 | 版本 2 的位置 |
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
| `danger`, `warning`, `success` | `status.danger`、`status.warning`、`status.success`；現在每個都是包含 `foreground`、`background` 和 `border` 的物件 |
| `diff_add_bg`, `diff_add_text` | `diff.added.background`, `diff.added.foreground` |
| `diff_remove_bg`, `diff_remove_text` | `diff.removed.background`, `diff.removed.foreground` |
| `tooltip_bg`, `tooltip_text` | `tooltip.background`, `tooltip.foreground` |
| `scrollbar_thumb` | `scrollbar.thumb` |
| `scrollbar_thumb_hover` | `scrollbar.thumb_hover` |
| `scrollbar_thumb_active` | `scrollbar.thumb_pressed` |

在版本 1 中完全沒有對應項目的群組和顏色項目（`editor`、`diff.modified`、`status.info`、`stroke.subtle`、`stroke.control`、`interaction.hover_overlay`、`interaction.pressed_overlay`、`interaction.selected_foreground`、`interaction.selected_indicator`、`accent.subtle_background` 和 `shadow`）需要自行選定，而不能轉換。在你選定之前，它們來自與你的 `appearance` 對應的內建主題。

## 覆寫與驗證行為

- 內建系統主題始終內嵌在 GitComet 的二進位檔案中，不會從自訂主題目錄載入。
- GitComet 會從主題目錄載入自訂的 `.json` 檔案，但會忽略基本名稱與內建系統主題檔案相同的檔案，例如 `gitcomet.json`、`github.json`、`nord.json` 或 `catppuccin.json`。若要載入有衝突的自訂檔案，請將其重新命名。
- 自訂主題可以新增主題鍵，但不能覆寫內建系統主題的鍵。任何重複使用內建鍵的執行階段主題項目都會被忽略。
- 無法讀取或剖析的檔案會被忽略，並回報其路徑和原因。Global Settings → **Appearance** 會列出這些問題，包括保留的檔案名稱和與內建主題衝突的主題鍵。
- GitComet 會驗證自訂主題的結構和類型，但不會根據對比度來測量、警告、拒絕或變更其顏色。
- GitComet 目前沒有提供單獨的機器可讀 JSON Schema 檔案；以[主題實作](https://github.com/Auto-Explore/GitComet/blob/main/crates/gitcomet-ui-kit/src/theme.rs)為準。

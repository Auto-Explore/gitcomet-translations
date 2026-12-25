---
title: "カスタムテーマ"
description: "GitCometのカスタムテーマのJSON形式、対応しているフィールド、ファイルの場所を説明します。配色を作成し、テーマのバンドルを読み込み、スキーマバージョン2に移行できます。"
section: Themes
sectionTitle: "テーマ"
sectionOrder: 6
order: 5
origin: ai
---

GitCometは、ユーザーごとのテーマディレクトリにあるJSONバンドルファイルからカスタムテーマを読み込みます。

テーマファイルは**スキーマバージョン2**を使います。`schema_version`のないファイルは受け付けられません。このスキーマが導入される前にテーマを作成した場合は、[古い形式からの移行](#migrating-from-the-older-format)をご覧ください。

## テーマファイルの場所

GitCometは起動時にユーザーのテーマディレクトリを作成し、カスタムの`.json`ファイルをその場所からのみ読み込みます。

| プラットフォーム | テーマディレクトリ |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes`または`~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes`または`%APPDATA%\gitcomet\themes` |

組み込みテーマはGitCometのバイナリに含まれ、このディレクトリには書き込まれません。このディレクトリは自由に使えます。

アプリからこの場所を開くには、Global Settings → **Appearance**の**Open custom theme folder**を使います。

## JSONスキーマ

ご注意: GitCometのUIは現在も活発に開発中のため、テーマのJSON形式は変わることがあります。

各テーマファイルは、バンドル名と1つ以上のテーマを含むバンドルです。次の例には、現在対応しているすべてのフィールドが含まれています。この例はそのまま`.json`ファイルとして保存できます。省略可能なフィールドについては後で説明します。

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

通常は、`graph_lane_palette`または`graph_lane_hues`のどちらか一方を指定します。例に両方があるのは、対応しているすべてのフィールドを1か所で示すためです。

1つのファイルに複数のテーマを定義できます。テーマのキーは、ファイル内で一意でなければなりません。

## 必須のテーマフィールド

`themes`の各項目には、次のフィールドが必要です。

| フィールド | 型 | 説明 |
| --- | --- | --- |
| `key` | 文字列 | 設定と保存に使う、変わらない内部識別子 |
| `name` | 文字列 | UIに表示される名前 |
| `appearance` | 文字列 | `light`または`dark`でなければならない |
| `colors` | オブジェクト | テーマの色の定義 |
| `radii` | オブジェクト | UIの面の角の半径 |

バンドルのルートでは、次のフィールドを使えます。

| フィールド | 型 | 説明 |
| --- | --- | --- |
| `schema_version` | 数値 | 必須。`2`でなければならない |
| `name` | 文字列 | 必須。バンドル名 |
| `author` | 文字列 | 省略可能 |
| `themes` | 配列 | 必須。1つ以上のテーマの項目 |

## グラフのグラデーション

各テーマの項目では、commitグラフの横に表示されるレーンの色のグラデーションに使う`graph_fade_opacity`を、`0`から`1`までの数値で指定できます(省略可能)。省略した場合は既定値の`0.10`になります。`0`にすると、グラフの背景はグラデーションのない単色になります。グラフの線、commitの点、レーンの色、commitの色付きの枠線は残ります。この範囲外の値を指定するとテーマは受け付けられず、理由がGlobal Settings → **Appearance**に表示されます。

この不透明度は、Global Settings → **Git log** → **Show graph gradient**がオンのときにのみ適用されます。この設定をオフにすると、ワークスペース専用のテーマも含め、すべてのテーマからグラデーションがなくなります。この値は`colors.shadow`とは無関係です。

## 色のスキーマ

スキーマバージョン2では、色を意味ごとにグループ化します。次のグループとフィールドをすべて定義してください。ファイルにないトークンには、`appearance`に対応する付属のテーマ(`gitcomet_dark`または`gitcomet_light`)の色が使われます。そのため、新しいトークンが追加されても古いファイルを読み込めますが、省略したトークンの色は自分では決められません。トークンの名前を間違えた場合はエラーになり、ファイルは一部だけ適用されることなく、全体が受け付けられません。

- `surface`: `canvas`, `chrome`, `panel`, `raised`, `input`
- `foreground`: `primary`, `secondary`, `disabled`, `placeholder`, `emphasis`
- `stroke`: `subtle`, `default`, `control`
- `interaction`: `hover_overlay`, `pressed_overlay`, `hover_background`, `pressed_background`, `selected_background`, `selected_foreground`, `selected_indicator`, `focus_ring`, `focus_background`
- `accent`: `foreground`, `solid`, `on_solid`, `subtle_background`
- `status`: `info`、`success`、`warning`、`danger`。それぞれに`foreground`、`background`、`border`が含まれる
- `editor`: `background`, `foreground`, `gutter_background`, `line_number`, `cursor`, `selection_background`, `search_match_background`, `search_match_foreground`, `bracket_match_background`, `occurrence_highlight_background`, `indent_guide`
- `diff`: `added`、`removed`、`modified`。それぞれに`foreground`、`background`、`word_background`、`focused_background`が含まれる
- `tooltip`: `background`, `foreground`
- `scrollbar`: `thumb`、`thumb_hover`、`thumb_pressed`(互換性のために受け付けます。ドラッグ中のつまみには`accent.foreground`が使われます)
- `notice`: `background`、`border`、`foreground`、`secondary`。「File changed on disk」などのインラインの通知に使う
- `interstitial`: `text`、`muted`、および`primary`と`secondary`のボタンの色(`text`、`background`、`background_hover`、`background_active`、`border`、`border_hover`、`border_active`)。読み込み中、Home、Gitが使えないときの画面に使う
- `shadow`
- `graph_lane_palette`と`graph_lane_hues`は省略可能

`surface.canvas`は中央のコンテンツ領域です。`surface.chrome`は、その周囲のタイトル、操作バー、サイドバー本体、ステータスの部分です。サイドバーの見出しには差分のツールバーと同じ色が使われ、ダークテーマでは`surface.canvas`、ライトテーマでは`surface.raised`です。必要な入力欄とボタンの輪郭には`stroke.control`を使います。`stroke.subtle`は装飾的な区切り線用です。

### 色の値の形式

ほとんどの色のフィールドでは、次のどちらかを使えます。

- `#0d1016ff`のような16進数のRGBA文字列
- `hex`と`alpha`を持つオブジェクト(例: `{ "hex": "#5ac1feff", "alpha": 0.60 }`)

色の一覧を明示的に指定するには`graph_lane_palette`を使います。`graph_lane_hues`に色相の値の一覧を指定すると、GitCometが自動的にグラフのレーンの色に変換します。

構文の色、グラフのレーン、省略可能な半径のフィールドには、それぞれ独自の代替値があります。`graph_lane_palette`と`graph_lane_hues`を省略すると、付属のテーマの色をコピーするのではなく、`appearance`に合わせてレーンの色が生成されます。それ以外の意味ごとのUIの色には、`appearance`に対応する付属のテーマの色が使われます。それでも、すべてを書いておいてください。コンポーネントが無関係なトークンから状態、エディター、選択、コントロールの色を推測することはありません。そのため、省略した色は、テーマの色から派生した色合いではなく、付属のテーマの色がそのまま入ったものになります。

`editor.occurrence_highlight_background`は、クリックした名前のほかの出現箇所の色です。検索の一致や括弧の対応とは別のものです。古いカスタムバンドルでは省略でき、その場合はほかの意味ごとのUIの色と同じように、外観に対応する付属の色が使われます。

## 構文のスキーマ

`syntax`オブジェクトは省略可能です。対応しているキーは次のとおりです。

`comment`, `comment_doc`, `string`, `string_escape`, `string_regex`, `string_special`, `keyword`, `keyword_control`, `preproc`, `number`, `boolean`, `function`, `function_method`, `function_special`, `constructor`, `type`, `type_builtin`, `type_interface`, `namespace`, `variable`, `variable_parameter`, `variable_special`, `variable_builtin`, `property`, `label`, `constant`, `constant_builtin`, `operator`, `punctuation`, `punctuation_bracket`, `punctuation_delimiter`, `punctuation_special`, `punctuation_list_marker`, `tag`, `attribute`, `markup_heading`, `markup_link`, `text_literal`, `diff_plus`, `diff_minus`, `diff_delta`, `lifetime`

JSONでは、型名の主な色に`type`を使います。

## 半径のスキーマ

`radii`オブジェクトは必須で、次のフィールドが必要です。

- `panel`: カードとパネル
- `pill`: 丸いバッジとラベル
- `row`: 一覧の行

次のフィールドも指定できます(省略すると組み込みの既定値が使われます)。

- `control`: ボタン、入力欄、タブ(既定値`8.0`)
- `popover`: メニュー、ポップオーバー、ダイアログ(既定値`10.0`)
- `window`: クライアント側で装飾するウィンドウの枠(既定値`12.0`)

これらの値は数値で、主なUI要素の角の半径を制御します。

## 古い形式からの移行

スキーマバージョン2より前に作成されたテーマファイルは、階層のない1つの`colors`オブジェクト(`window_bg`、`text_muted`、`diff_add_bg`など)を使っていました。これらのファイルは読み込めなくなりました。変更点は2つあります。

1. **`schema_version`が必須になりました。**これがないと、GitCometは`missing schema_version; expected 2`と報告し、ファイルをスキップします。この確認はほかのどの処理よりも先に行われるため、ファイルのほかの部分に更新が必要な場合でも、最初に表示されるのはこのエラーです。
2. **色が意味ごとのグループに移りました。**階層のないトークンは、名前が変わったというより、より具体的なトークンに置き換えられました。オブジェクトになったものもあります。

バージョン2で最も近いもの:

| バージョン1のトークン | バージョン2での場所 |
| --- | --- |
| `window_bg` | `surface.canvas` |
| `surface_bg` | `surface.chrome`と`surface.panel` |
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
| `accent` | `accent.foreground`と`accent.solid` |
| `accent_text` | `accent.on_solid` |
| `danger`, `warning`, `success` | `status.danger`、`status.warning`、`status.success`。それぞれが`foreground`、`background`、`border`を持つオブジェクトになった |
| `diff_add_bg`, `diff_add_text` | `diff.added.background`, `diff.added.foreground` |
| `diff_remove_bg`, `diff_remove_text` | `diff.removed.background`, `diff.removed.foreground` |
| `tooltip_bg`, `tooltip_text` | `tooltip.background`, `tooltip.foreground` |
| `scrollbar_thumb` | `scrollbar.thumb` |
| `scrollbar_thumb_hover` | `scrollbar.thumb_hover` |
| `scrollbar_thumb_active` | `scrollbar.thumb_pressed` |

バージョン1に対応するものがまったくないグループとトークン(`editor`、`diff.modified`、`status.info`、`stroke.subtle`、`stroke.control`、`interaction.hover_overlay`、`interaction.pressed_overlay`、`interaction.selected_foreground`、`interaction.selected_indicator`、`accent.subtle_background`、`shadow`)は、変換できないため、自分で選ぶ必要があります。選ぶまでは、`appearance`に対応する付属のテーマの色が使われます。

## 上書きと検証の動作

- 組み込みのシステムテーマは常にGitCometのバイナリに含まれており、カスタムテーマのディレクトリからは読み込まれません。
- GitCometはテーマディレクトリからカスタムの`.json`ファイルを読み込みますが、`gitcomet.json`、`github.json`、`nord.json`、`catppuccin.json`など、付属のシステムテーマのファイルとベース名が同じファイルは無視します。重複するカスタムファイルを読み込むには、名前を変更してください。
- カスタムテーマで新しいテーマのキーを追加できますが、組み込みのシステムテーマのキーを上書きすることはできません。組み込みのキーを再利用した実行時のテーマの項目は無視されます。
- 読み取りや解析ができないファイルは無視され、パスと理由が報告されます。Global Settings → **Appearance**には、予約されたファイル名や、組み込みテーマと重複するテーマのキーも含め、これらの問題が一覧表示されます。
- GitCometはカスタムテーマの構造と型を検証しますが、コントラストに基づいて色を測定したり、警告したり、拒否したり、変更したりすることはありません。
- GitCometは現在、機械で読み取れるJSON Schemaファイルを別途提供していません。正確な内容は[テーマの実装](https://github.com/Auto-Explore/GitComet/blob/main/crates/gitcomet-ui-kit/src/theme.rs)をご確認ください。

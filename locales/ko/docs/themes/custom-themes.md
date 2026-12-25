---
title: "사용자 지정 테마"
description: "GitComet 사용자 지정 테마의 JSON 형식, 지원 필드, 파일 위치를 설명합니다. 색 구성표를 만들고, 테마 번들을 불러오고, 스키마 버전 2로 옮기는 방법을 알아봅니다."
section: Themes
sectionTitle: "테마"
sectionOrder: 6
order: 5
origin: ai
---

GitComet은 사용자별 테마 디렉터리의 JSON 번들 파일에서 사용자 지정 테마를 불러옵니다.

테마 파일은 **스키마 버전 2**를 사용합니다. `schema_version`이 없는 파일은 바로 거부됩니다. 이 스키마가 도입되기 전에 테마를 만들었다면 [이전 형식에서 옮기기](#migrating-from-the-older-format)를 참고하십시오.

## 테마 파일 위치

GitComet은 시작할 때 사용자 테마 디렉터리를 만들고, 사용자 지정 `.json` 파일을 그 위치에서만 불러옵니다.

| 플랫폼 | 테마 디렉터리 |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` 또는 `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` 또는 `%APPDATA%\gitcomet\themes` |

기본 제공 테마는 GitComet 바이너리에 포함되어 있으며 이 디렉터리에 기록되지 않으므로, 이 디렉터리는 자유롭게 쓸 수 있습니다.

앱에서 이 위치를 찾으려면 Global Settings → **Appearance**의 **Open custom theme folder**를 사용합니다.

## JSON 스키마

유의 사항: GitComet의 UI는 아직 활발히 개발 중이므로 테마 JSON 형식이 바뀔 수 있습니다.

각 테마 파일은 번들 이름과 하나 이상의 테마로 이루어진 번들입니다. 아래 예시에는 현재 지원하는 모든 필드가 들어 있습니다. 이 예시를 그대로 `.json` 파일로 저장할 수 있으며, 선택 필드는 아래에서 설명합니다.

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

일반적으로는 `graph_lane_palette`와 `graph_lane_hues` 가운데 하나만 지정합니다. 예시에 둘 다 있는 것은 지원하는 모든 필드를 한곳에서 보여 주기 위해서입니다.

한 파일에 여러 테마를 정의할 수 있습니다. 테마 키는 파일 안에서 고유해야 합니다.

## 필수 테마 필드

`themes`의 각 항목에는 다음이 있어야 합니다.

| 필드 | 형식 | 설명 |
| --- | --- | --- |
| `key` | 문자열 | 설정과 저장에 사용하는 변하지 않는 내부 식별자 |
| `name` | 문자열 | UI에 표시되는 이름 |
| `appearance` | 문자열 | `light` 또는 `dark`여야 함 |
| `colors` | 객체 | 테마 색상 정의 |
| `radii` | 객체 | UI 표면의 모서리 반경 값 |

번들 루트에서 지원하는 필드는 다음과 같습니다.

| 필드 | 형식 | 설명 |
| --- | --- | --- |
| `schema_version` | 숫자 | 필수. `2`여야 함 |
| `name` | 문자열 | 필수. 번들 이름 |
| `author` | 문자열 | 선택 |
| `themes` | 배열 | 필수. 하나 이상의 테마 항목 |

## 그래프 그러데이션

각 테마 항목에는 커밋 그래프 옆의 레인 색상 그러데이션을 위한 `graph_fade_opacity`를 `0`부터 `1`까지의 숫자로 지정할 수 있습니다(선택). 생략하면 기본값 `0.10`이 유지됩니다. `0`으로 설정하면 그래프 배경이 단색이 되며, 그래프 선, 커밋 점, 레인 색상, 커밋의 색 테두리는 그대로 남습니다. 범위를 벗어난 값이 있으면 테마가 거부되고, Global Settings → **Appearance**에 이유가 표시됩니다.

이 불투명도는 Global Settings → **Git log** → **Show graph gradient**가 켜져 있을 때만 적용됩니다. 이 설정을 끄면 작업 공간 전용 테마를 포함한 모든 테마에서 그러데이션이 제거됩니다. 이 값은 `colors.shadow`와 무관합니다.

## 색상 스키마

스키마 버전 2는 색상을 의미에 따라 묶습니다. 아래의 모든 그룹과 필드를 정의하십시오. 파일에 없는 토큰은 `appearance`에 맞는 기본 제공 테마(`gitcomet_dark` 또는 `gitcomet_light`)의 값을 사용합니다. 그래서 새 토큰이 추가되어도 이전 파일을 계속 불러올 수 있지만, 생략한 토큰의 색은 직접 정할 수 없습니다. 토큰 이름을 잘못 쓰면 여전히 오류이며, 파일은 일부만 적용되지 않고 전체가 거부됩니다.

- `surface`: `canvas`, `chrome`, `panel`, `raised`, `input`
- `foreground`: `primary`, `secondary`, `disabled`, `placeholder`, `emphasis`
- `stroke`: `subtle`, `default`, `control`
- `interaction`: `hover_overlay`, `pressed_overlay`, `hover_background`, `pressed_background`, `selected_background`, `selected_foreground`, `selected_indicator`, `focus_ring`, `focus_background`
- `accent`: `foreground`, `solid`, `on_solid`, `subtle_background`
- `status`: `info`, `success`, `warning`, `danger`. 각각 `foreground`, `background`, `border` 포함
- `editor`: `background`, `foreground`, `gutter_background`, `line_number`, `cursor`, `selection_background`, `search_match_background`, `search_match_foreground`, `bracket_match_background`, `occurrence_highlight_background`, `indent_guide`
- `diff`: `added`, `removed`, `modified`. 각각 `foreground`, `background`, `word_background`, `focused_background` 포함
- `tooltip`: `background`, `foreground`
- `scrollbar`: `thumb`, `thumb_hover`, `thumb_pressed`(호환성을 위해 허용하며, 끄는 동안에는 `accent.foreground` 사용)
- `notice`: `background`, `border`, `foreground`, `secondary`. "File changed on disk" 같은 인라인 알림에 사용
- `interstitial`: `text`, `muted`, 그리고 `primary`와 `secondary` 버튼 색상(`text`, `background`, `background_hover`, `background_active`, `border`, `border_hover`, `border_active`). 불러오는 중, Home, Git을 사용할 수 없을 때의 화면에 사용
- `shadow`
- `graph_lane_palette`와 `graph_lane_hues`는 선택 사항

`surface.canvas`는 가운데 콘텐츠 영역입니다. `surface.chrome`은 이를 둘러싼 제목, 작업 모음, 사이드바 본문, 상태 영역입니다. 사이드바 제목은 diff 도구 모음과 같은 색을 사용하며, 어두운 테마에서는 `surface.canvas`, 밝은 테마에서는 `surface.raised`입니다. 꼭 필요한 입력란과 버튼의 윤곽선에는 `stroke.control`을 사용해야 하고, `stroke.subtle`은 장식용 구분선에 사용합니다.

### 색상 값 형식

대부분의 색상 필드는 다음 중 하나를 받습니다.

- `#0d1016ff` 같은 16진수 RGBA 문자열
- `hex`와 `alpha`가 있는 객체(예: `{ "hex": "#5ac1feff", "alpha": 0.60 }`)

색상 목록을 직접 지정하려면 `graph_lane_palette`를 사용하고, 색조 값 목록을 지정하려면 `graph_lane_hues`를 사용합니다. GitComet이 색조 값을 그래프 레인 색상으로 자동 변환합니다.

구문 색상, 그래프 레인, 선택 사항인 반경 필드에는 각각 자체 대체 값이 있습니다. `graph_lane_palette`와 `graph_lane_hues`를 생략하면 기본 제공 테마의 색을 복사하지 않고 `appearance`에 맞는 레인 색상을 생성합니다. 그 밖의 모든 의미별 UI 색상은 `appearance`에 맞는 기본 제공 테마의 값을 사용합니다. 그래도 모두 직접 적으십시오. 구성 요소는 관련 없는 토큰에서 상태, 편집기, 선택 또는 컨트롤 색상을 추론하지 않습니다. 따라서 생략한 색은 테마에서 파생된 색조가 아니라 테마 안에 들어온 기본 제공 색입니다.

`editor.occurrence_highlight_background`는 클릭한 이름이 나타나는 다른 위치의 색입니다. 검색 일치 항목이나 괄호 짝 맞춤과는 별개입니다. 이전 사용자 지정 번들에서는 생략할 수 있으며, 다른 의미별 UI 색상과 마찬가지로 해당 모양의 기본 제공 색을 물려받습니다.

## 구문 스키마

`syntax` 객체는 선택 사항입니다. 지원하는 키는 다음과 같습니다.

`comment`, `comment_doc`, `string`, `string_escape`, `string_regex`, `string_special`, `keyword`, `keyword_control`, `preproc`, `number`, `boolean`, `function`, `function_method`, `function_special`, `constructor`, `type`, `type_builtin`, `type_interface`, `namespace`, `variable`, `variable_parameter`, `variable_special`, `variable_builtin`, `property`, `label`, `constant`, `constant_builtin`, `operator`, `punctuation`, `punctuation_bracket`, `punctuation_delimiter`, `punctuation_special`, `punctuation_list_marker`, `tag`, `attribute`, `markup_heading`, `markup_link`, `text_literal`, `diff_plus`, `diff_minus`, `diff_delta`, `lifetime`

JSON에서 주요 형식 이름의 색에는 `type`을 사용합니다.

## 반경 스키마

`radii` 객체는 필수이며 다음이 있어야 합니다.

- `panel`: 카드와 패널
- `pill`: 둥근 배지와 라벨
- `row`: 목록 행

다음도 지정할 수 있습니다(생략하면 기본 제공 값을 사용).

- `control`: 버튼, 입력란, 탭(기본값 `8.0`)
- `popover`: 메뉴, 팝오버, 대화 상자(기본값 `10.0`)
- `window`: 클라이언트 쪽 장식을 사용할 때의 창 테두리(기본값 `12.0`)

이 값은 숫자이며 주요 UI 요소의 모서리 반경을 제어합니다.

## 이전 형식에서 옮기기

스키마 버전 2 이전에 작성한 테마 파일은 계층이 없는 하나의 `colors` 객체(`window_bg`, `text_muted`, `diff_add_bg` 등)를 사용했습니다. 이러한 파일은 더 이상 불러올 수 없습니다. 두 가지가 바뀌었습니다.

1. **이제 `schema_version`이 필수입니다.** 이 값이 없으면 GitComet은 `missing schema_version; expected 2`라고 알리고 파일을 건너뜁니다. 이 확인은 다른 모든 것보다 먼저 실행되므로, 파일의 나머지 부분도 업데이트해야 하더라도 가장 먼저 보이는 오류입니다.
2. **색상이 의미별 그룹으로 옮겨졌습니다.** 계층이 없던 토큰은 이름이 바뀌었다기보다 더 구체적인 토큰으로 대체되었으며, 일부는 객체가 되었습니다.

버전 2에서 가장 가까운 항목은 다음과 같습니다.

| 버전 1 토큰 | 버전 2 위치 |
| --- | --- |
| `window_bg` | `surface.canvas` |
| `surface_bg` | `surface.chrome` 및 `surface.panel` |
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
| `accent` | `accent.foreground` 및 `accent.solid` |
| `accent_text` | `accent.on_solid` |
| `danger`, `warning`, `success` | `status.danger`, `status.warning`, `status.success`. 이제 각각 `foreground`, `background`, `border`가 있는 객체 |
| `diff_add_bg`, `diff_add_text` | `diff.added.background`, `diff.added.foreground` |
| `diff_remove_bg`, `diff_remove_text` | `diff.removed.background`, `diff.removed.foreground` |
| `tooltip_bg`, `tooltip_text` | `tooltip.background`, `tooltip.foreground` |
| `scrollbar_thumb` | `scrollbar.thumb` |
| `scrollbar_thumb_hover` | `scrollbar.thumb_hover` |
| `scrollbar_thumb_active` | `scrollbar.thumb_pressed` |

버전 1에 대응하는 항목이 전혀 없는 그룹과 토큰(`editor`, `diff.modified`, `status.info`, `stroke.subtle`, `stroke.control`, `interaction.hover_overlay`, `interaction.pressed_overlay`, `interaction.selected_foreground`, `interaction.selected_indicator`, `accent.subtle_background`, `shadow`)은 변환할 수 없고 직접 골라야 합니다. 고르기 전까지는 `appearance`에 맞는 기본 제공 테마의 값을 사용합니다.

## 재정의와 검증 동작

- 기본 제공 시스템 테마는 항상 GitComet 바이너리에 포함되어 있으며 사용자 지정 테마 디렉터리에서 불러오지 않습니다.
- GitComet은 테마 디렉터리에서 사용자 지정 `.json` 파일을 불러오지만, `gitcomet.json`, `github.json`, `nord.json`, `catppuccin.json`처럼 기본 이름이 기본 제공 시스템 테마 파일과 같은 파일은 무시합니다. 이름이 겹치는 사용자 지정 파일을 불러오려면 이름을 바꾸십시오.
- 사용자 지정 테마는 새 테마 키를 추가할 수 있지만 기본 제공 시스템 테마의 키를 재정의할 수는 없습니다. 기본 제공 키를 다시 사용하는 런타임 테마 항목은 무시됩니다.
- 읽거나 구문 분석할 수 없는 파일은 무시되며 경로와 이유가 보고됩니다. Global Settings → **Appearance**에는 예약된 파일 이름과 기본 제공 테마와 겹치는 테마 키를 포함하여 이러한 문제가 나열됩니다.
- GitComet은 사용자 지정 테마의 구조와 형식을 검증하지만, 대비를 기준으로 색상을 측정하거나, 경고하거나, 거부하거나, 바꾸지 않습니다.
- GitComet은 현재 기계가 읽을 수 있는 별도의 JSON Schema 파일을 제공하지 않습니다. 정확한 기준은 [테마 구현](https://github.com/Auto-Explore/GitComet/blob/main/crates/gitcomet-ui-kit/src/theme.rs)입니다.

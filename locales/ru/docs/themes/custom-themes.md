---
title: "Собственные темы"
description: "Формат JSON собственных тем GitComet, поддерживаемые поля и расположение файлов. Создавайте цветовые схемы, загружайте наборы тем и переходите на вторую версию схемы."
section: Themes
sectionTitle: "Темы"
sectionOrder: 6
order: 5
origin: ai
---

GitComet загружает собственные темы из JSON-файлов наборов в вашем каталоге тем.

Файлы тем используют **вторую версию схемы**. Файл без `schema_version` сразу отклоняется; если вы создали тему до появления этой схемы, см. [Переход со старого формата](#migrating-from-the-older-format).

## Расположение файлов тем

GitComet создаёт каталог пользовательских тем при запуске и загружает собственные файлы `.json` только из него:

| Платформа | Каталог тем |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` или `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` или `%APPDATA%\gitcomet\themes` |

Встроенные темы входят в исполняемый файл GitComet и не записываются в этот каталог, поэтому он полностью ваш.

Чтобы открыть его из приложения, используйте **Open custom theme folder** в Global Settings → **Appearance**.

## Схема JSON

Предупреждение: формат JSON для тем может измениться, потому что интерфейс GitComet ещё активно разрабатывается.

Каждый файл темы — это набор с названием и одной или несколькими темами. В примере ниже есть все поддерживаемые сейчас поля. Его можно сразу сохранить как файл `.json`; необязательные поля описаны ниже.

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

Обычно указывают либо `graph_lane_palette`, либо `graph_lane_hues`. В примере есть оба поля только для того, чтобы показать все поддерживаемые поля в одном месте.

В одном файле может быть несколько тем. Ключи тем должны быть уникальными в пределах файла.

## Обязательные поля темы

Каждая запись в `themes` должна содержать:

| Поле | Тип | Примечания |
| --- | --- | --- |
| `key` | строка | Постоянный внутренний идентификатор, который используется в настройках и при сохранении |
| `name` | строка | Название, которое показано в интерфейсе |
| `appearance` | строка | Должно быть `light` или `dark` |
| `colors` | объект | Определения цветов темы |
| `radii` | объект | Радиусы скругления элементов интерфейса |

В корне набора поддерживаются:

| Поле | Тип | Примечания |
| --- | --- | --- |
| `schema_version` | число | Обязательно. Должно быть `2` |
| `name` | строка | Обязательно. Название набора |
| `author` | строка | Необязательно |
| `themes` | массив | Обязательно. Одна или несколько записей тем |

## Градиент графа

Каждая запись темы может содержать необязательное число `graph_fade_opacity` от `0` до `1` для плавного перехода цвета дорожек рядом с графом коммитов. Если его нет, действует значение по умолчанию `0.10`. При значении `0` фон графа становится однотонным; линии графа, точки коммитов, цвета дорожек и цветные границы коммитов остаются. Тема со значением вне этого диапазона отклоняется, а причина указана в Global Settings → **Appearance**.

Непрозрачность применяется, только пока включён параметр Global Settings → **Git log** → **Show graph gradient**. Если его выключить, градиент исчезает во всех темах, включая собственные темы рабочих пространств. Значение не зависит от `colors.shadow`.

## Схема цветов

Вторая версия схемы группирует цвета по смыслу. Определите все группы и поля ниже: если в файле нет какого-то цвета, он берётся из встроенной темы для вашего `appearance` (`gitcomet_dark` или `gitcomet_light`). Благодаря этому старые файлы загружаются и после добавления новых цветов, но пропущенный цвет от вас не зависит. Опечатка в имени по-прежнему считается ошибкой: файл отклоняется целиком, а не применяется наполовину.

- `surface`: `canvas`, `chrome`, `panel`, `raised`, `input`
- `foreground`: `primary`, `secondary`, `disabled`, `placeholder`, `emphasis`
- `stroke`: `subtle`, `default`, `control`
- `interaction`: `hover_overlay`, `pressed_overlay`, `hover_background`, `pressed_background`, `selected_background`, `selected_foreground`, `selected_indicator`, `focus_ring`, `focus_background`
- `accent`: `foreground`, `solid`, `on_solid`, `subtle_background`
- `status`: `info`, `success`, `warning`, `danger`; каждый содержит `foreground`, `background` и `border`
- `editor`: `background`, `foreground`, `gutter_background`, `line_number`, `cursor`, `selection_background`, `search_match_background`, `search_match_foreground`, `bracket_match_background`, `occurrence_highlight_background`, `indent_guide`
- `diff`: `added`, `removed`, `modified`; каждый содержит `foreground`, `background`, `word_background` и `focused_background`
- `tooltip`: `background`, `foreground`
- `scrollbar`: `thumb`, `thumb_hover`, `thumb_pressed` (принимается для совместимости; при перетаскивании ползунка используется `accent.foreground`)
- `notice`: `background`, `border`, `foreground`, `secondary` — встроенные уведомления, например «File changed on disk»
- `interstitial`: `text`, `muted`, а также цвета кнопок `primary` и `secondary` (`text`, `background`, `background_hover`, `background_active`, `border`, `border_hover`, `border_active`) для экранов загрузки, Home и недоступного Git
- `shadow`
- `graph_lane_palette` и `graph_lane_hues` необязательны

`surface.canvas` — центральная область содержимого. `surface.chrome` — окружающая её полоса: заголовок, панель действий, тело боковой панели и строка состояния. Заголовок боковой панели того же цвета, что и панель инструментов изменений: `surface.canvas` в тёмных темах и `surface.raised` в светлых. Для нужных контуров полей и кнопок используйте `stroke.control`; `stroke.subtle` предназначен для декоративных разделителей.

### Формат значений цвета

Большинство полей цвета принимает один из вариантов:

- шестнадцатеричная строка RGBA, например `#0d1016ff`
- объект с `hex` и `alpha`, например `{ "hex": "#5ac1feff", "alpha": 0.60 }`

Используйте `graph_lane_palette`, чтобы явно перечислить цвета, или `graph_lane_hues`, чтобы перечислить оттенки, которые GitComet автоматически превратит в цвета дорожек графа.

У цветов синтаксиса, дорожек графа и необязательных радиусов есть свои запасные значения: если нет `graph_lane_palette` и `graph_lane_hues`, цвета дорожек создаются для вашего `appearance`, а не копируются из встроенной темы. Все остальные смысловые цвета интерфейса берутся из встроенной темы для вашего `appearance`. И всё же указывайте их все: компонент никогда не выводит цвет состояния, редактора, выделения или элемента управления из несвязанного цвета, поэтому пропущенный цвет — это цвет встроенной темы внутри вашей, а не её оттенок.

`editor.occurrence_highlight_background` окрашивает другие вхождения имени, по которому щёлкнули. Он не связан с совпадениями поиска и парными скобками. В старых наборах его может не быть, и тогда, как и другие смысловые цвета интерфейса, он наследуется из встроенной темы для их оформления.

## Схема синтаксиса

Объект `syntax` необязателен. Поддерживаются ключи:

`comment`, `comment_doc`, `string`, `string_escape`, `string_regex`, `string_special`, `keyword`, `keyword_control`, `preproc`, `number`, `boolean`, `function`, `function_method`, `function_special`, `constructor`, `type`, `type_builtin`, `type_interface`, `namespace`, `variable`, `variable_parameter`, `variable_special`, `variable_builtin`, `property`, `label`, `constant`, `constant_builtin`, `operator`, `punctuation`, `punctuation_bracket`, `punctuation_delimiter`, `punctuation_special`, `punctuation_list_marker`, `tag`, `attribute`, `markup_heading`, `markup_link`, `text_literal`, `diff_plus`, `diff_minus`, `diff_delta`, `lifetime`

Для основного цвета имён типов в JSON используйте `type`.

## Схема радиусов

Объект `radii` обязателен и должен содержать:

- `panel` — карточки и панели
- `pill` — круглые значки и метки
- `row` — строки списков

Он может содержать и другие поля (если их нет, действуют встроенные значения по умолчанию):

- `control` — кнопки, поля и вкладки (по умолчанию `8.0`)
- `popover` — меню, всплывающие панели и диалоги (по умолчанию `10.0`)
- `window` — рамка окна при оформлении на стороне клиента (по умолчанию `12.0`)

Это числовые значения; они задают радиус скругления углов основных элементов интерфейса.

## Переход со старого формата

Файлы тем до второй версии схемы использовали один плоский объект `colors` (`window_bg`, `text_muted`, `diff_add_bg` и так далее). Такие файлы больше не загружаются. Изменились две вещи:

1. **Теперь `schema_version` обязателен.** Без него GitComet сообщает `missing schema_version; expected 2` и пропускает файл. Эта проверка выполняется раньше остальных, поэтому именно эту ошибку вы увидите первой, даже если обновить нужно и остальную часть файла.
2. **Цвета перенесены в смысловые группы.** Плоский цвет не столько переименован, сколько заменён более точным, а некоторые стали объектами.

Ближайшие соответствия во второй версии:

| Цвет в версии 1 | Место в версии 2 |
| --- | --- |
| `window_bg` | `surface.canvas` |
| `surface_bg` | `surface.chrome` и `surface.panel` |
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
| `accent` | `accent.foreground` и `accent.solid` |
| `accent_text` | `accent.on_solid` |
| `danger`, `warning`, `success` | `status.danger`, `status.warning`, `status.success` — теперь каждый из них объект с `foreground`, `background` и `border` |
| `diff_add_bg`, `diff_add_text` | `diff.added.background`, `diff.added.foreground` |
| `diff_remove_bg`, `diff_remove_text` | `diff.removed.background`, `diff.removed.foreground` |
| `tooltip_bg`, `tooltip_text` | `tooltip.background`, `tooltip.foreground` |
| `scrollbar_thumb` | `scrollbar.thumb` |
| `scrollbar_thumb_hover` | `scrollbar.thumb_hover` |
| `scrollbar_thumb_active` | `scrollbar.thumb_pressed` |

Группы и цвета, которым в версии 1 нет никакого соответствия (`editor`, `diff.modified`, `status.info`, `stroke.subtle`, `stroke.control`, `interaction.hover_overlay`, `interaction.pressed_overlay`, `interaction.selected_foreground`, `interaction.selected_indicator`, `accent.subtle_background` и `shadow`), нужно выбрать, преобразовать их нельзя. Пока вы этого не сделали, они берутся из встроенной темы для вашего `appearance`.

## Переопределение и проверка

- Встроенные системные темы всегда остаются в исполняемом файле GitComet и не загружаются из каталога собственных тем.
- GitComet загружает собственные файлы `.json` из каталога тем, но игнорирует файлы, базовое имя которых совпадает с файлом встроенной системной темы, например `gitcomet.json`, `github.json`, `nord.json` или `catppuccin.json`. Чтобы загрузить такой файл, переименуйте его.
- Собственные темы могут добавлять новые ключи, но не могут переопределять ключи встроенных системных тем. Любая запись темы, которая повторно использует встроенный ключ, игнорируется.
- Файл, который не удаётся прочитать или разобрать, игнорируется, а его путь и причина сообщаются. В Global Settings → **Appearance** перечислены такие проблемы, включая зарезервированные имена файлов и ключи тем, которые совпадают со встроенными.
- GitComet проверяет структуру и типы собственных тем, но не измеряет контраст их цветов, не предупреждает о нём, не отклоняет темы и не меняет цвета из-за него.
- Сейчас у GitComet нет отдельного машиночитаемого файла JSON Schema; источник точных сведений — [реализация тем](https://github.com/Auto-Explore/GitComet/blob/main/crates/gitcomet-ui-kit/src/theme.rs).

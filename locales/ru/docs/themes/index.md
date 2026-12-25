---
title: "Темы"
description: "Как выбрать тему GitComet и где хранятся файлы тем."
section: Themes
sectionTitle: "Темы"
sectionOrder: 6
order: 1
origin: ai
---

GitComet поддерживает встроенные темы и собственные темы пользователей.

Встроенные темы входят в исполняемый файл GitComet. Собственные темы — это JSON-файлы наборов, которые вы помещаете в свой каталог тем.

## Выбор темы

1. Откройте окно Global Settings с помощью `Cmd+,` в macOS или `Ctrl+,` в Windows и Linux.
2. Откройте **Appearance** и выберите тему.
3. Выберите `Automatic`, чтобы тема следовала светлому или тёмному оформлению окна, или любую тему по названию, чтобы она не зависела от оформления.

Изменение вступает в силу сразу после выбора темы.

Чтобы задать рабочему пространству свою тему, откройте Global Settings → **Workspaces**, выберите рабочее пространство и его собственную тему. Другие рабочие пространства продолжат использовать свой выбор или глобальную тему.

## Текущие встроенные темы

| Семейство | Тёмные | Светлые |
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

**Automatic** переключает GitComet Light и GitComet Dark вслед за оформлением системы.

Эти темы определены в [ресурсах тем](https://github.com/Auto-Explore/GitComet/tree/main/crates/gitcomet-ui-kit/assets/themes) приложения и скомпилированы в исполняемый файл.

## Градиент графа журнала Git

Global Settings → **Git log** → **Show graph gradient** управляет плавным переходом цвета дорожек рядом с графом коммитов. По умолчанию он включён; если его выключить, линии графа, цвета дорожек и цветные границы коммитов останутся. Градиент следует теме каждого окна; авторы тем могут настроить или отключить его с помощью [`graph_fade_opacity`](/themes/custom-themes/#graph-gradient).

## Шрифты, плотность и масштаб

В Global Settings → **Appearance** можно выбрать плотность **Compact**, **Comfortable** или **Spacious** и отдельные размеры для текста интерфейса, текста редактора и отображённого Markdown. Плотность меняет отступы, а не размер шрифта.

Масштаб меняется с помощью `Cmd++`, `Cmd+-` и `Cmd+0` в macOS или `Ctrl++`, `Ctrl+-` и `Ctrl+0` в Windows/Linux. Масштаб действует в текущем окне. Global Settings → **Appearance** → **Interface** → **Default UI scale** задаёт начальный масштаб новых окон и значение, которое использует Reset Zoom.

## Где хранятся файлы тем

Поместите файлы собственных тем `.json` в свой каталог тем. В Global Settings → **Appearance** есть кнопка **Open custom theme folder**, которая сразу открывает его.

| Платформа | Каталог тем |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` или `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` или `%APPDATA%\gitcomet\themes` |

Встроенные темы сюда не записываются — они находятся внутри исполняемого файла, — поэтому в этом каталоге есть только добавленные вами темы. GitComet также игнорирует файлы, имя которых совпадает со встроенной темой, например `gitcomet.json`, `github.json`, `nord.json`, `catppuccin.json` или `eldritch.json`. Ключи собственных тем тоже должны отличаться от встроенных. В Global Settings → **Appearance** перечислены пропущенные файлы и темы с указанием причин.

Поддерживаемый формат JSON и список полей описаны на странице [Собственные темы](/themes/custom-themes/). В файлах тем должно быть указано `"schema_version": 2`; файл без этой записи пропускается.

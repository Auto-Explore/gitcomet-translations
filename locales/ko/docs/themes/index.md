---
title: "테마"
description: "GitComet 테마를 선택하는 방법과 테마 파일이 저장되는 위치를 설명합니다."
section: Themes
sectionTitle: "테마"
sectionOrder: 6
order: 1
origin: ai
---

GitComet은 기본 제공 테마와 사용자가 만든 사용자 지정 테마를 지원합니다.

기본 제공 테마는 GitComet 바이너리에 포함되어 있습니다. 사용자 지정 테마는 사용자별 테마 디렉터리에 넣는 JSON 번들 파일입니다.

## 테마 선택

1. macOS에서는 `Cmd+,`, Windows와 Linux에서는 `Ctrl+,`로 Global Settings 창을 엽니다.
2. **Appearance**를 열고 테마를 선택합니다.
3. `Automatic`을 선택하면 현재 창의 밝은 모양이나 어두운 모양을 따릅니다. 이름으로 테마를 선택하면 모양과 관계없이 그 테마가 유지됩니다.

테마를 선택하면 변경 사항이 바로 적용됩니다.

작업 공간에 별도의 테마를 지정하려면 Global Settings → **Workspaces**를 열고 작업 공간을 선택한 다음 전용 테마를 고릅니다. 다른 작업 공간은 각자의 선택이나 전역 테마를 계속 사용합니다.

## 현재 기본 제공 테마

| 계열 | 어두운 테마 | 밝은 테마 |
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

**Automatic**은 시스템 모양에 따라 GitComet Light와 GitComet Dark 사이를 전환합니다.

이 테마들은 앱의 [테마 애셋](https://github.com/Auto-Explore/GitComet/tree/main/crates/gitcomet-ui-kit/assets/themes)에 정의되어 있으며 바이너리에 컴파일되어 있습니다.

## Git 로그 그래프의 그러데이션

Global Settings → **Git log** → **Show graph gradient**는 커밋 그래프 옆에 표시되는 레인 색상의 그러데이션을 제어합니다. 기본적으로 켜져 있으며, 꺼도 그래프 선, 레인 색상, 커밋의 색 테두리는 유지됩니다. 그러데이션은 각 창의 테마를 따르며, 테마를 만드는 사람은 [`graph_fade_opacity`](/themes/custom-themes/#graph-gradient)로 조정하거나 끌 수 있습니다.

## 글꼴, 밀도, 확대/축소

Global Settings → **Appearance**에서 **Compact**, **Comfortable** 또는 **Spacious** 밀도를 선택하고 인터페이스 텍스트, 편집기 텍스트, 렌더링된 Markdown의 크기를 각각 지정할 수 있습니다. 밀도는 간격을 바꾸며 글꼴 크기는 바꾸지 않습니다.

macOS에서는 `Cmd++`, `Cmd+-`, `Cmd+0`, Windows/Linux에서는 `Ctrl++`, `Ctrl+-`, `Ctrl+0`으로 확대/축소합니다. 확대/축소는 현재 창에 적용됩니다. Global Settings → **Appearance** → **Interface** → **Default UI scale**은 새 창의 시작 배율과 Reset Zoom이 사용하는 값을 설정합니다.

## 테마 파일의 위치

사용자 지정 테마의 `.json` 파일을 사용자별 테마 디렉터리에 넣습니다. Global Settings → **Appearance**의 **Open custom theme folder**로 바로 열 수 있습니다.

| 플랫폼 | 테마 디렉터리 |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` 또는 `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` 또는 `%APPDATA%\gitcomet\themes` |

기본 제공 테마는 바이너리 안에 있고 여기에 기록되지 않으므로 이 디렉터리에는 직접 추가한 테마만 들어 있습니다. GitComet은 `gitcomet.json`, `github.json`, `nord.json`, `catppuccin.json`, `eldritch.json`처럼 기본 제공 테마와 이름이 같은 파일도 무시합니다. 사용자 지정 테마의 키도 기본 제공 키와 달라야 합니다. Global Settings → **Appearance**에는 건너뛴 파일과 테마가 이유와 함께 나열됩니다.

지원하는 JSON 형식과 필드 목록은 [사용자 지정 테마](/themes/custom-themes/)를 참고하십시오. 테마 파일은 `"schema_version": 2`를 선언해야 하며, 선언이 없는 파일은 건너뜁니다.

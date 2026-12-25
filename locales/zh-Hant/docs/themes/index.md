---
title: "主題"
description: "選擇 GitComet 主題，並了解主題檔案的存放位置。"
section: Themes
sectionTitle: "主題"
sectionOrder: 6
order: 1
origin: ai
---

GitComet 支援內建主題和使用者提供的自訂主題。

內建主題內嵌在 GitComet 的二進位檔案中。自訂主題是你放入個人主題目錄的 JSON 主題套件檔案。

## 選擇主題

1. 在 macOS 上按 `Cmd+,`，或在 Windows 和 Linux 上按 `Ctrl+,`，開啟 Global Settings 視窗。
2. 開啟 **Appearance** 並選擇一個主題。
3. 選擇 `Automatic` 可跟隨目前的淺色或深色視窗外觀；也可以按名稱選擇任意主題，使其不隨外觀變化。

選擇主題後，變更會立即生效。

若要為某個工作空間設定單獨的主題，請開啟 Global Settings → **Workspaces**，選取該工作空間，然後選擇它的主題覆寫。其他工作空間繼續使用各自的選擇或全域主題。

## 目前的內建主題

| 系列 | 深色 | 淺色 |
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

**Automatic** 會隨系統外觀在 GitComet Light 和 GitComet Dark 之間切換。

這些主題在應用程式的[主題資源](https://github.com/Auto-Explore/GitComet/tree/main/crates/gitcomet-ui-kit/assets/themes)中定義，並編譯到二進位檔案中。

## Git 日誌圖的漸層

Global Settings → **Git log** → **Show graph gradient** 控制提交圖旁邊按線道著色的漸層。它預設開啟；關閉後，圖中的線條、線道顏色和提交的彩色邊框會保留。漸層會跟隨每個視窗的主題；主題作者可以用 [`graph_fade_opacity`](/themes/custom-themes/#graph-gradient) 調整或關閉它。

## 字型、密度和縮放

在 Global Settings → **Appearance** 中，可以選擇 **Compact**、**Comfortable** 或 **Spacious** 密度，並分別設定介面文字、編輯器文字和轉譯後 Markdown 的字型大小。密度改變的是間距，不改變字型大小。

在 macOS 上使用 `Cmd++`、`Cmd+-` 和 `Cmd+0` 縮放，在 Windows/Linux 上使用 `Ctrl++`、`Ctrl+-` 和 `Ctrl+0`。縮放只作用於目前視窗。Global Settings → **Appearance** → **Interface** → **Default UI scale** 設定新視窗的初始比例，也是 Reset Zoom 使用的值。

## 主題檔案的存放位置

將自訂主題的 `.json` 檔案放入個人主題目錄。Global Settings → **Appearance** 中的 **Open custom theme folder** 可直接開啟該目錄。

| 平台 | 主題目錄 |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` 或 `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` 或 `%APPDATA%\gitcomet\themes` |

內建主題位於二進位檔案內，不會寫入這裡，因此該目錄只包含你新增的主題。GitComet 還會忽略名稱與內建主題相同的檔案，例如 `gitcomet.json`、`github.json`、`nord.json`、`catppuccin.json` 或 `eldritch.json`。自訂主題的鍵也必須與內建主題的鍵不同。Global Settings → **Appearance** 會列出被略過的檔案和主題及其原因。

有關支援的 JSON 格式和欄位清單，請參閱[自訂主題](/themes/custom-themes/)。主題檔案必須宣告 `"schema_version": 2`；沒有該宣告的檔案會被略過。

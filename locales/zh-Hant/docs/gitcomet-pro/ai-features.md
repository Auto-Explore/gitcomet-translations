---
title: "AI 功能"
description: "開啟 GitComet Pro 的選用 AI 功能，選擇本機模型、API 端點或程式開發代理 CLI 作為供應商，並使用 AI 提交訊息、解釋、AI 備註、AI 審查報告、合併衝突協助和程式開發代理工作階段狀態。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 7
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Pro 的 AI 功能是選用的，並且**預設關閉**。在你開啟它們並設定供應商之前，不會執行任何與 AI 相關的內容，也不會向任何地方傳送內容。每個會傳送 AI 請求的操作都帶有 AI 標記，讓你可以將它與應用程式的其他部分區分開。

## 開啟 AI 並選擇供應商

1. 開啟 Global Settings（macOS 上為 `Cmd+,`，Windows 和 Linux 上為 `Ctrl+,`），然後選擇 **AI Providers**。
2. 開啟 **AI features**。
3. 選擇一個供應商卡片，填寫其設定，然後選擇 **Save**。**Test connection** 會向供應商傳送一個簡短的測試請求。

| 供應商 | 使用的內容 |
| --- | --- |
| **Local model** | 這台電腦上的模型伺服器。請求不會離開這台電腦。 |
| **OpenAI compatible** | 任何支援 OpenAI 格式的 API。輸入其 **Endpoint**（基礎 URL，必要時包含 `/v1`）、**Model name** 和 **API key**。 |
| **Anthropic Messages** | Anthropic 的 Messages API，使用你自己的 API 金鑰。 |
| **Claude Code CLI**、**Codex CLI**、**OpenCode CLI**、**GitHub Copilot CLI** | 安裝在這台電腦上的程式開發代理 CLI，使用你自己的登入身分。GitComet Pro 會在你的 `PATH` 中尋找它；如需使用其他位置的 CLI，請輸入 **Binary path**。 |

每個供應商都有自己的開關。開啟多個時，請求會傳送給標記為 **Default** 的供應商；選擇 **Make default** 可變更。頁面頂端的 **Network** 行始終會說明請求傳送到哪裡，例如 **Requests stay on this machine** 或 **Requests go to** 加上主機名稱。

API 金鑰儲存在作業系統的鑰匙圈中，絕不會儲存在 GitComet Pro 的設定檔案中。**Remove** 會刪除供應商及其儲存的金鑰。

關閉 **AI features** 會立即停止所有 AI 路徑，並讓 AI 檢視保持為空。

### Windows 上的 CLI 供應商

在 Windows 上，使用 npm 安裝的 CLI 透過其 `.cmd` 檔案啟動。如果 GitComet Pro 無法啟動某個 CLI，請將其 `.exe` 或 `.cmd` 檔案的路徑填入 **Binary path**。

## AI 提交訊息

有已暫存的變更時，選擇提交框中 **Previous commit messages** 旁邊的 AI 按鈕。GitComet Pro 會為已暫存的變更撰寫訊息並放入提交框，你可以在提交前進行編輯。

## 解釋變更

在 History 中開啟某個檔案的變更，然後從指令面板執行 **Explain this change**，或在 macOS 上按 `Cmd+Option+E`，在 Windows 和 Linux 上按 `Ctrl+Alt+E`。解釋會顯示在側邊欄的 **AI** 分頁中。

**Annotate this change** 會請求為所選提交或工作區變更中的每個區塊提供簡短備註，並給出各自的風險等級。選擇一則備註即可在差異中開啟其檔案。備註是模型對變更的解讀，而不是結論。

## 使用 AI 解決合併衝突

當合併因衝突而停止時，History 會在 **Abort merge** 旁邊顯示 **Resolve using AI**。它需要一個 CLI 供應商；僅有模型端點無法編輯檔案。

1. GitComet 會先解決它能安全解決的部分，並暫存已完全解決的檔案。
2. 然後，GitComet Pro 會在你的工作區中將 CLI 作為代理啟動，並提供剩餘的衝突、兩個分支的摘要以及你加入的指示。
3. 在開啟的面板中跟進對話。執行期間，你可以變更模型、推理強度和存取等級。

| 存取等級 | 代理可以做什麼 |
| --- | --- |
| **Sandboxed** | 編輯檔案和執行命令。GitComet Pro 會拒絕變更歷史的 Git 命令。 |
| **Ask first** | 每個命令和編輯都要等待你核准。 |
| **Full access**（預設） | CLI 自身允許的任何操作。GitComet Pro 不會保護歷史。 |

GitComet Pro 會暫存代理解決的檔案，但絕不會提交。有些檔案絕不會交給代理，並會註明原因，包括在一方被刪除、新增或重新命名的檔案、子模組、符號連結、Git LFS 檔案、`.gitattributes` 指定以其他方式合併的檔案、非 UTF-8 文字，以及合併停止後在磁碟上發生變更的檔案。

**Stop and close** 會結束工作階段。最小化面板後，代理會繼續工作。版本庫的分頁會顯示工作階段的標記：正在工作、需要處理、已完成或失敗。代理仍在工作時，結束應用程式或關閉視窗、分頁都會先詢問你。

## AI 審查報告

在 [Review](../review/) 中開啟 pull request 時，**Report** 分頁包含 AI 報告。由你選擇的程式開發代理 CLI 各自審查該 pull request，再由主管模型將它們的回答合併為與程式碼行關聯的發現。報告只提供發現，絕不給出結論，也不會向平台發布任何內容。

### 設定並執行審查

1. 開啟 **Report** 分頁。在 **Reviewers** 下選擇進行審查的 CLI，並選擇一個 **Manager**。Codex、Claude Code、GitHub Copilot 和 OpenCode 1 可以審查。模型端點可以作為主管，但不能作為審查者。
2. 為這次執行選擇 **Permissions**。同一等級適用於每個審查者。
3. 在 **Instructions** 下，勾選審查者應遵循的指示。
4. 檢查執行按鈕上方顯示的工作區，然後選擇 **Run review**。使用 **Full permissions** 時，按鈕顯示為 **Run · Full access**。

每個審查者都在位於 pull request 最新提交的同一個工作區中獨立審查。如果沒有乾淨的工作區，GitComet Pro 會為這次執行新增一個，並在之後保留它。

| 權限 | 審查者可以做什麼 |
| --- | --- |
| **Read only** | 讀取本機版本庫中的檔案，並執行可識別的檢查命令。GitComet Pro 會拒絕編輯，並對其他任何操作進行詢問。 |
| **Auto** | 還可以在不詢問的情況下讀取本機版本庫之外的檔案。這可能會暴露私人檔案。 |
| **Full permissions** | 無需詢問即可讀取和編輯工作區之外的檔案、執行命令和推送提交。僅對你信任的變更使用。 |

預設為 **Full permissions**。可在 Global Settings → **Code Review** → **AI report** 中設定 **Default permissions**、預設審查者和主管模型。在 Report 分頁中所做的選擇只適用於一次執行。

若要撰寫指示，請開啟 Global Settings → **Code Review** → **Instructions**，然後選擇 **Add instruction**。為它命名，並填寫審查者應閱讀的文字。**Include by default** 會為每次新執行選取它。指示以純文字形式儲存在此裝置上，因此請不要包含機密資訊。

如果 pull request 變更了程式開發代理的設定方式，例如 `.claude` 或 `.codex` 下的檔案，執行會等待，直到你選擇 **Review with these files in effect**。

### 審查執行期間

每個審查者都有自己的對話，你可以在其中回答它的問題和核准請求，或使用 **Stop** 停止它。**Finish with N reviews** 會停止其餘審查者，並將已完成的 N 份審查交給主管模型。**Cancel review** 會結束執行，不產生報告。

審查執行期間，你可以繼續工作。Explore 中該 pull request 的預覽和側邊欄的 **Coding agents** 區段會顯示其狀態。如果在執行期間結束應用程式，**Save and quit** 會將已完成的回答保留在此裝置上，以便稍後在 Report 分頁中選擇 **Resume review**；**Discard and quit** 會放棄未完成的執行。

### 閱讀報告

報告開頭的 **Where to look** 會列出變更的檔案，並說明每個檔案被多少則發現提及、最近有多少次提交變更過該檔案，以及其中變更過的函式的複雜度有何變化。隨後是各則發現，每則都有嚴重程度和提出它的審查者數量。

- **Show in code** 會開啟發現所指的程式碼行，「上一頁」可返回報告。
- **Comment** 會開啟 Review 的評論編輯框並填入該發現的文字，供你編輯和發布。
- **Dismiss** 會將發現收合，**Undo** 可將其復原。**Copy findings** 會複製你未忽略的發現。
- **Reviewer results** 顯示每個審查者自己的回答。

當 pull request 有新提交時，報告會說明它是針對哪個修訂版本產生的。發現會跟隨其程式碼行；如果對應的程式碼行已不存在，可以將發現作為檔案評論發布。**Review again** 會開始新的執行。

如果主管模型沒有給出摘要，**Summarise again** 會使用相同的審查再次請求它。Pull request 變更後，不再提供此選項。

## 程式開發代理工作階段

GitComet Pro 會顯示你自己在其應用程式或終端機中執行、正在處理某個版本庫的程式開發代理：Claude Code、Codex、OpenCode 和 GitHub Copilot CLI。它不會啟動或控制它們。

開啟 AI 並開啟該代理的 CLI 供應商後：

- History 會標記每個使用中的工作階段所基於的提交，並依其狀態著色：正在執行、等待你處理或閒置。
- 側邊欄的 **Coding agents** 區段和一個狀態項目會列出這些工作階段。
- 工作階段的選單可以將其視窗移到最前或在代理的應用程式中開啟它，在終端機中繼續它，複製其繼續命令或工作階段 ID，以及開啟其工作區。

### 工作階段狀態掛鉤

沒有掛鉤時，GitComet Pro 會根據每個代理的記錄讀取狀態。對於 Claude Code 和 Codex，你還可以安裝掛鉤，在工作階段等待你處理時進行回報。在 Global Settings → **AI Providers** 中選擇該代理，然後選擇 **Install hooks**。GitComet Pro 會將它們寫入代理自己的設定檔案，並先將該檔案備份為 `*.before-gitcomet-pro`：

- Claude Code：`~/.claude/settings.json`（或 `CLAUDE_CONFIG_DIR` 中的資料夾）；
- Codex：`~/.codex/hooks.json`（或 `CODEX_HOME` 中的資料夾）。Codex 會先要求你在 `/hooks` 中信任新掛鉤，然後才執行它們。

每個掛鉤都會執行 GitComet Pro 自己的命令，該命令只記錄工作階段的 ID、資料夾和狀態，絕不記錄提示內容。**Uninstall hooks** 可移除它們。如果移動了應用程式，請重新安裝掛鉤。

### GNOME 上的終端機視窗

在 GNOME 上，只有 GNOME Shell 可以將其他應用程式的視窗移到最前。若要在按一下代理時將其所在的終端機視窗移到最前，請在 **AI Providers** 下選擇 **Install GNOME extension**。該擴充功能只會列出視窗並將 GitComet Pro 請求的視窗移到最前，不做其他任何事情。你需要登出並重新登入，GNOME 才會啟動新的擴充功能。

## 隱私權

- **請求會直接傳送到你選擇的供應商。** 它們不會經過 GitComet Pro 的伺服器。使用本機模型時，請求不會離開你的電腦。
- **讀取代理工作階段僅限中繼資料。** GitComet Pro 會從代理儲存在磁碟上的內容中讀取工作階段 ID、資料夾、狀態、時間和工作階段標題，絕不讀取提示內容或訊息。除非你安裝掛鉤，否則它不會向代理的設定寫入任何內容。

CLI 供應商可以做什麼取決於具體功能：

| 功能 | CLI 的執行位置及其限制 |
| --- | --- |
| 提交訊息、解釋和備註 | 一個空資料夾，每個請求執行一次，工具關閉；不保留任何內容。 |
| Resolve using AI | 你的工作區。存取等級會對其進行限制；**Full access** 則由 CLI 自行決定限制。 |
| AI 審查報告 | Pull request 的本機版本庫。**Auto** 還會讀取其外部的檔案。預設的 **Full permissions** 還可以編輯這些檔案。 |

CLI 使用你自己的登入身分及其自己的供應商。

### AI 報告傳送和保留的內容

每個審查者 CLI 會自行讀取 pull request 的本機版本庫。在 **GitComet's notes** 下，勾選還要提供給審查者的備註。Global Settings → **Code Review** 用於設定哪些備註預設勾選。

備註包括 pull request 的標題和描述、提交主旨、檢查，以及變更檔案的路徑和行數。它們還包括 GitComet 自己的度量，例如複雜度、歷史和程式碼擁有者。備註不包含任何原始碼文字。

審查者還會收到你勾選的每則指示的文字。

主管模型會收到審查者的回答和變更檔案的路徑。

報告和審查者的回答儲存在此裝置上。當你登出、移除程式碼託管平台連線或撤銷版本庫的核准時，它們會被刪除。

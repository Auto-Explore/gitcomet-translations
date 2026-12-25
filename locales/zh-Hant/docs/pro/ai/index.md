---
title: "傳送的內容與關閉 AI"
navTitle: "AI"
description: "GitComet Pro 的 AI 功能預設關閉。了解你可以使用哪些供應商、每個 AI 操作會傳送什麼，以及如何完全關閉 AI。"
section: pro-ai
sectionTitle: "AI"
sectionOrder: 105
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Pro 不使用 AI 也能運作。在你開啟之前，它的 AI 功能處於關閉狀態，並且使用的是由你選擇並自行付費的供應商。GitComet 的伺服器絕不會收到你的程式碼或請求。

## 開啟或關閉 AI

開啟 Global Settings → **AI Providers**。**AI features** 開關控制所有 AI 路徑。關閉時，不會執行任何與 AI 相關的內容，AI 檢視也會保持為空。

開關下方的 **Network** 行會用淺白的文字說明請求目前傳送到哪裡。例如：「AI features are off. Nothing is contacted.」或「Requests go to api.example.com.」

## 供應商

每個供應商都有自己的卡片和開關。開啟多個時，請求會傳送給標記為 **Default** 的供應商；選擇 **Make default** 可指定它。

- **Local model**：你電腦上的伺服器，例如 Ollama、llama.cpp 或 LM Studio。請求不會離開這台電腦。
- **OpenAI compatible**：任何支援 OpenAI API 的端點，例如 OpenRouter，使用你自己的金鑰。
- **Anthropic Messages**：使用你自己的金鑰存取 Anthropic API。
- 你已安裝並登入的 **Claude Code**、**Codex**、**OpenCode** 和 **GitHub Copilot** 命令列工具。

命令列工具會以你的登入身分向其自己的供應商傳送請求，因此適用該供應商的條款。對於提交訊息、解釋和草稿，它會在此裝置上的一個空資料夾中針對每個請求執行一次，並關閉其工具。**Resolve using AI** 和 AI 審查報告會將它作為代理在本機版本庫中執行，權限由你選擇。

你輸入的金鑰儲存在作業系統的鑰匙圈中。

## 每個 AI 操作會傳送什麼

每個會傳送 AI 請求的操作都帶有 AI 標記。在你選擇之前，其工具提示會說明它詢問什麼、傳送什麼，以及由哪個供應商、模型和推理強度來回答。例如，提交訊息草稿會傳送已暫存的差異和最近提交的主旨。

GitComet Pro 中的 AI 操作包括：

- 使用 **Write a commit message with AI** 草擬提交訊息，
- 在 History 的 **AI** 分頁中，為每個區塊加上說明，以及 **Explain this change**，
- Review 右鍵選單中的 **Explain**，用於你按一下或選取的行，
- 在 Review 的 **Context** 分頁中，為整個變更草擬摘要，
- 在 Explore 中草擬 pull request 的標題和描述，
- Pull request 的 [AI 審查報告](/gitcomet-pro/ai-features/#ai-review-reports)：由你選擇的程式開發代理進行審查，再由主管模型將它們的回答合併為發現，
- **Resolve using AI**：當合併存在 GitComet 自身無法解決的衝突時，顯示在 **Abort merge** 旁邊。它會將你的程式開發代理作為一個你可以觀察的工作階段來執行，並且絕不會提交。

不會在背景傳送任何內容。只有當你選擇帶有該標記的操作時，才會發起請求。

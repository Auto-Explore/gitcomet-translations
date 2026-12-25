---
title: "當機報告"
description: "尋找當機記錄，並附上調查所需的詳細資訊來回報當機。"
section: Troubleshooting
sectionTitle: "疑難排解"
sectionOrder: 7
order: 2
origin: ai
---

## 當機記錄

GitComet 會記錄 Rust panic、執行階段錯誤，以及意外結束的工作階段的復原資訊。記錄儲存在：

- Linux：`$XDG_STATE_HOME/gitcomet/crashes/`（後備位置：`~/.local/state/gitcomet/crashes/`）
- macOS：`~/Library/Logs/gitcomet/crashes/`
- Windows：`%LOCALAPPDATA%\gitcomet\crashes\`（後備位置：`%APPDATA%\gitcomet\crashes\`）

| 檔案 | 包含的內容 |
| --- | --- |
| `panic-*.log` | Rust panic 的詳細資訊和回溯。Difftastic 內部的 panic 不會寫入記錄；該檔案會改用逐行差異。 |
| `session-in-progress-<pid>.log` | 特定於處理程序的工作階段標記。在原生程式碼中止、處理程序被終止或介面意外結束後，它可能仍然存在。 |
| `last-runtime-error-<pid>.log` | 最近記錄的執行階段錯誤，包括其呼叫位置和可用的訊息。 |
| `pending-startup-report.log` | 為下次啟動時的通知保留的已復原當機資訊。 |

工作階段標記可能屬於仍在執行的 GitComet 執行個體。復原時會忽略這些執行個體，而不會把它們當作當機。

未正常結束的工作階段本身不會記錄堆疊或原因。在 Linux 上，報告可以指出 X11 或 Wayland 事件迴圈傳回的錯誤。Rust panic 可以提供 panic 發生處的堆疊。

## 回報當機

1. 再次啟動 GitComet。下次啟動介面時會顯示復原的報告。如果從終端機啟動，GitComet 還會在終端機中印出預先填好的議題 URL 和記錄路徑；在 Linux 和 macOS 上，請使用 `gitcomet --foreground`，使終端機保持連接並顯示整個工作階段的輸出。
2. 開啟報告並檢查預先填好的 [GitHub 議題](https://github.com/Auto-Explore/GitComet/issues)。其中包含應用程式版本、平台、可用的失敗詳細資訊和擷取的回溯。GitComet Pro 則會開啟自己的[聯絡支援表單](/gitcomet-pro/privacy-and-support/)。
3. 補充導致當機的步驟和你當時正在執行的操作。請註明安裝方式和相關的版本庫特徵，例如差異很大或正在進行合併。
4. 提交議題之前，請檢查其中的路徑或其他敏感資訊，並在需要時附上相關記錄。

在免費版中，開啟 GitHub 議題後通知仍會保留，直到你關閉它。在 Pro 中，提交成功即表示已確認所查看的事件。如果之後的啟動失敗，待處理的報告會保留。

如果應用程式開啟後很快就關閉，來不及顯示通知，請直接開啟記錄目錄，並手動建立包含相同詳細資訊的議題。

---
title: "隱私權與支援"
navTitle: "隱私權與支援"
description: "GitComet Pro 在你的電腦上保留什麼、會傳送什麼，如何從應用程式聯絡支援，以及 GitComet Pro 的當機報告如何運作。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 9
origin: ai
---

## 保留在你電腦上的內容

- **你的版本庫。** GitComet Pro 在本機處理你的 Git 版本庫。要與支援人員分享哪些檔案，由你選擇。
- **程式碼託管平台憑證。** 平台的權杖和登入資訊儲存在作業系統的鑰匙圈中。GitComet Pro 從你的電腦直接與每個平台通訊，憑證絕不會到達 GitComet Pro 的伺服器。請參閱[程式碼託管平台連線](../forge-connections/#connections-stay-on-your-device)。
- **AI 供應商金鑰**同樣儲存在鑰匙圈中，AI 請求會直接傳送到你選擇的供應商。AI 預設關閉。請參閱 [AI 功能](../ai-features/#privacy)。
- **設定和審查**儲存在 GitComet Pro 自己的 `gitcomet-pro` 資料夾中，與免費版分開。

GitComet Pro 會聯絡自己的伺服器，以便將電腦連接到你的帳號、續訂授權和檢查更新。

## 聯絡支援

選擇底部列中的 **Contact Support**，可以回報功能故障、分享改進建議或告訴我們發生了當機。

1. 選擇報告類型並描述發生的情況。
2. 保持勾選 **Send anonymously** 即可不提供回覆地址。如果希望支援人員回覆，請取消勾選並輸入你的電子郵件地址。再次勾選會清除該地址。
3. 檢查要分享的檔案的內容，然後選擇 **Add files** 或 **Paste screenshot**。你最多可以附加五個任意類型的檔案，壓縮前總計不超過 10 MiB。傳送前可以移除個別檔案。
4. 選擇 **Review report**。檢查文字、檔案名稱、大小和所有圖片縮圖。匿名報告仍可能透過你選擇分享的細節識別出你的身分。
5. 選擇 **Send report**。如果傳送失敗，可以使用已檢查的相同檔案重試。

表單包含 GitComet Pro 的版本、組建和平台。它不會查詢帳號的電子郵件，也不包含原始記錄。檔案會以原始名稱和內容送達。應用程式可以對它們進行無失真壓縮以便傳輸。

你可以將未完成的報告最小化，稍後從 **Contact Support** 繼續。你也可以寄電子郵件至 [gitcomet@gitcomet.dev](mailto:gitcomet@gitcomet.dev)。

## 當機報告

當 GitComet Pro 意外停止時，它會在下次啟動時說明這一情況，並提供透過同一表單傳送當機報告的選項。與免費版不同，它不會開啟 GitHub 議題。

啟動時的警告表示上次工作階段留下了未完成的記錄。顯示連線失敗時，可以識別所涉及的 X11 或 Wayland 事件迴圈。如果唯一的證據是工作階段記錄，應用程式會說明原因不明。僅憑該記錄無法判斷處理程序是因睡眠、系統關機還是其他事件而結束。

**Include crash diagnostics** 會分享觀察到的結束原因（如果有），以及同一工作階段擷取到 panic 時的數字堆疊位置。被外部終止的處理程序可能不會留下堆疊。你可以關閉診斷資訊，仍然傳送你的描述。報告傳送成功或明確關閉警告後，你查看過的那次工作階段的警告就會清除。

當機記錄儲存在本機，位置與免費版相同，只是在 `gitcomet-pro` 而不是 `gitcomet` 下。例如，在 Linux 上位於 `~/.local/state/gitcomet-pro/crashes/`。其他平台請參閱[當機報告](/troubleshooting/crash-reports/)。

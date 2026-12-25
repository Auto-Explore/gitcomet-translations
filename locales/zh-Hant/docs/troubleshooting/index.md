---
title: "疑難排解"
reviewedVersion: "0.3.3"
description: "診斷 GitComet 的問題，收集有用的資訊並回報問題。尋找有關 Git 設定、啟動問題、圖形、身分驗證和合併衝突的協助。"
section: Troubleshooting
sectionTitle: "疑難排解"
sectionOrder: 7
order: 1
origin: ai
---

GitComet 的行為與預期不符時，請參閱本節。

本節內容：

- [當機報告](/troubleshooting/crash-reports/)

如果進行了不需要的合併，請參閱[中止或復原合併](/getting-started/undoing-a-merge/)。

## 首先檢查

檢查問題是否已在較新的版本中修正：[更新日誌](https://gitcomet.dev/changelog/)列出了每個發行版本，[下載](https://gitcomet.dev/download/)頁面提供各平台的安裝說明。

## 缺少 Git 或 Git 版本過舊

GitComet 需要 Git 2.53 或更新版本。在 Global Settings → **Executables** 中檢查應用程式回報的版本和路徑。桌面應用程式的環境可能與終端機的環境不同。如果 Git 版本較舊，應用程式會顯示更新提示，並停用需要較新 Git 的功能，包括版本庫維護。

選擇 **System PATH** 可使用自動尋找，選擇 **Custom executable** 可明確指定 Git。你可以瀏覽到執行檔，也可以輸入其路徑並選擇 **Use Path**。如果 GitComet 開啟了提示 Git 無法使用的畫面，請使用其中的 **Open Global Settings** 動作來更正路徑。

## Linux 視窗無法開啟

請在使用中的 Wayland 或 X11 桌面工作階段中啟動 GitComet。在 WSL 中，請使用 WSLg。僅有 Wayland 的工作階段需要同時設定 `WAYLAND_DISPLAY` 和 `XDG_RUNTIME_DIR`；X11 需要 `DISPLAY`。

如果主視窗無法開啟，GitComet 的錯誤訊息會列出每個根本原因；回報問題時請附上全部內容。

如果在 Debian 或 Ubuntu 上，手動安裝的執行檔回報缺少 Fontconfig、XCB、XKB、Vulkan、EGL 或 Wayland 函式庫，請安裝 [Linux 安裝指南](/installation/linux/)中列出的執行階段函式庫。該指南包含安裝指令，以及無法執行 AppImage 的系統可用的替代方式。

## 執行 `gitcomet` 後終端機沒有輸出

在 Linux 和 macOS 上，從終端機啟動的 `gitcomet` 會在視窗開啟後與終端機分離，因此之後的記錄輸出不會顯示在終端機中，指令也會立即返回。若要在重現問題時讓 GitComet 保持連接到終端機，請執行 `gitcomet --foreground`，或設定 `GITCOMET_FOREGROUND=1`。如果指令以代碼 2 結束，表示 GitComet 在視窗開啟之前就失敗了；錯誤會印在終端機中。

## Windows 圖形問題

當 DirectX 12 在啟動時或執行期間失敗時，GitComet 會自行切換到 DirectX 11 並繼續使用它。若要自行選擇，請開啟 Global Settings → **General** → **Graphics** → **Graphics renderer**，選擇 **DirectX 11 — compatibility** 並重新啟動。若要在更新驅動程式後重新嘗試 DirectX 12，請選擇 **Automatic** 並重新啟動；已儲存的 DirectX 11 退回設定不會自動重設。參閱 [Windows 圖形算繪器](/installation/windows/#graphics-renderer)。

如果在 Global Settings 開啟之前啟動就失敗，請在 PowerShell 中使用暫時的算繪器設定啟動 GitComet：

```powershell
$env:GPUI_WINDOWS_RENDERER = "dx11"
gitcomet.exe
```

如果執行檔不在 `PATH` 中，請使用其完整路徑。該暫時設定只在這個 shell 工作階段中有效，不會變更已儲存的算繪器偏好設定。

## 版本庫維護建議

Global Settings → **Maintenance** 控制 **Recommend repository maintenance**。GitComet 每天檢查一次 Git 是否建議進行維護，並提供執行維護的選項；它不會自動開始維護。停用該設定可停止建議，或者在某個版本庫的 Git 設定中將 `maintenance.auto` 設為 `false` 以略過該版本庫。此功能需要 Git 2.53 或更新版本。

## 抓取、拉取、推送或拓製失敗

檢查遠端的 URL 和身分驗證提示。對於 SSH 遠端，請確認相符的公開金鑰已在你的 Git 託管平台上註冊，並且你的 SSH 設定可以使用私密金鑰。參閱 [SSH 金鑰](/getting-started/ssh-keys/)。

Global Settings → **Security / Privacy** 控制允許的 Git 傳輸協定。在執行子模組操作之前，GitComet 也可能要求你信任某個版本庫。操作被阻擋時，請查看提示和涉及的版本庫。

如果 Pull 無法使用，請查看其工具提示，並檢查目前分支在已命名的遠端上是否有已抓取的上游。僅有同名的遠端分支是不夠的。參閱[拉取](/getting-started/git-concepts/fetch-pull-and-push/#pull)。

自動抓取失敗時，開啟 **Pull** 下拉選單可查看原因。自動抓取不會顯示身分驗證提示；請使用 **Fetch all** 完成登入，並恢復已暫停的遠端。參閱[自動抓取](/getting-started/git-concepts/fetch-pull-and-push/#automatic-fetch)。

Git 指令在 300 秒內沒有輸出或進度時會逾時。仍在進行的傳輸可以執行更長時間。若要變更這個無活動限制，請在啟動 GitComet 所用的環境中設定 `GITCOMET_GIT_COMMAND_TIMEOUT_SECS`。開啟 **Git activity** 可查看指令、最近的進度和擷取的輸出。**Stop** 會取消操作，但不會回復已經完成的工作。

## WSL 版本庫中的變更沒有顯示

對於透過 WSL 共用（例如 `\\wsl.localhost\` 或 `\\wsl$\`）開啟的版本庫，Windows 無法傳送檔案變更通知。GitComet 會在視窗重新取得焦點時檢查這些版本庫的變更。已變更檔案清單會顯示一個帶斜線的眼睛圖示和一個 **Refresh** 按鈕，可用於立即檢查。

## 選取背景分頁時會重新載入

為了限制記憶體和開啟的檔案數量，每個視窗會讓目前版本庫和最近使用的兩個非使用中分頁保持就緒。其他分頁會釋放已載入的資料，並在你再次選取它們時重新載入；它們的選取、導覽和開啟的文件會保留。仍有操作（例如拉取、推送或提交）在執行的分頁會保持載入，直到操作完成。

如果系統的檔案描述元用盡（「Too many open files」），GitComet 會釋放非使用中的分頁並持續 30 秒，同時重新開啟目前分頁。GitComet 在啟動時會在系統的硬性限制之內，把自己的開啟檔案數限制向 8192 提高。如果在開啟許多大型版本庫時該錯誤仍然出現，請關閉一些分頁，或提高你的工作階段的硬性限制。

## 合併了錯誤的分支後找不到 Abort merge

合併進行中時，**Abort merge** 會顯示在 **MERGING** 旁邊。沒有衝突就完成的合併（包括快轉）沒有可中止的內容。以右鍵按一下目前分支在合併前指向的提交並選擇一種重設模式，或者從該提交建立新分支。重設之前請參閱[中止或復原合併](/getting-started/undoing-a-merge/)，尤其是在你有本機編輯或已經推送了該合併時。

## 無法儲存合併結果

只要結果中仍有未解決的衝突，合併檢視就會阻止儲存。使用 `Shift+F2` / `Shift+F3` 找到剩餘的衝突，選擇所需的輸入版本或編輯輸出，然後儲存。在版本庫中，**Save & stage** 還會在 Git 中將檔案標記為已解決。參閱[互動式衝突解決](/diff-and-merge-tools/#interactive-conflict-resolution)。

## 缺少提交簽章徽章

啟用 Global Settings → **Git log** → **Verify commit signatures**。關閉驗證時，**Executables** 會將 **GPG** 和 **ssh-keygen** 顯示為 **Not checked**。請檢查對應簽章格式的驗證程式是否已安裝，並且可以存取簽署者的公開金鑰。有關驗證程式設定、徽章含義以及如何重新整理快取的結果，請參閱[提交簽章徽章](/getting-started/git-concepts/history-and-head/#commit-signature-badges)。

## Difftastic 顯示逐行差異

當 Difftastic 無法比較某個檔案時，檢視器會改用逐行引擎並顯示原因。原因包括不支援的語言、剖析錯誤、原始檔超過 1 MB，以及比較耗時超過五秒。對其他檔案仍會保留你選擇的 Difftastic。參閱[使用 Difftastic 進行語法感知的差異比較](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic)。

## 自訂主題沒有出現

將 `.json` 主題套件放入[使用者主題目錄](/themes/custom-themes/#theme-file-location)，宣告 `"schema_version": 2`，並使用不與內建主題衝突的檔名和主題鍵。Global Settings → **Appearance** 會列出被略過的檔案和主題及其路徑和原因。擴充後的內建主題保留了 `github.json`、`nord.json`、`catppuccin.json` 和 `eldritch.json` 等檔名；請重新命名有衝突的自訂檔案，並為其中的主題使用唯一的鍵。參閱[主題驗證](/themes/custom-themes/#overrides-and-validation-behavior)。

## 回報可重現的問題

在 [GitHub 議題](https://github.com/Auto-Explore/GitComet/issues)中附上你的 GitComet 版本、作業系統、Git 版本、安裝方式、確切的錯誤訊息和重現步驟。如果應用程式意外結束，請使用[當機報告和記錄檔](/troubleshooting/crash-reports/)。

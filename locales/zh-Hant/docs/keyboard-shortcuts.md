---
title: "鍵盤快速鍵"
reviewedVersion: "0.4.0"
description: "GitComet 中可用鍵盤快速鍵的參考。查詢 macOS、Windows 和 Linux 上用於導覽、暫存、提交、差異和衝突解決的按鍵。"
section: Keyboard Shortcuts
sectionTitle: "鍵盤快速鍵"
sectionOrder: 5
order: 1
origin: ai
---

`Cmd` 和 `Option` 是 macOS 的輔助按鍵；Windows 和 Linux 使用 `Ctrl` 和 `Alt`。快速鍵取決於焦點所在的位置：文字輸入框、終端機、檔案編輯器和衝突輸出保留各自的編輯鍵。右鍵選單和指令面板會顯示其中可用操作的快速鍵。

在 macOS 上按 `Cmd+/`，或在 Windows 和 Linux 上按 `Ctrl+/`，可開啟可搜尋的鍵盤快速鍵速查表。狀態列中也有對應的按鈕。

## 應用程式

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 新增視窗 | `Cmd+N`, `Cmd+Shift+N` | `Ctrl+N`, `Ctrl+Shift+N` |
| 全域設定 | `Cmd+,` | `Ctrl+,` |
| 指令面板 | `Cmd+P`, `Cmd+Shift+P` | `Ctrl+P`, `Ctrl+Shift+P` |
| 鍵盤快速鍵速查表 | `Cmd+/` | `Ctrl+/` |
| 在目前檢視中搜尋 | `Cmd+F` | `Ctrl+F` |
| 開啟版本庫 | `Cmd+O` | `Ctrl+O` |
| 上一頁 / 下一頁 | `Option+Left`, `Option+Right` | `Alt+Left`, `Alt+Right` |
| 開啟工作空間 | `Cmd+Shift+R` | `Ctrl+Shift+R` |
| 前往提交、分支、標籤或修訂版本 | `Cmd+G` | `Ctrl+G` |
| 在瀏覽器中開啟版本庫的遠端位址 | `Cmd+K` | `Ctrl+K` |
| 開啟的和最近關閉的版本庫 | `Cmd+Shift+O`, `Option+Cmd+O`, `Cmd+Shift+A` | `Ctrl+Shift+O`, `Ctrl+Shift+A` |
| 在外部程式碼編輯器中開啟使用中的版本庫 | `Cmd+Shift+E` | `Ctrl+Shift+E` |
| 在 GitComet 的 Files 側邊欄中找到已開啟的檔案 | `Cmd+Shift+L` | `Ctrl+Shift+L` |
| 開啟差異中檔案的檔案歷史分頁 | `Ctrl+H` | `Ctrl+H` |
| 關閉使用中的版本庫分頁；如果沒有可關閉的版本庫分頁，則關閉視窗 | `Cmd+W` | `Ctrl+W` |
| 關閉使用中的視窗 | `Cmd+Shift+W` | `Ctrl+Shift+W` |
| 上一個版本庫分頁 | `Cmd+PageUp`, `Cmd+{`, `Option+Cmd+Left` | `Ctrl+PageUp`, `Ctrl+Shift+Tab` |
| 下一個版本庫分頁 | `Cmd+PageDown`, `Cmd+}`, `Option+Cmd+Right` | `Ctrl+PageDown`, `Ctrl+Tab` |
| 放大介面 | `Cmd++`, `Cmd+=` | `Ctrl++`, `Ctrl+=` |
| 縮小 / 重設介面比例 | `Cmd+-`, `Cmd+0` | `Ctrl+-`, `Ctrl+0` |
| 切換全螢幕 | `Ctrl+Cmd+F` | `F11` |
| 將視窗最小化 | `Cmd+M` | `-` |
| 隱藏 GitComet | `Cmd+H` | `-` |
| 隱藏其他應用程式 | `Option+Cmd+H` | `-` |
| 結束 | `Cmd+Q` | `Ctrl+Q` |

在 Windows 和 Linux 上，`Ctrl` + 捲動也會變更主視窗的介面比例。在 macOS 上請使用按鍵；按住 `Cmd` 捲動只會捲動內容。

## 版本庫和版面配置

這些快速鍵執行的指令與指令面板相同。當焦點位於終端機、右鍵選單或對話框中時，它們不起作用。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 重新載入版本庫 | `Cmd+R`, `F5` | `Ctrl+R`, `F5` |
| 抓取全部 | `Cmd+Shift+F` | `Ctrl+Shift+F` |
| 拉取 | `Cmd+Option+Down` | `-` |
| 推送 | `Cmd+Option+Up` | `-` |
| 提交變更 | `Cmd+Option+Enter` | `Ctrl+Alt+Enter` |
| 暫存所有變更 | `Cmd+Option+S` | `Ctrl+Alt+S` |
| 取消暫存所有變更 | `Cmd+Option+U` | `Ctrl+Alt+U` |
| 建立分支 | `Cmd+Option+N` | `Ctrl+Alt+N` |
| 簽出分支 | `Cmd+Option+C` | `Ctrl+Alt+C` |
| Git Flow：下一步操作 | `Cmd+Option+F` | `Shift+Alt+F` |
| 貯存變更 | `Cmd+Shift+S` | `Ctrl+Shift+S` |
| 切換側邊欄 | `Cmd+B` | `Ctrl+B` |
| 切換詳細資訊面板 | `Cmd+Option+B`, `Cmd+Shift+B` | `Ctrl+Alt+B`, `Ctrl+Shift+B` |
| 切換終端機 | `Cmd+J` | `Ctrl+J`, `Ctrl+Shift+J` |
| 在外部終端機中開啟 | `Cmd+Option+T` | `-` |

在 Windows 上，`AltGr` 會以 `Ctrl+Alt` 的形式傳給應用程式。如果某個組合鍵在你的鍵盤配置中會輸入字元，例如波蘭語配置中的 `AltGr+S`，則會輸入該字元，而不是執行快速鍵。

## 檢閱導覽

這些快速鍵在歷史、已變更檔案清單和差異之間移動焦點。請參閱[在檔案和變更之間移動](/getting-started/reviewing-changes/#move-through-files-and-changes)。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 下一個 / 上一個窗格 | `F6`, `Shift+F6` | `F6`, `Shift+F6` |
| 從歷史清單將焦點移到提交的檔案 | `Enter` | `Enter` |
| 從檔案清單將焦點移到差異 | `Enter` | `Enter` |
| 從差異返回檔案清單 | `Escape` | `Escape` |
| 從檔案清單返回歷史 | `Escape` | `Escape` |
| 展開 / 摺疊檔案清單中的資料夾或群組 | `Right`、`Left` 或 `Enter` | `Right`、`Left` 或 `Enter` |
| 篩選有焦點的檔案清單 | `Cmd+F` | `Ctrl+F` |
| 上一個 / 下一個提交 | `Option+Shift+Up`, `Option+Shift+Down` | `Alt+Shift+Up`, `Alt+Shift+Down` |
| 開啟所選提交或檔案的選單 | `Shift+F10` | `Shift+F10` |

移到上一個和下一個提交時，已開啟的提交差異會停留在同一檔案上。當差異位於[外部視窗](/getting-started/reviewing-changes/#place-the-diff-panel)中時，在已變更的檔案上按 `Enter` 會把鍵盤焦點移到該視窗，按 `Escape` 則返回主視窗。

## 在欄位和控制項之間移動

按 `Tab` 可依次向前移動到文字欄位、按鈕和其他控制項。按 `Shift+Tab` 向後移動。焦點在視窗、對話框或彈出框內循環。`Tab` 在欄位之間移動，而不會輸入定位字元；在[提交框](#commit-composer)中，它會先經過 Summary 和 Description，然後才離開。

在內建終端機中，shell 使用 `Tab` 進行自動完成。在差異檔案編輯器、Documents 編輯器和衝突輸出編輯器中，如果文字可以編輯，`Tab` 會插入定位字元。`Shift+Tab` 移到上一個控制項。如果這些編輯器中的文字是唯讀的，`Tab` 會移到下一個控制項。

## 文字輸入框

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 標準編輯快速鍵 | `Cmd+A`, `Cmd+C`, `Cmd+V`, `Cmd+X`, `Cmd+Z`, `Cmd+Shift+Z` | `Ctrl+A`, `Ctrl+C`, `Ctrl+V`, `Ctrl+X`, `Ctrl+Z`, `Ctrl+Shift+Z` |
| 字元面板 | `Ctrl+Cmd+Space` | `-` |
| 移動或選取 | `Arrows`, `Shift+Arrows` | `Arrows`, `Shift+Arrows` |
| 移到行首/行尾 | `Cmd+Left`, `Cmd+Right`, `Home`, `End` | `Home`, `End` |
| 選取到行首/行尾 | `Cmd+Shift+Left`, `Cmd+Shift+Right`, `Shift+Home`, `Shift+End` | `Shift+Home`, `Shift+End` |
| 移到文件開頭/結尾 | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 翻頁 | `PageUp`, `PageDown`, `Shift+PageUp`, `Shift+PageDown` | `PageUp`, `PageDown`, `Shift+PageUp`, `Shift+PageDown` |
| 依單字移動 | `Option+Left`, `Option+Right` | `Ctrl+Left`, `Ctrl+Right` |
| 依單字選取 | `Option+Shift+Left`, `Option+Shift+Right` | `Ctrl+Shift+Left`, `Ctrl+Shift+Right` |
| 刪除左側/右側的單字 | `Option+Backspace`, `Option+Delete` | `Ctrl+Backspace`, `Ctrl+Delete` |
| 刪除到行首/行尾 | `Cmd+Backspace`, `Cmd+Delete` | `Ctrl+Shift+Backspace`, `Ctrl+Shift+Delete` |
| 相容別名 | `Ctrl+A`、`Ctrl+C`、`Ctrl+V`、`Ctrl+X` 在文字輸入框中也有效；部分使用另一種輔助按鍵的依單字快速鍵同樣可用 | `-` |

## 提交撰寫框

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 提交已暫存的變更 | `Cmd+Enter` | `Ctrl+Enter` |
| 提交並推送 | `Cmd+Shift+Enter` | `Ctrl+Shift+Enter` |
| 從 Summary 到 Description | `Tab`、`Enter`，或在最後一列按 `Down` | `Tab`、`Enter`，或在最後一列按 `Down` |
| 從 Description 到 Summary | `Shift+Tab`、在開頭按 `Backspace`，或在第一列按 `Up` | `Shift+Tab`、在開頭按 `Backspace`，或在第一列按 `Up` |

提交快速鍵只有在提交訊息輸入框有焦點且按鈕可用時才起作用。當 **Amend previous commit** 或 **Skip hooks** 開啟時，這些快速鍵會像按鈕所示的那樣修補提交或略過掛鉤。

## 提交訊息編輯器

這些快速鍵適用於在 **Commit details** 中編輯既有提交的訊息時。其 Summary 和 Description 欄位之間的移動方式與提交框相同。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 更新提交 | `Cmd+Enter` | `Ctrl+Enter` |
| 取消編輯 | `Escape` | `Escape` |

只有在 **Update commit** 可用時才會執行更新。對於已在上游上的提交，第一次按鍵會要求確認。請參閱[編輯提交訊息](/getting-started/reviewing-changes/#edit-a-commit-message)。

## 內建終端機

這些快速鍵適用於內建終端機有焦點時。單獨的 `Ctrl+C`、`Ctrl+V` 和 `Ctrl+A` 會傳給 shell，而不由 GitComet 處理。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 複製終端機中的所選內容 | `Cmd+C` | `Ctrl+Shift+C` |
| 貼上剪貼簿文字 | `Cmd+V` | `Ctrl+Shift+V` |
| 選取終端機緩衝區的全部內容 | `Cmd+A` | `Ctrl+Shift+A` |
| 捲動終端機歷史 | `Shift+PageUp`, `Shift+PageDown`, `Shift+Home`, `Shift+End` | `Shift+PageUp`, `Shift+PageDown`, `Shift+Home`, `Shift+End` |
| 隱藏終端機 | `Cmd+J` | `Ctrl+Shift+J` |
| 鍵盤快速鍵速查表 | `Cmd+/` | `Ctrl+Shift+/` |

在 Windows 和 Linux 上，當終端機有焦點時，單獨的 `Ctrl+J` 和 `Ctrl+/` 會傳給 shell。

## History

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 上一個 / 下一個提交 | `Up`, `Down` | `Up`, `Down` |
| 上一頁 / 下一頁 | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 第一個 / 最後一個提交 | `Home`, `End` | `Home`, `End` |
| 尋找提交 | `Cmd+F` | `Ctrl+F` |
| 下一個相符項目 | `Enter`, `F3` | `Enter`, `F3` |
| 上一個相符項目 | `Shift+Enter`, `F2` | `Shift+Enter`, `F2` |
| 關閉尋找列 | `Escape` | `Escape` |

列導覽適用於歷史清單有焦點時，並會顯示所選提交的詳細資訊。沒有選取任何內容時，`PageUp` / `PageDown` 會選取第一個提交。

歷史搜尋會在整個歷史中比對摘要、作者以及至少四個十六進位字元的純文字 SHA 前綴。它支援 Match Case、Whole Word 和 Regex。`Enter` 和 `Shift+Enter` 在尋找列有焦點時起作用。請參閱[尋找提交](/getting-started/reviewing-changes/#find-a-commit)。

## 側邊欄

這些快速鍵適用於側邊欄的 Branches 清單有焦點時。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 上一個 / 下一個標題、資料夾或項目 | `Up`, `Down` | `Up`, `Down` |
| 第一列 / 最後一列 | `Home`, `End` | `Home`, `End` |
| 摺疊區段或資料夾，或顯示項目的詳細資訊 | `Space` | `Space` |
| 展開 / 摺疊有焦點的列 | `Right`, `Left` | `Right`, `Left` |
| 在歷史中顯示該項目的提交 | `Enter` | `Enter` |

## 選擇器

這些快速鍵適用於選擇器的搜尋輸入框有焦點時。在獨立的選擇器、指令面板和 Home 搜尋中，`Shift+Tab` 和 `Tab` 也會在結果之間移動。在 **Create branch** 和 **Add worktree** 等對話框中，這些鍵會在欄位之間移動。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 上一個 / 下一個結果 | `Up`, `Down` | `Up`, `Down` |
| 第一個 / 最後一個結果 | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 上一頁 / 下一頁 | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 開啟所選結果 | `Enter` | `Enter` |
| 先關閉右鍵選單，再關閉選擇器 | `Escape` | `Escape` |

## 檔案歷史分頁

這些快速鍵適用於側邊欄檔案歷史分頁的篩選輸入框有焦點時。選取提交後，會立即在主差異中顯示它。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 上一個 / 下一個提交 | `Up`, `Down` | `Up`, `Down` |
| 上一頁 / 下一頁 | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 第一個 / 最後一個提交 | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 清除篩選器 | `Escape` | `Escape` |

在差異中按 `Ctrl+H` 可開啟該分頁，在 macOS 上也是如此；`Cmd+H` 會隱藏應用程式。該快速鍵不會佔用文字輸入框的編輯鍵。請參閱[檔案歷史](/getting-started/reviewing-changes/#file-history)。

## 檔案總管

這些快速鍵適用於 Files 側邊欄有焦點時。文字編輯器和終端機保留各自的編輯鍵。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 複製 / 剪下 / 貼上 | `Cmd+C`, `Cmd+X`, `Cmd+V` | `Ctrl+C`, `Ctrl+X`, `Ctrl+V` |
| 將先前複製的檔案移動到此處 | `Option+Cmd+V` | 先剪下，再貼上 |
| 建立複本 | `Cmd+D` | `Ctrl+D` |
| 選取所有可見項目 | `Cmd+A` | `Ctrl+A` |
| 移動所選位置 | `Up`, `Down`, `Home`, `End` | `Up`, `Down`, `Home`, `End` |
| 延伸選取範圍 | `Shift` + 導覽鍵 | `Shift` + 導覽鍵 |
| 移動焦點而不變更選取 | `Cmd` + 導覽鍵 | `Ctrl` + 導覽鍵 |
| 展開資料夾 / 摺疊或前往上層資料夾 | `Right`, `Left` | `Right`, `Left` |
| 重新命名 | `F2` | `F2` |
| 展開或摺疊資料夾 | `Enter`, `Space` | `Enter`, `Space` |
| 開啟有焦點的檔案 | `Enter` | `Enter` |
| 復原 / 重做檔案操作 | `Cmd+Z`, `Cmd+Shift+Z` | `Ctrl+Z`、`Ctrl+Shift+Z` 或 `Ctrl+Y` |
| 移到垃圾桶 / 永久刪除 | `Delete`, `Shift+Delete` | `Delete`, `Shift+Delete` |
| 取消行內輸入、待處理的剪下或傳輸 | `Escape` | `Escape` |

永久刪除無法復原。請參閱[管理檔案和文件](/getting-started/reviewing-changes/#manage-files-and-documents)。

## 差異 / 衝突

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 搜尋差異 | `Cmd+F` | `Ctrl+F` |
| 在差異搜尋中插入換行符號 | `Shift+Enter` | `Shift+Enter` |
| 上一個 / 下一個搜尋相符項目 | `F2`, `F3` | `F2`, `F3` |
| 關閉搜尋、返回檔案清單，或關閉目前差異 | `Escape` | `Escape` |
| 上一個 / 下一個工作副本檔案 | `F1`, `F4` | `F1`, `F4` |
| 差異來源清單中的上一個 / 下一個檔案 | `Option+Up`, `Option+Down` | `Alt+Up`, `Alt+Down` |
| 上一個 / 下一個變更區塊 | `Up`, `Down` | `Up`, `Down` |
| 將差異捲動一頁 | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 檔案中的第一個 / 最後一個變更區塊 | `Home`, `End` | `Home`, `End` |
| 上一處變更 | `F2`, `Shift+F7` | `F2`, `Shift+F7` |
| 下一處變更 | `F3`, `F7` | `F3`, `F7` |
| 內嵌差異 | `Option+I` | `Alt+I` |
| 分割差異 | `Option+S` | `Alt+S` |
| 切換是否顯示空白字元 | `Option+W` | `Alt+W` |
| 進入或離開檔案編輯器 | `Option+E` | `Alt+E` |
| 在檔案編輯器開啟時儲存 | `Cmd+S` | `Ctrl+S` |
| 暫存目前檔案（未暫存的差異） | `Cmd+S` | `Ctrl+S` |
| 取消暫存目前檔案（已暫存的差異） | `Cmd+U` | `Ctrl+U` |
| 確認後捨棄目前檔案（未暫存的差異） | `Cmd+U` | `Ctrl+U` |
| 對所選檔案取消暫存（已暫存清單），或在確認後捨棄（未暫存清單） | `Delete`, `Backspace` | `Delete` |
| 暫存/取消暫存目前工作區檔案並前進 | `Space` | `Space` |
| 暫存所選的行或框出的變更區塊 | `S` | `S` |
| 對所選的行或框出的變更區塊取消暫存（已暫存的差異）或捨棄（未暫存的差異） | `U` | `U` |
| 複製檔案的相對路徑（工作區差異） | `Cmd+Shift+C` | `Ctrl+Shift+C` |
| 在外部程式碼編輯器中開啟檔案 | `Cmd+E` | `Ctrl+E` |
| 切換 blame | `Option+B` | `Alt+B` |
| 全選 / 複製所選的差異文字 | `Cmd+A`, `Cmd+C` | `Ctrl+A`, `Ctrl+C` |
| 三方衝突的選擇 | `A` 基礎版本、`B` 我方、`C` 對方、`D` 兩者 | `A` 基礎版本、`B` 我方、`C` 對方、`D` 兩者 |
| 兩方衝突的選擇 | `A` 本機、`B` 遠端、`C` 兩者 | `A` 本機、`B` 遠端、`C` 兩者 |
| 為目前衝突選擇第一、第二或第三個來源 | `Cmd+1`, `Cmd+2`, `Cmd+3` | `Ctrl+1`, `Ctrl+2`, `Ctrl+3` |
| 為所有衝突選擇第一、第二或第三個來源 | `Cmd+Shift+1`, `Cmd+Shift+2`, `Cmd+Shift+3` | `Ctrl+Shift+1`, `Ctrl+Shift+2`, `Ctrl+Shift+3` |
| 將目前衝突重新設為未解決 | `U` | `U` |
| 上一個 / 下一個未解決的衝突 | `Shift+F2`, `Shift+F3` | `Shift+F2`, `Shift+F3` |
| 第一處 / 最後一處差別（衝突解決器） | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 手動對齊所選的行（衝突解決器） | `Cmd+Y` | `Ctrl+Y` |
| 清除所有手動對齊 | `Cmd+Shift+Y` | `Ctrl+Shift+Y` |

搜尋支援 Match Case、Whole Word 和 Regex。搜尋開啟時，`F2` / `F3` 會在相符項目之間移動，而不是在變更之間移動。在轉譯後的 Markdown 預覽中，搜尋涵蓋轉譯後的文字，並會展開包含目前相符項目的摺疊部分。

在有焦點的差異中，`Up` / `Down` 每次框出一個變更區塊，越過第一個或最後一個變更區塊後會繼續進入上一個或下一個檔案。`Option+Up` / `Alt+Up` 和 `Option+Down` / `Alt+Down` 會直接跳到相鄰的檔案。在提交、比較、工作區和狀態清單中，`Up` / `Down`、`PageUp` / `PageDown` 和 `Home` / `End` 會選取檔案，並停在第一個或最後一個檔案上。

`S` 和 `U` 作用於所選的行；沒有選取時，則作用於框出的變更區塊。在未暫存的差異中，`U` 會直接從工作區捨棄這些行，不會詢問。在 Global Settings 中設定編輯器後，即可使用外部編輯器快速鍵。

數字快速鍵按照解決器的欄選擇：三方合併時為基礎版本、我方和對方；兩方合併時為本機、遠端和兩者。解決結果編輯器有焦點時，它們同樣有效。

檔案編輯器開啟時，無論焦點在哪裡，`Cmd+S` / `Ctrl+S` 都會儲存；在編輯器之外，該快速鍵會暫存目前檔案。在編輯器或搜尋框中輸入時，單個的衝突選擇字母不會選取來源。解決結果編輯器有焦點時，`Shift+F2` / `Shift+F3` 仍會在未解決的衝突之間移動。在該編輯器中，第一處/最後一處差別的快速鍵仍然用於移動游標。

內嵌/分割切換和 `Space` 暫存適用於原始檔案差異。若要使用原始差異控制項，請從轉譯預覽返回原始碼模式。

在有焦點的已暫存或未暫存檔案清單中，`Space` 也會作用於其中選取的單一檔案，並前進到下一個檔案。焦點仍留在清單中，因此再按一次 `Space` 會作用於下一個檔案。`Up` / `Down`、`PageUp` / `PageDown` 和 `Home` / `End` 會逐一經過清單中的檔案，並在差異中逐一開啟。在這些清單中，`Cmd+A` / `Ctrl+A` 選取所有檔案，`Cmd+S` / `Ctrl+S` 暫存所選檔案，`Cmd+U` / `Ctrl+U` 則在已暫存清單中取消暫存所選檔案，或在未暫存清單中經確認後捨棄它們。

## 圖片和圖表預覽

這些快速鍵適用於圖片有焦點時，包括圖片差異和圖片衝突預覽。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 放大 / 縮小 | `+`, `-` | `+`, `-` |
| 符合視窗 | `0` 或按兩下 | `0` 或按兩下 |
| 實際大小 (100%) | `1` | `1` |
| 圍繞指標縮放 | `Cmd` + 捲動 | `Ctrl` + 捲動 |
| 平移 | 拖曳或捲動 | 拖曳或捲動 |
| 將焦點移到 Swipe 分隔線或 Transparency 滑桿 | `Tab` | `Tab` |
| 移動分隔線或滑桿 | `Left`, `Right` | `Left`, `Right` |
| 將分隔線或滑桿移到任一端 | `Home`, `End` | `Home`, `End` |

在 Mermaid 圖表上，`Cmd` + 捲動 / `Ctrl` + 捲動會縮放圖表，按兩下則使其回到 100%。在 Windows 和 Linux 的其他位置，`Ctrl` + 捲動會變更介面比例；在 macOS 上，`Cmd` + 捲動不會。請參閱[預覽圖片和 Markdown](/getting-started/reviewing-changes/#preview-images-and-markdown)。

## 右鍵選單

| 操作 | 所有平台 |
| --- | --- |
| 移動所選位置 | `Up`, `Down`, `Tab`, `Shift+Tab` |
| 第一個 / 最後一個可用項目 | `Home`, `End` |
| 開啟子選單 | `Right`, `Enter`, `Space` |
| 返回上層選單 | `Left`, `Escape` |
| 執行所選項目或第一個可用項目 | `Enter`, `Space` |
| 關閉選單 | `Escape` |
| 執行帶標籤的項目 | 項目旁邊顯示的單字母快速鍵 |

在歷史選單中，`Right` 還會展開分支群組或標籤群組，`Left` 會將其摺疊。提交選單接受 `B` 和 `I`，分別用於一般重定基底和互動式重定基底，還接受 `M` 和 `N`，分別用於預設合併和不快轉的合併，無需開啟其子選單。

## 獨立差異視窗

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 關閉 | `Cmd+W`, `Ctrl+W`, `Escape`, `Q` | `Ctrl+W`, `Escape`, `Q` |
| 上一處變更 | `F2`, `Shift+F7` | `F2`, `Shift+F7` |
| 下一處變更 | `F3`, `F7` | `F3`, `F7` |

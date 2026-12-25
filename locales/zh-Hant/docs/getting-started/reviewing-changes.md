---
title: "檢閱變更"
reviewedVersion: "0.4.0"
description: "在 GitComet 中檢閱差異、暫存個別的行和區塊、比較修訂版本、編輯檔案，並用 blame 追蹤變更。"
section: Getting Started
sectionTitle: "快速上手"
sectionOrder: 3
order: 2
origin: ai
---

選取已變更的檔案即可開啟它的差異。未暫存的差異比較工作區與暫存區；已暫存的差異比較暫存區與目前提交。

## 尋找提交

當歷史清單處於使用中狀態時，按 `Cmd+F` 或 `Ctrl+F`。搜尋會在整個歷史中比對提交摘要或作者，包括尚未載入的列。至少包含四個十六進位字元的純文字查詢還會比對提交 SHA 的開頭。使用 **Match Case**、**Whole Word** 或 **Regex** 可以細化搜尋；只有在 Regex 關閉時才會比對 SHA 前綴。

在尋找列中使用 `Enter` / `Shift+Enter`，或使用 `F3` / `F2`，在相符項目之間移動。按 `Escape` 關閉尋找列。若要直接跳至已知的 SHA、分支、標籤或 `HEAD~3` 之類的修訂版本，請使用 `Cmd+G` 或 `Ctrl+G`。

在 macOS 上按 `Option+Shift+Up` / `Option+Shift+Down`，或在 Windows 和 Linux 上按 `Alt+Shift+Up` / `Alt+Shift+Down`，可選取上一個或下一個提交。**Commit details** 標題中的 ↑ 和 ↓ 按鈕作用相同。已開啟的提交差異會跟隨所選內容，並顯示另一個提交中的同一檔案。

## 排列已變更的檔案

版面配置按鈕會在 **Flat list**、**Tree** 和 **Groups** 之間循環切換；以右鍵按一下它可以直接選擇。Groups 會按變更類型把檔案歸入可摺疊的標題下。**Sort** 選單包含 **Edits: Repeated first**，它會把刪除行和新增行相同的檔案排在一起。未追蹤的檔案沒有逐行差異，因此不能使用該排序方式。

Global Settings → **Change tracking** 可設定已變更檔案的預設版面配置和排序方式。變更預設值會取代在各個清單中所做的選擇。

## 閱讀和搜尋差異

使用 `Option+I` / `Alt+I` 檢視內嵌差異，或使用 `Option+S` / `Alt+S` 檢視並排差異。Global Settings → **Diff** 控制預設的差異引擎、版面配置、空白字元和字母大小寫的比較、可見空白字元、自動換行、行號、註解樣式以及捲動同步。差異工具列中的齒輪選單可為目前開啟的差異變更同樣的選項。

按 `Cmd+F` 或 `Ctrl+F` 進行搜尋。搜尋框支援 **Match Case**、**Whole Word** 和 **Regex**，按 `Shift+Enter` 可插入換行符號，進行多行搜尋。搜尋開啟時，`F2` 和 `F3` 在相符項目之間移動；否則在變更之間移動。

`Option+W` / `Alt+W` 切換是否顯示空白字元；這與比較內容時忽略空白是兩回事。

**Ignore case** 預設關閉，開啟後會把僅字母大小寫不同的行顯示為未變更。如果摺疊的區塊中沒有其他變更，會顯示 **Only letter case differs.**，並提供 **Show changes**。顯示 Difftastic 結果時不能使用該選項，它也與搜尋中的 **Match Case** 無關。

**Render comments as italic** 預設關閉，開啟後，在 GitComet 醒目提示程式碼的所有地方，程式碼註解都會以斜體顯示。

標記地圖是差異旁邊的窄欄。它顯示整個檔案中變更所在的位置，並框出你正在檢視的部分；按一下即可跳轉。在齒輪選單中取消 **Show marker map** 可將其關閉。

按一下差異工具列中的檔案路徑可執行檔案操作，按一下旁邊的複製圖示可複製絕對路徑。

### 捲動瀏覽所有檔案

差異工具列中的 **∞** 按鈕可在一次顯示一個檔案和 **Scroll through all files** 之間切換；後者在一個捲動檢視中顯示所選提交、比較或變更清單的每個檔案。GitComet 會記住你的選擇。每個檔案都有自己的上下文和版面配置控制項；在差異工具列中選擇 **Full** 或 **Collapsed**，或 **Inline** 或 **Split**，則會套用於每個檔案。

### 放置差異面板

預設情況下，差異會取代歷史的位置。若要讓兩者都可見，請開啟差異工具列中的齒輪選單，然後選擇 **Panel position**：

- **Full screen** 用差異取代歷史。
- **Split above**、**Split below**、**Split left** 和 **Split right** 把差異放在歷史旁邊。
- **Left edge** 和 **Right edge** 把它放在側邊欄或詳細資訊面板的外側。
- **External window** 在單獨的視窗中開啟差異，例如在第二個顯示器上。

拖曳分隔線可調整面板大小。每個工作空間都會記住它的位置和大小。關閉外部視窗會關閉差異。該視窗開啟時，在已變更的檔案上按 `Enter` 會把鍵盤焦點移到差異，按 `Escape` 則返回主視窗。

## 在檔案和變更之間移動

當焦點位於差異中時，方向鍵會在開啟的檔案的變更之間移動：

| 按鍵 | 在有焦點的差異中 |
| --- | --- |
| `Up` / `Down` | 框出上一個或下一個變更區塊。越過第一個或最後一個變更區塊後，會開啟上一個或下一個檔案。 |
| `PageUp` / `PageDown` | 將差異捲動一頁。 |
| `Home` / `End` | 框出檔案中的第一個或最後一個變更區塊。 |
| `Option+Up` / `Option+Down`（在 Windows 和 Linux 上為 `Alt+Up` / `Alt+Down`） | 開啟差異來源清單（例如提交、比較或狀態清單）中的上一個或下一個檔案。 |
| `F1` / `F4` | 開啟上一個或下一個工作副本檔案。 |
| `Escape` | 將焦點返回到檔案清單。它會先關閉搜尋或離開檔案編輯器。 |

當焦點位於檔案清單中時，`Up` / `Down`、`PageUp` / `PageDown` 和 `Home` / `End` 會選取檔案，並在差異中逐一開啟，到第一個或最後一個檔案為止。`Enter` 將焦點移入差異，或展開和摺疊資料夾或群組；`Left` 和 `Right` 也可以摺疊和展開它們。`Cmd+F` 或 `Ctrl+F` 篩選有焦點的清單，`Shift+F10` 開啟所選檔案的選單。`Escape` 返回歷史圖。

在歷史清單中，`Enter` 將焦點移到所選提交的檔案。`F6` 和 `Shift+F6` 在側邊欄、主窗格（歷史或差異）和可見的檔案清單之間向前和向後移動焦點。衝突解決器有自己的導覽方式；請參閱[鍵盤快速鍵](/keyboard-shortcuts/#diff-conflict)。

新增和刪除的檔案會在一側顯示整個現有檔案，包括圖片預覽。這類變更不會出現空白的對側窗格。

## 使用 Difftastic 進行語法感知的差異比較

GitComet 有兩種差異引擎。預設的 **Line by line** 比較變更的行和單字。**Difftastic** 會剖析兩個版本，只醒目提示變更的語彙單元，因此重新格式化或重新換行的程式碼產生的干擾更少。在 Global Settings → **Diff** → **Diff engine** 中選擇預設引擎。若要切換單一差異檢視器，請開啟其工具列中的齒輪選單，然後選擇 **Use default**、**Line by line** 或 **Difftastic**；該選擇會保持到檢視器關閉為止。

Difftastic 可用於分割版面和內嵌版面，未變更的區域可以摺疊或完整顯示。當兩個版本僅格式不同時，摺疊檢視會回報 **No syntactic changes; text differs**，並提供 **Show full text** 和 **Show line changes**。顯示 Difftastic 結果時，不能忽略空白；你儲存的空白設定會保留。

如果 Difftastic 無法比較某個檔案，例如語言不受支援、剖析出錯、原始檔超過 1 MB 或比較耗時超過五秒，檢視器會顯示逐行差異和原因。圖片、二進位和衝突檢視不受影響。

部分暫存仍然可用：選取整行，或使用變更區塊邊欄中的操作來暫存、取消暫存或捨棄。不支援語彙單元層級的選取。有關詳細資訊，請參閱 [Difftastic 指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/difftastic.md)。

## 只暫存屬於該提交的內容

GitComet 支援在三個層級上暫存和取消暫存：

| 範圍 | 使用方法 |
| --- | --- |
| 整個檔案 | 使用檔案的暫存或取消暫存操作，或在未暫存的差異中按 `Cmd+S` / `Ctrl+S`，在已暫存的差異中按 `Cmd+U` / `Ctrl+U`。在原始的工作區差異中，`Space` 還會前進到相鄰的檔案。 |
| 區塊 | 使用差異邊欄中變更區塊的操作，或用 `Up` / `Down` 框出該區塊，然後按 `S` 暫存它。 |
| 個別的行 | 使用邊欄中的行暫存控制項，或選取行後按 `S`。在已暫存的差異中，`U` 取消暫存所選內容；在未暫存的差異中，`U` 捨棄所選內容。 |

部分暫存之後，請檢閱已暫存的差異。同一個檔案可能同時出現在已暫存和未暫存清單中，因為該檔案中選入下一次提交的只是部分變更。

捨棄區塊會移除工作區中的那些編輯。取消暫存會把編輯保留在磁碟上，並將它們從下一次提交中移除。暫存仍含有衝突標記的內容之前，GitComet 會要求確認。在未暫存的差異或清單中，`Cmd+U` / `Ctrl+U` 會在確認後捨棄整個檔案。在有焦點的檔案清單中，`Delete` 的作用與 `Cmd+U` / `Ctrl+U` 相同：在已暫存清單中取消暫存所選檔案，在未暫存清單中詢問是否捨棄它們。在 macOS 上，也可以使用 `Backspace`。

若要從磁碟中刪除已變更的檔案，請以右鍵按一下它並選擇 **Delete file**，然後選擇 **Move to Trash**。該檔案已暫存的內容會保持已暫存狀態。

當暫存、取消暫存或捨棄使開啟的檔案在其清單中不再有變更時，差異會開啟該清單中的下一個檔案；如果已到末尾，則開啟上一個檔案。若要改為停留在該檔案上，請關閉 Global Settings → **Change tracking** → **Automatically open the next file when the current one has no changes left**。關閉該設定後，捨棄整個檔案會關閉其差異。無論如何設定，`Space` 和 Stage/Unstage 按鈕都會移到下一個檔案。

## 在其他工具中開啟差異

以右鍵按一下已提交、已暫存、未暫存或正在比較的檔案，然後選擇 **View diff in external tool**。GitComet 會把兩個版本的暫時副本交給該工具，並保持你的本機版本庫不變。有衝突的檔案在 **Resolve conflicts** 旁邊提供 **Open in external merge tool**。

GitComet 使用你的 Git 設定中的工具：差異使用 `diff.guitool`，其次是 `diff.tool`；合併使用 `merge.tool` 或 `merge.guitool`。若要使用其他工具，請在 Global Settings → **Diff** → **External diff command** 中輸入指令，例如 `meld $1 $2`，或在 **External merge command** 中輸入指令，例如 `kdiff3 $1 $2 $3 -o $4`。

## 加密檔案和經過篩選的檔案

對於 Git 以其他形式儲存的檔案，例如用 git-crypt 或 transcrypt 加密的檔案，如果其差異驅動程式有 `textconv` 指令，就會像 `git diff` 一樣顯示可讀的差異。這些檔案只能整個暫存、取消暫存和捨棄，並且不能使用 **Blame**。在鎖定的 git-crypt 版本庫中，這些檔案顯示為二進位檔案。請參閱[篩選檔案指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/filtered-files.md)。

## 檢閱大型檔案

Git LFS 和 git-annex 檔案在已變更檔案清單和提交詳細資訊中帶有狀態標籤。它們的差異卡片顯示物件資訊，以及實際內容在本機是否可用。安裝 `git-lfs` 或 `git-annex` 即可啟用它們的指令；Global Settings → **Executables** 顯示 GitComet 是否能找到它們。

對於 LFS 檔案，差異卡片中的 **Download content** 會抓取所顯示的修訂版本，而不變更工作檔案。已變更檔案那一列的下載操作會下載並簽出該檔案。LFS 檔案只能整個暫存和取消暫存；由於 Git 儲存的是指向完整內容的指標，因此不能使用行和區塊操作。[LFS 指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-lfs.md)介紹了追蹤、鎖定和傳輸。

對於 annex 管理的檔案，使用 **Get content** 取得內容，使用 **Where is it?** 檢視記錄的位置。git-annex 側邊欄和檔案選單提供複製、移動、捨棄和 special remote 操作。有關副本數量保護、調整後的分支和同步設定，請參閱 [git-annex 指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-annex.md)。

## 比較提交、分支和標籤

1. 以右鍵按一下第一個提交、分支或標籤，開啟 **Compare**，然後選擇 **Mark … for comparison**。
2. 以右鍵按一下第二項，開啟 **Compare**，然後選擇 **Compare with …**。
3. 選取已變更的檔案以檢視其差異。

完成後，在同一選單中選擇 **Clear comparison mark**。若要把修訂版本與目前檔案進行比較，請在該處選擇 **Compare with working tree**。工作區檔案發生變化時，該比較會重新整理。

若要把所選的檔案變更帶到目前分支上，請在提交或符合條件的比較中選取檔案，以右鍵按一下並選擇 **Apply change** 或 **Apply changes**。確認時會詢問是否立即提交：**Yes** 會套用並提交；**No** 只套用而不建立提交，讓你可以先檢查結果。這會套用所選的變更，而不是用整個歷史快照取代每個檔案。

## 編輯提交訊息

選取一個提交，然後按一下 **Commit details** 中提交訊息旁邊的鉛筆圖示。編輯 **Summary** 和 **Description**，它們的用法與[提交框](/getting-started/#write-the-commit-message)中相同，然後選擇 **Update commit**，或按 `Cmd+Enter` / `Ctrl+Enter`。**Cancel** 或 `Escape` 會捨棄對訊息的編輯。

無法編輯時，鉛筆圖示的提示會說明原因。較早的提交必須位於目前分支已載入的線性歷史中，並且之後沒有合併阻礙改寫；請先提交或貯存已追蹤的變更。合併提交和根提交只有在它們是 HEAD 時才能編輯。

更新訊息會改寫該提交，也可能改寫其後代提交。當 GitComet 發現該提交已在設定的上游上時，會在更新前要求確認。請就已發布歷史的變更與協作者協調；推送改寫後的分支可能需要帶租約的強制推送。如果還需要重新排序、壓縮或捨棄提交，請使用[互動式重定基底編輯器](/getting-started/git-concepts/rebase/)。

## 編輯工作區檔案

按 `Option+E` / `Alt+E` 進入或離開內建編輯器，或以右鍵按一下文字差異並選擇 **Edit file**。檔案路徑旁邊的圓點表示有未儲存的編輯。編輯器提供語法醒目提示；編輯器開啟時，無論焦點在哪裡，`Cmd+S` / `Ctrl+S` 都會儲存。你可以在 Global Settings → **File editing** 中啟用 **Auto-save edits**。

儲存會變更磁碟上的檔案。請在提交之前單獨檢閱並暫存這些編輯。在編輯器之外，同一快速鍵會暫存目前檔案。

使用 `Cmd+Shift+E` / `Ctrl+Shift+E` 可在你設定的外部程式碼編輯器中開啟目前版本庫。`Cmd+Shift+L` / `Ctrl+Shift+L` 會在 GitComet 的 **Files** 側邊欄中找到已開啟的檔案。

## 管理檔案和文件

**Files** 側邊欄支援 New File、New Folder、Cut、Copy、Paste、Duplicate、Rename、Trash 和永久刪除。檔案操作會變更工作區，但不會暫存變更。當焦點位於檔案總管中時，使用 `F2` 重新命名，使用 `Cmd+Z` / `Ctrl+Z` 復原支援的檔案操作。永久刪除需要確認且無法復原；檔案操作的復原歷史在應用程式重新啟動後不會保留。

底部列的 **Documents** 按鈕會開啟最近使用和未儲存檔案的選擇器，其中有 **Open File** 和 **Save All** 操作。你可以開啟和編輯版本庫之外的文件。屬於某個版本庫的檔案會轉到該版本庫的分頁。有關剪貼簿、拖放和復原行為，請參閱[檔案管理指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/file-management.md)。

在 Documents 中輸入絕對路徑或以 `~/` 開頭的路徑，即可直接開啟檔案。選擇器會在視窗和工作階段之間記住最多 50 個最近使用的路徑；移除最近使用的項目不會刪除檔案。切換分頁或關閉檢視器時，未儲存的緩衝區仍然可用，但請在結束應用程式之前儲存它們。

Files 側邊欄預設顯示隱藏檔案、隱藏被忽略的檔案，並排除 `.git`。透過其可見性控制項可以變更顯示的內容。在檔案總管中拖曳檔案預設是移動；在 macOS 上按住 `Option`，或在 Windows/Linux 上按住 `Ctrl`，則為複製。從其他應用程式拖入檔案預設是複製；按住 `Shift` 則為移動。名稱衝突時，GitComet 會提供兩者都保留、取代或略過等選擇。

## 預覽圖片和 Markdown

GitComet 會轉譯圖片、SVG、Markdown 和 Mermaid 圖表，既適用於單一檔案，也適用於差異。若要使用原始差異導覽和暫存控制項，請返回原始碼模式。

### 圖片

圖片檔案、圖片差異和圖片衝突預覽支援縮放和平移。底部列提供 **Fit**、**Actual size**、從 1% 到 6400% 的縮放級別，以及取樣選單。拖曳或捲動可平移，按住 `Cmd` 或 `Ctrl` 並捲動可圍繞指標縮放，按兩下可符合視窗。在 100% 時，無論介面縮放比例如何，一個圖片像素都對應螢幕上的一個實體像素。

**Auto** 取樣模式在 300% 以下平滑圖片，從 300% 起顯示清晰的像素；**Smooth** 和 **Pixels** 在所有縮放級別下使用同一種方式。該選擇適用於所有視窗，重新啟動後仍會保留。SVG 始終以向量方式轉譯，沒有取樣選單。

當兩個修訂版本都有圖片時，底部列會提供三種比較檢視：

| 檢視 | 顯示內容 |
| --- | --- |
| **Side by side** | 新舊圖片顯示在各自的窗格中。這是預設檢視。兩個窗格同步縮放和平移；關閉 **Linked zoom & pan** 可讓每張圖片使用各自的控制項。 |
| **Swipe** | 舊圖片在分隔線左側，新圖片在右側。拖曳分隔線，或按 `Left` / `Right`。 |
| **Transparency** | 兩張圖片的混合。拖曳滑桿，或按 `Left` / `Right`，可變更新圖片的顯示程度。 |

`Tab` 將焦點移到分隔線或滑桿，`Home` 和 `End` 將其移到兩端，按兩下則使其回到 50%。**Transparency grid** 會在透明像素後面繪製棋盤格。GitComet 會記住檢視和格線設定。

對於動畫 GIF 或 WebP，**Pause to inspect** 會定格目前影格，並以完整細節顯示。

### Markdown

Markdown 預覽還會轉譯常見的 HTML，例如標題、強調、連結、清單、引用、程式碼、表格和圖片。`<details>` 部分預設關閉，除非它帶有 `open` 屬性；按一下其標題，或將焦點移到標題並按 `Enter` 或 `Space`，即可切換。差異預覽會展開顯示每個部分。

拖曳可選取文字，按兩下可選取單字，按三下可選取一列，然後用 `Cmd+C` / `Ctrl+C` 複製。按一下連結可開啟其選單，按住 `Cmd` 或按住 `Ctrl` 再按一下可直接開啟連結。`Cmd+F` / `Ctrl+F` 會搜尋轉譯後的文字，並展開包含目前相符項目的摺疊部分。

### Mermaid 圖表

Markdown 預覽會轉譯 Mermaid 圖表，GitComet 還可以預覽獨立的 `.mmd` 和 `.mermaid` 檔案。在 Markdown 中，請使用標記為 `mermaid` 或 `mmd` 的圍欄程式碼區塊：

````markdown
```mermaid
flowchart LR
    Review --> Stage --> Commit
```
````

圖表在本機轉譯，不需要瀏覽器或網路服務。按住 `Cmd` 或 `Ctrl` 並捲動可在 50% 到 400% 之間縮放，按兩下可回到 100%。拖曳圖表，或使用圖表超出邊框時出現的捲軸，即可平移。在 Markdown 中，一般捲動仍會捲動文件。

Markdown 預覽中的每個圖表都有 **Preview | Code** 切換，可顯示其原始碼。高度超過 320 px 的圖表帶有 **Collapse diagram** 列，**Show full diagram** 會將其重新展開。GitComet 會在本次工作階段的剩餘時間內記住這兩項選擇。

原生轉譯器支援 23 種圖表，包括流程圖、循序圖和 GitGraph。它支援 mermaid.js 語法和設定的一個子集：不受支援的設定會產生診斷資訊，格式錯誤的輸入會顯示其原始碼和錯誤。圖表原始碼的大小上限為 1 MiB。

差異和編輯器為許多程式設計、設定和標記語言提供語法醒目提示。支援的語言會隨版本增加；新增內容請參閱[更新日誌](https://gitcomet.dev/changelog/)。

## 用 blame 追蹤某一行

對開啟的檔案使用 **Blame / Annotate**，可檢視每一行由哪個提交引入。GitComet 會根據新舊程度為標註著色，並區分已暫存和未暫存的本機變更。選取標註可轉到關聯的提交，或使用[檔案歷史](#file-history)檢視隨時間發生的變更。

## 檔案歷史

**File history** 會在左側邊欄中開啟 **History** 分頁，位於 Branches 和 Files 旁邊。可以透過以下方式開啟：在差異中按 `Ctrl+H`（在 macOS 上也是如此）、差異或檔案右鍵選單中的 **File history**、差異中的 **Working tree** 修訂版本徽章，或指令面板（可在其中選擇任意已追蹤的檔案）。

該分頁列出變更過該檔案的提交，並會追蹤重新命名。選取提交，或在分頁的篩選器中使用 `Up` / `Down`，即可在主差異中顯示它。分頁標題中的 **Diff / File** 開關用於在該提交的變更和該提交時的整個檔案之間切換。可按 SHA、摘要或作者篩選；`Escape` 清除篩選器，**×** 按鈕關閉分頁。列的右鍵選單可以開啟該修訂版本或其父版本、顯示檔案的變更、在主歷史中找到該提交，或複製其 SHA。重新命名過的檔案會以它在該提交中的名稱開啟。

完整的按鍵參考請參閱[鍵盤快速鍵](/keyboard-shortcuts/)。對於有衝突的檔案，請繼續閱讀[互動式衝突解決](/diff-and-merge-tools/#interactive-conflict-resolution)。

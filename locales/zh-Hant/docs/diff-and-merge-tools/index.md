---
title: "差異與合併工具"
description: "將 GitComet 作為獨立的 Git difftool 或 mergetool 使用，可以無介面執行，也可以使用圖形介面。設定 Git 整合、比較檔案，並以互動方式解決衝突。"
section: Diff and Merge Tools
sectionTitle: "差異與合併工具"
sectionOrder: 4
order: 1
origin: ai
---

## 用作 Git difftool / mergetool

GitComet 可以作為獨立的差異與合併工具，由 `git difftool` 和 `git mergetool` 呼叫。

它同時支援用於命令列工作流程的**無介面**模式和開啟互動式視窗的**圖形介面**模式。你也可以直接在版本庫瀏覽器中解決衝突。

## 互動式衝突解決

1. 在版本庫中選取有衝突的檔案，或在完成下面的設定後執行 `git mergetool --gui`。
2. 檢閱已對齊的輸入和可編輯的輸出。在三方檢視中，**Base** 是共同祖先，**Ours** 是本機輸入，**Theirs** 是傳入的輸入。重定基底期間請仔細查看窗格標籤：Git 的 ours/theirs 角色取決於重定基底操作。
3. 檔案開啟時，GitComet 會自動解決相同的編輯和其他高可信度的情況。狀態摘要會回報總數、自動解決和未解決的衝突區塊數量。
4. 使用 `Shift+F2` 和 `Shift+F3` 逐一檢視未解決的衝突。選擇其中一個輸入、兩者都保留，或編輯結果。**Both** 會先放我方內容，再放對方內容，因此請檢查合併後的順序。
5. 在版本庫瀏覽器中，選擇 **Save & stage** 可寫入已解決的檔案，並在 Git 中將其標記為已解決。**Save** 只寫入結果而不暫存。獨立的 mergetool 使用 **Save & close** 寫入合併結果並結束。
6. 解決所有有衝突的檔案後，繼續被中斷的合併、重定基底或揀選。

只要輸出中仍有未解決的衝突，儲存操作就保持停用。鍵盤上的選擇取決於檢視：

| 檢視 | 選擇鍵 | 數字快速鍵 |
| --- | --- | --- |
| 三方 | `A` Base、`B` Ours、`C` Theirs、`D` Both | `Cmd+1` / `Ctrl+1` Base、`Cmd+2` / `Ctrl+2` Ours、`Cmd+3` / `Ctrl+3` Theirs |
| 兩方 | `A` Local、`B` Remote、`C` Both | `Cmd+1` / `Ctrl+1` Local、`Cmd+2` / `Ctrl+2` Remote、`Cmd+3` / `Ctrl+3` Both |

數字快速鍵與 KDiff3 一致，在編輯結果時同樣有效。加上 `Shift`，例如 `Cmd+Shift+2` / `Ctrl+Shift+2`，可將該輸入套用於檔案中的所有衝突。`U` 會將目前衝突重新設為未解決。大段移動需要手動對齊時，請選取對應的原始碼行，然後按 `Cmd+Y` / `Ctrl+Y`。使用 `Cmd+Shift+Y` / `Ctrl+Shift+Y` 清除手動對齊。有關導覽和焦點規則，請參閱[鍵盤快速鍵](/keyboard-shortcuts/)。

解決器旁邊的窄欄是標記地圖：它顯示衝突和變更在整個檔案中的位置，按一下即可跳轉。

若要在其他合併工具中解決檔案，請以右鍵按一下有衝突的檔案，然後選擇 **Open in external merge tool**。有關 GitComet 如何選擇工具，請參閱[在其他工具中開啟差異](/getting-started/reviewing-changes/#open-a-diff-in-another-tool)。

若要在版本庫瀏覽器中放棄合併，請選擇版本庫動作列中 **MERGING** 旁邊的 **Abort merge** 並確認。這會捨棄該合併的衝突解決工作。有關取消正在進行的合併或撤回已完成的合併，請參閱[中止或復原合併](/getting-started/undoing-a-merge/)。

## 設定 / 解除安裝

將 GitComet 與 Git 整合的建議方式，是讓 GitComet 替你設定工具項目。

使用已安裝的 `gitcomet` 指令；如果你是手動安裝的 AppImage、可攜式壓縮檔或 macOS 磁碟映像檔，請使用執行檔的完整路徑。

```bash
# Configure Git globally to use GitComet for both difftool and mergetool
gitcomet setup

# Remove GitComet integration safely
gitcomet uninstall
```

使用 `--local` 只針對目前版本庫，而不變更全域 Git 設定。

使用 `--dry-run` 可在套用變更之前印出指令。

`setup` 會用 `guiDefault=auto` 註冊無介面和圖形介面兩種版本，因此有顯示器時 Git 會選擇圖形介面，否則退回到無介面。

`setup` 和 `uninstall` 設計為可以重複執行而結果不變。

`uninstall` 移除的是 Git 整合，而不是應用程式。設定時會在必要時備份共用的 Git 設定；解除安裝時，只有這些設定仍為安裝程式寫入的值才會還原備份，你之後變更過的設定會保留。

設定完成後，在版本庫中執行這些指令：

```bash
# Review unstaged changes in a window
git difftool --gui

# Review staged changes in a window
git difftool --gui --cached

# Resolve files left conflicted by a merge, rebase, or cherry-pick
git mergetool --gui
```

## Difftool 模式

當需要 GitComet 比較檔案的兩個版本時，使用 difftool 模式。

```bash
gitcomet difftool --local <path> --remote <path> [--path <display_name>] [--label-left <label>] [--label-right <label>]
```

當 Git 將 GitComet 作為 difftool 呼叫時，GitComet 還可以從環境變數中讀取 `LOCAL` 和 `REMOTE` 作為後備。

不帶 `--gui` 直接呼叫 difftool 時，會將差異印到標準輸出。若要在視窗中比較任意檔案：

```bash
gitcomet difftool --gui --local before.txt --remote after.txt
```

該視窗支援兩種差異引擎：使用差異工具列中的齒輪選單可切換到 [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic)。目錄、二進位檔案和非 UTF-8 檔案、符號連結以及過大的檔案仍使用修補檔檢視。

## Mergetool 模式

當需要 GitComet 協助解決合併衝突並寫入合併後的輸出檔案時，使用 mergetool 模式。

```bash
gitcomet mergetool --local <path> --remote <path> --merged <path> [--base <path>] [--label-local <label>] [--label-remote <label>] [--label-base <label>]
```

由 Git 呼叫時，GitComet 還會從環境變數中讀取 `LOCAL`、`REMOTE`、`MERGED` 和 `BASE`。

對於雙方都新增同一檔案的衝突 (add/add)，`--base` 是選用的。

加上 `--gui` 會開啟互動式合併視窗，而不是在命令列中解決。如果視窗無法寫入合併後的檔案，它會保持開啟，並提供 **Retry** 和 **Save As…**。輸出檔案不能是符號連結。

### 合併選項

| 選項 | 作用 |
| --- | --- |
| `--conflict-style <STYLE>` | `merge`（預設）、`diff3` 或 `zdiff3` |
| `--diff-algorithm <ALGORITHM>` | `myers`（預設）或 `histogram` |
| `--marker-size <N>` | 衝突標記的寬度。必須大於 0。預設為 `7` |

明確指定的參數優先。沒有這些參數時，GitComet 會先從 Git 設定中讀取 `merge.conflictstyle` 和 `diff.algorithm`，然後才使用上面的預設值。

## 自動解決

`gitcomet mergetool --auto` 會嘗試在不開啟視窗的情況下解決所有衝突。在最初的三方合併之後，它會執行一組啟發式檢查：

- **兩邊相同的偵測**：雙方做了同樣的變更，因此任一邊都正確
- **單邊變更的偵測**：一邊仍與基礎版本一致，另一邊有變化
- **僅空白差異的正規化**：兩邊只有空白字元不同
- **拆分為子區塊**：將較大的衝突區塊拆成按行劃分的小區塊，這些小區塊通常可以各自順利合併

如果所有衝突都已解決，GitComet 會寫入沒有衝突的輸出並**以 0 結束**。如果仍有衝突，它會寫入衝突標記並**以 1 結束**，這正是 `git mergetool` 所預期的慣例。因此該參數可用於指令碼和 CI，因為在那裡結束狀態就是全部答案。

請與 `--conflict-style diff3` 或 `zdiff3` 一起使用。啟發式檢查會將每一邊與共同祖先進行比較，因此如果檔案中沒有基礎內容，可供它們使用的資訊就少得多。

`--auto-merge` 可作為與 Meld 相容的別名使用。

互動式視窗會在檔案開啟時套用高可信度的規則，並把僅有空白差異的部分留給你決定。命令列的 `--auto` 模式還會啟用空白正規化，這可能會隱藏有意義的縮排變更。提交之前請檢閱它的輸出，對縮排敏感的語言尤其如此。

### 結束狀態

| 代碼 | 意義 |
| --- | --- |
| `0` | 操作已成功完成；對於合併，已寫入解決後的輸出。 |
| `1` | 仍有合併衝突，或者互動式合併在沒有完成結果的情況下被取消。 |
| `2` | 參數、輸入/輸出或內部錯誤導致操作無法完成。 |

## 相容性

GitComet 支援 KDiff3 和 Meld 風格的呼叫形式，包括：

- `--L1`、`--L2` 和 `--L3`
- `-o`、`--output` 和 `--out`
- `--base`
- 位置參數

因此，GitComet 適合在現有的 difftool 和 mergetool 設定中直接取代原有工具。

## 另請參閱

- [GitComet 合併工具](https://gitcomet.dev/merge-tool/)：輔助衝突解決的運作方式，以及三方檢視提供的功能。
- [GitComet 與 KDiff3 比較](https://gitcomet.dev/compare/kdiff3/)：參數層級的相容性，以及哪些內容可以沿用。

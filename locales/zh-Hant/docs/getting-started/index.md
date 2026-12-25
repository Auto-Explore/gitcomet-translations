---
title: "快速上手"
description: "在 GitComet 中開啟或拓製版本庫、檢閱變更、暫存並完成第一次提交，以及與遠端同步。設定 Git、你的身分和工作空間。"
section: Getting Started
sectionTitle: "快速上手"
sectionOrder: 3
order: 1
origin: ai
---

[安裝 GitComet](/installation/) 後，開啟一個版本庫，完成一輪檢閱、暫存和提交。

## 檢查 Git 和你的身分

GitComet 需要 Git 2.53 或更新版本。在 macOS 上用 `Cmd+,`，在 Windows 和 Linux 上用 `Ctrl+,` 開啟 Global Settings，然後選擇 **Executables** 查看偵測到的版本和路徑。如果你想用的 Git 不在應用程式的 `PATH` 中，請選擇自訂執行檔。

Git 會在提交中使用你設定的姓名和電子郵件。如果還沒有設定，請在版本庫中執行以下指令，為該版本庫進行設定：

```bash
git config user.name "Your Name"
git config user.email "you@example.com"
```

如果希望所有版本庫預設使用同一身分，請改用 `git config --global`。

## 開啟或拓製版本庫

- **開啟現有版本庫：**按 `Cmd+O` 或 `Ctrl+O`，選擇版本庫資料夾。也可以將版本庫資料夾拖進 GitComet。
- **拓製遠端版本庫：**選擇 **Clone repository**，然後輸入遠端 URL 和目的地。拓製對話框會顯示進度，並可隨時取消。
- **新建版本庫：**選擇 **Initialize repository**，或依照[初始化](/getting-started/git-concepts/init/)操作，然後在 GitComet 中開啟該資料夾。

**Open repository**、**Clone repository** 和 **Initialize repository** 位於應用程式選單，以及版本庫分頁後面的 **+** 選單中。指令面板（`Cmd+P` 或 `Ctrl+P`）中也有。

如果終端機中可以使用 `gitcomet` 指令，你可以直接開啟版本庫：

```bash
gitcomet /path/to/repo
```

在 Linux 和 macOS 上，GitComet 視窗開啟後指令就會返回，關閉終端機後應用程式仍會繼續執行。如果想讓 GitComet 保持與終端機連結，例如查看記錄輸出，或讓指令碼等到視窗關閉，請傳入 `--foreground` 或設定 `GITCOMET_FOREGROUND=1`：

```bash
gitcomet --foreground /path/to/repo
```

`git difftool` 和 `git mergetool` 工作階段一律會等待工具視窗關閉。

GitComet 在分頁中開啟版本庫。用 `Cmd+Shift+O` 或 `Ctrl+Shift+O` 尋找已開啟和最近關閉的版本庫；清單會保留最近的 150 個版本庫。

## 工作空間與視窗

工作空間將一個視窗中的版本庫組織在一起。用 `Cmd+N` 或 `Ctrl+N` 開啟新視窗，然後在其中開啟版本庫。在 Global Settings → **Workspaces** 中可以管理已儲存的工作空間，以及它們的名稱、顏色和主題覆寫。

在工作空間中開啟一個版本庫後，工作空間就會儲存。為它設定名稱、標題列顏色或主題後，即使關閉了最後一個版本庫，它也會保留。

按 `Cmd+Shift+R` 或 `Ctrl+Shift+R` 開啟已儲存的工作空間。如果目前視窗是空的，工作空間會在這裡開啟；否則 GitComet 會切換到或開啟該工作空間自己的視窗。要重新整理分頁，請以右鍵按一下版本庫分頁，開啟 **Move**，然後選擇 **Move to new window** 或某個已命名的工作空間。

同一版本庫中已開啟的工作區在每個視窗中共用一個[分頁群組](/getting-started/git-concepts/worktree/#worktree-tab-groups)。

工作空間用來在 GitComet 中組織專案。[連結的工作區](/getting-started/git-concepts/worktree/#linked-worktrees)則是另外的 Git 簽出；你可以像開啟其他版本庫一樣，在工作空間的分頁中開啟這些工作區。

## 為版本庫命名

GitComet 預設以資料夾名稱顯示版本庫。要顯示其他名稱，請在應用程式選單中選擇 **Repository Settings**，或以右鍵按一下版本庫分頁並選擇 **Repository Settings**。輸入 **Repository name**，然後選擇 **Save**。清空該欄位並儲存，即可恢復資料夾名稱。

該名稱會顯示在 Home、版本庫選擇器和分頁群組標題中，該份拓製的所有工作空間和連結的工作區都共用它。GitComet 將名稱儲存在你的電腦上。資料夾、Git 設定和遠端都保持不變。參閱[版本庫設定指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/repository-settings.md)。

## 熟悉介面

| 區域 | 用途 |
| --- | --- |
| 版本庫分頁 | 不必開啟其他應用程式就能在專案之間切換。 |
| 側邊欄 | 瀏覽分支、遠端、標籤、工作區、子模組、貯存和檔案，或追蹤單一檔案的歷史。 |
| History | 選擇一個提交，查看它的訊息和變更的檔案。 |
| 工作副本和已暫存的檔案 | 檢閱目前的編輯，選擇哪些內容進入下一次提交。 |
| 差異面板 | 閱讀變更、暫存選取的部分、編輯檔案或解決衝突。 |
| 終端機 | 在圖形介面旁執行版本庫的 shell 指令。 |
| 文件 | 開啟最近使用的檔案或獨立檔案，包括版本庫以外的檔案。 |

在側邊欄的 **Tags** 區段選擇一個標籤，即可在 History 中顯示它指向的提交。以右鍵按一下標籤並選擇 **Focus**，可以[顯示從該標籤可到達的歷史](/getting-started/git-concepts/history-and-head/#filter-and-inspect-history)。

按一下側邊欄中的一列，可以在它下方展開詳細資料和操作；也可以用游標停留時出現的 **⋮** 按鈕開啟選單。每個區段的標題選單包含向該區段加入內容的操作，例如 **Add worktree**、**Add branch**、**Add remote** 和 **Stash changes**。Global Settings → **Sidebar** 可以顯示或隱藏各個區段並設定順序；**Reset order** 恢復預設順序。

**Back** 和 **Forward** 依每個視窗的一條時間軸前進或後退，涵蓋版本庫分頁、檢視和你開啟過的提交。按住或以右鍵按一下任一按鈕，可以列出能返回的位置。

指令面板還提供 **Create Branch**、**Fetch All**、**Reload Repository** 和 **Open Global Settings** 等操作。檔案、提交和分支的右鍵選單提供適用於所選項目的操作。

## 完成第一次提交

1. 用你平常的編輯器編輯檔案，或在 GitComet 中開啟工作區檔案，在 macOS 上按 `Option+E`，在 Windows 和 Linux 上按 `Alt+E`，進入內建編輯器。編輯器開啟時，用 `Cmd+S` 或 `Ctrl+S` 儲存。
2. 在工作副本中選擇變更的檔案，檢閱它的差異。
3. 暫存整個檔案，或用差異邊欄只暫存屬於同一改動的區塊或行。在工作區差異中，`Space` 會暫存或取消暫存目前的檔案，並前進到相鄰的檔案。
4. 檢閱已暫存的差異。這就是 Git 將要提交的內容；之後未暫存的編輯不會進入該提交。
5. 輸入 **Summary**，如果變更需要說明，再輸入 **Description**。選擇 **Commit**，或選擇 **Commit & Push** 立即發布提交。當焦點在提交訊息輸入框時，如果相應按鈕可用，`Cmd+Enter` 或 `Ctrl+Enter` 會執行 **Commit**，`Cmd+Shift+Enter` 或 `Ctrl+Shift+Enter` 會執行 **Commit & Push**。如果提交失敗，例如被 pre-commit 掛鉤拒絕，GitComet 會保留你的訊息，方便你修正問題後再次提交。

### 撰寫提交訊息

提交框有兩個欄位：**Summary** 和 **Description**。在 Summary 中按 `Tab` 或 `Enter` 會移到 Description，在 Description 中按 `Shift+Tab` 會移回。將多行文字貼到 Summary 時，第一行留在 Summary，其餘內容放到 Description 的開頭。

欄位下方顯示游標位置，例如 **Ln 1, Col 12**。Summary 超過警告欄（預設 50）後會著色，Description 超過行長限制（預設 72）後也會著色。在 Description 中輸入的文字會在行長限制處換行；貼上的文字保持原樣。Global Settings → **Change tracking** 可以設定這兩個欄數以及 **Wrap commit descriptions as you type**。

在訊息下方，**Author** 顯示 Git 將為該提交記錄的姓名和電子郵件。如果顯示 **Set user.name and user.email to commit**，表示 Git 沒有可用於提交的身分；參閱[檢查 Git 和你的身分](#check-git-and-your-identity)。

### 修補提交與略過掛鉤

提交訊息下方有兩個核取方塊，會改變按鈕的作用：

- **Amend previous commit** 用已暫存的變更和新的訊息取代上一次提交。兩個欄位會填入上一次提交的訊息，關閉該選項後，你之前輸入的內容會恢復。按鈕會變成 **Amend** 和 **Amend & Push**。如果要修補的提交已經在遠端，則需要明確執行帶租約的強制推送。
- **Skip hooks** 提交時不執行版本庫的 `pre-commit` 和 `commit-msg` 掛鉤，相當於 `git commit --no-verify`。其他掛鉤（例如 `prepare-commit-msg` 和 `post-commit`）仍會執行。此時 **Commit & Push** 也會略過 `pre-push` 掛鉤。按鈕會顯示你的選擇，例如 **Commit without Hooks** 或 **Amend & Push without Hooks**。

**Skip hooks** 對同一視窗中之後的提交保持開啟，直到你將它關閉。它不會被儲存，因此新視窗一律會執行掛鉤。工具列的 **Push** 一律執行掛鉤。

Git LFS 透過它的 `pre-push` 掛鉤上傳檔案內容。當 **Commit & Push** 略過該掛鉤，而要發布的提交包含 LFS 檔案時，GitComet 會在推送前自行執行 `git lfs push`。如果缺少 LFS 內容，推送會停止，而不會發布遠端無法提供檔案的提交。

部分暫存、比較、預覽和 blame 請參閱[檢閱變更](/getting-started/reviewing-changes/)。

## 與遠端同步

**Fetch** 下載遠端歷史，讓你可以檢閱傳入的變更。**Pull** 將遠端變更整合到目前分支；GitComet 提供合併、重定基底和快轉策略。**Push** 將本機提交發布到設定的遠端。

GitComet 使用你的 Git 身分驗證設定，並可以在應用程式中顯示憑證、SSH 複雜密碼和主機驗證提示。SSH 遠端請參閱 [SSH 金鑰](/getting-started/ssh-keys/)，這些操作的差別請參閱[抓取、拉取與推送](/getting-started/git-concepts/fetch-pull-and-push/)。

## 本節內容

- [檢閱變更](/getting-started/reviewing-changes/)
- [Git 基礎](/getting-started/git-concepts/)
- [SSH 金鑰](/getting-started/ssh-keys/)
- [用於 Git 託管平台的 SSH 金鑰](/getting-started/ssh-keys-for-git-hosts/)
- [中止或復原合併](/getting-started/undoing-a-merge/)

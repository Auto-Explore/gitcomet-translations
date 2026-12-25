---
title: "分支"
description: "瞭解 Git 分支是什麼、如何移動，以及本機與遠端分支的追蹤如何運作。不必簽出即可更新或推送分支，並在 GitComet 中使用 Git Flow。"
section: Getting Started
sectionTitle: "快速上手"
reviewedVersion: "0.4.0"
sectionOrder: 3
order: 12
origin: ai
---

分支是[版本庫](../repository/)中一條有名稱的開發線。實際上，分支是指向某個提交的標籤；在該分支上新增提交時，標籤會跟著向前移動。

分支是 Git 的核心概念之一，因為它讓你在處理一項變更時不影響另一項。穩定的共用工作通常放在 `main` 上，新功能可以在 `feature/login` 上開發，錯誤修正可以在 `fix/startup-crash` 上進行。每個分支都讓這份工作在提交歷史中有自己的位置。

## 為什麼需要分支

分支讓以下事情變得更容易：

- 獨立開發功能、修正或實驗
- 把未完成的工作與穩定的程式碼分開
- 協作時，不必讓所有人都直接提交到同一條歷史線
- 在變更合併到共用分支之前進行審查

沒有分支，所有變更都只能發生在一條連續的歷史中。這很快就會難以管理，尤其是多人在同一個版本庫中工作時。

## 如何理解分支

可以把分支看作一個可移動的名稱，它附在一條開發線的最新提交上。

```text
A --- B --- C  main
            ^
            HEAD
```

在這個例子中，`main` 指向提交 `C`，而 `HEAD` 表示目前簽出的分支是 `main`。

在目前簽出的分支上新增提交時，道理也一樣。例如，`main` 目前指向提交 `A`，你在它之上建立了新提交 `B`，那麼：

- `A` 是 `B` 的父提交
- `B` 成為分支 `main` 所指向的新提交
- `HEAD` 隨 `main` 移動，現在指向 `B`

```text
Before:

A  main
^
HEAD

After committing B on main:

A --- B  main
      ^
      HEAD
```

例如：

1. 你從 `main` 開始。
2. 你建立了一個名為 `feature/login` 的新分支。
3. 兩個分支名稱最初指向同一個提交。
4. 你在 `feature/login` 上做了兩個新提交。
5. `feature/login` 向前移動到這些新提交，而 `main` 留在原處。

```text
Before new work:

A --- B  main, feature/login

After two commits on feature/login:

A --- B  main
       \
        C --- D  feature/login
                 ^
                 HEAD
```

這就是 Git 中分支很輕量的原因。建立分支時，Git 並不會複製整個版本庫，主要只是在同一個提交圖中再建立一個指標。

## 目前分支

任何時候，你通常都在一個目前分支上工作。新提交會加到這個分支上。

如果從一個分支切換到另一個分支，Git 會更新工作區，使其與簽出的分支一致。因此，切換分支可能會改變你在本機看到的檔案。

```text
HEAD -> main

or after switching:

HEAD -> feature/login
```

目前分支與 `HEAD` 的關係在[歷史與 HEAD](../history-and-head/)中有介紹，簡單來說，`HEAD` 通常指向你目前簽出的分支。

## 建立和切換分支

常見的工作流程如下：

1. 從某個分支開始，例如 `main`。
2. 為即將開始的工作建立新分支。
3. 在該分支上提交你的變更。
4. 之後根據團隊的工作流程，合併或重定基底這些工作。

建立分支時，除非你明確指定其他起點，否則它從目前的提交開始。這個起點很重要，因為它決定了分支從哪段歷史開始。

切換分支不會刪除你的提交，只會改變你目前檢視和延續的開發線。如果 Git 阻止切換分支，通常是因為未提交的變更會被覆寫，需要先提交、貯存或捨棄。

## 拓製後的分支

當你[拓製](../clone/)版本庫時，Git 會在你的電腦上建立版本庫歷史的本機複本，並簽出一個分支供你使用。

在典型的拓製中：

- 你會得到一個目前的本機分支，通常是 `main`
- Git 還會記錄遠端版本庫的分支資訊
- 該遠端通常名為 `origin`

也就是說，拓製之後你並不會一直只有一個分支可用。它給你一個起始的本機分支，並讓你可以存取版本庫中的其他分支。

## 本機分支

本機分支是存在於你這份版本庫複本中的分支。

你會用它來：

- 在切換任務時切換過去
- 直接在自己的電腦上提交
- 在本機開發功能、修正問題或做實驗

如果你在本機建立 `feature/login`，在把它推送到遠端版本庫之前，這個分支只存在於你的電腦上。

## 遠端分支與追蹤

與 GitHub 這類服務共用的版本庫還有遠端分支。在日常使用 Git 時，你通常會看到 `origin/main` 或 `origin/feature/login` 這樣的名稱。

這些名稱可以協助你回答以下問題：

- 遠端上有哪些分支
- 你的本機分支是領先還是落後
- 下一次推送或拉取會到哪裡

追蹤分支是設定為跟隨某個遠端分支的本機分支。例如，你的本機 `main` 分支可能追蹤 `origin/main`。

```text
Local repository           Remote repository

main  ------------------>  origin/main
feature/login ---------->  origin/feature/login
experiment                 (no remote branch yet)
```

上圖中的箭頭表示追蹤關係，不表示整個版本庫的複本。

當本機分支追蹤遠端分支時，Git 就知道：

- `git pull` 應該把該遠端分支的變更帶到你的本機分支
- `git push` 應該把你的本機提交傳送到該遠端分支
- 領先和落後的數量應該與該遠端分支比較

正是這種追蹤關係，讓日常的 Git 工作流程在初次設定之後顯得很自動。

## 本機分支與追蹤分支

這兩個術語相關，但並不相同：

- 本機分支是你本機版本庫中的任何分支。
- 追蹤分支是設定了上游遠端分支的本機分支。

也就是說：

- 每個追蹤分支都是本機分支
- 並非每個本機分支都是追蹤分支

例如，你可以建立一個不追蹤任何分支的純本機實驗分支，也可以建立一個專門用來跟隨 `origin/feature/login` 的分支。

本頁主要介紹分支模型。有關網路方面的內容，請參閱[版本庫](../repository/)和[抓取、拉取與推送](../fetch-pull-and-push/)。

## GitComet 中的分支

在 GitComet 中，分支資訊可以協助你快速回答幾個重要問題：

- 你目前在哪個分支上
- 你看到的是主要開發線還是旁支
- 你目前的工作與其他分支和共用歷史有什麼關係
- 你的本機分支是否連接到遠端分支

這一點很重要，因為許多 Git 操作都取決於目前分支。提交、拉取、推送、合併和重定基底都在特定的分支上進行。

### 不必簽出即可更新或推送分支

以右鍵按一下目前分支以外的本機分支，開啟 **Update or push**：

| 操作 | 作用 |
| --- | --- |
| **Fast-forward to upstream** | 將分支移動到上次抓取時的上游位置。 |
| **Fetch and fast-forward** | 只抓取該上游分支，然後將分支移動到那裡。 |
| **Push branch** | 將分支的提交推送到其上游。如果沒有上游，會出現對話框詢問遠端和分支。 |
| **Set upstream branch** 或 **Change upstream branch** | 將分支關聯到遠端分支。 |

兩種更新都只做快轉，因此絕不會建立合併提交或捨棄本機提交。如果分支在連結的工作區中簽出，則會在該工作區中更新，且該工作區必須沒有未提交的變更。指令面板提供 **Fetch and Fast-Forward Branch** 和 **Push Branch**。

如果要把另一個分支合併到目前分支，請在該分支的選單中使用 **Pull into current**；參閱[抓取、拉取與推送](../fetch-pull-and-push/#pull-from-another-branch)。

### 刪除分支

當 Git 拒絕刪除分支時（例如它尚未合併），會出現標題為 **Delete branch anyway?** 的通知，顯示強制指令，並提供 **Delete anyway** 和 **Cancel**。

### Git Flow

GitComet 自行執行 Git Flow，不必安裝任何東西，並且可以用於由 git-flow AVH、git-flow-next 或 Sourcetree 設定的版本庫。

1. 開啟 **Repository Settings** → **Git Flow**，選擇一個預設，例如 **Classic**、**GitHub flow** 或 **GitLab flow**，檢查各分支，然後選擇 **Set up**。
2. 使用動作列中的 **Git Flow** 徽章來開始、完成或更新分支。徽章的選單會把建議的下一步操作放在最前面。在 macOS 上按 `Cmd+Option+F`，在 Windows 和 Linux 上按 `Shift+Alt+F`，可以開啟同一個選單。

每個指令都會先抓取，並在執行前預覽衝突。完成操作可以一步完成合併、加標籤、推送和刪除分支。如果衝突使指令停下，動作列會提供 **Continue** 和 **Abort**。完成之後，只要沒有推送任何內容，也沒有移除工作區，就會提供 **Undo**。

有關預設、分支類型、掛鉤和共用的 `.gitflow` 檔案，請參閱 [Git Flow 指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-flow.md)。

---
title: "歷史與 HEAD"
reviewedVersion: "0.4.0"
description: "瞭解 Git 歷史、HEAD，以及目前分支或提交與提交圖的關係。"
section: Getting Started
sectionTitle: "快速上手"
sectionOrder: 3
order: 11
origin: ai
---

Git 歷史是版本庫的提交鏈，而 HEAD 指的是你目前在這段歷史中的位置。

這兩個概念在 Git 中非常基礎，因為幾乎每個操作都是在歷史中移動，或向歷史中新增提交。

## 什麼是 Git 歷史

Git 歷史是版本庫中隨時間儲存下來的提交紀錄。

每個[提交](../commit/)記錄一個專案狀態，通常指向一個父提交。第一個提交沒有父提交，而合併提交有兩個或更多。涉及[分支](../branch/)時，把歷史理解為一張圖比理解為一條直線更準確，但對初學者來說，把它看作一系列已儲存的專案狀態仍然很有幫助。

歷史可以協助你：

- 檢視內容隨時間的變化。
- 瞭解某項變更是何時引入的。
- 比較專案的舊版本和新版本。
- 必要時回到更早的提交。

## HEAD 的含義

`HEAD` 是 Git 對你目前在版本庫歷史中所處位置的稱呼。

大多數時候，`HEAD` 指向你目前簽出的分支。也就是說，新提交會加到該分支，`HEAD` 也隨之向前移動。

例如：

```text
A --- B --- C  main
            ^
            HEAD
```

在這個例子中，`HEAD` 位於 `main`，而 `main` 指向提交 `C`。

## HEAD 與目前分支

切換分支時，`HEAD` 會移動到你簽出的分支。

```text
Before switching:

A --- B --- C  main
       \
        D --- E  feature
                ^
                HEAD

After switching to main:

A --- B --- C  main
            ^
            HEAD
       \
        D --- E  feature
```

因此，切換分支可能會改變：

- 你正在檢視的提交。
- 工作區中出現的檔案。
- 新提交會延續的分支。

這也是人們常把 `HEAD` 描述為你在版本庫中「目前所在位置」的原因。

## 分離的 HEAD

有時 `HEAD` 直接指向某個提交，而不是分支。這稱為**分離的 HEAD**（detached HEAD）狀態。

如果你簽出的是某個特定提交，而不是分支的頂端，就會出現這種情況。

分離的 HEAD 本身並不一定是錯誤或危險的，但它意味著你在那裡建立的新提交不會附在一般的分支名稱上，除非你為它們建立一個分支。

## GitComet 中的歷史與 HEAD

GitComet 可以協助你同時看到版本庫歷史和你目前所處的位置。

其中包括：

- 提交的清單或圖。
- 目前分支。
- 目前簽出的提交。
- 你的本機分支與遠端分支的關係。

理解了歷史和 `HEAD`，許多其他 Git 操作就更容易理解，尤其是切換[分支](../branch/)、[重定基底](../rebase/)和[解決衝突](../merge-conflicts/)。

## 篩選和檢視歷史

GitComet 提供多種歷史模式：所有可到達的提交、第一父提交歷史、不含合併、僅合併，以及所有分支。使用作者篩選或[檔案歷史分頁](/getting-started/reviewing-changes/#file-history)可以縮小結果範圍。選取一個提交即可檢視其中的檔案，不必簽出。焦點在歷史清單時，`Up` / `Down`、`PageUp` / `PageDown` 和 `Home` / `End` 可以移動所選項目。

在圖中，同名的本機分支和遠端分支使用相同的線道顏色。尚未出現在任何遠端分支上的提交使用虛線線道和空心圓點。開啟 Global Settings → **Git log** → **Highlight selected commit lane** 後，選取一個合併還會突顯它的每個父提交。

以右鍵按一下歷史中的一列可以開啟提交選單。該提交上的分支和標籤會以群組形式顯示在提交自身的操作上方；展開群組即可看到該參照的操作。提交操作包括以下子選單：

| 子選單 | 操作 |
| --- | --- |
| **Compare** | 將提交標記為比較對象，或將其與工作區或已標記的修訂版本進行比較。 |
| **Rebase** | 一般和互動式重定基底到該提交。 |
| **Merge** | 預設合併和非快轉合併；在其他分支上還有 **Squash into current**。 |
| **Export** | **Patch**、用於多選的 **Patch multiple commits**，以及 **Copy changes to clipboard**。 |
| **Reset** | **Reset soft**、**Reset mixed** 和 **Reset hard**。 |

以右鍵按一下本機分支、遠端分支、遠端或標籤，然後選擇 **Focus**，即可顯示從它可以到達的歷史。你可以同時聚焦多個項目；現有的歷史模式仍然適用。在項目上選擇 **Stop focus** 可以將其移除，也可以從歷史篩選選單中清除聚焦。

遠端的右鍵選單還提供 **Hide from history graph**。聚焦某個隱藏的遠端或它的某個分支，會讓該歷史重新可見。

### 隱藏的工具參照

Global Settings → **Git log** → **Hidden refs** 控制 **Hide tool and bookkeeping refs**，它預設開啟。在 **All branches** 中，它會隱藏只能透過某些參照到達的歷史，例如程式開發代理的檢查點、pull request 參照、Git 註解和維護用參照。HEAD 以及從已顯示分支可以到達的提交仍然可見。

關閉主開關可以包含這些參照，也可以變更個別命名空間的開關。若要新增命名空間，請輸入 `refs/review` 之類的值，然後按 Enter 或 **Add**。不支援萬用字元。若要隱藏遠端分支，請改用遠端的右鍵選單。這些設定適用於所有工作空間視窗。有關內建的命名空間，請參閱[隱藏參照參考](https://github.com/Auto-Explore/GitComet/blob/main/docs/hidden-refs.md)。

Global Settings → **Git log** → **Show graph gradient** 可以開啟或關閉圖旁邊的線道顏色漸層。

若要檢視歷史中兩個時間點之間的變更，請使用[修訂版本比較](/getting-started/reviewing-changes/#compare-commits-branches-and-tags)。

## 提交簽章徽章

簽章驗證**預設關閉**，升級之後也是如此，因為它可能會使 Git 記錄變慢。啟用 Global Settings → **Git log** → **Verify commit signatures** 可以檢查可見的提交和所選的提交。GitComet 請 Git 使用你本機的簽署設定來驗證簽章；它不會在背景驗證畫面之外的歷史。

Git 預設使用 `gpg` 驗證 OpenPGP 簽章，使用 `gpgsm` 驗證 X.509 簽章，使用 `ssh-keygen` 驗證 SSH 簽章。Global Settings → **Executables** 會顯示 **GPG** 和 **ssh-keygen** 的狀態。若要為徽章使用自訂的驗證程式，請在你的使用者或系統 Git 設定中設定其程式。

驗證程式需要能夠存取簽署者的公開金鑰以及所需的信任設定。SSH 提交簽署的設定與 SSH 遠端的驗證是分開的。

| 徽章 | 意義 |
| --- | --- |
| Verified | 來自受信任金鑰的有效簽章。 |
| Untrusted key | 簽章有效，但該金鑰在本機不受信任。 |
| Expired | 簽章已過期。 |
| Expired key | 簽署金鑰已過期。 |
| Bad signature | 簽章與提交不相符。 |
| Revoked key | 簽署金鑰已被撤銷。 |
| 無徽章 | 驗證已關閉、提交未簽署，或驗證無法完成，例如缺少金鑰或驗證程式。 |

匯入金鑰或變更信任設定之後，請在啟用驗證的情況下選擇 Global Settings → **Executables** → **Recheck**，或重新開啟版本庫以重新整理快取的結果。若要直接檢視 Git 的結果，請在版本庫中執行以下指令，並把 `COMMIT` 替換為其 SHA 或修訂版本：

```bash
git log -1 --format='%G? %GK %GS' COMMIT
```

## 參照日誌

參照日誌（reflog）記錄參照在本機的移動，包括切換分支和改寫歷史。開啟指令面板並選擇 **Show Reflog**，即可在 GitComet 的底部面板中檢視這些項目。

重設或重定基底之後，參照日誌可以協助你找到更早的提交。它只存在於你的本機版本庫，不能取代共用歷史或備份。

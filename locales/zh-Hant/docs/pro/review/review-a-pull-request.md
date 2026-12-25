---
title: "審查 pull request"
navTitle: "審查 pull request"
description: "在 GitComet Pro 中閱讀 pull request 變更的檔案，將其標記為已檢閱，並使用 Context、Evidence、Discussion 和 Activity 分頁。"
section: pro-review
sectionTitle: "審查"
sectionOrder: 104
order: 2
reviewedVersion: "1.1.0"
origin: ai
---

在[審查收件匣](/pro/review/)中選取一個 pull request，然後選擇 **Start review**。你也可以在 Explore 中該 pull request 的頁面上用 **Review** 按鈕開啟。

GitComet 從你本機的 Git 讀取 pull request。如果版本庫中已有該 pull request 的 head 提交，它會立即開啟；否則 GitComet 會先抓取這一個提交。程式碼託管平台只提供 pull request 的詳細資訊、已檢視的檔案和討論，絕不提供檔案內容。

## 版面配置

- 標題區顯示標題、狀態（例如 **Draft**、**Merged** 或 **Closed**）、適用時的 **Conflicts** 標記、主要動作，以及正在比較的內容。**Finish review** 位於標題區，用於 [AI 審查報告](/gitcomet-pro/ai-features/#ai-review-reports)的 **Report** 分頁也在這裡。
- 側邊欄的 **Changed files** 分頁列出檔案，以及每個檔案的檢閱標記和評論數。可以在清單標題處進行分組和排序。
- 差異區以內嵌或並排方式顯示所選檔案，與 GitComet 其他位置的差異相同。在差異工具列中開啟 **Scroll through all files**，可在一個捲動檢視中閱讀所有檔案。
- 詳細資訊分頁包括 **Context**（描述和程式碼擁有者）、**Evidence**（檢查和註解）、**Discussion**（討論串和草稿）和 **Activity**（誰在何時做了什麼）。**Impact** 和 **Hotspots** 也在這裡。

**Open locally** 會開啟已簽出該 pull request 分支的工作區，方便你建置和執行。如果沒有工作區簽出該分支，按鈕會顯示為 **Open as worktree** 並新增一個。

## 將檔案標記為已檢閱

在差異底部列中選擇 **Mark reviewed**，或按 `R`。一次檢視一個檔案時，會開啟下一個檔案。捲動瀏覽所有檔案時，每個檔案的標題處都有一個核取方塊，標記後你會停留在原處。

在差異底部列中開啟 **Auto-mark** 後，只要你看過檔案中的每處變更，該檔案就會被標記為已檢閱。

標記記錄的是你閱讀的內容，而不只是檔名。如果相同的內容在重定基底之後或另一個分支上出現，它仍然是已檢閱狀態。

如果檔案在你標記之後發生變更，其標記會變為 **Changed since review**。閱讀變更，然後選擇 **Mark reviewed again**。

在 GitHub 上，標記會在背景與 pull request 的 **Viewed** 核取方塊同步，因此與你在 github.com 上看到的一致。對於其他平台，標記儲存在裝置上。

## 鍵盤快速鍵

當焦點在 Review 中且不在文字欄位中時，可以使用以下快速鍵。在 Review 中按 `?` 可查看它們。

| 按鍵 | 操作 |
| --- | --- |
| `J` | 下一個檔案 |
| `K` | 上一個檔案 |
| `R` | 將檔案標記為已檢閱或取消標記 |
| `U` | 將檔案標記為未檢閱 |
| `C` | 對所選的行發表評論 |
| `E` | 顯示檢查 |
| `Esc` | 返回收件匣 |

## 較新的修訂版本

如果作者在你閱讀期間推送了內容，會有一條橫幅提示有較新的修訂版本，GitComet 會繼續顯示你開啟的版本。你的標記、草稿和結論適用於你正在閱讀的修訂版本。選擇 **Advance** 可移至較新的修訂版本；未變更檔案上的標記會保留。**Later** 會將橫幅保留為 **Newer revision waiting** 標記。

## 後續步驟

[評論、草稿與討論串](/pro/review/comments/)。

---
title: "初始化"
description: "了解 git init 的作用。"
section: Getting Started
sectionTitle: "快速上手"
sectionOrder: 3
order: 6
origin: ai
---

`git init` 在現有目錄中建立新的 Git 版本庫。

當你的電腦上已有專案資料夾，並希望 Git 開始追蹤它時，通常從這裡開始。

## `git init` 的作用

執行 `git init` 時，Git 會在該目錄中設定所需的版本庫中繼資料。

通常意味著：

- 建立隱藏的 `.git` 目錄。
- 準備好版本庫，讓 Git 可以追蹤提交、分支和其他歷史資料。
- 將一般資料夾變成 Git [版本庫](../repository/)。

它不會自動建立遠端、下載歷史或在線上發布任何內容。

## 何時使用 `git init`

在以下情況下使用 `git init`：

- 你在本機開始了一個專案，想用 Git 追蹤它。
- 你收到一個還不是 Git 版本庫的資料夾。
- 你想在第一次[提交](../commit/)之前建立一個全新的版本庫。

如果版本庫已經存在於其他位置，你通常需要的是[拓製](../clone/)。

## 拓製與初始化

兩個指令都會建立可用的本機版本庫，但解決的問題不同。

- `git init` 從你已有的目錄建立新版本庫。
- [拓製](../clone/)會複製現有版本庫，包括它的歷史和遠端資訊。

簡而言之，用 `git init` 新建版本庫，用拓製複製已有的版本庫。

## 接下來做什麼

初始化版本庫後，常見的後續步驟是：

1. 檢查[工作區](../worktree/)中有哪些檔案。
2. 暫存你想先納入的檔案。
3. 建立第一個[提交](../commit/)。
4. 如果想將版本庫[推送](../fetch-pull-and-push/)到其他位置，可以稍後新增遠端。

資料夾初始化為 Git 版本庫後，GitComet 就可以像開啟其他本機版本庫一樣開啟它，並顯示它的歷史、分支和檔案狀態。

在專案資料夾的終端機中：

```bash
git init
gitcomet .
```

也可以在 GitComet 中用 `Cmd+O` / `Ctrl+O` 開啟該資料夾。請依照[快速上手](/getting-started/#make-your-first-commit)檢閱、暫存並建立第一次提交。

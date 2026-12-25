---
title: "簡介"
navTitle: "簡介"
description: "安裝 GitComet，學習瀏覽版本庫、精確暫存、歷史操作、差異與合併工具、快速鍵、主題和疑難排解。"
section: Introduction
sectionTitle: "簡介"
sectionOrder: 1
order: 1
origin: ai
---

GitComet 是適用於 Linux、macOS 和 Windows 的開源桌面 Git 用戶端。你可以用它瀏覽版本庫歷史、檢閱和暫存變更、建立提交、管理分支以及解決衝突。

桌面端的操作都在本機進行，不需要 GitComet 帳號。抓取、拉取和推送會連線到你設定的 Git 遠端。開源版對個人和商業用途都免費。

## 從這裡開始

- [**安裝**](/installation/)：以套件或原始碼安裝
- [**快速上手**](/getting-started/)：開啟版本庫、完成第一次提交、Git 基礎和身分驗證
- [**檢閱變更**](/getting-started/reviewing-changes/)：以行和區塊暫存、比較、檔案編輯器和 blame
- [**差異與合併工具**](/diff-and-merge-tools/)：把 GitComet 當作 `git difftool` 和 `git mergetool` 使用
- [**鍵盤快速鍵**](/keyboard-shortcuts/)：應用程式、文字輸入和差異導覽的快速鍵
- [**主題**](/themes/)：內建主題、切換主題和自訂主題 JSON 套件
- [**疑難排解**](/troubleshooting/)：診斷問題

如果你剛開始使用 GitComet，請先閱讀[安裝](/installation/)，再繼續閱讀[快速上手](/getting-started/)。

## 日常操作

- 以內嵌或並排方式檢閱差異，可以逐行比較，也可以用 [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic) 依語法比較；可以一次看一個檔案，也可以[在一個檢視中查看所有檔案](/getting-started/reviewing-changes/#scroll-through-all-files)。
- 暫存整個檔案、區塊或個別的行。
- 將提交、分支和標籤互相比較，或與工作區比較。
- 用[互動式重定基底](/getting-started/git-concepts/rebase/#interactive-rebase-in-gitcomet)、壓縮和揀選整理本機歷史。
- 使用[連結的工作區](/getting-started/git-concepts/worktree/#linked-worktrees)、[子模組](/getting-started/git-concepts/submodules/)和[貯存](/getting-started/git-concepts/stash/)，也可以只貯存選取的檔案、區塊或行。
- 不必簽出就能[更新或推送分支](/getting-started/git-concepts/branch/#update-or-push-a-branch-without-checking-it-out)，還可以執行 [Git Flow](/getting-started/git-concepts/branch/#git-flow) 指令。
- 在[互動式合併工具](/diff-and-merge-tools/#interactive-conflict-resolution)中解決衝突，或將 GitComet 註冊為命令列的 difftool 和 mergetool。
- 在 macOS 上按 `Cmd+P`，在 Windows 和 Linux 上按 `Ctrl+P`，即可開啟指令面板尋找操作。

## 版本與發行

這些指南介紹 **GitComet 0.4.0** 開源版桌面應用程式，包括工作空間、工作區分頁群組、檔案管理、Difftastic 差異、Git Flow、Git LFS、git-annex，以及圖片和 Mermaid 預覽。付費版 GitComet Pro 增加了程式碼託管平台連線、pull request 審查、AI 輔助和單一登入。設定和使用方式請參閱 [GitComet Pro 指南](/pro/)。[GitComet Pro 頁面](https://gitcomet.dev/pro/)介紹方案和價格，[版本頁面](https://gitcomet.dev/#editions)比較各個版本。

GitComet 更新很快。如果你的應用程式中沒有這裡介紹的某個控制項，請對照[更新日誌](https://gitcomet.dev/changelog/)和[已發行的版本](https://github.com/Auto-Explore/GitComet/releases)檢查應用程式版本。

## 更多資源

- [提出功能建議或回報錯誤](https://github.com/Auto-Explore/GitComet/issues)
- [加入我們的 Discord](https://discord.gg/2ufDGP8RnA)
- [GitComet 能做什麼](https://gitcomet.dev/features/)：完整的功能清單。
- [更新日誌](https://gitcomet.dev/changelog/)：所有版本，最新的在最前面。

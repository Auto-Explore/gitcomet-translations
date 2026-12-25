---
title: "專案與設定檔"
navTitle: "專案與設定檔"
description: "將版本庫分組為專案，一起開啟它們，並為每個專案或設定檔選擇 GitComet Pro 提交時使用的 Git 姓名和電子郵件。使用專案檔案分享專案。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 3
origin: ai
---

**專案**是一組具名的、可以一起開啟的版本庫。**設定檔**是一組專案，擁有自己的預設 Git 身分，例如工作用一個設定檔，個人版本庫用一個，或每個客戶各用一個。

專案與設定檔在 Global Settings（macOS 上為 `Cmd+,`，Windows 和 Linux 上為 `Ctrl+,`）→ **Pro** → **Projects and profiles** 下管理。

## 建立專案

1. 選擇 **New project** 並輸入 **Project name**。
2. 使用 **Add repository folder** 加入版本庫，或輸入 **Scan folder (absolute path)** 並選擇 **Scan and add repositories**，加入該資料夾下的所有版本庫。
3. 也可以為專案選擇 **Profile**、Git 身分、**Default editor** 和 **Forge connection**。**Use GitComet editor** 和 **Inherit connection** 會保留預設值。
4. 選擇 **Save project**。

可以使用 **Make primary** 將專案中的一個版本庫標記為 **Primary repository**。**Remove from project** 會將版本庫從專案中移除，但不會改動磁碟上的版本庫。

選擇 **Open project** 可在目前視窗中開啟該專案的所有版本庫。

## Git 身分

你在 GitComet Pro 中建立的提交使用目前所在專案的身分：

1. 專案自己的 **Git name** 和 **Git email**（如果已設定）；
2. 否則使用其設定檔的 **Default Git name** 和 **Default Git email**；
3. 否則使用你原有的 Git 設定，不作變更。

將欄位留空即可繼承。底部列會顯示目前視窗中的提交將使用的身分。

## 設定檔

選擇 **New profile**，輸入 **Profile name**、其預設 Git 身分，也可以選擇 **Forge connection**，然後選擇 **Save profile**。Explore 和 Review 會先使用專案的平台連線；如果專案選擇繼承，則使用設定檔的連線。你仍然可以在那裡選擇其他帳號。在專案編輯器中將專案指派給該設定檔，或讓它保持 **Unassigned**。

刪除設定檔或專案時會要求確認。刪除專案會保留其在磁碟上的版本庫，刪除設定檔會保留其專案。

## 分享專案

**Export** 會將專案儲存為 GitComet 專案檔案。**Import project** 用於讀取此類檔案。在儲存匯入之前，GitComet Pro 會顯示將要使用的路徑、設定檔和 Git 身分，方便你檢查。

不同電腦上的版本庫路徑各不相同。若要一次修正，請使用 **Move paths from folder**：輸入路徑目前開頭的資料夾，再在 **To folder** 中輸入應改為的開頭資料夾，然後選擇 **Update matching paths**。檔案中會儲存每個版本庫的 origin URL，以便重新定位版本庫。

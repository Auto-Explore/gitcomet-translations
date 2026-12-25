---
title: "Azure DevOps"
description: "使用個人存取權杖或 Microsoft 登入將 GitComet Pro 連接到 Azure DevOps Services 或 Azure DevOps Server。列出每項功能所需的確切權杖範圍以及在哪裡建立權杖。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 3
origin: ai
---

GitComet Pro 支援 **Azure DevOps Services**（`dev.azure.com`，包括較舊的 `*.visualstudio.com` 位址）和具有 REST API 7.1 的 **Azure DevOps Server** 中的 Git 版本庫。連接後，你可以審查 pull request 及其討論串、投票、完成和放棄 pull request，以及啟動 YAML 管線。若要設定自動完成或啟動傳統管線，請在瀏覽器中開啟 Azure DevOps。[程式碼託管平台支援表](../../forge-support-matrix/)

不會顯示 Azure DevOps 工作項目。GitComet Pro 僅適用於 Azure Repos 和 Azure Pipelines，不支援 Team Foundation Version Control (TFVC) 版本庫。

## 選擇連接方式

| 你的帳號 | 使用 |
| --- | --- |
| dev.azure.com 上的公司或學校帳號（Microsoft Entra ID） | [Microsoft 登入](#sign-in-with-a-work-or-school-account)或權杖 |
| 個人 Microsoft 帳號（outlook.com、hotmail.com、live.com） | [個人存取權杖](#create-a-personal-access-token) |
| Azure DevOps Server | [個人存取權杖](#create-a-personal-access-token) |

Microsoft 登入僅適用於公司和學校帳號，因此個人 Microsoft 帳號需要權杖。沒有已註冊 Microsoft 應用程式的組建版本也需要權杖。在這種情況下，表單會顯示 **Browser sign-in is unavailable for this host in this build**。

## 尋找你的組織名稱

你的組織是 Azure DevOps 位址中路徑的第一部分：

```text
https://dev.azure.com/contoso/Website/_git/website
                      ^^^^^^^ organization
```

若為較舊的位址，例如 `https://contoso.visualstudio.com`，組織為 `contoso`。

在 Azure DevOps Server 上，請改為輸入**集合**，通常是 `DefaultCollection`。如果你的伺服器位於虛擬目錄下，例如 `https://devops.example.com/tfs/DefaultCollection`，請將 `tfs/DefaultCollection` 輸入為集合。

## 使用公司或學校帳號登入

1. 開啟 Global Settings（macOS 上為 `Cmd+,`，Windows 和 Linux 上為 `Ctrl+,`），選擇 **Forge connections**。
2. 選擇 **Create connection**，然後選擇 **Azure DevOps**。
3. 在 **Organisation or server collection** 中輸入你的組織。
4. 選擇 **Connect Azure DevOps**。瀏覽器會開啟 Microsoft 的登入頁面。登入並接受權限要求。
5. 返回 GitComet Pro。連線已儲存，並列出你的版本庫。

如果瀏覽器無法返回 GitComet Pro，請用 **Use a token** 開啟權杖表單，然後選擇 **Use device sign-in**。GitComet Pro 會顯示一組代碼：開啟登入頁面，輸入代碼，然後核准要求。

在你登入之前，可能需要由你組織的 Microsoft Entra 管理員允許 GitComet Pro。如果 Microsoft 要求管理員核准，請將要求傳送給你的管理員，或改用個人存取權杖。

## 建立個人存取權杖

個人存取權杖是在你的組織內按使用者建立的。Microsoft 在[使用個人存取權杖](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate)中說明了相同的步驟。

1. 登入 [dev.azure.com](https://dev.azure.com) 並開啟你的組織。
2. 開啟 **User settings**（右上角頭像旁邊帶齒輪的人物圖示），然後選擇 **Personal access tokens**。

   你也可以直接前往：

   ```text
   https://dev.azure.com/<organization>/_usersSettings/tokens
   ```

   在 Azure DevOps Server 上，位址為 `https://<server>/<collection>/_usersSettings/tokens`。

   在 GitComet Pro 中，輸入組織後，**Create token in browser** 會開啟此頁面。
3. 選擇 **New Token**。
4. 填寫表單：
   - **Name：** `GitComet Pro`，或任何便於你日後識別的名稱。
   - **Organization：** 你的版本庫所在的組織。請避免選擇 **All accessible organizations**：僅限一個組織的權杖更安全，而且 GitComet Pro 每個連線使用一個組織。
   - **Expiration (UTC)：** 在你組織的原則允許範圍內盡量長。最長為一年。權杖過期後，你需要建立新權杖並重新連接。
   - **Scopes：** 選擇 **Custom defined**，然後選擇下一節中的範圍。不要選擇 **Full access**。
5. 選擇 **Create**，然後立即複製權杖。Azure DevOps 只會顯示一次。

### 權杖範圍

GitComet Pro 需要三個範圍。每個範圍的存取等級決定了哪些功能可用。

| 範圍 | 存取等級 | GitComet Pro 的用途 |
| --- | --- | --- |
| **Code** | **Read & write** | 讀取版本庫、pull request、變更的檔案、評論討論串和分支原則結果。具有寫入權限時，它還可以評論、回覆、解決討論串、投票、新增審查者，建立、編輯和完成 pull request，以及附加檔案。 |
| **Build** | **Read & execute** | 讀取管線、執行、階段、作業和記錄。具有執行權限時，它還可以執行管線、取消執行以及重試失敗的階段。 |
| **Project and Team** | **Read** | 列出你組織中的專案（GitComet Pro 以此找到你的版本庫），並在你新增審查者時列出團隊成員。 |

**Project and Team** 不在最初的範圍清單中。請選擇表單底部的 **Show all scopes** 來找到它。

如果你需要的功能較少，可以選擇更窄的一組權限：

- **僅瀏覽：** Code **Read**、Build **Read**、Project and Team **Read**。你可以查看 pull request、討論串和管線，但任何會變更內容的操作都會失敗，並傳回來自 Azure DevOps 的權限錯誤。
- **發布新版本庫：** 使用 Code **Read, write, & manage** 代替 **Read & write**。只有將本機版本庫發布到新的 Azure Repos 版本庫時才需要它。
- **不使用管線：** 不選擇 **Build**。Pull request 功能仍可正常使用；管線檢視會顯示來自 Azure DevOps 的權限錯誤。

GitComet Pro 不需要 **Work Items**、**Release**、**Test Management**、**Packaging**、**Identity**，也不需要 Code 的 **Full** 和 **Status** 等級。

權杖賦予你的權限絕不會超過你自己在 Azure DevOps 上的權限。如果你無法在瀏覽器中完成某個 pull request，那麼具有寫入權限的權杖也不會讓你做到。

## 使用權杖連接

1. 在 **Forge connections** 中，選擇 **Create connection**，再選擇 **Azure DevOps**，然後選擇 **Use a token**。
2. 填寫表單：
   - **Instance URL (HTTPS)：** 若為 dev.azure.com，請留空。若為 Azure DevOps Server，請輸入伺服器位址，例如 `https://devops.example.com`。
   - **Organisation or workspace：** 你的組織，或你的伺服器集合。
   - **Personal / API / access token：** 貼上權杖。
   - **Repository URL (optional)：** 留空。
3. 選擇 **Connect with token**。

GitComet Pro 會向 Azure DevOps 詢問權杖屬於誰，以此檢查權杖，然後將其儲存在作業系統的鑰匙圈中。除了傳送到 Azure DevOps 之外，權杖絕不會離開你的裝置。

## 核准版本庫

連線儲存後，其 **Repository access** 清單會顯示組織中你可以讀取的每個專案的 Git 版本庫。選擇每個你想在 GitComet Pro 中使用的版本庫，以在此裝置上核准它。在你核准之前，不會從 Azure DevOps 載入該版本庫的任何內容。

GitComet Pro 透過遠端 URL 將你的本機拓製與 Azure DevOps 對應起來。以下形式均可識別：

```text
https://dev.azure.com/contoso/Website/_git/website
https://contoso@dev.azure.com/contoso/Website/_git/website
https://contoso.visualstudio.com/Website/_git/website
git@ssh.dev.azure.com:v3/contoso/Website/website
```

## 當權杖過期時

Azure DevOps 會拒絕已過期或被撤銷的權杖，連線會顯示 **Reconnect required**。解決方法如下：

1. 建立具有相同範圍的新權杖，或在 **Personal access tokens** 中開啟舊權杖並選擇 **Regenerate**。
2. 在 GitComet Pro 中，開啟連線的選單並選擇 **Reconnect**。
3. 選擇 **Use a token**，貼上新權杖，然後選擇 **Reconnect with token**。
4. 再次核准你的版本庫。重新連接會清除核准。

## 疑難排解

**「Enter an Azure DevOps organisation or collection.」** **Organisation** 欄位為空。請輸入你 Azure DevOps 位址中的名稱。

**「Connected, but repositories could not be loaded.」** 權杖有效，但無法列出專案或版本庫。請確保它具有 **Project and Team: Read** 和 **Code: Read**，而且是為此組織而不是其他組織建立的。然後選擇 **Refresh repositories**。

**權杖立即被拒絕。** 請檢查權杖的 **Organization** 是否與你輸入的組織一致，以及它是否尚未過期。你組織的管理員也可以透過原則限制個人存取權杖。請詢問他們是否允許使用權杖。

**Pull request 可以載入，但評論或投票失敗。** 權杖只有 Code **Read**。請建立具有 Code **Read & write** 的權杖，然後重新連接。

**管線無法載入，或執行管線失敗。** 權杖缺少 **Build**，或者其 Build 為 **Read**，而執行需要 **Read & execute**。

**清單中缺少某個版本庫。** 清單顯示狀態正常的專案中你可以讀取的 Git 版本庫。請確保你是該專案的成員，然後選擇 **Refresh repositories**。你也可以選擇 **Verify repository URL** 並貼上拓製 URL。

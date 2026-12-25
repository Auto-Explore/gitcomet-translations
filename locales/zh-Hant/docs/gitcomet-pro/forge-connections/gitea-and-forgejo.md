---
title: "Gitea 和 Forgejo"
description: "透過瀏覽器登入或存取權杖將 GitComet Pro 連接到 Gitea、Forgejo、Codeberg 或你自己的伺服器。列出每項功能所需的確切權杖權限以及在哪裡建立權杖。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 5
origin: ai
---

GitComet Pro 支援 **Gitea** 和 **Forgejo**，包括 **gitea.com**、**Codeberg** 和你自己的伺服器。你可以審查 pull request、核准或請求變更、合併以及管理標籤。從 Gitea 1.25 或 Forgejo 15 開始，Explore 提供工作流程的手動觸發。從 Gitea 1.26 開始，它還提供重新執行。若要在 Forgejo 上重新執行，請在平台上開啟該次執行。[程式碼託管平台支援表](../../forge-support-matrix/)

| 你的伺服器 | 使用 |
| --- | --- |
| gitea.com 或 codeberg.org | 瀏覽器登入或存取權杖 |
| 你自己的 Gitea 或 Forgejo 伺服器 | [存取權杖](#create-an-access-token) |

## 透過瀏覽器登入

1. 開啟 Global Settings（macOS 上為 `Cmd+,`，Windows 和 Linux 上為 `Ctrl+,`），選擇 **Forge connections**。
2. 選擇 **Create connection**，然後選擇 **Gitea / Forgejo**。
3. 選擇 **Gitea.com** 或 **Codeberg**，然後選擇連接按鈕。瀏覽器會開啟登入頁面。登入並授權 GitComet Pro。
4. 返回 GitComet Pro。連線已儲存，並列出你的版本庫。

在 gitea.com 上，GitComet Pro 會要求 `read:user`、`read:organization`、`write:repository` 和 `write:issue`。這相當於下文所列的權杖權限，再加上對你所屬組織的讀取權限。Codeberg 則一次授權整個帳號。

如果連接按鈕停用，而且表單顯示 **Browser sign-in is unavailable for this host in this build**，表示此組建版本沒有為該服務註冊應用程式。請改用[存取權杖](#create-an-access-token)。

## 建立存取權杖

1. 在你的伺服器上，開啟 **Settings → Applications**（`https://<server>/user/settings/applications`）。在 GitComet Pro 中，輸入伺服器位址後，**Create token in browser** 會開啟此頁面。
2. 在 **Generate New Token** 下輸入名稱，例如 `GitComet Pro`。
3. 在 **Repository and Organization Access** 下選擇 **All (public, private, and limited)**。如果選擇 **Public only**，權杖將看不到你的私有版本庫，也看不到你所屬組織的私有版本庫。
4. 依照下一節設定權限。將其他各列都保留為 **No Access**。
5. 選擇 **Generate Token**，然後立即複製權杖。伺服器只會顯示一次。

如果頁面顯示 **You must select at least one permission to create a token**，表示還沒有任何一列設定為高於 **No Access** 的等級。

### 權杖權限

| 權限 | 存取等級 | GitComet Pro 的用途 |
| --- | --- | --- |
| **repository** | **Read and Write** | 列出版本庫，讀取 pull request、檔案、提交、分支、標籤和提交狀態。寫入權限涵蓋建立、編輯和合併 pull request，提交和駁回審查，請求審查者，以及使用你的版本所提供的 Actions 控制項。 |
| **issue** | **Read and Write** | 讀取議題、pull request 對話、時間軸和標籤。寫入權限涵蓋評論、標籤、訂閱，以及在受支援的版本上的附件。Gitea 將 pull request 的對話視為議題，因此除了 **repository** 之外還需要此權限。 |
| **user** | **Read** | 在你連接時識別權杖所屬的帳號，並標記你自己的評論和審查。 |

只有在需要時才再加入一項權限：

- **organization: Read and Write**：將本機版本庫發布為組織擁有的新版本庫。發布到你自己的帳號不需要此權限。

如果你需要的功能較少，可以選擇更窄的一組權限：

- **僅瀏覽：** **repository: Read**、**issue: Read** 和 **user: Read**。你可以查看 pull request、對話和 Actions 執行，但任何會變更內容的操作都會失敗，並傳回來自伺服器的權限錯誤。

GitComet Pro 不使用 **activitypub**、**misc**、**notification** 或 **package**。請將它們保留為 **No Access**。

權杖賦予你的權限絕不會超過你自己在伺服器上的權限。如果你無法在瀏覽器中合併某個 pull request，那麼具有 **repository: Read and Write** 的權杖也不會讓你做到。

關於每項權限涵蓋的內容，請參閱 Forgejo 的[存取權杖範圍](https://forgejo.org/docs/latest/user/authentication/token-scope/)和 Codeberg 的[產生存取權杖](https://docs.codeberg.org/advanced/access-token/)。

## 使用權杖連接

1. 在 **Forge connections** 中，選擇 **Create connection**，再選擇 **Gitea / Forgejo**，然後選擇 **Use a token**。
2. 填寫表單：
   - **Instance URL (HTTPS)：** 你的伺服器位址，例如 `https://git.example.com`。若為託管服務，請輸入 `https://gitea.com` 或 `https://codeberg.org`。
   - **Personal / API / access token：** 貼上權杖。
   - **Repository URL (optional)：** 留空。
3. 選擇 **Connect with token**。

GitComet Pro 會向伺服器詢問權杖屬於誰，以此檢查權杖，然後將其儲存在作業系統的鑰匙圈中。除了傳送到你的伺服器之外，權杖絕不會離開你的裝置。

連線儲存後，其 **Repository access** 清單會顯示你的版本庫。選擇每個你想在 GitComet Pro 中使用的版本庫，以在此裝置上核准它。

## 當權杖過期或被刪除時

伺服器會拒絕已刪除的權杖，連線會顯示 **Reconnect required**。解決方法如下：

1. 產生具有相同權限的新權杖。
2. 在 GitComet Pro 中，開啟連線的選單並選擇 **Reconnect**。
3. 選擇 **Use a token**，貼上新權杖，然後選擇 **Reconnect with token**。
4. 再次核准你的版本庫。重新連接會清除核准。

## 疑難排解

**權杖立即被拒絕。** 請檢查 **user** 是否設定為 **Read**。沒有它，GitComet Pro 就無法識別權杖的擁有者。

**「Connected, but repositories could not be loaded.」** 權杖沒有 **repository** 存取權限。請將 **repository** 設定為 **Read** 或更高等級，然後選擇 **Refresh repositories**。

**缺少私有版本庫。** 權杖是用 **Public only** 建立的。請使用 **All (public, private, and limited)** 建立一個權杖，然後重新連接。

**Pull request 可以載入，但對話為空或無法評論。** 權杖缺少 **issue**，或者其等級為 **Read**，而評論需要 **Read and Write**。

**合併、審查或執行工作流程失敗。** 權杖只有 **repository: Read**。請建立具有 **Read and Write** 的權杖，然後重新連接。

**發布到組織失敗。** 權杖需要 **organization: Read and Write**，而且你的帳號需要有在該組織中建立版本庫的權限。

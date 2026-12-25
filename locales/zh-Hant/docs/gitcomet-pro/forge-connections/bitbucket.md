---
title: "Bitbucket"
description: "使用帶範圍的 Atlassian API 權杖將 GitComet Pro 連接到 Bitbucket Cloud，或使用 HTTP 存取權杖連接到 Bitbucket Data Center。列出每項功能所需的確切範圍以及在哪裡建立權杖。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

GitComet Pro 支援 **Bitbucket Cloud**（`bitbucket.org`）和 **Bitbucket Data Center**。在兩者上，你都可以審查、核准、請求變更以及合併 pull request。在 Cloud 以及 Data Center 8.0 及更新版本上，Explore 會顯示審查任務。在 Cloud 上，你可以追蹤、啟動和停止 Bitbucket Pipelines。在 Data Center 上，你可以讀取提交的建置狀態，並開啟外部 CI 服務查看作業和記錄。[程式碼託管平台支援表](../../forge-support-matrix/)

Bitbucket 僅支援使用權杖連接，沒有瀏覽器登入。不支援應用程式密碼。

| 你的伺服器 | 權杖 |
| --- | --- |
| Bitbucket Cloud (bitbucket.org) | [帶範圍的 Atlassian API 權杖](#create-an-api-token-with-scopes) |
| Bitbucket Data Center | [HTTP 存取權杖](#bitbucket-data-center) |

## 建立帶範圍的 API 權杖

Bitbucket Cloud 的權杖是在你的 Atlassian 帳號中建立的，而不是在 Bitbucket 中。Atlassian 在那裡提供兩個按鈕：**Create API token** 和 **Create API token with scopes**。請務必選擇 **Create API token with scopes**。Bitbucket 的 API 和 Git 只接受帶範圍的權杖，因此不帶範圍的權杖無法連接。

1. 開啟 [id.atlassian.com/manage-profile/security/api-tokens](https://id.atlassian.com/manage-profile/security/api-tokens)。從 Bitbucket 進入時，選擇你的頭像，然後依序選擇 **Account settings**、**Security** 分頁和 **Create and manage API tokens**。

   在 GitComet Pro 中，**Create token in browser** 會開啟此頁面。
2. 選擇 **Create API token with scopes**。
3. 輸入名稱（例如 `GitComet Pro`）和到期日，然後選擇 **Next**。權杖過期後，你需要建立新權杖並重新連接。
4. 將應用程式選為 **Bitbucket**，然後選擇 **Next**。
5. 選擇下一節中的範圍，然後選擇 **Next**。
6. 檢查權杖並選擇 **Create token**。請立即複製它：Atlassian 只會顯示一次。

Atlassian 在[建立 API 權杖](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/)中說明了相同的步驟。

### 權杖範圍

Bitbucket 的範圍互不包含。`write` 範圍並不表示具有 `read`，pull request 範圍也不提供對版本庫程式碼的存取權限，因此請選擇表中的每個範圍。

| 範圍 | GitComet Pro 的用途 |
| --- | --- |
| `read:user:bitbucket` | 在你連接時識別權杖所屬的帳號，並標記你自己的評論和審查。 |
| `read:repository:bitbucket` | 列出你工作區的版本庫，檢查你對某個版本庫的權限，並讀取分支、檔案、差異、合併基礎和提交狀態。 |
| `read:pullrequest:bitbucket` | 讀取 pull request 及其提交、變更的檔案、評論和任務。它還涵蓋新增評論、解決討論串和管理任務。 |
| `write:pullrequest:bitbucket` | 建立和編輯 pull request、新增審查者、核准或請求變更，以及合併或拒絕。 |
| `read:pipeline:bitbucket` | 讀取管線執行、步驟和記錄。 |
| `write:pipeline:bitbucket` | 啟動和停止管線。當 GitComet 知道上一次執行沒有輸入時，**Run again** 會在同一提交上啟動新的管線。 |

只有在需要時才再加入一個範圍：

- `admin:repository:bitbucket`：將本機版本庫發布為新的 Bitbucket Cloud 版本庫。其他功能都不需要它。

如果你需要的功能較少，可以選擇更窄的一組權限：

- **僅瀏覽：** 使用者、版本庫和 pull request 的三個 `read:` 範圍，如果需要管線，再加上 `read:pipeline:bitbucket`。你可以讀取 pull request、發表評論並查看管線，但核准、合併和執行管線會失敗，並傳回來自 Bitbucket 的權限錯誤。
- **不使用管線：** 不選擇兩個管線範圍。Pull request 功能仍可正常使用；管線檢視會顯示來自 Bitbucket 的權限錯誤。

GitComet Pro 不需要工作區、專案、議題、webhook、程式碼片段、執行器、SSH 金鑰或 GPG 金鑰的範圍，也不需要任何 `delete:` 範圍。有關每個範圍的詳細資訊，請參閱 Atlassian 的 [API 權杖權限](https://support.atlassian.com/bitbucket-cloud/docs/api-token-permissions/)。

權杖賦予你的權限絕不會超過你自己在 Bitbucket 上的權限。如果你無法在瀏覽器中合併某個 pull request，那麼具有 `write:pullrequest:bitbucket` 的權杖也不會讓你做到。

### 將同一權杖用於透過 HTTPS 的 Git

GitComet Pro 不會將該權杖用於 Git：抓取、拉取和推送透過你自己的 Git 設定進行。如果你想用 API 權杖透過 HTTPS 推送，Bitbucket 要求該權杖具有 `read:repository:bitbucket` 和 `write:repository:bitbucket`。你可以為此使用單獨的權杖，也可以改用 SSH；請參閱[用於 Git 託管平台的 SSH 金鑰](/getting-started/ssh-keys-for-git-hosts/#bitbucket)。

## 使用權杖連接

1. 開啟 Global Settings（macOS 上為 `Cmd+,`，Windows 和 Linux 上為 `Ctrl+,`），選擇 **Forge connections**。
2. 選擇 **Create connection**，再選擇 **Bitbucket**，然後選擇 **Use a token**。
3. 填寫表單：
   - **Instance URL (HTTPS)：** 若為 bitbucket.org，請留空。
   - **Organisation or workspace：** 你的工作區 ID，即 `https://bitbucket.org/<workspace>/<repository>` 中路徑的第一部分。
   - **Email or server username (optional)：** 你的 Atlassian 帳號電子郵件。帶範圍的 API 權杖要與建立它的帳號的電子郵件一起使用，因此沒有電子郵件就無法運作。如果此欄位留空，GitComet Pro 會將權杖單獨作為 bearer 權杖傳送。
   - **Personal / API / access token：** 貼上權杖。
   - **Repository URL (optional)：** 留空。
4. 選擇 **Connect with token**。

GitComet Pro 會向 Bitbucket 詢問權杖屬於誰，以此檢查權杖，然後將其儲存在作業系統的鑰匙圈中。除了傳送到 Bitbucket 之外，權杖絕不會離開你的裝置。

連線儲存後，其 **Repository access** 清單會顯示該工作區中你是其成員的版本庫。選擇每個你想在 GitComet Pro 中使用的版本庫，以在此裝置上核准它。

## Bitbucket Data Center

Bitbucket Data Center 使用在你自己的伺服器上建立的 **HTTP 存取權杖**。

1. 在 Bitbucket Data Center 中，選擇你的頭像，再選擇 **Manage account → HTTP access tokens**，然後選擇 **Create token**。位址為 `https://<server>/plugins/servlet/access-tokens/manage`，GitComet Pro 中的 **Create token in browser** 會開啟它。
2. 輸入名稱並設定權限：
   - **Project permissions：** **Read**。
   - **Repository permissions：** **Write**，用於評論、核准和合併 pull request。如果只是瀏覽，**Read** 就足夠了。
3. 設定到期日並選擇 **Create**。請立即複製權杖。
4. 在 GitComet Pro 中，選擇 **Use a token** 並輸入：
   - **Instance URL (HTTPS)：** 你的伺服器位址，例如 `https://bitbucket.example.com`。
   - **Organisation or workspace：** 留空。
   - **Email or server username (optional)：** 留空。HTTP 存取權杖會單獨傳送。
   - **Personal / API / access token：** 貼上權杖。
   - **Repository URL：** 你的某個版本庫的拓製 URL。Data Center 權杖無法識別其擁有者，因此 GitComet Pro 會改為針對此版本庫檢查權杖。檢查版本庫並不會核准它。

在 Data Center 上，請先在伺服器上建立版本庫。GitComet Pro 的 **Publish repository** 動作適用於 Bitbucket Cloud。

Atlassian 在 [HTTP 存取權杖](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html)中說明了權杖頁面。

## 當權杖過期時

Bitbucket 會拒絕已過期或被撤銷的權杖，連線會顯示 **Reconnect required**。解決方法如下：

1. 建立具有相同範圍或權限的新權杖。
2. 在 GitComet Pro 中，開啟連線的選單並選擇 **Reconnect**。
3. 選擇 **Use a token**，貼上新權杖，然後選擇 **Reconnect with token**。
4. 再次核准你的版本庫。重新連接會清除核准。

## 疑難排解

**權杖立即被拒絕。** 請檢查你是否使用 **Create API token with scopes** 建立了它並將應用程式選為 **Bitbucket**，**Email or server username** 是否為建立它的 Atlassian 帳號的電子郵件，以及它是否尚未過期。

**「Connected, but repositories could not be loaded.」** 權杖有效，但無法列出版本庫。請確保它具有 `read:repository:bitbucket`，而且工作區 ID 正確，然後選擇 **Refresh repositories**。

**Pull request 可以載入，但差異或檔案為空。** 權杖具有 `read:pullrequest:bitbucket`，但沒有 `read:repository:bitbucket`。Pull request 範圍不包括版本庫的程式碼。

**核准或合併失敗。** 權杖缺少 `write:pullrequest:bitbucket`，或者由於分支限制，你的帳號無法合併到目標分支。

**管線無法載入，或執行管線失敗。** 權杖缺少 `read:pipeline:bitbucket`，或者有該範圍但沒有執行和停止所需的 `write:pipeline:bitbucket`。

**發布新版本庫失敗。** 權杖需要 `admin:repository:bitbucket`，而且你的帳號需要有在該工作區中建立版本庫的權限。

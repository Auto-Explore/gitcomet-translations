---
title: "程式碼託管平台連線"
navTitle: "程式碼託管平台連線"
description: "透過瀏覽器登入或個人存取權杖將 GitComet Pro 連接到 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 或 Forgejo，並核准其平台功能可以在此裝置上使用的版本庫。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

平台連線將 GitComet Pro 與你在程式碼託管服務上的帳號連結起來。有了它，GitComet Pro 就能顯示你版本庫的 pull request、審查討論串和管線執行，你不必離開應用程式即可評論、投票和合併。

GitComet Pro 支援以下平台：

| 平台 | 託管服務 | 自架 |
| --- | --- | --- |
| GitHub | github.com，以及具有資料落地的 GitHub Enterprise Cloud（`*.ghe.com`） | GitHub Enterprise Server |
| GitLab | gitlab.com | GitLab 自架版 |
| Azure DevOps | dev.azure.com | Azure DevOps Server |
| Bitbucket | bitbucket.org | Bitbucket Data Center |
| Gitea 和 Forgejo | gitea.com、codeberg.org | 你自己的執行個體 |

若要查看特定的伺服器版本或比較各平台上的操作，請參閱[程式碼託管平台支援表](../forge-support-matrix/)。

## 連線保留在你的裝置上

GitComet Pro 從你的電腦直接與平台通訊。你的平台憑證儲存在作業系統的鑰匙圈中，絕不會到達 GitComet Pro 的伺服器。連線不會在裝置之間同步，因此你需要在每台電腦上重新連接。

連線本身並不會向 GitComet Pro 開放你的版本庫。每個版本庫必須先**在此裝置上獲得核准**。在此之前，即使你的權杖可以讀取該版本庫，GitComet Pro 也不會從平台載入它的任何資訊。核准僅適用於平台功能：使用 Git 抓取、拉取和推送的方式與之前相同。

平台連線不用於 Git 本身。若要透過 SSH 抓取和推送，請依照[用於 Git 託管平台的 SSH 金鑰](/getting-started/ssh-keys-for-git-hosts/)中的說明，將 SSH 金鑰加入你的平台帳號。

## 建立連線

1. 開啟 Global Settings（macOS 上為 `Cmd+,`，Windows 和 Linux 上為 `Ctrl+,`），選擇 **Forge connections**。
2. 選擇 **Create connection**，然後選擇你的平台。
3. 以下列兩種方式之一進行連接：
   - **瀏覽器登入。** 選擇 **Connect** 加平台名稱的按鈕。GitComet Pro 會開啟平台的登入頁面，或顯示一組需要在那裡輸入的代碼。只有 GitComet Pro 已註冊應用程式的託管服務才支援瀏覽器登入。如果你的伺服器不支援，連接按鈕會停用，表單會顯示 **Browser sign-in is unavailable for this host in this build**。請改用權杖；每個平台都可以用權杖連接。
   - **權杖。** 選擇 **Use a token**，然後填寫表單。**Create token in browser** 會為你開啟平台的權杖頁面。貼上權杖並選擇 **Connect with token**。
4. 連線儲存後，會出現版本庫清單。選擇每個你想使用的版本庫，以在此裝置上核准它。

每個設定表單都有一個 **Setup guide** 按鈕，可開啟本網站上對應平台的說明。

### 權杖表單

| 欄位 | 要輸入的內容 |
| --- | --- |
| **Instance URL (HTTPS)** | 若為託管服務，請留空。若為自架伺服器，請輸入其位址，例如 `https://git.example.com`。若為具有資料落地的 GitHub Enterprise Cloud，請輸入你企業的位址，例如 `https://octocorp.ghe.com`。 |
| **Organisation or workspace** | 僅限 Azure DevOps 和 Bitbucket：你的版本庫所屬的組織、集合或工作區。 |
| **Email or server username (optional)** | 僅限 Bitbucket。使用 API 權杖時，請輸入你的 Atlassian 帳號電子郵件。如果權杖本身就能被 Bitbucket 接受（例如 Data Center 的 HTTP 存取權杖），請留空。 |
| **Personal / API / access token** | 你建立的權杖。在 GitLab 中，此欄位標示為 **Personal access token (Legacy token in GitLab)**。 |
| **Repository URL (optional)** | 用於無法識別其擁有者的權杖，例如專案存取權杖。GitComet Pro 會改為針對此版本庫檢查權杖。檢查版本庫並不會核准它。 |

建立權杖時，只授予你需要的最少權限。無論 GitComet Pro 提供什麼功能，權杖能做的事都不會超出其範圍。

## 核准版本庫

開啟某個連線，查看其 **Repository access** 清單。選擇一個版本庫即可核准它，再次選擇則取消核准。如果缺少某個版本庫，請選擇 **Refresh repositories**，或選擇 **Verify repository URL** 並貼上其拓製 URL。

平台本身的權限與本機核准是分開的。平台權限本身絕不會核准版本庫，而核准也不會讓你做到平台帳號原本做不到的事。

## 重新連接、停用或移除連線

- **Reconnect**（位於連線的選單中）會取代憑證。當權杖已過期或被撤銷時，請執行此操作。重新連接會清除該連線的版本庫核准，因此之後請重新核准版本庫。
- **Enabled** 開關可關閉連線而不刪除任何內容。在你重新啟用之前，其憑證、核准和本機審查都會保留。
- **Remove connection** 會從你的鑰匙圈中刪除憑證，以及該連線的核准。它不會在平台上撤銷權杖。如果你不再需要該權杖，請也在那裡撤銷它。

## 平台設定

### GitHub

選擇 **Connect GitHub** 進行登入。GitComet Pro 會先顯示一組代碼，由你決定何時開啟 GitHub 並輸入它。GitHub App 的存取權限與本機核准是分開的：**Choose repositories on GitHub** 變更應用程式可以存取哪些版本庫，而你仍需在此裝置上逐一核准。

瀏覽器登入僅適用於 github.com。GitHub Enterprise Server 和具有資料落地的 GitHub Enterprise Cloud（GHE.com）一律使用權杖連接。

使用權杖連接時，若為 github.com 請將 **Instance URL** 留空。否則，請輸入你的 GitHub Enterprise Server 位址或 GHE.com 位址，例如 `https://octocorp.ghe.com`。GHE.com 位址需要 GitComet Pro 1.0.6 或更新版本。

**細粒度個人存取權杖**需要以下版本庫權限：

| 版本庫權限 | 存取等級 |
| --- | --- |
| **Contents**、**Pull requests**、**Issues**、**Actions** | **Read and write** |
| **Metadata**、**Commit statuses** | **Read-only** |

GitHub 沒有為細粒度權杖提供 Checks 權限。使用這種權杖時，GitComet Pro 會顯示 pull request 的 GitHub Actions 檢查和提交狀態；來自其他應用程式的檢查以及檢查註解則需要具有 `repo` 範圍的 **personal access token (classic)**，前提是你的組織或伺服器允許傳統權杖。無論使用哪種權杖，你的帳號都需要擁有該版本庫的存取權限，而且你必須完成組織要求的所有 SSO 授權。連接後，請在此裝置上核准該版本庫。

完整的操作步驟、每項權限的用途、選用權限以及如何連接到 GHE.com，請參閱 [GitHub](./github/)。GitHub 的說明：[建立細粒度個人存取權杖](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)和[在 GitHub Enterprise Server 上建立傳統個人存取權杖](https://docs.github.com/en/enterprise-server@3.20/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-personal-access-token-classic)。

### GitLab

選擇 **Connect GitLab**，即可在 gitlab.com 上透過瀏覽器登入。如果瀏覽器無法返回 GitComet Pro，權杖表單中的 **Use device sign-in** 會改為顯示一組需要輸入的代碼。

若要使用權杖，請建立具有 `api` 範圍的個人存取權杖。GitLab 將其稱為舊版權杖，表單中的欄位標示為 **Personal access token (Legacy token in GitLab)**。**Create token in browser** 會開啟 GitLab 的權杖頁面，並已選好該範圍。GitLab 自架版一律使用權杖連接。如果你同時輸入 **Repository URL**，專案存取權杖也可以使用。GitLab 的說明：[個人存取權杖](https://docs.gitlab.com/user/profile/personal_access_tokens/)和[專案存取權杖](https://docs.gitlab.com/user/project/settings/project_access_tokens/)。

### Azure DevOps

在 Azure DevOps Services 上，如果組建版本包含已註冊的 Microsoft 應用程式，請選擇 **Connect Azure DevOps**，使用公司或學校帳號登入。**Use a token** 在 Services 上同樣可用，而且是個人 Microsoft 帳號和 Azure DevOps Server 的必要方式。[Azure DevOps 設定與權杖範圍](./azure-devops/) · [Microsoft 的個人存取權杖指南](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate)

### Bitbucket

Bitbucket 僅支援使用權杖連接。若為 Bitbucket Cloud，請選擇 **Create token in browser**，再選擇 **Create API token with scopes**，將應用程式選為 **Bitbucket**，然後選擇 GitComet Pro 需要的範圍。用一般的 **Create API token** 建立的權杖沒有範圍，無法用於 Bitbucket。不支援應用程式密碼。

若為 Bitbucket Data Center，請輸入你的伺服器位址並使用 HTTP 存取權杖。Data Center 權杖無法識別其擁有者，因此還需要輸入 **Repository URL**。

完整的操作步驟和確切的範圍請參閱 [Bitbucket](./bitbucket/)，以及 Atlassian 的[建立 API 權杖](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/)和 [HTTP 存取權杖](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html)。

### Gitea 和 Forgejo

選擇 **Gitea / Forgejo**，再選擇 **Gitea.com** 或 **Codeberg**，然後透過瀏覽器登入。若為你自己的 Gitea 或 Forgejo 伺服器，請選擇 **Use a token**，輸入伺服器位址，並在該伺服器的 **Settings → Applications** 中建立存取權杖。在 **Repository and Organization Access** 下選擇 **All**，將 **repository** 和 **issue** 設為 **Read and Write**，將 **user** 設為 **Read**。只有在需要將新版本庫發布到組織時，才加入 **organization: Read and Write**。

完整的操作步驟和每項權限的用途請參閱 [Gitea 和 Forgejo](./gitea-and-forgejo/)，以及 Forgejo 的[存取權杖範圍](https://forgejo.org/docs/latest/user/authentication/token-scope/)和 Codeberg 的[產生存取權杖](https://docs.codeberg.org/advanced/access-token/)。

## 疑難排解

**「Browser sign-in is unavailable for this host in this build.」** 此組建版本沒有為該伺服器註冊登入應用程式，因此連接按鈕停用。自架伺服器一律如此。請選擇 **Use a token**。

**「This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration.」** GitComet Pro 1.0.5 會拒絕所有 `.ghe.com` 位址。請更新到 GitComet Pro 1.0.6 或更新版本，這些版本使用權杖連接到 GHE.com。請參閱[連接到 GHE.com](./github/#connect-to-ghe-com)。

**「Connected, but repositories could not be loaded.」** 權杖已被接受，但無法列出版本庫。通常是缺少某個範圍。請查看上文中對應平台的段落，然後選擇 **Refresh repositories**。

**錯誤訊息建議更新自架伺服器。** 對於某些 Gitea 和 Forgejo 操作，Pro 1.0.5 會指出已安裝的版本，以及在 GitComet 中支援該操作的版本。如果較舊的 GitHub Enterprise Server 拒絕某個 GraphQL 欄位，訊息會給出 GitComet 的 3.20 相容性基準。請向你的管理員詢問受支援的版本。在此期間，你可以在平台上開啟該版本庫。更新後，請在 Forge connections 中選擇 **Refresh repositories**。[程式碼託管平台支援表](../forge-support-matrix/)

**「Reconnect required.」** 平台拒絕了已儲存的憑證，通常是因為權杖已過期或被撤銷。請建立新權杖，然後從連線的選單中選擇 **Reconnect**。

**「This credential belongs to a different connection.」** 該權杖屬於已在另一個連線下連接的帳號。請將其新增為新連線，或重新連接那個連線。

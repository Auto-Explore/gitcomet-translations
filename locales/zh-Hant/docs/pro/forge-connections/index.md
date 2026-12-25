---
title: "連接程式碼託管平台"
navTitle: "程式碼託管平台連線"
description: "透過瀏覽器登入或權杖，將 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 或 Forgejo 連接到 GitComet Pro。支援託管和自架伺服器。"
section: pro-forge-connections
sectionTitle: "程式碼託管平台連線"
sectionOrder: 103
order: 1
reviewedVersion: "1.0.0"
origin: ai
---

透過程式碼託管平台連線，GitComet Pro 可以讀取和處理你的版本庫的 pull request、議題和 CI 執行。連線在裝置上建立，其憑證儲存在作業系統的鑰匙圈中。有關該連線的任何資訊都不會儲存在你的 GitComet 帳號中。

## 支援的程式碼託管平台

| 平台 | 託管服務 | 自架 |
| --- | --- | --- |
| GitHub | github.com，以及在 `*.ghe.com` 上提供資料落地的 GitHub Enterprise Cloud（[設定](/gitcomet-pro/forge-connections/github/#connect-to-ghe-com)） | GitHub Enterprise Server（[版本支援](/gitcomet-pro/forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server)） |
| GitLab | gitlab.com | GitLab 自架版 |
| Azure DevOps | Azure DevOps Services | Azure DevOps Server |
| Bitbucket | Bitbucket Cloud | Bitbucket Data Center |
| Gitea | gitea.com | 你自己的 Gitea 伺服器 |
| Forgejo | Codeberg | 你自己的 Forgejo 伺服器 |

可用的功能取決於程式碼託管平台和伺服器版本。各版本的支援情況請參閱[程式碼託管平台支援表](/gitcomet-pro/forge-support-matrix/)。

## 建立連線

1. 開啟 Global Settings → **Forge connections**，然後選擇 **Create connection**。
2. 選擇程式碼託管平台。
3. 選擇瀏覽器登入，或選擇 **Use a token**。對於自架伺服器，請使用權杖。
4. 按照下面對應方式的步驟操作。連線建立後，GitComet 會載入它可以看到的版本庫。
5. [核准版本庫](/pro/forge-connections/approve-repositories/)：核准你想在此裝置上使用的版本庫。新連線開始時沒有任何已核准的版本庫。

### 瀏覽器登入

在 GitHub 上，GitComet 會先顯示一個代碼，然後才開啟頁面。選擇 **Copy code**，再選擇 **Open sign-in page**，並在那裡輸入代碼。GitComet 等待期間，代碼會一直顯示；**Cancel** 可停止這次嘗試。

對 GitHub 的存取透過 GitComet Pro 的 GitHub App 進行。登入後，選擇 **Choose repositories on GitHub**，選擇帳號或組織以及 **Only select repositories**，然後返回 GitComet 並選擇 **Refresh repositories**。組織可能需要先由擁有者核准安裝。

GitLab.com、Azure DevOps Services、gitea.com 和 Codeberg 會在瀏覽器中開啟平台的登入頁面，在你授權後返回 GitComet。如果瀏覽器沒有開啟，請再次選擇 **Open sign-in page**，或自行輸入網址。Azure DevOps 使用你的 Microsoft 公司或學校帳號。

如果某個主機不支援瀏覽器登入，GitComet 會說明這一點；請改為選擇 **Use a token**。

### 權杖

選擇 **Use a token**，然後選擇 **Create token in browser** 開啟平台的權杖設定，或貼上你已有的權杖。只授予所需的權限：

| 平台 | 權杖 |
| --- | --- |
| GitHub | 僅限所選版本庫的細粒度個人存取權杖 |
| GitLab | 具有 `api` 範圍的 API 權杖。專案存取權杖可以驗證版本庫 URL。 |
| Azure DevOps | 具有你所用操作對應的 Code 和 Build 權限的個人存取權杖 |
| Bitbucket Cloud | Atlassian API 權杖或存取權杖。若要以 Basic 身分驗證方式使用，請加入你的 Atlassian 帳號電子郵件。不支援應用程式密碼。 |
| Bitbucket Data Center | 使用者名稱和 HTTP 存取權杖 |
| Gitea 和 Forgejo | 存取權杖 |

對於自架伺服器，請輸入其 HTTPS 位址；如有連接埠或路徑，請一併填寫，例如 `https://git.example.com:8443/bitbucket`。Azure DevOps 還需要組織或集合，Bitbucket Cloud 還需要工作區。透過 VPN 存取的伺服器也可以使用，因為桌面應用程式直接連線到它們。

## 管理連線

Global Settings → **Forge connections** 列出每個連線的平台、帳號、主機和狀態。

- **Enabled** 可暫停或恢復連線。關閉它會取消待處理的工作，但會保留其憑證、核准和本機審查。
- **Reconnect** 位於連線的右鍵選單或動作選單中，用於重新登入。重新連線後，沒有任何已核准的版本庫。
- **Remove connection** 會從此裝置上刪除其憑證、核准和本機審查資料，包括未傳送的草稿。它不會撤銷平台上的權杖；請在平台的設定中撤銷。

使用同一個平台帳號再次登入時，會重複使用其連線。不同的帳號和主機彼此獨立，GitComet 絕不會從一個帳號退回到另一個帳號。

在 Linux 上，連線需要已解鎖且提供 Secret Service 的鑰匙圈，例如 GNOME Keyring。如果鑰匙圈已鎖定，GitComet 將無法建立連線。

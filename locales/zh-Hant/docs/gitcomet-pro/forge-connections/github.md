---
title: "GitHub"
description: "將 GitComet Pro 連接到 github.com、具有資料落地的 GitHub Enterprise Cloud（GHE.com）或 GitHub Enterprise Server。列出每項功能所需的細粒度權杖權限，以及 GHE.com 位址的形式。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 2
origin: ai
---

GitComet Pro 支援 **github.com**、**具有資料落地的 GitHub Enterprise Cloud**（以 `.ghe.com` 結尾的位址）和 **GitHub Enterprise Server**。你使用的是哪一種，決定了連接方式：

| 你的 GitHub | 其位址 | 使用 |
| --- | --- | --- |
| github.com，包括託管在那裡的 Enterprise Cloud 組織 | `github.com` | 瀏覽器登入或[個人存取權杖](#create-a-fine-grained-token) |
| 具有資料落地的 GitHub Enterprise Cloud（GHE.com） | `SUBDOMAIN.ghe.com`，例如 `octocorp.ghe.com` | [個人存取權杖](#connect-to-ghe-com)。需要 GitComet Pro 1.0.6 或更新版本。 |
| GitHub Enterprise Server | 你伺服器自己的位址 | 個人存取權杖。請參閱[版本支援](../../forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server)。 |

不確定你使用的是哪一種？請在瀏覽器中查看某個版本庫的位址。如果它以 `https://github.com/` 開頭，請使用 github.com，即使你的公司購買了 GitHub Enterprise 也是如此。如果它以 `.ghe.com` 結尾，請依照[連接到 GHE.com](#connect-to-ghe-com)操作。

## 透過瀏覽器登入

瀏覽器登入僅適用於 github.com。

1. 開啟 Global Settings（macOS 上為 `Cmd+,`，Windows 和 Linux 上為 `Ctrl+,`），選擇 **Forge connections**。
2. 選擇 **Create connection**，再選擇 **GitHub**，然後選擇 **Connect GitHub**。
3. GitComet Pro 會顯示一組代碼。準備好後開啟 GitHub，輸入該代碼，並授權 GitComet Pro。
4. 返回 GitComet Pro。連線已儲存，並列出你的版本庫。

GitHub App 的存取權限與本機核准是分開的。**Choose repositories on GitHub** 變更應用程式可以存取哪些版本庫，而你仍需在此裝置上逐一核准。

## 建立細粒度權杖

細粒度個人存取權杖僅限於你選擇的版本庫和權限。在 github.com、GHE.com 以及提供此類權杖的 GitHub Enterprise Server 版本上，GitComet Pro 都可以使用它。

1. 在 GitComet Pro 中，選擇 **Create connection**，再選擇 **GitHub**，然後選擇 **Use a token**。若為 GHE.com 或 GitHub Enterprise Server，請先在 **Instance URL (HTTPS)** 中輸入你的位址。
2. 選擇 **Create token in browser**。GitHub 的 **New fine-grained personal access token** 頁面會在該位址上開啟。你也可以從 GitHub 個人頭像進入：**Settings → Developer settings → Personal access tokens → Fine-grained tokens**。
3. 輸入名稱（例如 `GitComet Pro`）和到期時間。
4. 在 **Resource owner** 下，選擇擁有這些版本庫的帳號或組織。一個細粒度權杖只能存取一個擁有者的版本庫。組織可以要求權杖在生效前先經擁有者核准。
5. 在 **Repository access** 下，選擇 **All repositories** 或 **Only select repositories**。
6. 在 **Permissions → Repository permissions** 下，依照下一節設定權限。將其他各列都保留為 **No access**。
7. 選擇 **Generate token**，然後立即複製權杖。GitHub 只會顯示一次。

### 權杖權限

| 版本庫權限 | 存取等級 | GitComet Pro 的用途 |
| --- | --- | --- |
| **Metadata** | **Read-only** | 列出你的版本庫並讀取其設定。GitHub 會自動為你選取它。 |
| **Contents** | **Read and write** | 讀取檔案、提交、分支和差異。寫入權限涵蓋合併、更新 pull request 的分支、套用建議的變更，以及刪除已合併 pull request 的分支。 |
| **Pull requests** | **Read and write** | 列出並開啟 pull request、審查和審查討論串。寫入權限涵蓋建立和編輯 pull request、評論、審查、標籤和審查者請求。 |
| **Issues** | **Read and write** | 列出並開啟議題、標籤和負責人。寫入權限涵蓋建立、編輯和關閉議題，以及評論、標籤和負責人。 |
| **Actions** | **Read and write** | 列出工作流程、執行、作業、記錄和產物。寫入權限涵蓋啟動、重新執行和取消執行。 |
| **Commit statuses** | **Read-only** | 顯示其他服務在 pull request 的提交上回報的狀態。 |

只有在需要時才再加入一項權限：

- **Workflows: Read and write**：當你在 GitComet Pro 中所做的變更涉及 `.github/workflows` 下的檔案時需要，例如將建議的變更套用到工作流程。沒有它，GitHub 會拒絕這些變更。
- **Administration: Read-only**：在你請求審查者時提供該版本庫的團隊。沒有它，你仍可以自己輸入團隊名稱。
- **Administration: Read and write**：還可以將本機版本庫發布為 GitHub 上的新版本庫。

如果你需要的功能較少，可以選擇更窄的一組權限：

- **僅瀏覽：** 將 **Contents**、**Pull requests**、**Issues** 和 **Actions** 設為 **Read-only**。你可以查看 pull request、議題和執行，但任何會變更內容的操作都會失敗，並傳回來自 GitHub 的權限錯誤。

權杖賦予你的權限絕不會超過你自己在 GitHub 上的權限。如果你無法在瀏覽器中合併某個 pull request，那麼具有 **Contents: Read and write** 的權杖也不會讓你做到。

### 使用細粒度權杖時的檢查

GitHub 沒有為細粒度個人存取權杖提供 **Checks** 權限，因此會拒絕細粒度權杖對檢查執行的請求。GitComet Pro 1.0.6 及更新版本改為透過 **Actions** 權限讀取 pull request 的檢查：

- **GitHub Actions 作業**會顯示在 **Checks** 分頁上，包括狀態、耗時和記錄，與使用任何其他權杖時相同。
- **提交狀態**照常顯示。
- **來自其他 GitHub App 的檢查**（例如程式碼掃描或部署服務）無法列出。當 pull request 有此類檢查時，**Checks** 分頁會加以說明。
- Review 中的**檢查註解**無法使用。

如果你需要其他應用程式的檢查或註解，請改用[傳統權杖](#use-a-classic-token)連接。

GitComet Pro 1.0.5 及更早版本在使用細粒度權杖時，會在 **Checks** 分頁上顯示錯誤。

## 使用傳統權杖

只要你的組織或企業允許傳統權杖，就可以使用 **personal access token (classic)**。請在 **Settings → Developer settings → Personal access tokens → Tokens (classic)** 下建立一個，並選擇以下範圍：

| 範圍 | GitComet Pro 的用途 |
| --- | --- |
| `repo` | 包含[權限表](#token-permissions)中的所有內容（包括檢查執行），適用於你的帳號可以存取的每個版本庫。 |
| `workflow` | 變更 `.github/workflows` 下的檔案。僅在需要時加入。 |

如果你的組織使用 SAML 單一登入，請在 GitHub 上選擇權杖旁邊的 **Configure SSO**，並為該組織授權。在此之前，GitHub 會對該權杖隱藏該組織的版本庫。

## 使用權杖連接

1. 在 **Forge connections** 中，選擇 **Create connection**，再選擇 **GitHub**，然後選擇 **Use a token**。
2. 填寫表單：
   - **Instance URL (HTTPS)：** 若為 github.com，請留空。若為 GHE.com，請輸入你企業的位址，例如 `https://octocorp.ghe.com`。若為 GitHub Enterprise Server，請輸入你伺服器的位址。
   - **Personal / API / access token：** 貼上權杖。
   - **Repository URL (optional)：** 留空。
3. 選擇 **Connect with token**。

GitComet Pro 會向 GitHub 詢問權杖屬於誰，以此檢查權杖，然後將其儲存在作業系統的鑰匙圈中。除了傳送到 GitHub 之外，權杖絕不會離開你的裝置。

連線儲存後，其 **Repository access** 清單會顯示你的版本庫。選擇每個你想在 GitComet Pro 中使用的版本庫，以在此裝置上核准它。

## 連接到 GHE.com

具有資料落地的 GitHub Enterprise Cloud 為你的企業提供自己的位址 `SUBDOMAIN.ghe.com`。GitComet Pro 1.0.6 及更新版本使用權杖連接到它。

1. 在瀏覽器中透過 `https://SUBDOMAIN.ghe.com` 登入你的企業。
2. 在那裡[建立細粒度權杖](#create-a-fine-grained-token)或[傳統權杖](#use-a-classic-token)。來自 github.com 的權杖在 GHE.com 上無法使用：兩者是相互獨立的服務，帳號也各自獨立。
3. [使用權杖連接](#connect-with-the-token)，將 `https://SUBDOMAIN.ghe.com` 輸入為 **Instance URL (HTTPS)**。請輸入你在瀏覽器中看到的位址，不要包含路徑。GitComet Pro 會自行找到位於 `api.SUBDOMAIN.ghe.com` 的 API。

GHE.com 上的不同之處：

- **瀏覽器登入無法使用。** 連接按鈕會停用，表單會顯示 **Browser sign-in is unavailable for this host in this build**。請使用權杖。
- **帳號由你的企業管理。** 你的使用者名稱帶有企業的短代碼，例如 `mona_octocorp`。你可以存取的版本庫是企業授予該帳號的版本庫。
- **GitHub 原生的 pull request 堆疊**僅在 github.com 上讀取。
- 其他方面與[程式碼託管平台支援表](../../forge-support-matrix/)中的 **GitHub.com** 欄相同。

如果你的網路只允許列出的主機，則 GitComet Pro 需要能夠透過 HTTPS 存取 `SUBDOMAIN.ghe.com` 和 `api.SUBDOMAIN.ghe.com`。

Git 本身不受以上任何內容影響。無論是否有平台連線，拓製、抓取和推送 GHE.com 版本庫都使用你的 Git 憑證或 SSH 金鑰。

## 當權杖過期或被撤銷時

GitHub 會拒絕已過期或被撤銷的權杖，連線會顯示 **Reconnect required**。解決方法如下：

1. 建立具有相同權限的新權杖，或在 GitHub 上選擇舊權杖旁邊的 **Regenerate token**。
2. 在 GitComet Pro 中，開啟連線的選單並選擇 **Reconnect**。
3. 選擇 **Use a token**，貼上新權杖，然後選擇 **Reconnect with token**。
4. 再次核准你的版本庫。重新連接會清除核准。

## 疑難排解

**「This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration.」** GitComet Pro 1.0.5 會拒絕所有 `.ghe.com` 位址，包括用 1.0.4 建立的連線。請更新到 GitComet Pro 1.0.6 或更新版本。之前儲存的連線無需重新連接即可再次使用。

**權杖立即被拒絕。** 請檢查權杖是否是在你輸入的同一位址上建立的。github.com 的權杖在 GHE.com 或 GitHub Enterprise Server 上無法使用，反之亦然。

**清單中缺少某個版本庫。** 細粒度權杖只會列出其 **Resource owner** 名下、並且你在 **Repository access** 中選擇的版本庫。請在 GitHub 上編輯權杖，然後選擇 **Refresh repositories**。如果擁有者是組織，可能還需要組織的擁有者核准該權杖。若為傳統權杖，請為你組織的單一登入授權。

**Checks 分頁提示有些檢查未顯示。** GitHub 沒有為細粒度權杖提供 Checks 權限，因此無法列出 GitHub Actions 以外的應用程式的檢查。請參閱[使用細粒度權杖時的檢查](#checks-with-a-fine-grained-token)。

**Checks 分頁顯示提到 Actions 的權限錯誤。** 權杖缺少 **Actions: Read-only** 或更高權限。請在 GitHub 上編輯權杖並加入它。你無需重新連接。

**Pull request 可以載入，但無法評論、加上標籤或建立。** 權杖的 **Pull requests** 或 **Issues** 為 **Read-only**。請將它們設為 **Read and write**。

**合併或更新分支失敗。** 權杖需要 **Contents: Read and write**，而且你的帳號需要在 GitHub 上擁有執行相同操作的權限。

**啟動、重新執行或取消執行失敗。** 權杖需要 **Actions: Read and write**。

**對工作流程檔案的變更被拒絕。** 請為細粒度權杖加入 **Workflows: Read and write**，或為傳統權杖加入 `workflow` 範圍。

**錯誤訊息提到伺服器的版本。** 較舊的 GitHub Enterprise Server 版本缺少 GitComet Pro 要求的部分內容。請參閱[程式碼託管平台支援表](../../forge-support-matrix/)。

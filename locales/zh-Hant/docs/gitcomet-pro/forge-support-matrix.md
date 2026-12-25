---
title: "程式碼託管平台支援表"
navTitle: "程式碼託管平台支援表"
description: "依平台和伺服器版本比較 GitComet Pro 桌面應用程式的操作，包括較舊的自架版本。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

比較 **GitComet Pro 1.0.5** 中各平台可用的操作。本表於 2026 年 11 月 25 日核對。**GHE.com** 欄描述的是 Pro 1.0.6，於 2026 年 12 月 8 日核對：Pro 1.0.5 無法連接到具有資料落地的 GitHub Enterprise Cloud。**刪除已合併 pull request 的分支**一列描述的是 Pro 1.1.0。如果你將 Pro 1.0.4 與 GitHub Enterprise Server 一起使用，請參閱[版本比較](#opening-a-private-pull-request-on-github-enterprise-server)。

帶連結的版本號（例如 **1.26+**）表示 GitComet 從該平台的哪個版本開始提供此操作。將指標停留在版本號上或選擇它，即可查看詳細資訊。

<a href="./forge-support-matrix.csv" download>下載完整支援表（CSV，英文）</a>。在試算表中，請凍結標題列以及 **Area** 和 **Operation** 兩欄。

## 已知問題

{% include "forge-support/known-issues.njk" %}

## 比較常用操作

{% include "forge-support/common-operations.njk" %}

## 依平台列出的所有操作

開啟你的平台，然後選擇一個功能領域。「Pull request」也包括 GitLab 的合併請求。若為 `github.com` 上的 GitHub Enterprise Cloud 帳號，請使用 **GitHub.com**。若為以 `.ghe.com` 結尾的企業位址，請使用 **GHE.com**，它需要 Pro 1.0.6 或更新版本。若為 Gitea.com 和 Codeberg，請使用偵測到的 Gitea 或 Forgejo 版本。

{% include "forge-support/all-operations.njk" %}

## 在 GitHub Enterprise Server 上開啟私有 pull request

在 **Pro 1.0.4** 中，Explore 會在載入 pull request 之前檢查 GitHub Enterprise Server (GHES) 的版本。Pro 1.0.5 即使在 Global Settings 顯示版本警告時也會嘗試讀取。下表假設你已連接到正確的執行個體，在此裝置上核准了該私有版本庫，並授予了憑證讀取權限。完整支援表中的 **3.23.0-rc.1** 描述的是候選發行版本。[平台連線設定](../forge-connections/#approve-repositories) · [Pro 1.0.4 版本資訊](https://gitcomet.dev/pro/changelog/#v1.0.4)

{% include "forge-support/private-pull-requests.njk" %}

## 如何閱讀儲存格

{% from "forge-support/macros.njk" import status with context %}

| 儲存格 | 意義 |
| --- | --- |
| {{ status("Yes") }} | GitComet 為所選產品和版本提供此操作。你的授權、本機版本庫核准、帳號存取權限、權杖範圍、版本庫設定以及 pull request 或執行的狀態都可能影響它。 |
| {{ status("No") }} | 在這種平台和版本上，此組建版本沒有對應的原生操作。平台仍可能透過其網站或 API 提供該操作。 |
| [1.26+](#from-gitea-1-26) | 此操作需要同一平台的更新版本。在此範例中，GitComet 從 Gitea 1.26 開始提供該操作。 |
| {{ status("Known issue") }} | GitComet 提供該操作，但其請求與平台方的 API 衝突，或在已設定的伺服器上失敗。選擇醒目提示的儲存格，即可查看受影響的版本以及處理方法。 |
| **{{ "Browser" | supportLabel }}** / **{{ "N/A" | supportLabel }}** | 「瀏覽器」表示在平台網站上開啟此操作。「不適用」表示該列專門針對另一種產品，例如 GitHub 的輸入數量限制。 |
| **{{ "Best effort" | supportLabel }}** | GHES 版本低於 Pro 1.0.5 的 3.20 基準，或版本未知。GitComet 會嘗試執行操作，由伺服器決定是否成功。針對這些版本列出的模式和限制也帶有此限定。 |
| **{{ "Adapter only" | supportLabel }}** | GitComet 可以建構該請求，但 Explore 需要獲得對此 pull request 的明確權限，才能提供該操作。連線在這裡不提供該權限。請使用平台網站。 |
| **{{ "If enabled" | supportLabel }}** / **{{ "Licensed feature" | supportLabel }}** | 版本庫必須啟用相應的自動合併、GitHub 合併佇列或 GitLab 合併列車。GitLab 還必須確認其需要授權的功能，GitComet 才會提供相應的審查結論。 |
| **{{ "Local" | supportLabel }}** / **{{ "Synced" | supportLabel }}** | 本機草稿或已檢視檔案的標記保留在此裝置上。已同步的標記使用 GitHub 的已檢視檔案 API；當伺服器缺少必要的欄位時，進度儲存在本機。 |
| **{{ "Native review" | supportLabel }}** / **{{ "Draft notes" | supportLabel }}** | 原生的待處理審查在提交之前保留在平台上。GitLab 會儲存個別的草稿備註，直到你發布它們。 |
| **{{ "Server search" | supportLabel }}** / **{{ "Loaded rows" | supportLabel }}** | 「伺服器端搜尋」會查詢平台。「已載入的列」只搜尋 GitComet 已取得的結果。 |
| **{{ "Registered app" | supportLabel }}** / **{{ "Hosted only" | supportLabel }}** | 瀏覽器登入需要桌面組建版本中有應用程式註冊。對於 Gitea 和 Forgejo，它分別在 Gitea.com 和 Codeberg 上可用。自架執行個體使用權杖。 |
| **{{ "Per-PR REST" | supportLabel }}** / **{{ "Batched GraphQL" | supportLabel }}** | GitComet 逐一取得各個 pull request 的檢查摘要，或用一次查詢取得多個 pull request 的檢查摘要。 |
| **{{ "Run ID" | supportLabel }}** / **{{ "Run lookup" | supportLabel }}** / **{{ "Server dependent" | supportLabel }}** | 啟動 GitHub 工作流程後，GitComet 會使用傳回的 ID 開啟該次執行，或查找新的執行。「取決於伺服器」表示它可以處理這兩種回應。對於未偵測到版本的 GHES，假定允許 25 個手動輸入。 |
| **{{ "No inputs" | supportLabel }}** / **{{ "YAML only" | supportLabel }}** / **{{ "Project upload" | supportLabel }}** | Bitbucket Cloud 的 **Run again** 需要上一次管線的輸入已知且為空。對於 Azure，YAML 管線在應用程式中啟動，傳統管線則轉到網站。GitLab 會為上傳到專案的檔案傳回一個 Markdown 參照。 |
| **{{ "Needs REST 7.1" | supportLabel }}** | GitComet 傳送 REST 7.1 請求。Microsoft 列出的版本是：Azure DevOps Server 2022 為 REST 7.0，Server 2022.1 為 7.1。[Microsoft 的 API 版本表](https://learn.microsoft.com/en-us/rest/api/azure/devops/#api-and-tfs-version-mapping) |

## 平台的最低版本

{% include "forge-support/versions.njk" %}

## 測試涵蓋的內容

本表描述桌面應用程式的操作。轉接器測試檢查它依產品和版本宣告了哪些操作。其他測試檢查用戶端是否會在傳送之前阻止不受支援的寫入。僅憑這些檢查，無法確定平台方實作了哪些端點。

- **GitHub.com。** 一次實際的桌面工作階段涵蓋了權杖連接和版本庫核准。一項使用真實版本庫的測試涵蓋了 pull request 的讀取、草稿與就緒狀態的切換、一次分支更新和一次合併。Pro 1.0.5 的 CI 還會根據 GitHub 的 GraphQL 結構描述檢查兩種合併佇列請求。Pro 1.0.4 在離開佇列時會傳送錯誤的輸入。在該版本中，請在 GitHub 上開啟 pull request 以離開佇列。[GitHub 的出列輸入](https://docs.github.com/en/graphql/reference/pulls#dequeuepullrequestinput)
- **具有資料落地的 GitHub Enterprise Cloud (GHE.com)。** 在一個試用企業中，使用細粒度權杖和私有版本庫進行的一次實際桌面工作階段涵蓋了：權杖連接、版本庫核准、pull request、議題和 Actions 清單、開啟 pull request，以及議題的建立、評論、加上標籤、指派、關閉和重新開啟。桌面應用程式的測試會重播這些工作階段的錄製內容。Pull request 的寫入、工作流程執行、記錄和產物未在那裡進行測試，這些儲存格沿用 GitHub.com 的內容。在任何 GitHub 主機上，細粒度權杖都無法讀取 pull request 的檢查執行。[權杖權限](../forge-connections/github/#token-permissions)
- **GitHub Enterprise Server。** 針對特定版本的測試根據 GitHub 公布的 3.18、3.19、3.20、3.21、3.22 和 3.23.0-rc.1 結構描述檢查了 REST 請求和 GraphQL。這些測試涵蓋選定的操作，包括讀取一個已核准的私有 pull request。它們針對模擬伺服器執行。3.6 版本和未偵測到版本的安裝使用基於固定資料的測試。例如，GitHub 的文件說明 GHES 3.20 提供合併佇列，而 GitComet 在該版本上不提供佇列控制項。[GHES 3.20 合併佇列](https://docs.github.com/en/enterprise-server@3.20/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue)
- **Gitea 和 Forgejo。** CI 針對 Gitea 1.25.0、1.26.0 和 1.27.1 以及 Forgejo 17.0.2 執行桌面轉接器。它檢查版本庫探索、已核准的私有 pull request 的讀取，以及一次議題寫入並獨立讀回驗證。在 Gitea 上，它還檢查 1.25.0 上的討論串解決錯誤，以及兩個較新版本上的兩種狀態變更。直接的 API 測試在所示的全部九個版本上新增並移除了 pull request 表情回應，儘管桌面應用程式沒有表情回應控制項。[Gitea API](https://docs.gitea.com/api/1.27/) · [Forgejo API](https://forgejo.org/docs/latest/user/api/usage/)
- **GitLab 和 Azure DevOps。** CI 根據 GitLab 19.5.1 結構描述檢查 GitLab 轉接器的專案查找、合併請求清單和管線作業清單。另有直接的 API 測試從 GitLab 自架版和 Azure DevOps Services 下載了建置產物。GitComet 在這兩者上都不提供原生的產物下載。實際使用的 GitLab 伺服器沒有公開其版本。Azure DevOps Server 的要求來自桌面應用程式的請求和 Microsoft 的版本表。[GitLab 作業產物 API](https://docs.gitlab.com/api/job_artifacts/#download-job-artifacts-by-job-id) · [Azure 建置產物 API](https://learn.microsoft.com/en-us/rest/api/azure/devops/build/artifacts/list?view=azure-devops-rest-7.1)
- **Bitbucket。** CI 根據 Data Center 8.18 和 10.2 的結構描述檢查版本庫查找、pull request 清單和帶版本的 pull request 編輯。另外的模擬測試檢查了 Cloud 的 pull request 清單，並接受了桌面應用程式未提供的 Data Center 10.2 版本庫建立請求。一個實際的 Cloud 版本庫對其已停用的議題追蹤器傳回 HTTP 410，而其版本庫詳細資訊傳回 200。[Cloud 議題追蹤器停用](https://developer.atlassian.com/cloud/bitbucket/changelog/#CHANGE-3401) · [Data Center 10.2 OpenAPI](https://dac-static.atlassian.com/server/bitbucket/10.2.swagger.v3.json)

其餘儲存格描述的是桌面應用程式的實作和版本檢查。測試涵蓋選定的請求、固定資料和實際安裝。它們並不能確定平台方在每個操作和版本上支援或拒絕什麼。

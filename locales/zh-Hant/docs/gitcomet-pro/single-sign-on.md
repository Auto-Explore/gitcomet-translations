---
title: "單一登入"
navTitle: "單一登入"
description: "將你所屬組織的 OpenID Connect 身分識別提供者連接到 GitComet Pro，驗證你的電子郵件網域，並要求使用單一登入。包含 Microsoft Entra ID、Okta、Google Workspace 和 Keycloak 的宣告與權杖設定。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 8
origin: ai
---

單一登入讓你的 GitComet Pro 組織中的成員透過公司的身分識別提供者登入，而不使用 GitComet Pro 密碼。你可以自行在帳號應用程式中連接身分識別提供者，證明你擁有公司的電子郵件網域，然後可以要求每位成員都使用單一登入。

GitComet Pro 支援任何使用 **OpenID Connect (OIDC)** 的身分識別提供者，包括 Microsoft Entra ID、Okta、Google Workspace 和 Keycloak。不支援 SAML。

## 開始之前

你需要：

- 一個帶席位的**組織授權**（參閱[方案](../getting-started/#plans)）。組織擁有席位之前，單一登入頁面只顯示它提供的功能；每次變更都需要有席位。
- 組織的**管理員**身分。成員看不到單一登入頁面。
- 你自己的帳號上有**第二重驗證**（驗證器應用程式或安全金鑰）。變更單一登入設定時會要求你確認第二重驗證；沒有它，你不能要求使用單一登入。
- 能夠存取身分識別提供者的管理主控台，以便註冊應用程式。
- 能夠管理你網域的 DNS，以便新增一筆 TXT 記錄。

開啟帳號應用程式 [pro.gitcomet.dev/app](https://pro.gitcomet.dev/app)，前往 **Organisation**，然後選擇 **Single sign-on** 分頁。直接網址是 [pro.gitcomet.dev/app/organisation/sso](https://pro.gitcomet.dev/app/organisation/sso)。

## 運作方式

1. 你在身分識別提供者中將 GitComet Pro 註冊為應用程式，並在 **Single sign-on** 頁面上輸入它的詳細資訊。
2. 你新增公司的電子郵件網域，例如 `example.com`，並用一筆 DNS TXT 記錄證明你擁有它。
3. 當有人使用已驗證網域下的地址登入時，GitComet Pro 會將其轉到你的身分識別提供者。身分識別提供者驗證其身分，並告訴 GitComet Pro 此人是誰。
4. 可選：已驗證網域下的人員在首次登入時自動加入組織，只要還有空餘席位。
5. 可選：你要求使用單一登入，這樣已驗證網域下的成員就不能再用密碼登入。

網域在通過驗證之前不會轉送任何人。一個已驗證的網域只屬於一個 GitComet Pro 組織。

## 步驟 1：在身分識別提供者中註冊 GitComet Pro

在你的身分識別提供者中建立一個應用程式（常稱為*應用程式註冊* (app registration)、*應用程式整合* (app integration) 或*用戶端* (client)），使用以下設定：

| 設定 | 值 |
| --- | --- |
| 通訊協定 | OpenID Connect |
| 應用程式類型 | Web 應用程式，也稱為機密用戶端，帶有**用戶端密鑰** |
| 授與類型 | 授權碼。GitComet Pro 一律會加上 PKCE (`S256`) |
| 重新導向 URI | 單一登入頁面上 **Register this redirect URL with your identity provider** 下方顯示的 URL |
| 範圍 | `openid`, `profile`, `email` |

請使用重新導向 URL 旁邊的複製按鈕來複製，以免帶入空格或換行。不支援公用用戶端（沒有用戶端密鑰）和隱含流程。

完成後，請記下身分識別提供者提供的三個值：**簽發者 URL**、**用戶端 ID** 和**用戶端密鑰**。

## 宣告與權杖設定

大多數單一登入設定都是在這裡出錯的，因此值得在測試之前先閱讀這一部分。

### GitComet Pro 從哪裡讀取宣告

GitComet Pro 從身分識別提供者的 **userinfo 端點**讀取使用者的宣告，也就是探索文件（位於 `<issuer>/.well-known/openid-configuration`）中名為 `userinfo_endpoint` 的端點。它**不會**從 ID 權杖中讀取個人資料宣告。

因此，如果你只把某個宣告加入 ID 權杖，例如透過「選用宣告」或「權杖設定」畫面，GitComet Pro 就看不到它。請確認在授與 `openid`、`profile` 和 `email` 範圍後，userinfo 會傳回下列宣告。

### 各項宣告

| 宣告 | 必要 | GitComet Pro 如何使用 |
| --- | --- | --- |
| `sub` | 是 | 此人在你的身分識別提供者中的穩定識別碼。它把此人的 GitComet Pro 帳號與你的身分識別提供者關聯起來：之後每次登入都必須提供相同的 `sub`。 |
| `email` | 是 | 此人的電子郵件地址。在已驗證的網域下，它就是地址的證明：此人只能用這個地址登入，並且不會收到確認碼。 |
| `given_name`, `family_name` | 否 | 帳號上的名字和姓氏，在建立帳號時設定。 |
| `name` | 否 | 缺少名字和姓氏時，用作顯示名稱。 |
| `email_verified` | 否 | 在已驗證的網域下不需要。對於其他網域下的地址，`true` 可讓此人略過確認碼；否則 GitComet Pro 會以電子郵件傳送一個。 |

由此可以得出以下幾點：

- **地址必須完全一致。** 在已驗證的網域下，不能輸入與身分識別提供者傳送的地址不同的地址。如果這樣做，會看到 *「the address must be the one your identity provider signed in with.」*
- **沒有 `email`，就沒有帳號。** 如果身分識別提供者沒有為某人傳送 `email`，此人就無法在已驗證的網域下完成登入。請確認每個將要使用 GitComet Pro 的人在你的目錄中都有電子郵件地址。
- **保持 `sub` 穩定。** 許多身分識別提供者會為每個應用程式簽發不同的 `sub`。如果你刪除應用程式並重新註冊一個，現有人員可能會得到新的 `sub`，從而無法再進入自己的帳號。要更換憑證，請改為在同一個應用程式中建立新的用戶端密鑰。
- **姓名只匯入一次。** GitComet Pro 在建立帳號時複製姓名。之後在身分識別提供者中所做的變更不會同步過來，因此每個人都可以在 GitComet Pro 中編輯自己的姓名。

### 簽發者 URL

簽發者必須是一個 `https://` URL，並在 `/.well-known/openid-configuration` 提供 OpenID Connect 探索文件，其中的 `issuer` 值必須與你輸入的值完全一致。如果簽發者的主機解析到私人網路位址，GitComet Pro 會拒絕它，因此身分識別提供者必須能從網際網路存取。

## 步驟 2：在 GitComet Pro 中儲存連線

在 **Single sign-on** 頁面的 **Connection** 下，輸入：

- **Display name**：人們在登入頁面上看到的名稱，例如「Example Microsoft」。
- **Issuer URL (https)**：來自步驟 1。
- **Client ID**：來自步驟 1。
- **Client secret**：來自步驟 1。

選擇 **Save connection** 並確認第二重驗證。在有人透過該連線登入之前，它會顯示 **Waiting for the first sign-in**。

用戶端密鑰只會傳遞給 GitComet Pro 的身分識別服務一次，之後不會再顯示。以後要變更顯示名稱、簽發者或用戶端 ID，請編輯相應欄位並儲存；將 **Client secret** 留空即可保留目前的密鑰。要輪替密鑰，請在身分識別提供者中建立一個新密鑰並貼上，在舊密鑰過期之前儲存。

## 步驟 3：驗證你的電子郵件網域

在 **Company email domains** 下輸入你的網域，例如 `example.com`，然後選擇 **Add domain**。GitComet Pro 會顯示一筆需要發布的 TXT 記錄：

| 欄位 | 值 |
| --- | --- |
| 名稱 | `_gitcomet-verify.example.com` |
| 值 | `gitcomet-verify=`，後接你的組織獨有的權杖 |

請使用複製按鈕準確複製每個值。在你的 DNS 服務商處新增該記錄，然後選擇 **Verify**。如果還查不到該記錄，頁面會顯示 **Verification failed**，並將記錄保留在畫面上。DNS 變更可能需要一段時間才能生效；請稍等後重試。

需要了解的幾點：

- 一個組織最多可以驗證 20 個網域。請新增你們的地址所用的每個網域，例如 `example.com` 和 `example.co.uk`。
- 你的 DNS 區域可以在同一名稱下保留其他 TXT 記錄。GitComet Pro 會尋找與其值完全一致的記錄。
- **請保留該記錄。** GitComet Pro 每 30 天會重新檢查每個已驗證的網域。如果記錄不見了，該網域就會失去驗證狀態，自動加入和強制單一登入會被關閉，並且組織的管理員會收到電子郵件。

## 步驟 4：測試登入

儲存連線後，頁面會顯示 **Test sign-in** 連結。它會在新分頁中開啟你組織的登入頁面。請使用身分識別提供者中的一個帳號登入，該帳號的電子郵件地址須屬於已驗證的網域。

首次成功登入後，連線會標記為 **Verified**。如果登入失敗，請參閱[常見問題](#common-problems)。

## 步驟 5：選擇誰可以加入以及成員如何登入

**Access** 下有兩個開關。

### 允許已驗證網域下的人員自動加入

開關「Let people at a verified domain join automatically」預設為關閉。開啟後，使用已驗證網域下的地址、首次透過你的身分識別提供者登入的人員會以成員身分加入組織，前提是還有空餘席位。自動加入絕不會購買席位：所有席位都被占用時，此人可以登入，但沒有授權，直到你增加席位或騰出一個席位。

關閉時，請照常在 **Invitations** 分頁中邀請人員。

### 要求成員使用單一登入

開啟「Require single sign-on for members」後，地址屬於已驗證網域的成員必須透過你的身分識別提供者登入。GitComet Pro 會拒絕他們的密碼、通行密鑰、密碼註冊和密碼復原，並在登入頁面上隱藏這些選項。開啟時，成員目前不是透過你的身分識別提供者建立的工作階段會結束。

只有在滿足以下條件後才能開啟：

- 已有人透過該連線登入過（步驟 4），
- 至少有一個網域已通過驗證，並且
- 你自己的帳號上有第二重驗證。

頁面會列出其中仍未滿足的條件。

**管理員保留備用方式。** 管理員仍然可以使用密碼和第二重驗證登入，因此你的身分識別提供者發生故障時，組織不會被鎖在外面。基於同樣的原因，在要求使用單一登入期間，只有擁有第二重驗證的成員才能被設為管理員，並且最後一個已驗證的網域不能移除。

## 各身分識別提供者指南

### Microsoft Entra ID

1. 在 [Microsoft Entra 系統管理中心](https://entra.microsoft.com)，前往 **Identity → Applications → App registrations → New registration**。
2. 輸入名稱，例如「GitComet Pro」。
3. 在 **Supported account types** 下，選擇 **Accounts in this organizational directory only**（單一租用戶）。
4. 在 **Redirect URI** 下，選擇平台 **Web**，並貼上單一登入頁面上的重新導向 URL。選擇 **Register**。
5. 前往 **Certificates & secrets → Client secrets → New client secret**。複製密鑰的 **Value**（不是 *Secret ID*）。Entra 的密鑰會過期，最長 24 個月；請在行事曆中設定提醒，以便及時輪替。
6. 在 **Overview** 中，複製 **Application (client) ID** 和 **Directory (tenant) ID**。
7. 在 GitComet Pro 中，使用以下簽發者：

   ```text
   https://login.microsoftonline.com/<Directory (tenant) ID>/v2.0
   ```

   不要用 `common` 或 `organizations` 代替租用戶 ID。這些端點發布的是簽發者範本，而不是你租用戶的簽發者，登入會無法通過驗證。

**Entra ID 中的宣告。** Entra 的 userinfo 端點傳回 `sub`、`name`、`given_name`、`family_name` 和 `email`。只有擁有電子郵件地址的使用者才會傳回 `email`。Microsoft 的文件說明，userinfo 回應無法自訂：

- **檢查每位將要登入的使用者的 Email 欄位**：在 **Users** 中開啟該使用者，然後前往 **Properties → Contact information → Email**。有信箱的使用者通常已經填寫；沒有信箱的帳號往往沒有填寫。
- **Token configuration 下的選用宣告沒有幫助。** 它們變更的是 ID 權杖和存取權杖，而 GitComet Pro 不會從中讀取個人資料宣告。你不需要新增任何選用宣告。
- **Entra 不傳送 `email_verified`。** 對於已驗證的網域，這沒有影響。如果某人的 Entra 電子郵件屬於你尚未驗證的網域，則會收到確認碼。
- **`sub` 特定於應用程式註冊。** 只要你還在使用單一登入，就請保留同一個應用程式註冊，並輪替它的密鑰，而不是取代它。

預設的 Microsoft Graph 委派權限 **User.Read** 就已足夠；不需要管理員同意額外的權限。要限制誰可以使用 GitComet Pro，請開啟 **Enterprise applications**，找到該應用程式，將 **Properties → Assignment required?** 設為 **Yes**，然後在 **Users and groups** 下指派使用者或群組。

### Okta

1. 在 Okta Admin Console 中，前往 **Applications → Applications → Create App Integration**。
2. 選擇 **OIDC - OpenID Connect** 和 **Web Application**。
3. 在 **Grant type** 下，保留 **Authorization Code**。
4. 在 **Sign-in redirect URIs** 下，貼上單一登入頁面上的重新導向 URL。如果不需要範例登出 URI，請將其移除。
5. 在 **Assignments** 下，選擇誰可以使用該應用程式，然後儲存。
6. 從應用程式的 **General** 分頁複製 **Client ID** 和一個 **Client secret**。
7. 使用你的 Okta 組織的 URL 作為簽發者，例如 `https://example.okta.com`。如果你使用自訂授權伺服器，請改用它的簽發者，例如 `https://example.okta.com/oauth2/default`。

授與 `email` 和 `profile` 範圍後，Okta 的 userinfo 端點會傳回 `email`、`email_verified` 和個人資料中的姓名。請確認每位使用者的 **Primary email** 是其在你已驗證網域下的地址。

### Google Workspace

1. 在 [Google Cloud 控制台](https://console.cloud.google.com)中，選擇或建立一個歸你的 Workspace 組織所有的專案。
2. 開啟 **Google Auth Platform**（OAuth 同意畫面）。在 **Audience** 下選擇 **Internal**，這樣只有你的 Workspace 中的帳號才能登入。
3. 在 **Clients** 下選擇 **Create client**，選擇 **Web application**，然後在 **Authorized redirect URIs** 下新增單一登入頁面上的重新導向 URL。
4. 複製 **Client ID** 和 **Client secret**。
5. 使用簽發者 `https://accounts.google.com`。

對於 Workspace 帳號，Google 的 userinfo 端點會傳回 `email`、`email_verified` 和個人資料中的姓名。無需額外設定。

### Keycloak

1. 在你們的人員登入所用的 realm 中，前往 **Clients → Create client**。
2. 選擇 **OpenID Connect** 並輸入用戶端 ID，例如 `gitcomet-pro`。
3. 開啟 **Client authentication**，並且只保留啟用 **Standard flow**。
4. 在 **Valid redirect URIs** 下，貼上單一登入頁面上的重新導向 URL。
5. 可選：在 **Advanced → Proof Key for Code Exchange Code Challenge Method** 下選擇 **S256**。GitComet Pro 一律會傳送 PKCE 挑戰。
6. 從用戶端的 **Credentials** 分頁複製密鑰。
7. 使用 realm 的簽發者：`https://<keycloak host>/realms/<realm>`。

請將 `profile` 和 `email` 用戶端範圍保持以 **Default** 方式指派給該用戶端。每位使用者都需要有 **Email**。對於地址不在已驗證網域下的使用者，請開啟 **Email verified**，否則他們會收到確認碼。

## 常見問題

**使用公司地址登入的人沒有被轉到身分識別提供者。** 網域尚未通過驗證，或者地址屬於另一個網域。請檢查該網域在 **Company email domains** 下是否顯示 **Verified**。

**Verify 顯示「Verification failed」。** GitComet Pro 還找不到 TXT 記錄。請對照頁面檢查記錄的名稱和值，不要有多餘的引號或空格，並在 DNS 變更生效後重試。你可以用 `dig TXT _gitcomet-verify.example.com` 或 `nslookup -type=TXT _gitcomet-verify.example.com` 自行檢查。

**「The address must be the one your identity provider signed in with.」** 此人輸入的地址與身分識別提供者傳送的 `email` 不同，或者身分識別提供者沒有傳送 `email`。在 Entra ID 中，請檢查該使用者的 Email 欄位。在其他地方，請檢查是否已授與 `email` 範圍，以及 userinfo 是否傳回 `email`。

**人們被要求用確認碼確認電子郵件。** 他們的地址不在已驗證的網域下，並且你的身分識別提供者沒有傳送 `email_verified: true`。請驗證該網域，或者讓他們輸入一次確認碼。

**無法開啟「Require single sign-on for members」。** 頁面會列出缺少的條件：一次成功的測試登入、一個已驗證的網域，或你自己帳號上的第二重驗證。

**某人已從身分識別提供者中移除，但仍然可以使用 GitComet Pro。** 在身分識別提供者中移除某人會阻止其下次登入。已經開啟的工作階段會一直執行到過期。請同時在 GitComet Pro 中將其從組織中移除，這也會釋出其席位。

**在身分識別提供者中重新建立應用程式後，登入失敗。** 新應用程式可能會給人員分配新的 `sub`，它不再與他們的帳號相符。如果可以，請恢復使用原來的應用程式。否則，請聯絡支援人員。

如果遇到困難，請聯絡 [gitcomet@gitcomet.dev](mailto:gitcomet@gitcomet.dev)，並附上組織名稱和錯誤中顯示的參考編號（如果有）。

---
title: "单点登录"
navTitle: "单点登录"
description: "将你所在组织的 OpenID Connect 身份提供商连接到 GitComet Pro，验证你的电子邮件域名，并要求使用单点登录。包括 Microsoft Entra ID、Okta、Google Workspace 和 Keycloak 的声明与令牌配置。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 8
origin: ai
---

单点登录让你的 GitComet Pro 组织中的成员通过公司的身份提供商登录，而不使用 GitComet Pro 密码。你可以自行在账户应用中连接身份提供商，证明你拥有公司的电子邮件域名，然后可以要求每位成员都使用单点登录。

GitComet Pro 支持任何使用 **OpenID Connect (OIDC)** 的身份提供商，包括 Microsoft Entra ID、Okta、Google Workspace 和 Keycloak。不支持 SAML。

## 开始之前

你需要：

- 一个带席位的**组织许可证**（参阅[方案](../getting-started/#plans)）。组织拥有席位之前，单点登录页面只显示它提供的功能；每次更改都需要有席位。
- 组织的**管理员**身份。成员看不到单点登录页面。
- 你自己的账户上有**第二重验证**（身份验证器应用或安全密钥）。更改单点登录设置时会要求你确认第二重验证；没有它，你不能要求使用单点登录。
- 能够访问身份提供商的管理控制台，以便注册应用。
- 能够管理你域名的 DNS，以便添加一条 TXT 记录。

打开账户应用 [pro.gitcomet.dev/app](https://pro.gitcomet.dev/app)，进入 **Organisation**，然后选择 **Single sign-on** 标签页。直接地址是 [pro.gitcomet.dev/app/organisation/sso](https://pro.gitcomet.dev/app/organisation/sso)。

## 工作原理

1. 你在身份提供商处将 GitComet Pro 注册为应用，并在 **Single sign-on** 页面上输入它的详细信息。
2. 你添加公司的电子邮件域名，例如 `example.com`，并用一条 DNS TXT 记录证明你拥有它。
3. 当有人使用已验证域名下的地址登录时，GitComet Pro 会将其转到你的身份提供商。身份提供商验证其身份，并告诉 GitComet Pro 此人是谁。
4. 可选：已验证域名下的人员在首次登录时自动加入组织，只要还有空余席位。
5. 可选：你要求使用单点登录，这样已验证域名下的成员就不能再用密码登录。

域名在通过验证之前不会转送任何人。一个已验证的域名只属于一个 GitComet Pro 组织。

## 第 1 步：在身份提供商处注册 GitComet Pro

在你的身份提供商中创建一个应用（常称为*应用注册* (app registration)、*应用集成* (app integration) 或*客户端* (client)），使用以下设置：

| 设置 | 值 |
| --- | --- |
| 协议 | OpenID Connect |
| 应用类型 | Web 应用，也称为机密客户端，带有**客户端密钥** |
| 授权类型 | 授权码。GitComet Pro 始终会加上 PKCE (`S256`) |
| 重定向 URI | 单点登录页面上 **Register this redirect URL with your identity provider** 下方显示的 URL |
| 范围 | `openid`, `profile`, `email` |

请使用重定向 URL 旁边的复制按钮来复制，以免带入空格或换行。不支持公共客户端（没有客户端密钥）和隐式流程。

完成后，请记下身份提供商提供的三个值：**颁发者 URL**、**客户端 ID** 和**客户端密钥**。

## 声明与令牌配置

大多数单点登录设置都是在这里出错的，因此值得在测试之前先阅读这一部分。

### GitComet Pro 从哪里读取声明

GitComet Pro 从身份提供商的 **userinfo 端点**读取用户的声明，也就是发现文档（位于 `<issuer>/.well-known/openid-configuration`）中名为 `userinfo_endpoint` 的端点。它**不会**从 ID 令牌中读取个人资料声明。

因此，如果你只把某个声明添加到 ID 令牌中，例如通过“可选声明”或“令牌配置”界面，GitComet Pro 就看不到它。请确保在授予 `openid`、`profile` 和 `email` 范围后，userinfo 会返回下列声明。

### 各项声明

| 声明 | 必需 | GitComet Pro 如何使用 |
| --- | --- | --- |
| `sub` | 是 | 此人在你的身份提供商处的稳定标识符。它把此人的 GitComet Pro 账户与你的身份提供商关联起来：之后每次登录都必须提供相同的 `sub`。 |
| `email` | 是 | 此人的电子邮件地址。在已验证的域名下，它就是地址的证明：此人只能用这个地址登录，并且不会收到确认码。 |
| `given_name`, `family_name` | 否 | 账户上的名字和姓氏，在创建账户时设置。 |
| `name` | 否 | 缺少名字和姓氏时，用作显示名称。 |
| `email_verified` | 否 | 在已验证的域名下不需要。对于其他域名下的地址，`true` 可让此人跳过确认码；否则 GitComet Pro 会通过电子邮件发送一个。 |

由此可以得出以下几点：

- **地址必须完全一致。** 在已验证的域名下，不能输入与身份提供商发送的地址不同的地址。如果这样做，会看到 *“the address must be the one your identity provider signed in with.”*
- **没有 `email`，就没有账户。** 如果身份提供商没有为某人发送 `email`，此人就无法在已验证的域名下完成登录。请确认每个将要使用 GitComet Pro 的人在你的目录中都有电子邮件地址。
- **保持 `sub` 稳定。** 许多身份提供商会为每个应用签发不同的 `sub`。如果你删除应用并重新注册一个，现有人员可能会得到新的 `sub`，从而无法再进入自己的账户。要更换凭据，请改为在同一个应用中创建新的客户端密钥。
- **姓名只导入一次。** GitComet Pro 在创建账户时复制姓名。之后在身份提供商处所做的更改不会同步过来，因此每个人都可以在 GitComet Pro 中编辑自己的姓名。

### 颁发者 URL

颁发者必须是一个 `https://` URL，并在 `/.well-known/openid-configuration` 提供 OpenID Connect 发现文档，其中的 `issuer` 值必须与你输入的值完全一致。如果颁发者的主机解析到专用网络地址，GitComet Pro 会拒绝它，因此身份提供商必须能从互联网访问。

## 第 2 步：在 GitComet Pro 中保存连接

在 **Single sign-on** 页面的 **Connection** 下，输入：

- **Display name**：人们在登录页面上看到的名称，例如“Example Microsoft”。
- **Issuer URL (https)**：来自第 1 步。
- **Client ID**：来自第 1 步。
- **Client secret**：来自第 1 步。

选择 **Save connection** 并确认第二重验证。在有人通过该连接登录之前，它会显示 **Waiting for the first sign-in**。

客户端密钥只会传递给 GitComet Pro 的身份服务一次，之后不会再显示。以后要更改显示名称、颁发者或客户端 ID，请编辑相应字段并保存；将 **Client secret** 留空即可保留当前密钥。要轮换密钥，请在身份提供商处创建一个新密钥并粘贴进来，在旧密钥过期之前保存。

## 第 3 步：验证你的电子邮件域名

在 **Company email domains** 下输入你的域名，例如 `example.com`，然后选择 **Add domain**。GitComet Pro 会显示一条需要发布的 TXT 记录：

| 字段 | 值 |
| --- | --- |
| 名称 | `_gitcomet-verify.example.com` |
| 值 | `gitcomet-verify=`，后接你的组织独有的令牌 |

请使用复制按钮准确复制每个值。在你的 DNS 服务商处添加该记录，然后选择 **Verify**。如果还查不到该记录，页面会显示 **Verification failed**，并将记录保留在屏幕上。DNS 更改可能需要一段时间才能生效；请稍等后重试。

需要了解的几点：

- 一个组织最多可以验证 20 个域名。请添加你们的地址所用的每个域名，例如 `example.com` 和 `example.co.uk`。
- 你的 DNS 区域可以在同一名称下保留其他 TXT 记录。GitComet Pro 会查找与其值完全一致的记录。
- **请保留该记录。** GitComet Pro 每 30 天会重新检查每个已验证的域名。如果记录不见了，该域名就会失去验证状态，自动加入和强制单点登录会被关闭，并且组织的管理员会收到电子邮件。

## 第 4 步：测试登录

保存连接后，页面会显示 **Test sign-in** 链接。它会在新标签页中打开你组织的登录页面。请使用身份提供商中的一个账户登录，该账户的电子邮件地址须属于已验证的域名。

首次成功登录后，连接会标记为 **Verified**。如果登录失败，请参阅[常见问题](#common-problems)。

## 第 5 步：选择谁可以加入以及成员如何登录

**Access** 下有两个开关。

### 允许已验证域名下的人员自动加入

开关“Let people at a verified domain join automatically”默认关闭。开启后，使用已验证域名下的地址、首次通过你的身份提供商登录的人员会作为成员加入组织，前提是还有空余席位。自动加入绝不会购买席位：所有席位都被占用时，此人可以登录，但没有许可证，直到你增加席位或腾出一个席位。

关闭时，请照常在 **Invitations** 标签页中邀请人员。

### 要求成员使用单点登录

开启“Require single sign-on for members”后，地址属于已验证域名的成员必须通过你的身份提供商登录。GitComet Pro 会拒绝他们的密码、通行密钥、密码注册和密码恢复，并在登录页面上隐藏这些选项。开启时，成员当前不是通过你的身份提供商建立的会话会结束。

只有在满足以下条件后才能开启：

- 已有人通过该连接登录过（第 4 步），
- 至少有一个域名已通过验证，并且
- 你自己的账户上有第二重验证。

页面会列出其中仍未满足的条件。

**管理员保留备用方式。** 管理员仍然可以使用密码和第二重验证登录，因此你的身份提供商出现故障时，组织不会被锁在外面。出于同样的原因，在要求使用单点登录期间，只有拥有第二重验证的成员才能被设为管理员，并且最后一个已验证的域名不能移除。

## 各身份提供商指南

### Microsoft Entra ID

1. 在 [Microsoft Entra 管理中心](https://entra.microsoft.com)，进入 **Identity → Applications → App registrations → New registration**。
2. 输入名称，例如“GitComet Pro”。
3. 在 **Supported account types** 下，选择 **Accounts in this organizational directory only**（单一租户）。
4. 在 **Redirect URI** 下，选择平台 **Web**，并粘贴单点登录页面上的重定向 URL。选择 **Register**。
5. 进入 **Certificates & secrets → Client secrets → New client secret**。复制密钥的 **Value**（不是 *Secret ID*）。Entra 的密钥会过期，最长 24 个月；请在日历中设置提醒，以便及时轮换。
6. 在 **Overview** 中，复制 **Application (client) ID** 和 **Directory (tenant) ID**。
7. 在 GitComet Pro 中，使用以下颁发者：

   ```text
   https://login.microsoftonline.com/<Directory (tenant) ID>/v2.0
   ```

   不要用 `common` 或 `organizations` 代替租户 ID。这些端点发布的是颁发者模板，而不是你租户的颁发者，登录会无法通过验证。

**Entra ID 中的声明。** Entra 的 userinfo 端点返回 `sub`、`name`、`given_name`、`family_name` 和 `email`。只有拥有电子邮件地址的用户才会返回 `email`。Microsoft 的文档说明，userinfo 响应无法自定义：

- **检查每位将要登录的用户的 Email 字段**：在 **Users** 中打开该用户，然后进入 **Properties → Contact information → Email**。有邮箱的用户通常已经填写；没有邮箱的账户往往没有填写。
- **Token configuration 下的可选声明没有帮助。** 它们更改的是 ID 令牌和访问令牌，而 GitComet Pro 不会从中读取个人资料声明。你不需要添加任何可选声明。
- **Entra 不发送 `email_verified`。** 对于已验证的域名，这没有影响。如果某人的 Entra 电子邮件属于你尚未验证的域名，则会收到确认码。
- **`sub` 特定于应用注册。** 只要你还在使用单点登录，就请保留同一个应用注册，并轮换它的密钥，而不是替换它。

默认的 Microsoft Graph 委托权限 **User.Read** 就已足够；不需要管理员同意额外的权限。要限制谁可以使用 GitComet Pro，请打开 **Enterprise applications**，找到该应用，将 **Properties → Assignment required?** 设为 **Yes**，然后在 **Users and groups** 下分配用户或组。

### Okta

1. 在 Okta Admin Console 中，进入 **Applications → Applications → Create App Integration**。
2. 选择 **OIDC - OpenID Connect** 和 **Web Application**。
3. 在 **Grant type** 下，保留 **Authorization Code**。
4. 在 **Sign-in redirect URIs** 下，粘贴单点登录页面上的重定向 URL。如果不需要示例注销 URI，请将其移除。
5. 在 **Assignments** 下，选择谁可以使用该应用，然后保存。
6. 从应用的 **General** 标签页复制 **Client ID** 和一个 **Client secret**。
7. 使用你的 Okta 组织的 URL 作为颁发者，例如 `https://example.okta.com`。如果你使用自定义授权服务器，请改用它的颁发者，例如 `https://example.okta.com/oauth2/default`。

授予 `email` 和 `profile` 范围后，Okta 的 userinfo 端点会返回 `email`、`email_verified` 和个人资料中的姓名。请确保每位用户的 **Primary email** 是其在你已验证域名下的地址。

### Google Workspace

1. 在 [Google Cloud 控制台](https://console.cloud.google.com)中，选择或创建一个归你的 Workspace 组织所有的项目。
2. 打开 **Google Auth Platform**（OAuth 同意屏幕）。在 **Audience** 下选择 **Internal**，这样只有你的 Workspace 中的账户才能登录。
3. 在 **Clients** 下选择 **Create client**，选择 **Web application**，然后在 **Authorized redirect URIs** 下添加单点登录页面上的重定向 URL。
4. 复制 **Client ID** 和 **Client secret**。
5. 使用颁发者 `https://accounts.google.com`。

对于 Workspace 账户，Google 的 userinfo 端点会返回 `email`、`email_verified` 和个人资料中的姓名。无需额外配置。

### Keycloak

1. 在你们的人员登录所用的 realm 中，进入 **Clients → Create client**。
2. 选择 **OpenID Connect** 并输入客户端 ID，例如 `gitcomet-pro`。
3. 开启 **Client authentication**，并且只保留启用 **Standard flow**。
4. 在 **Valid redirect URIs** 下，粘贴单点登录页面上的重定向 URL。
5. 可选：在 **Advanced → Proof Key for Code Exchange Code Challenge Method** 下选择 **S256**。GitComet Pro 始终会发送 PKCE 质询。
6. 从客户端的 **Credentials** 标签页复制密钥。
7. 使用 realm 的颁发者：`https://<keycloak host>/realms/<realm>`。

请将 `profile` 和 `email` 客户端范围保持以 **Default** 方式分配给该客户端。每位用户都需要有 **Email**。对于地址不在已验证域名下的用户，请开启 **Email verified**，否则他们会收到确认码。

## 常见问题

**使用公司地址登录的人没有被转到身份提供商。** 域名尚未通过验证，或者地址属于另一个域名。请检查该域名在 **Company email domains** 下是否显示 **Verified**。

**Verify 显示“Verification failed”。** GitComet Pro 还找不到 TXT 记录。请对照页面检查记录的名称和值，不要有多余的引号或空格，并在 DNS 更改生效后重试。你可以用 `dig TXT _gitcomet-verify.example.com` 或 `nslookup -type=TXT _gitcomet-verify.example.com` 自行检查。

**“The address must be the one your identity provider signed in with.”** 此人输入的地址与身份提供商发送的 `email` 不同，或者身份提供商没有发送 `email`。在 Entra ID 中，请检查该用户的 Email 字段。在其他地方，请检查是否已授予 `email` 范围，以及 userinfo 是否返回 `email`。

**人们被要求用确认码确认电子邮件。** 他们的地址不在已验证的域名下，并且你的身份提供商没有发送 `email_verified: true`。请验证该域名，或者让他们输入一次确认码。

**无法开启“Require single sign-on for members”。** 页面会列出缺少的条件：一次成功的测试登录、一个已验证的域名，或你自己账户上的第二重验证。

**某人已在身份提供商处移除，但仍然可以使用 GitComet Pro。** 在身份提供商处移除某人会阻止其下次登录。已经打开的会话会一直运行到过期。请同时在 GitComet Pro 中将其从组织中移除，这也会释放其席位。

**在身份提供商处重新创建应用后，登录失败。** 新应用可能会给人员分配新的 `sub`，它不再与他们的账户匹配。如果可以，请恢复使用原来的应用。否则，请联系支持人员。

如果遇到困难，请联系 [gitcomet@gitcomet.dev](mailto:gitcomet@gitcomet.dev)，并附上组织名称和错误中显示的参考编号（如果有）。

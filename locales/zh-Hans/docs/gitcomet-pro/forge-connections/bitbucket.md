---
title: "Bitbucket"
description: "使用带范围的 Atlassian API 令牌将 GitComet Pro 连接到 Bitbucket Cloud，或使用 HTTP 访问令牌连接到 Bitbucket Data Center。列出每项功能所需的确切范围以及在哪里创建令牌。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

GitComet Pro 支持 **Bitbucket Cloud**（`bitbucket.org`）和 **Bitbucket Data Center**。在两者上，你都可以评审、批准、请求更改以及合并拉取请求。在 Cloud 以及 Data Center 8.0 及更高版本上，Explore 会显示评审任务。在 Cloud 上，你可以跟踪、启动和停止 Bitbucket Pipelines。在 Data Center 上，你可以读取提交的构建状态，并打开外部 CI 服务查看作业和日志。[代码托管平台支持表](../../forge-support-matrix/)

Bitbucket 仅支持使用令牌连接，没有浏览器登录。不支持应用密码。

| 你的服务器 | 令牌 |
| --- | --- |
| Bitbucket Cloud (bitbucket.org) | [带范围的 Atlassian API 令牌](#create-an-api-token-with-scopes) |
| Bitbucket Data Center | [HTTP 访问令牌](#bitbucket-data-center) |

## 创建带范围的 API 令牌

Bitbucket Cloud 的令牌是在你的 Atlassian 账户中创建的，而不是在 Bitbucket 中。Atlassian 在那里提供两个按钮：**Create API token** 和 **Create API token with scopes**。请务必选择 **Create API token with scopes**。Bitbucket 的 API 和 Git 只接受带范围的令牌，因此不带范围的令牌无法连接。

1. 打开 [id.atlassian.com/manage-profile/security/api-tokens](https://id.atlassian.com/manage-profile/security/api-tokens)。从 Bitbucket 进入时，选择你的头像，然后依次选择 **Account settings**、**Security** 标签页和 **Create and manage API tokens**。

   在 GitComet Pro 中，**Create token in browser** 会打开此页面。
2. 选择 **Create API token with scopes**。
3. 输入名称（例如 `GitComet Pro`）和到期日期，然后选择 **Next**。令牌过期后，你需要创建新令牌并重新连接。
4. 将应用选为 **Bitbucket**，然后选择 **Next**。
5. 选择下一节中的范围，然后选择 **Next**。
6. 检查令牌并选择 **Create token**。请立即复制它：Atlassian 只会显示一次。

Atlassian 在[创建 API 令牌](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/)中说明了相同的步骤。

### 令牌范围

Bitbucket 的范围互不包含。`write` 范围并不意味着具有 `read`，拉取请求范围也不提供对仓库代码的访问权限，因此请选择表中的每个范围。

| 范围 | GitComet Pro 的用途 |
| --- | --- |
| `read:user:bitbucket` | 在你连接时识别令牌所属的账户，并标记你自己的评论和评审。 |
| `read:repository:bitbucket` | 列出你工作区的仓库，检查你对某个仓库的权限，并读取分支、文件、差异、合并基础和提交状态。 |
| `read:pullrequest:bitbucket` | 读取拉取请求及其提交、更改的文件、评论和任务。它还涵盖添加评论、解决讨论串和管理任务。 |
| `write:pullrequest:bitbucket` | 创建和编辑拉取请求、添加评审者、批准或请求更改，以及合并或拒绝。 |
| `read:pipeline:bitbucket` | 读取流水线运行、步骤和日志。 |
| `write:pipeline:bitbucket` | 启动和停止流水线。当 GitComet 知道上一次运行没有输入时，**Run again** 会在同一提交上启动新的流水线。 |

只有在需要时才再添加一个范围：

- `admin:repository:bitbucket`：将本地仓库发布为新的 Bitbucket Cloud 仓库。其他功能都不需要它。

如果你需要的功能较少，可以选择更窄的一组权限：

- **仅浏览：** 用户、仓库和拉取请求的三个 `read:` 范围，如果需要流水线，再加上 `read:pipeline:bitbucket`。你可以读取拉取请求、发表评论并查看流水线，但批准、合并和运行流水线会失败，并返回来自 Bitbucket 的权限错误。
- **不使用流水线：** 不选择两个流水线范围。拉取请求功能仍可正常使用；流水线视图会显示来自 Bitbucket 的权限错误。

GitComet Pro 不需要工作区、项目、议题、webhook、代码片段、运行器、SSH 密钥或 GPG 密钥的范围，也不需要任何 `delete:` 范围。有关每个范围的详细信息，请参阅 Atlassian 的 [API 令牌权限](https://support.atlassian.com/bitbucket-cloud/docs/api-token-permissions/)。

令牌赋予你的权限绝不会超过你自己在 Bitbucket 上的权限。如果你无法在浏览器中合并某个拉取请求，那么具有 `write:pullrequest:bitbucket` 的令牌也不会让你做到。

### 将同一令牌用于通过 HTTPS 的 Git

GitComet Pro 不会将该令牌用于 Git：获取、拉取和推送通过你自己的 Git 设置进行。如果你想用 API 令牌通过 HTTPS 推送，Bitbucket 要求该令牌具有 `read:repository:bitbucket` 和 `write:repository:bitbucket`。你可以为此使用单独的令牌，也可以改用 SSH；请参阅[用于 Git 托管平台的 SSH 密钥](/getting-started/ssh-keys-for-git-hosts/#bitbucket)。

## 使用令牌连接

1. 打开 Global Settings（macOS 上为 `Cmd+,`，Windows 和 Linux 上为 `Ctrl+,`），选择 **Forge connections**。
2. 选择 **Create connection**，再选择 **Bitbucket**，然后选择 **Use a token**。
3. 填写表单：
   - **Instance URL (HTTPS)：** 对于 bitbucket.org，请留空。
   - **Organisation or workspace：** 你的工作区 ID，即 `https://bitbucket.org/<workspace>/<repository>` 中路径的第一部分。
   - **Email or server username (optional)：** 你的 Atlassian 账户电子邮箱。带范围的 API 令牌要与创建它的账户的电子邮箱一起使用，因此没有电子邮箱就无法工作。如果此字段留空，GitComet Pro 会将令牌单独作为 bearer 令牌发送。
   - **Personal / API / access token：** 粘贴令牌。
   - **Repository URL (optional)：** 留空。
4. 选择 **Connect with token**。

GitComet Pro 会向 Bitbucket 询问令牌属于谁，以此检查令牌，然后将其保存在操作系统的钥匙串中。除了发送到 Bitbucket 之外，令牌绝不会离开你的设备。

连接保存后，其 **Repository access** 列表会显示该工作区中你是其成员的仓库。选择每个你想在 GitComet Pro 中使用的仓库，以在此设备上批准它。

## Bitbucket Data Center

Bitbucket Data Center 使用在你自己的服务器上创建的 **HTTP 访问令牌**。

1. 在 Bitbucket Data Center 中，选择你的头像，再选择 **Manage account → HTTP access tokens**，然后选择 **Create token**。地址为 `https://<server>/plugins/servlet/access-tokens/manage`，GitComet Pro 中的 **Create token in browser** 会打开它。
2. 输入名称并设置权限：
   - **Project permissions：** **Read**。
   - **Repository permissions：** **Write**，用于评论、批准和合并拉取请求。如果只是浏览，**Read** 就足够了。
3. 设置到期日期并选择 **Create**。请立即复制令牌。
4. 在 GitComet Pro 中，选择 **Use a token** 并输入：
   - **Instance URL (HTTPS)：** 你的服务器地址，例如 `https://bitbucket.example.com`。
   - **Organisation or workspace：** 留空。
   - **Email or server username (optional)：** 留空。HTTP 访问令牌会单独发送。
   - **Personal / API / access token：** 粘贴令牌。
   - **Repository URL：** 你的某个仓库的克隆 URL。Data Center 令牌无法识别其所有者，因此 GitComet Pro 会改为针对此仓库检查令牌。检查仓库并不会批准它。

在 Data Center 上，请先在服务器上创建仓库。GitComet Pro 的 **Publish repository** 操作适用于 Bitbucket Cloud。

Atlassian 在 [HTTP 访问令牌](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html)中说明了令牌页面。

## 当令牌过期时

Bitbucket 会拒绝已过期或被撤销的令牌，连接会显示 **Reconnect required**。解决方法如下：

1. 创建具有相同范围或权限的新令牌。
2. 在 GitComet Pro 中，打开连接的菜单并选择 **Reconnect**。
3. 选择 **Use a token**，粘贴新令牌，然后选择 **Reconnect with token**。
4. 再次批准你的仓库。重新连接会清除批准。

## 故障排除

**令牌立即被拒绝。** 请检查你是否使用 **Create API token with scopes** 创建了它并将应用选为 **Bitbucket**，**Email or server username** 是否为创建它的 Atlassian 账户的电子邮箱，以及它是否尚未过期。

**“Connected, but repositories could not be loaded.”** 令牌有效，但无法列出仓库。请确保它具有 `read:repository:bitbucket`，并且工作区 ID 正确，然后选择 **Refresh repositories**。

**拉取请求可以加载，但差异或文件为空。** 令牌具有 `read:pullrequest:bitbucket`，但没有 `read:repository:bitbucket`。拉取请求范围不包括仓库的代码。

**批准或合并失败。** 令牌缺少 `write:pullrequest:bitbucket`，或者由于分支限制，你的账户无法合并到目标分支。

**流水线无法加载，或运行流水线失败。** 令牌缺少 `read:pipeline:bitbucket`，或者有该范围但没有运行和停止所需的 `write:pipeline:bitbucket`。

**发布新仓库失败。** 令牌需要 `admin:repository:bitbucket`，并且你的账户需要有在该工作区中创建仓库的权限。

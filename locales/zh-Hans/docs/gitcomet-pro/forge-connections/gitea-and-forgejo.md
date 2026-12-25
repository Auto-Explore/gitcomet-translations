---
title: "Gitea 和 Forgejo"
description: "通过浏览器登录或访问令牌将 GitComet Pro 连接到 Gitea、Forgejo、Codeberg 或你自己的服务器。列出每项功能所需的确切令牌权限以及在哪里创建令牌。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 5
origin: ai
---

GitComet Pro 支持 **Gitea** 和 **Forgejo**，包括 **gitea.com**、**Codeberg** 和你自己的服务器。你可以评审拉取请求、批准或请求更改、合并以及管理标签。从 Gitea 1.25 或 Forgejo 15 开始，Explore 提供工作流的手动触发。从 Gitea 1.26 开始，它还提供重新运行。要在 Forgejo 上重新运行，请在平台上打开该运行。[代码托管平台支持表](../../forge-support-matrix/)

| 你的服务器 | 使用 |
| --- | --- |
| gitea.com 或 codeberg.org | 浏览器登录或访问令牌 |
| 你自己的 Gitea 或 Forgejo 服务器 | [访问令牌](#create-an-access-token) |

## 通过浏览器登录

1. 打开 Global Settings（macOS 上为 `Cmd+,`，Windows 和 Linux 上为 `Ctrl+,`），选择 **Forge connections**。
2. 选择 **Create connection**，然后选择 **Gitea / Forgejo**。
3. 选择 **Gitea.com** 或 **Codeberg**，然后选择连接按钮。浏览器会打开登录页面。登录并授权 GitComet Pro。
4. 返回 GitComet Pro。连接已保存，并列出你的仓库。

在 gitea.com 上，GitComet Pro 会请求 `read:user`、`read:organization`、`write:repository` 和 `write:issue`。这相当于下文所列的令牌权限，再加上对你所在组织的读取权限。Codeberg 则一次性授权整个账户。

如果连接按钮被禁用，并且表单显示 **Browser sign-in is unavailable for this host in this build**，则说明此构建版本没有为该服务注册应用。请改用[访问令牌](#create-an-access-token)。

## 创建访问令牌

1. 在你的服务器上，打开 **Settings → Applications**（`https://<server>/user/settings/applications`）。在 GitComet Pro 中，输入服务器地址后，**Create token in browser** 会打开此页面。
2. 在 **Generate New Token** 下输入名称，例如 `GitComet Pro`。
3. 在 **Repository and Organization Access** 下选择 **All (public, private, and limited)**。如果选择 **Public only**，令牌将看不到你的私有仓库，也看不到你所在组织的私有仓库。
4. 按照下一节设置权限。将其他各行都保留为 **No Access**。
5. 选择 **Generate Token**，然后立即复制令牌。服务器只会显示一次。

如果页面显示 **You must select at least one permission to create a token**，说明还没有任何一行设置为高于 **No Access** 的级别。

### 令牌权限

| 权限 | 访问级别 | GitComet Pro 的用途 |
| --- | --- | --- |
| **repository** | **Read and Write** | 列出仓库，读取拉取请求、文件、提交、分支、标签和提交状态。写入权限涵盖创建、编辑和合并拉取请求，提交和驳回评审，请求评审者，以及使用你的版本所提供的 Actions 控制。 |
| **issue** | **Read and Write** | 读取议题、拉取请求对话、时间线和标签。写入权限涵盖评论、标签、订阅，以及在受支持的版本上的附件。Gitea 将拉取请求的对话视为议题，因此除 **repository** 外还需要此权限。 |
| **user** | **Read** | 在你连接时识别令牌所属的账户，并标记你自己的评论和评审。 |

只有在需要时才再添加一项权限：

- **organization: Read and Write**：将本地仓库发布为组织拥有的新仓库。发布到你自己的账户不需要此权限。

如果你需要的功能较少，可以选择更窄的一组权限：

- **仅浏览：** **repository: Read**、**issue: Read** 和 **user: Read**。你可以查看拉取请求、对话和 Actions 运行，但任何会更改内容的操作都会失败，并返回来自服务器的权限错误。

GitComet Pro 不使用 **activitypub**、**misc**、**notification** 或 **package**。请将它们保留为 **No Access**。

令牌赋予你的权限绝不会超过你自己在服务器上的权限。如果你无法在浏览器中合并某个拉取请求，那么具有 **repository: Read and Write** 的令牌也不会让你做到。

关于每项权限涵盖的内容，请参阅 Forgejo 的[访问令牌范围](https://forgejo.org/docs/latest/user/authentication/token-scope/)和 Codeberg 的[生成访问令牌](https://docs.codeberg.org/advanced/access-token/)。

## 使用令牌连接

1. 在 **Forge connections** 中，选择 **Create connection**，再选择 **Gitea / Forgejo**，然后选择 **Use a token**。
2. 填写表单：
   - **Instance URL (HTTPS)：** 你的服务器地址，例如 `https://git.example.com`。对于托管服务，请输入 `https://gitea.com` 或 `https://codeberg.org`。
   - **Personal / API / access token：** 粘贴令牌。
   - **Repository URL (optional)：** 留空。
3. 选择 **Connect with token**。

GitComet Pro 会向服务器询问令牌属于谁，以此检查令牌，然后将其保存在操作系统的钥匙串中。除了发送到你的服务器之外，令牌绝不会离开你的设备。

连接保存后，其 **Repository access** 列表会显示你的仓库。选择每个你想在 GitComet Pro 中使用的仓库，以在此设备上批准它。

## 当令牌过期或被删除时

服务器会拒绝已删除的令牌，连接会显示 **Reconnect required**。解决方法如下：

1. 生成具有相同权限的新令牌。
2. 在 GitComet Pro 中，打开连接的菜单并选择 **Reconnect**。
3. 选择 **Use a token**，粘贴新令牌，然后选择 **Reconnect with token**。
4. 再次批准你的仓库。重新连接会清除批准。

## 故障排除

**令牌立即被拒绝。** 请检查 **user** 是否设置为 **Read**。没有它，GitComet Pro 就无法识别令牌的所有者。

**“Connected, but repositories could not be loaded.”** 令牌没有 **repository** 访问权限。请将 **repository** 设置为 **Read** 或更高级别，然后选择 **Refresh repositories**。

**缺少私有仓库。** 令牌是用 **Public only** 创建的。请使用 **All (public, private, and limited)** 创建一个令牌，然后重新连接。

**拉取请求可以加载，但对话为空或无法评论。** 令牌缺少 **issue**，或者其级别为 **Read**，而评论需要 **Read and Write**。

**合并、评审或运行工作流失败。** 令牌只有 **repository: Read**。请创建具有 **Read and Write** 的令牌，然后重新连接。

**发布到组织失败。** 令牌需要 **organization: Read and Write**，并且你的账户需要有在该组织中创建仓库的权限。

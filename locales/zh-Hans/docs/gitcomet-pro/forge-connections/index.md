---
title: "代码托管平台连接"
navTitle: "代码托管平台连接"
description: "通过浏览器登录或个人访问令牌将 GitComet Pro 连接到 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 或 Forgejo，并批准其平台功能可以在此设备上使用的仓库。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

平台连接将 GitComet Pro 与你在代码托管服务上的账户关联起来。有了它，GitComet Pro 就能显示你仓库的拉取请求、评审讨论串和流水线运行，你无需离开应用即可评论、投票和合并。

GitComet Pro 支持以下平台：

| 平台 | 托管服务 | 自托管 |
| --- | --- | --- |
| GitHub | github.com，以及具有数据驻留的 GitHub Enterprise Cloud（`*.ghe.com`） | GitHub Enterprise Server |
| GitLab | gitlab.com | GitLab 自托管版 |
| Azure DevOps | dev.azure.com | Azure DevOps Server |
| Bitbucket | bitbucket.org | Bitbucket Data Center |
| Gitea 和 Forgejo | gitea.com、codeberg.org | 你自己的实例 |

要查看特定的服务器版本或比较各平台上的操作，请参阅[代码托管平台支持表](../forge-support-matrix/)。

## 连接保留在你的设备上

GitComet Pro 从你的计算机直接与平台通信。你的平台凭据存储在操作系统的钥匙串中，绝不会到达 GitComet Pro 的服务器。连接不会在设备之间同步，因此你需要在每台计算机上重新连接。

连接本身并不会向 GitComet Pro 开放你的仓库。每个仓库必须先**在此设备上获得批准**。在此之前，即使你的令牌可以读取该仓库，GitComet Pro 也不会从平台加载它的任何信息。批准仅适用于平台功能：使用 Git 获取、拉取和推送的方式与之前相同。

平台连接不用于 Git 本身。要通过 SSH 获取和推送，请按照[用于 Git 托管平台的 SSH 密钥](/getting-started/ssh-keys-for-git-hosts/)中的说明，向你的平台账户添加 SSH 密钥。

## 创建连接

1. 打开 Global Settings（macOS 上为 `Cmd+,`，Windows 和 Linux 上为 `Ctrl+,`），选择 **Forge connections**。
2. 选择 **Create connection**，然后选择你的平台。
3. 以下列两种方式之一进行连接：
   - **浏览器登录。** 选择 **Connect** 加平台名称的按钮。GitComet Pro 会打开平台的登录页面，或显示一个需要在那里输入的代码。只有 GitComet Pro 已注册应用的托管服务才支持浏览器登录。如果你的服务器不支持，连接按钮会被禁用，表单会显示 **Browser sign-in is unavailable for this host in this build**。请改用令牌；每个平台都可以用令牌连接。
   - **令牌。** 选择 **Use a token**，然后填写表单。**Create token in browser** 会为你打开平台的令牌页面。粘贴令牌并选择 **Connect with token**。
4. 连接保存后，会出现仓库列表。选择每个你想使用的仓库，以在此设备上批准它。

每个设置表单都有一个 **Setup guide** 按钮，可打开本站上对应平台的说明。

### 令牌表单

| 字段 | 要输入的内容 |
| --- | --- |
| **Instance URL (HTTPS)** | 对于托管服务，请留空。对于自托管服务器，请输入其地址，例如 `https://git.example.com`。对于具有数据驻留的 GitHub Enterprise Cloud，请输入你企业的地址，例如 `https://octocorp.ghe.com`。 |
| **Organisation or workspace** | 仅限 Azure DevOps 和 Bitbucket：你的仓库所属的组织、集合或工作区。 |
| **Email or server username (optional)** | 仅限 Bitbucket。使用 API 令牌时，请输入你的 Atlassian 账户电子邮箱。如果令牌本身就能被 Bitbucket 接受（例如 Data Center 的 HTTP 访问令牌），请留空。 |
| **Personal / API / access token** | 你创建的令牌。对于 GitLab，此字段标记为 **Personal access token (Legacy token in GitLab)**。 |
| **Repository URL (optional)** | 用于无法识别其所有者的令牌，例如项目访问令牌。GitComet Pro 会改为针对此仓库检查令牌。检查仓库并不会批准它。 |

创建令牌时，只授予你需要的最少权限。无论 GitComet Pro 提供什么功能，令牌能做的事都不会超出其范围。

## 批准仓库

打开某个连接，查看其 **Repository access** 列表。选择一个仓库即可批准它，再次选择则取消批准。如果缺少某个仓库，请选择 **Refresh repositories**，或选择 **Verify repository URL** 并粘贴其克隆 URL。

平台自身的权限与本地批准是分开的。平台权限本身绝不会批准仓库，而批准也不会让你做到平台账户原本做不到的事。

## 重新连接、停用或移除连接

- **Reconnect**（位于连接的菜单中）会替换凭据。当令牌已过期或被撤销时，请执行此操作。重新连接会清除该连接的仓库批准，因此之后请重新批准仓库。
- **Enabled** 开关可关闭连接而不删除任何内容。在你重新启用之前，其凭据、批准和本地评审都会保留。
- **Remove connection** 会从你的钥匙串中删除凭据，以及该连接的批准。它不会在平台上撤销令牌。如果你不再需要该令牌，请也在那里撤销它。

## 平台设置

### GitHub

选择 **Connect GitHub** 进行登录。GitComet Pro 会先显示一个代码，由你决定何时打开 GitHub 并输入它。GitHub App 的访问权限与本地批准是分开的：**Choose repositories on GitHub** 更改应用可以访问哪些仓库，而你仍需在此设备上逐个批准。

浏览器登录仅适用于 github.com。GitHub Enterprise Server 和具有数据驻留的 GitHub Enterprise Cloud（GHE.com）始终使用令牌连接。

使用令牌连接时，对于 github.com 请将 **Instance URL** 留空。否则，请输入你的 GitHub Enterprise Server 地址或 GHE.com 地址，例如 `https://octocorp.ghe.com`。GHE.com 地址需要 GitComet Pro 1.0.6 或更高版本。

**细粒度个人访问令牌**需要以下仓库权限：

| 仓库权限 | 访问级别 |
| --- | --- |
| **Contents**、**Pull requests**、**Issues**、**Actions** | **Read and write** |
| **Metadata**、**Commit statuses** | **Read-only** |

GitHub 没有为细粒度令牌提供 Checks 权限。使用这种令牌时，GitComet Pro 会显示拉取请求的 GitHub Actions 检查和提交状态；来自其他应用的检查以及检查注解则需要具有 `repo` 范围的 **personal access token (classic)**，前提是你的组织或服务器允许经典令牌。无论使用哪种令牌，你的账户都需要拥有该仓库的访问权限，并且你必须完成组织要求的所有 SSO 授权。连接后，请在此设备上批准该仓库。

完整的操作步骤、每项权限的用途、可选权限以及如何连接到 GHE.com，请参阅 [GitHub](./github/)。GitHub 的说明：[创建细粒度个人访问令牌](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)和[在 GitHub Enterprise Server 上创建经典个人访问令牌](https://docs.github.com/en/enterprise-server@3.20/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-personal-access-token-classic)。

### GitLab

选择 **Connect GitLab**，即可在 gitlab.com 上通过浏览器登录。如果浏览器无法返回 GitComet Pro，令牌表单中的 **Use device sign-in** 会改为显示一个需要输入的代码。

要使用令牌，请创建具有 `api` 范围的个人访问令牌。GitLab 将其称为旧版令牌，表单中的字段标记为 **Personal access token (Legacy token in GitLab)**。**Create token in browser** 会打开 GitLab 的令牌页面，并已选好该范围。GitLab 自托管版始终使用令牌连接。如果你同时输入 **Repository URL**，项目访问令牌也可以使用。GitLab 的说明：[个人访问令牌](https://docs.gitlab.com/user/profile/personal_access_tokens/)和[项目访问令牌](https://docs.gitlab.com/user/project/settings/project_access_tokens/)。

### Azure DevOps

在 Azure DevOps Services 上，如果构建版本包含已注册的 Microsoft 应用，请选择 **Connect Azure DevOps**，使用工作或学校账户登录。**Use a token** 在 Services 上同样可用，并且是个人 Microsoft 账户和 Azure DevOps Server 的必需方式。[Azure DevOps 设置与令牌范围](./azure-devops/) · [Microsoft 的个人访问令牌指南](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate)

### Bitbucket

Bitbucket 仅支持使用令牌连接。对于 Bitbucket Cloud，请选择 **Create token in browser**，再选择 **Create API token with scopes**，将应用选为 **Bitbucket**，然后选择 GitComet Pro 需要的范围。用普通的 **Create API token** 创建的令牌没有范围，无法用于 Bitbucket。不支持应用密码。

对于 Bitbucket Data Center，请输入你的服务器地址并使用 HTTP 访问令牌。Data Center 令牌无法识别其所有者，因此还需要输入 **Repository URL**。

完整的操作步骤和确切的范围请参阅 [Bitbucket](./bitbucket/)，以及 Atlassian 的[创建 API 令牌](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/)和 [HTTP 访问令牌](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html)。

### Gitea 和 Forgejo

选择 **Gitea / Forgejo**，再选择 **Gitea.com** 或 **Codeberg**，然后通过浏览器登录。对于你自己的 Gitea 或 Forgejo 服务器，请选择 **Use a token**，输入服务器地址，并在该服务器的 **Settings → Applications** 中创建访问令牌。在 **Repository and Organization Access** 下选择 **All**，将 **repository** 和 **issue** 设为 **Read and Write**，将 **user** 设为 **Read**。只有在需要将新仓库发布到组织时，才添加 **organization: Read and Write**。

完整的操作步骤和每项权限的用途请参阅 [Gitea 和 Forgejo](./gitea-and-forgejo/)，以及 Forgejo 的[访问令牌范围](https://forgejo.org/docs/latest/user/authentication/token-scope/)和 Codeberg 的[生成访问令牌](https://docs.codeberg.org/advanced/access-token/)。

## 故障排除

**“Browser sign-in is unavailable for this host in this build.”** 此构建版本没有为该服务器注册登录应用，因此连接按钮被禁用。自托管服务器始终如此。请选择 **Use a token**。

**“This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration.”** GitComet Pro 1.0.5 会拒绝所有 `.ghe.com` 地址。请更新到 GitComet Pro 1.0.6 或更高版本，这些版本使用令牌连接到 GHE.com。请参阅[连接到 GHE.com](./github/#connect-to-ghe-com)。

**“Connected, but repositories could not be loaded.”** 令牌已被接受，但无法列出仓库。通常是缺少某个范围。请查看上文中对应平台的部分，然后选择 **Refresh repositories**。

**错误信息建议更新自托管服务器。** 对于某些 Gitea 和 Forgejo 操作，Pro 1.0.5 会指出已安装的版本，以及在 GitComet 中支持该操作的版本。如果较旧的 GitHub Enterprise Server 拒绝某个 GraphQL 字段，消息会给出 GitComet 的 3.20 兼容性基线。请向你的管理员询问受支持的版本。在此期间，你可以在平台上打开该仓库。更新后，请在 Forge connections 中选择 **Refresh repositories**。[代码托管平台支持表](../forge-support-matrix/)

**“Reconnect required.”** 平台拒绝了已保存的凭据，通常是因为令牌已过期或被撤销。请创建新令牌，然后从连接的菜单中选择 **Reconnect**。

**“This credential belongs to a different connection.”** 该令牌属于已在另一个连接下连接的账户。请将其添加为新连接，或重新连接那个连接。

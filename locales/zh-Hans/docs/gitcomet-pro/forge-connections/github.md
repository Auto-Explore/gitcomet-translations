---
title: "GitHub"
description: "将 GitComet Pro 连接到 github.com、具有数据驻留的 GitHub Enterprise Cloud（GHE.com）或 GitHub Enterprise Server。列出每项功能所需的细粒度令牌权限，以及 GHE.com 地址的形式。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 2
origin: ai
---

GitComet Pro 支持 **github.com**、**具有数据驻留的 GitHub Enterprise Cloud**（以 `.ghe.com` 结尾的地址）和 **GitHub Enterprise Server**。你使用的是哪一种，决定了连接方式：

| 你的 GitHub | 其地址 | 使用 |
| --- | --- | --- |
| github.com，包括托管在那里的 Enterprise Cloud 组织 | `github.com` | 浏览器登录或[个人访问令牌](#create-a-fine-grained-token) |
| 具有数据驻留的 GitHub Enterprise Cloud（GHE.com） | `SUBDOMAIN.ghe.com`，例如 `octocorp.ghe.com` | [个人访问令牌](#connect-to-ghe-com)。需要 GitComet Pro 1.0.6 或更高版本。 |
| GitHub Enterprise Server | 你服务器自己的地址 | 个人访问令牌。请参阅[版本支持](../../forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server)。 |

不确定你使用的是哪一种？请在浏览器中查看某个仓库的地址。如果它以 `https://github.com/` 开头，请使用 github.com，即使你的公司购买了 GitHub Enterprise 也是如此。如果它以 `.ghe.com` 结尾，请按照[连接到 GHE.com](#connect-to-ghe-com)操作。

## 通过浏览器登录

浏览器登录仅适用于 github.com。

1. 打开 Global Settings（macOS 上为 `Cmd+,`，Windows 和 Linux 上为 `Ctrl+,`），选择 **Forge connections**。
2. 选择 **Create connection**，再选择 **GitHub**，然后选择 **Connect GitHub**。
3. GitComet Pro 会显示一个代码。准备好后打开 GitHub，输入该代码，并授权 GitComet Pro。
4. 返回 GitComet Pro。连接已保存，并列出你的仓库。

GitHub App 的访问权限与本地批准是分开的。**Choose repositories on GitHub** 更改应用可以访问哪些仓库，而你仍需在此设备上逐个批准。

## 创建细粒度令牌

细粒度个人访问令牌仅限于你选择的仓库和权限。在 github.com、GHE.com 以及提供此类令牌的 GitHub Enterprise Server 版本上，GitComet Pro 都可以使用它。

1. 在 GitComet Pro 中，选择 **Create connection**，再选择 **GitHub**，然后选择 **Use a token**。对于 GHE.com 或 GitHub Enterprise Server，请先在 **Instance URL (HTTPS)** 中输入你的地址。
2. 选择 **Create token in browser**。GitHub 的 **New fine-grained personal access token** 页面会在该地址上打开。你也可以从 GitHub 个人头像进入：**Settings → Developer settings → Personal access tokens → Fine-grained tokens**。
3. 输入名称（例如 `GitComet Pro`）和到期时间。
4. 在 **Resource owner** 下，选择拥有这些仓库的账户或组织。一个细粒度令牌只能访问一个所有者的仓库。组织可以要求令牌在生效前先经所有者批准。
5. 在 **Repository access** 下，选择 **All repositories** 或 **Only select repositories**。
6. 在 **Permissions → Repository permissions** 下，按照下一节设置权限。将其他各行都保留为 **No access**。
7. 选择 **Generate token**，然后立即复制令牌。GitHub 只会显示一次。

### 令牌权限

| 仓库权限 | 访问级别 | GitComet Pro 的用途 |
| --- | --- | --- |
| **Metadata** | **Read-only** | 列出你的仓库并读取其设置。GitHub 会自动为你选中它。 |
| **Contents** | **Read and write** | 读取文件、提交、分支和差异。写入权限涵盖合并、更新拉取请求的分支、应用建议的更改，以及删除已合并拉取请求的分支。 |
| **Pull requests** | **Read and write** | 列出并打开拉取请求、评审和评审讨论串。写入权限涵盖创建和编辑拉取请求、评论、评审、标签和评审者请求。 |
| **Issues** | **Read and write** | 列出并打开议题、标签和受理人。写入权限涵盖创建、编辑和关闭议题，以及评论、标签和受理人。 |
| **Actions** | **Read and write** | 列出工作流、运行、作业、日志和产物。写入权限涵盖启动、重新运行和取消运行。 |
| **Commit statuses** | **Read-only** | 显示其他服务在拉取请求的提交上报告的状态。 |

只有在需要时才再添加一项权限：

- **Workflows: Read and write**：当你在 GitComet Pro 中所做的更改涉及 `.github/workflows` 下的文件时需要，例如将建议的更改应用到工作流。没有它，GitHub 会拒绝这些更改。
- **Administration: Read-only**：在你请求评审者时提供该仓库的团队。没有它，你仍可以自己输入团队名称。
- **Administration: Read and write**：还可以将本地仓库发布为 GitHub 上的新仓库。

如果你需要的功能较少，可以选择更窄的一组权限：

- **仅浏览：** 将 **Contents**、**Pull requests**、**Issues** 和 **Actions** 设为 **Read-only**。你可以查看拉取请求、议题和运行，但任何会更改内容的操作都会失败，并返回来自 GitHub 的权限错误。

令牌赋予你的权限绝不会超过你自己在 GitHub 上的权限。如果你无法在浏览器中合并某个拉取请求，那么具有 **Contents: Read and write** 的令牌也不会让你做到。

### 使用细粒度令牌时的检查

GitHub 没有为细粒度个人访问令牌提供 **Checks** 权限，因此会拒绝细粒度令牌对检查运行的请求。GitComet Pro 1.0.6 及更高版本改为通过 **Actions** 权限读取拉取请求的检查：

- **GitHub Actions 作业**会显示在 **Checks** 标签页上，包括状态、耗时和日志，与使用任何其他令牌时相同。
- **提交状态**照常显示。
- **来自其他 GitHub App 的检查**（例如代码扫描或部署服务）无法列出。当拉取请求有此类检查时，**Checks** 标签页会加以说明。
- Review 中的**检查注解**不可用。

如果你需要其他应用的检查或注解，请改用[经典令牌](#use-a-classic-token)连接。

GitComet Pro 1.0.5 及更早版本在使用细粒度令牌时，会在 **Checks** 标签页上显示错误。

## 使用经典令牌

只要你的组织或企业允许经典令牌，就可以使用 **personal access token (classic)**。请在 **Settings → Developer settings → Personal access tokens → Tokens (classic)** 下创建一个，并选择以下范围：

| 范围 | GitComet Pro 的用途 |
| --- | --- |
| `repo` | 包含[权限表](#token-permissions)中的所有内容（包括检查运行），适用于你的账户可以访问的每个仓库。 |
| `workflow` | 更改 `.github/workflows` 下的文件。仅在需要时添加。 |

如果你的组织使用 SAML 单点登录，请在 GitHub 上选择令牌旁边的 **Configure SSO**，并为该组织授权。在此之前，GitHub 会对该令牌隐藏该组织的仓库。

## 使用令牌连接

1. 在 **Forge connections** 中，选择 **Create connection**，再选择 **GitHub**，然后选择 **Use a token**。
2. 填写表单：
   - **Instance URL (HTTPS)：** 对于 github.com，请留空。对于 GHE.com，请输入你企业的地址，例如 `https://octocorp.ghe.com`。对于 GitHub Enterprise Server，请输入你服务器的地址。
   - **Personal / API / access token：** 粘贴令牌。
   - **Repository URL (optional)：** 留空。
3. 选择 **Connect with token**。

GitComet Pro 会向 GitHub 询问令牌属于谁，以此检查令牌，然后将其保存在操作系统的钥匙串中。除了发送到 GitHub 之外，令牌绝不会离开你的设备。

连接保存后，其 **Repository access** 列表会显示你的仓库。选择每个你想在 GitComet Pro 中使用的仓库，以在此设备上批准它。

## 连接到 GHE.com

具有数据驻留的 GitHub Enterprise Cloud 为你的企业提供自己的地址 `SUBDOMAIN.ghe.com`。GitComet Pro 1.0.6 及更高版本使用令牌连接到它。

1. 在浏览器中通过 `https://SUBDOMAIN.ghe.com` 登录你的企业。
2. 在那里[创建细粒度令牌](#create-a-fine-grained-token)或[经典令牌](#use-a-classic-token)。来自 github.com 的令牌在 GHE.com 上无法使用：两者是相互独立的服务，账户也各自独立。
3. [使用令牌连接](#connect-with-the-token)，将 `https://SUBDOMAIN.ghe.com` 输入为 **Instance URL (HTTPS)**。请输入你在浏览器中看到的地址，不要包含路径。GitComet Pro 会自行找到位于 `api.SUBDOMAIN.ghe.com` 的 API。

GHE.com 上的不同之处：

- **浏览器登录不可用。** 连接按钮会被禁用，表单会显示 **Browser sign-in is unavailable for this host in this build**。请使用令牌。
- **账户由你的企业管理。** 你的用户名带有企业的短代码，例如 `mona_octocorp`。你可以访问的仓库是企业授予该账户的仓库。
- **GitHub 原生的拉取请求堆叠**仅在 github.com 上读取。
- 其他方面与[代码托管平台支持表](../../forge-support-matrix/)中的 **GitHub.com** 列相同。

如果你的网络只允许列出的主机，则 GitComet Pro 需要能够通过 HTTPS 访问 `SUBDOMAIN.ghe.com` 和 `api.SUBDOMAIN.ghe.com`。

Git 本身不受以上任何内容影响。无论是否有平台连接，克隆、获取和推送 GHE.com 仓库都使用你的 Git 凭据或 SSH 密钥。

## 当令牌过期或被撤销时

GitHub 会拒绝已过期或被撤销的令牌，连接会显示 **Reconnect required**。解决方法如下：

1. 创建具有相同权限的新令牌，或在 GitHub 上选择旧令牌旁边的 **Regenerate token**。
2. 在 GitComet Pro 中，打开连接的菜单并选择 **Reconnect**。
3. 选择 **Use a token**，粘贴新令牌，然后选择 **Reconnect with token**。
4. 再次批准你的仓库。重新连接会清除批准。

## 故障排除

**“This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration.”** GitComet Pro 1.0.5 会拒绝所有 `.ghe.com` 地址，包括用 1.0.4 建立的连接。请更新到 GitComet Pro 1.0.6 或更高版本。之前保存的连接无需重新连接即可再次使用。

**令牌立即被拒绝。** 请检查令牌是否是在你输入的同一地址上创建的。github.com 的令牌在 GHE.com 或 GitHub Enterprise Server 上无法使用，反之亦然。

**列表中缺少某个仓库。** 细粒度令牌只会列出其 **Resource owner** 名下、并且你在 **Repository access** 中选择的仓库。请在 GitHub 上编辑令牌，然后选择 **Refresh repositories**。如果所有者是组织，可能还需要组织的所有者批准该令牌。对于经典令牌，请为你组织的单点登录授权。

**Checks 标签页提示有些检查未显示。** GitHub 没有为细粒度令牌提供 Checks 权限，因此无法列出 GitHub Actions 以外的应用的检查。请参阅[使用细粒度令牌时的检查](#checks-with-a-fine-grained-token)。

**Checks 标签页显示提到 Actions 的权限错误。** 令牌缺少 **Actions: Read-only** 或更高权限。请在 GitHub 上编辑令牌并添加它。你无需重新连接。

**拉取请求可以加载，但无法评论、添加标签或创建。** 令牌的 **Pull requests** 或 **Issues** 为 **Read-only**。请将它们设为 **Read and write**。

**合并或更新分支失败。** 令牌需要 **Contents: Read and write**，并且你的账户需要在 GitHub 上拥有执行相同操作的权限。

**启动、重新运行或取消运行失败。** 令牌需要 **Actions: Read and write**。

**对工作流文件的更改被拒绝。** 请为细粒度令牌添加 **Workflows: Read and write**，或为经典令牌添加 `workflow` 范围。

**错误信息提到服务器的版本。** 较旧的 GitHub Enterprise Server 版本缺少 GitComet Pro 请求的部分内容。请参阅[代码托管平台支持表](../../forge-support-matrix/)。

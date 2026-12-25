---
title: "连接代码托管平台"
navTitle: "代码托管平台连接"
description: "通过浏览器登录或令牌，将 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 或 Forgejo 连接到 GitComet Pro。支持托管和自托管服务器。"
section: pro-forge-connections
sectionTitle: "代码托管平台连接"
sectionOrder: 103
order: 1
reviewedVersion: "1.0.0"
origin: ai
---

通过代码托管平台连接，GitComet Pro 可以读取和处理你的仓库的拉取请求、议题和 CI 运行。连接在设备上建立，其凭据保存在操作系统的钥匙串中。有关该连接的任何信息都不会存储在你的 GitComet 账户中。

## 支持的代码托管平台

| 平台 | 托管服务 | 自托管 |
| --- | --- | --- |
| GitHub | github.com，以及在 `*.ghe.com` 上提供数据驻留的 GitHub Enterprise Cloud（[设置](/gitcomet-pro/forge-connections/github/#connect-to-ghe-com)） | GitHub Enterprise Server（[版本支持](/gitcomet-pro/forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server)） |
| GitLab | gitlab.com | GitLab 自托管版 |
| Azure DevOps | Azure DevOps Services | Azure DevOps Server |
| Bitbucket | Bitbucket Cloud | Bitbucket Data Center |
| Gitea | gitea.com | 你自己的 Gitea 服务器 |
| Forgejo | Codeberg | 你自己的 Forgejo 服务器 |

可用的功能取决于代码托管平台和服务器版本。各版本的支持情况请参阅[代码托管平台支持表](/gitcomet-pro/forge-support-matrix/)。

## 创建连接

1. 打开 Global Settings → **Forge connections**，然后选择 **Create connection**。
2. 选择代码托管平台。
3. 选择浏览器登录，或选择 **Use a token**。对于自托管服务器，请使用令牌。
4. 按照下面对应方式的步骤操作。连接建立后，GitComet 会加载它可以看到的仓库。
5. [批准仓库](/pro/forge-connections/approve-repositories/)：批准你想在此设备上使用的仓库。新连接开始时没有任何已批准的仓库。

### 浏览器登录

在 GitHub 上，GitComet 会先显示一个代码，然后才打开页面。选择 **Copy code**，再选择 **Open sign-in page**，并在那里输入代码。GitComet 等待期间，代码会一直显示；**Cancel** 可停止这次尝试。

对 GitHub 的访问通过 GitComet Pro 的 GitHub App 进行。登录后，选择 **Choose repositories on GitHub**，选择账户或组织以及 **Only select repositories**，然后返回 GitComet 并选择 **Refresh repositories**。组织可能需要先由所有者批准安装。

GitLab.com、Azure DevOps Services、gitea.com 和 Codeberg 会在浏览器中打开平台的登录页面，在你授权后返回 GitComet。如果浏览器没有打开，请再次选择 **Open sign-in page**，或自行输入地址。Azure DevOps 使用你的 Microsoft 工作或学校账户。

如果某个主机不支持浏览器登录，GitComet 会说明这一点；请改为选择 **Use a token**。

### 令牌

选择 **Use a token**，然后选择 **Create token in browser** 打开平台的令牌设置，或粘贴你已有的令牌。只授予所需的权限：

| 平台 | 令牌 |
| --- | --- |
| GitHub | 仅限所选仓库的细粒度个人访问令牌 |
| GitLab | 具有 `api` 范围的 API 令牌。项目访问令牌可以验证仓库 URL。 |
| Azure DevOps | 具有你所用操作对应的 Code 和 Build 权限的个人访问令牌 |
| Bitbucket Cloud | Atlassian API 令牌或访问令牌。要以 Basic 身份验证方式使用，请添加你的 Atlassian 账户邮箱。不支持应用密码。 |
| Bitbucket Data Center | 用户名和 HTTP 访问令牌 |
| Gitea 和 Forgejo | 访问令牌 |

对于自托管服务器，请输入其 HTTPS 地址；如有端口或路径，请一并填写，例如 `https://git.example.com:8443/bitbucket`。Azure DevOps 还需要组织或集合，Bitbucket Cloud 还需要工作区。通过 VPN 访问的服务器也可以使用，因为桌面应用直接连接到它们。

## 管理连接

Global Settings → **Forge connections** 列出每个连接的平台、账户、主机和状态。

- **Enabled** 可暂停或恢复连接。关闭它会取消待处理的工作，但会保留其凭据、批准和本地评审。
- **Reconnect** 位于连接的右键菜单或操作菜单中，用于重新登录。重新连接后，没有任何已批准的仓库。
- **Remove connection** 会从此设备上删除其凭据、批准和本地评审数据，包括未发送的草稿。它不会撤销平台上的令牌；请在平台的设置中撤销。

使用同一个平台账户再次登录时，会重用其连接。不同的账户和主机彼此独立，GitComet 绝不会从一个账户回退到另一个账户。

在 Linux 上，连接需要已解锁且提供 Secret Service 的钥匙串，例如 GNOME Keyring。如果钥匙串已锁定，GitComet 将无法创建连接。

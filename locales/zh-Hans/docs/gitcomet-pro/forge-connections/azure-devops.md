---
title: "Azure DevOps"
description: "使用个人访问令牌或 Microsoft 登录将 GitComet Pro 连接到 Azure DevOps Services 或 Azure DevOps Server。列出每项功能所需的确切令牌范围以及在哪里创建令牌。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 3
origin: ai
---

GitComet Pro 支持 **Azure DevOps Services**（`dev.azure.com`，包括较旧的 `*.visualstudio.com` 地址）和具有 REST API 7.1 的 **Azure DevOps Server** 中的 Git 仓库。连接后，你可以评审拉取请求及其讨论串、投票、完成和放弃拉取请求，以及启动 YAML 流水线。要设置自动完成或启动经典流水线，请在浏览器中打开 Azure DevOps。[代码托管平台支持表](../../forge-support-matrix/)

不会显示 Azure DevOps 工作项。GitComet Pro 仅适用于 Azure Repos 和 Azure Pipelines，不支持 Team Foundation Version Control (TFVC) 仓库。

## 选择连接方式

| 你的账户 | 使用 |
| --- | --- |
| dev.azure.com 上的工作或学校账户（Microsoft Entra ID） | [Microsoft 登录](#sign-in-with-a-work-or-school-account)或令牌 |
| 个人 Microsoft 账户（outlook.com、hotmail.com、live.com） | [个人访问令牌](#create-a-personal-access-token) |
| Azure DevOps Server | [个人访问令牌](#create-a-personal-access-token) |

Microsoft 登录仅适用于工作和学校账户，因此个人 Microsoft 账户需要令牌。没有已注册 Microsoft 应用的构建版本也需要令牌。在这种情况下，表单会显示 **Browser sign-in is unavailable for this host in this build**。

## 查找你的组织名称

你的组织是 Azure DevOps 地址中路径的第一部分：

```text
https://dev.azure.com/contoso/Website/_git/website
                      ^^^^^^^ organization
```

对于较旧的地址，例如 `https://contoso.visualstudio.com`，组织为 `contoso`。

在 Azure DevOps Server 上，请改为输入**集合**，通常是 `DefaultCollection`。如果你的服务器位于虚拟目录下，例如 `https://devops.example.com/tfs/DefaultCollection`，请将 `tfs/DefaultCollection` 输入为集合。

## 使用工作或学校账户登录

1. 打开 Global Settings（macOS 上为 `Cmd+,`，Windows 和 Linux 上为 `Ctrl+,`），选择 **Forge connections**。
2. 选择 **Create connection**，然后选择 **Azure DevOps**。
3. 在 **Organisation or server collection** 中输入你的组织。
4. 选择 **Connect Azure DevOps**。浏览器会打开 Microsoft 的登录页面。登录并接受权限请求。
5. 返回 GitComet Pro。连接已保存，并列出你的仓库。

如果浏览器无法返回 GitComet Pro，请用 **Use a token** 打开令牌表单，然后选择 **Use device sign-in**。GitComet Pro 会显示一个代码：打开登录页面，输入代码，然后批准请求。

在你登录之前，可能需要由你组织的 Microsoft Entra 管理员允许 GitComet Pro。如果 Microsoft 要求管理员批准，请将请求发送给你的管理员，或改用个人访问令牌。

## 创建个人访问令牌

个人访问令牌是在你的组织内按用户创建的。Microsoft 在[使用个人访问令牌](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate)中说明了相同的步骤。

1. 登录 [dev.azure.com](https://dev.azure.com) 并打开你的组织。
2. 打开 **User settings**（右上角头像旁边带齿轮的人物图标），然后选择 **Personal access tokens**。

   你也可以直接前往：

   ```text
   https://dev.azure.com/<organization>/_usersSettings/tokens
   ```

   在 Azure DevOps Server 上，地址为 `https://<server>/<collection>/_usersSettings/tokens`。

   在 GitComet Pro 中，输入组织后，**Create token in browser** 会打开此页面。
3. 选择 **New Token**。
4. 填写表单：
   - **Name：** `GitComet Pro`，或任何便于你日后识别的名称。
   - **Organization：** 你的仓库所在的组织。请避免选择 **All accessible organizations**：仅限一个组织的令牌更安全，并且 GitComet Pro 每个连接使用一个组织。
   - **Expiration (UTC)：** 在你组织的策略允许范围内尽量长。最长为一年。令牌过期后，你需要创建新令牌并重新连接。
   - **Scopes：** 选择 **Custom defined**，然后选择下一节中的范围。不要选择 **Full access**。
5. 选择 **Create**，然后立即复制令牌。Azure DevOps 只会显示一次。

### 令牌范围

GitComet Pro 需要三个范围。每个范围的访问级别决定了哪些功能可用。

| 范围 | 访问级别 | GitComet Pro 的用途 |
| --- | --- | --- |
| **Code** | **Read & write** | 读取仓库、拉取请求、更改的文件、评论讨论串和分支策略结果。具有写入权限时，它还可以评论、回复、解决讨论串、投票、添加评审者，创建、编辑和完成拉取请求，以及附加文件。 |
| **Build** | **Read & execute** | 读取流水线、运行、阶段、作业和日志。具有执行权限时，它还可以运行流水线、取消运行以及重试失败的阶段。 |
| **Project and Team** | **Read** | 列出你组织中的项目（GitComet Pro 以此找到你的仓库），并在你添加评审者时列出团队成员。 |

**Project and Team** 不在最初的范围列表中。请选择表单底部的 **Show all scopes** 来找到它。

如果你需要的功能较少，可以选择更窄的一组权限：

- **仅浏览：** Code **Read**、Build **Read**、Project and Team **Read**。你可以查看拉取请求、讨论串和流水线，但任何会更改内容的操作都会失败，并返回来自 Azure DevOps 的权限错误。
- **发布新仓库：** 使用 Code **Read, write, & manage** 代替 **Read & write**。只有将本地仓库发布到新的 Azure Repos 仓库时才需要它。
- **不使用流水线：** 不选择 **Build**。拉取请求功能仍可正常使用；流水线视图会显示来自 Azure DevOps 的权限错误。

GitComet Pro 不需要 **Work Items**、**Release**、**Test Management**、**Packaging**、**Identity**，也不需要 Code 的 **Full** 和 **Status** 级别。

令牌赋予你的权限绝不会超过你自己在 Azure DevOps 上的权限。如果你无法在浏览器中完成某个拉取请求，那么具有写入权限的令牌也不会让你做到。

## 使用令牌连接

1. 在 **Forge connections** 中，选择 **Create connection**，再选择 **Azure DevOps**，然后选择 **Use a token**。
2. 填写表单：
   - **Instance URL (HTTPS)：** 对于 dev.azure.com，请留空。对于 Azure DevOps Server，请输入服务器地址，例如 `https://devops.example.com`。
   - **Organisation or workspace：** 你的组织，或你的服务器集合。
   - **Personal / API / access token：** 粘贴令牌。
   - **Repository URL (optional)：** 留空。
3. 选择 **Connect with token**。

GitComet Pro 会向 Azure DevOps 询问令牌属于谁，以此检查令牌，然后将其保存在操作系统的钥匙串中。除了发送到 Azure DevOps 之外，令牌绝不会离开你的设备。

## 批准仓库

连接保存后，其 **Repository access** 列表会显示组织中你可以读取的每个项目的 Git 仓库。选择每个你想在 GitComet Pro 中使用的仓库，以在此设备上批准它。在你批准之前，不会从 Azure DevOps 加载该仓库的任何内容。

GitComet Pro 通过远程 URL 将你的本地克隆与 Azure DevOps 对应起来。以下形式均可识别：

```text
https://dev.azure.com/contoso/Website/_git/website
https://contoso@dev.azure.com/contoso/Website/_git/website
https://contoso.visualstudio.com/Website/_git/website
git@ssh.dev.azure.com:v3/contoso/Website/website
```

## 当令牌过期时

Azure DevOps 会拒绝已过期或被撤销的令牌，连接会显示 **Reconnect required**。解决方法如下：

1. 创建具有相同范围的新令牌，或在 **Personal access tokens** 中打开旧令牌并选择 **Regenerate**。
2. 在 GitComet Pro 中，打开连接的菜单并选择 **Reconnect**。
3. 选择 **Use a token**，粘贴新令牌，然后选择 **Reconnect with token**。
4. 再次批准你的仓库。重新连接会清除批准。

## 故障排除

**“Enter an Azure DevOps organisation or collection.”** **Organisation** 字段为空。请输入你 Azure DevOps 地址中的名称。

**“Connected, but repositories could not be loaded.”** 令牌有效，但无法列出项目或仓库。请确保它具有 **Project and Team: Read** 和 **Code: Read**，并且是为此组织而不是其他组织创建的。然后选择 **Refresh repositories**。

**令牌立即被拒绝。** 请检查令牌的 **Organization** 是否与你输入的组织一致，以及它是否尚未过期。你组织的管理员也可以通过策略限制个人访问令牌。请询问他们是否允许使用令牌。

**拉取请求可以加载，但评论或投票失败。** 令牌只有 Code **Read**。请创建具有 Code **Read & write** 的令牌，然后重新连接。

**流水线无法加载，或运行流水线失败。** 令牌缺少 **Build**，或者其 Build 为 **Read**，而运行需要 **Read & execute**。

**列表中缺少某个仓库。** 列表显示状态正常的项目中你可以读取的 Git 仓库。请确保你是该项目的成员，然后选择 **Refresh repositories**。你也可以选择 **Verify repository URL** 并粘贴克隆 URL。

---
title: "代码托管平台支持表"
navTitle: "代码托管平台支持表"
description: "按平台和服务器版本比较 GitComet Pro 桌面应用的操作，包括较旧的自托管版本。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

比较 **GitComet Pro 1.0.5** 中各平台可用的操作。本表于 2026 年 11 月 25 日核对。**GHE.com** 列描述的是 Pro 1.0.6，于 2026 年 12 月 8 日核对：Pro 1.0.5 无法连接到具有数据驻留的 GitHub Enterprise Cloud。**删除已合并拉取请求的分支**一行描述的是 Pro 1.1.0。如果你将 Pro 1.0.4 与 GitHub Enterprise Server 一起使用，请参阅[版本比较](#opening-a-private-pull-request-on-github-enterprise-server)。

带链接的版本号（例如 **1.26+**）表示 GitComet 从该平台的哪个版本开始提供此操作。将指针悬停在版本号上或选择它，即可查看详细信息。

<a href="./forge-support-matrix.csv" download>下载完整支持表（CSV，英文）</a>。在电子表格中，请冻结标题行以及 **Area** 和 **Operation** 两列。

## 已知问题

{% include "forge-support/known-issues.njk" %}

## 比较常用操作

{% include "forge-support/common-operations.njk" %}

## 按平台列出的所有操作

打开你的平台，然后选择一个功能领域。“拉取请求”也包括 GitLab 的合并请求。对于 `github.com` 上的 GitHub Enterprise Cloud 账户，请使用 **GitHub.com**。对于以 `.ghe.com` 结尾的企业地址，请使用 **GHE.com**，它需要 Pro 1.0.6 或更高版本。对于 Gitea.com 和 Codeberg，请使用检测到的 Gitea 或 Forgejo 版本。

{% include "forge-support/all-operations.njk" %}

## 在 GitHub Enterprise Server 上打开私有拉取请求

在 **Pro 1.0.4** 中，Explore 会在加载拉取请求之前检查 GitHub Enterprise Server (GHES) 的版本。Pro 1.0.5 即使在 Global Settings 显示版本警告时也会尝试读取。下表假设你已连接到正确的实例，在此设备上批准了该私有仓库，并授予了凭据读取权限。完整支持表中的 **3.23.0-rc.1** 描述的是候选发布版本。[平台连接设置](../forge-connections/#approve-repositories) · [Pro 1.0.4 发布说明](https://gitcomet.dev/pro/changelog/#v1.0.4)

{% include "forge-support/private-pull-requests.njk" %}

## 如何阅读单元格

{% from "forge-support/macros.njk" import status with context %}

| 单元格 | 含义 |
| --- | --- |
| {{ status("Yes") }} | GitComet 为所选产品和版本提供此操作。你的许可证、本地仓库批准、账户访问权限、令牌范围、仓库设置以及拉取请求或运行的状态都可能影响它。 |
| {{ status("No") }} | 在这种平台和版本上，此构建版本没有对应的原生操作。平台仍可能通过其网站或 API 提供该操作。 |
| [1.26+](#from-gitea-1-26) | 此操作需要同一平台的更新版本。在此示例中，GitComet 从 Gitea 1.26 开始提供该操作。 |
| {{ status("Known issue") }} | GitComet 提供该操作，但其请求与平台方的 API 冲突，或在已配置的服务器上失败。选择突出显示的单元格，即可查看受影响的版本以及处理方法。 |
| **{{ "Browser" | supportLabel }}** / **{{ "N/A" | supportLabel }}** | “浏览器”表示在平台网站上打开此操作。“不适用”表示该行专门针对另一种产品，例如 GitHub 的输入数量限制。 |
| **{{ "Best effort" | supportLabel }}** | GHES 版本低于 Pro 1.0.5 的 3.20 基线，或版本未知。GitComet 会尝试执行操作，由服务器决定是否成功。针对这些版本列出的模式和限制也带有此限定。 |
| **{{ "Adapter only" | supportLabel }}** | GitComet 可以构造该请求，但 Explore 需要获得对此拉取请求的明确权限，才能提供该操作。连接在这里不提供该权限。请使用平台网站。 |
| **{{ "If enabled" | supportLabel }}** / **{{ "Licensed feature" | supportLabel }}** | 仓库必须启用相应的自动合并、GitHub 合并队列或 GitLab 合并列车。GitLab 还必须确认其需要许可的功能，GitComet 才会提供相应的评审结论。 |
| **{{ "Local" | supportLabel }}** / **{{ "Synced" | supportLabel }}** | 本地草稿或已查看文件的标记保留在此设备上。已同步的标记使用 GitHub 的已查看文件 API；当服务器缺少必要的字段时，进度保存在本地。 |
| **{{ "Native review" | supportLabel }}** / **{{ "Draft notes" | supportLabel }}** | 原生的待处理评审在提交之前保留在平台上。GitLab 会存储单独的草稿备注，直到你发布它们。 |
| **{{ "Server search" | supportLabel }}** / **{{ "Loaded rows" | supportLabel }}** | “服务器端搜索”会查询平台。“已加载的行”只搜索 GitComet 已获取的结果。 |
| **{{ "Registered app" | supportLabel }}** / **{{ "Hosted only" | supportLabel }}** | 浏览器登录需要桌面构建版本中有应用注册。对于 Gitea 和 Forgejo，它分别在 Gitea.com 和 Codeberg 上可用。自托管实例使用令牌。 |
| **{{ "Per-PR REST" | supportLabel }}** / **{{ "Batched GraphQL" | supportLabel }}** | GitComet 逐个拉取请求获取检查摘要，或用一次查询获取多个拉取请求的检查摘要。 |
| **{{ "Run ID" | supportLabel }}** / **{{ "Run lookup" | supportLabel }}** / **{{ "Server dependent" | supportLabel }}** | 启动 GitHub 工作流后，GitComet 会使用返回的 ID 打开该运行，或查找新的运行。“取决于服务器”表示它可以处理这两种响应。对于未检测到版本的 GHES，假定允许 25 个手动输入。 |
| **{{ "No inputs" | supportLabel }}** / **{{ "YAML only" | supportLabel }}** / **{{ "Project upload" | supportLabel }}** | Bitbucket Cloud 的 **Run again** 需要上一次流水线的输入已知且为空。对于 Azure，YAML 流水线在应用中启动，经典流水线则转到网站。GitLab 会为上传到项目的文件返回一个 Markdown 引用。 |
| **{{ "Needs REST 7.1" | supportLabel }}** | GitComet 发送 REST 7.1 请求。Microsoft 列出的版本是：Azure DevOps Server 2022 为 REST 7.0，Server 2022.1 为 7.1。[Microsoft 的 API 版本表](https://learn.microsoft.com/en-us/rest/api/azure/devops/#api-and-tfs-version-mapping) |

## 平台的最低版本

{% include "forge-support/versions.njk" %}

## 测试涵盖的内容

本表描述桌面应用的操作。适配器测试检查它按产品和版本声明了哪些操作。其他测试检查客户端是否会在发送之前阻止不受支持的写入。仅凭这些检查，无法确定平台方实现了哪些端点。

- **GitHub.com。** 一次实际的桌面会话涵盖了令牌连接和仓库批准。一项使用真实仓库的测试涵盖了拉取请求的读取、草稿与就绪状态的切换、一次分支更新和一次合并。Pro 1.0.5 的 CI 还会根据 GitHub 的 GraphQL 架构检查两种合并队列请求。Pro 1.0.4 在离开队列时会发送错误的输入。在该版本中，请在 GitHub 上打开拉取请求以离开队列。[GitHub 的出队输入](https://docs.github.com/en/graphql/reference/pulls#dequeuepullrequestinput)
- **具有数据驻留的 GitHub Enterprise Cloud (GHE.com)。** 在一个试用企业中，使用细粒度令牌和私有仓库进行的一次实际桌面会话涵盖了：令牌连接、仓库批准、拉取请求、议题和 Actions 列表、打开拉取请求，以及议题的创建、评论、添加标签、分配、关闭和重新打开。桌面应用的测试会重放这些会话的录制内容。拉取请求的写入、工作流运行、日志和产物未在那里进行测试，这些单元格沿用 GitHub.com 的内容。在任何 GitHub 主机上，细粒度令牌都无法读取拉取请求的检查运行。[令牌权限](../forge-connections/github/#token-permissions)
- **GitHub Enterprise Server。** 针对特定版本的测试根据 GitHub 公布的 3.18、3.19、3.20、3.21、3.22 和 3.23.0-rc.1 架构检查了 REST 请求和 GraphQL。这些测试涵盖选定的操作，包括读取一个已批准的私有拉取请求。它们针对模拟服务器运行。3.6 版本和未检测到版本的安装使用基于固定数据的测试。例如，GitHub 的文档说明 GHES 3.20 提供合并队列，而 GitComet 在该版本上不提供队列控件。[GHES 3.20 合并队列](https://docs.github.com/en/enterprise-server@3.20/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue)
- **Gitea 和 Forgejo。** CI 针对 Gitea 1.25.0、1.26.0 和 1.27.1 以及 Forgejo 17.0.2 运行桌面适配器。它检查仓库发现、已批准的私有拉取请求的读取，以及一次议题写入并独立读回验证。在 Gitea 上，它还检查 1.25.0 上的讨论串解决错误，以及两个较新版本上的两种状态更改。直接的 API 测试在所示的全部九个版本上添加并移除了拉取请求表情回应，尽管桌面应用没有表情回应控件。[Gitea API](https://docs.gitea.com/api/1.27/) · [Forgejo API](https://forgejo.org/docs/latest/user/api/usage/)
- **GitLab 和 Azure DevOps。** CI 根据 GitLab 19.5.1 架构检查 GitLab 适配器的项目查找、合并请求列表和流水线作业列表。另有直接的 API 测试从 GitLab 自托管版和 Azure DevOps Services 下载了构建产物。GitComet 在这两者上都不提供原生的产物下载。实际使用的 GitLab 服务器没有公开其版本。Azure DevOps Server 的要求来自桌面应用的请求和 Microsoft 的版本表。[GitLab 作业产物 API](https://docs.gitlab.com/api/job_artifacts/#download-job-artifacts-by-job-id) · [Azure 构建产物 API](https://learn.microsoft.com/en-us/rest/api/azure/devops/build/artifacts/list?view=azure-devops-rest-7.1)
- **Bitbucket。** CI 根据 Data Center 8.18 和 10.2 的架构检查仓库查找、拉取请求列表和带版本的拉取请求编辑。另外的模拟测试检查了 Cloud 的拉取请求列表，并接受了桌面应用未提供的 Data Center 10.2 仓库创建请求。一个实际的 Cloud 仓库对其已停用的议题跟踪器返回 HTTP 410，而其仓库详细信息返回 200。[Cloud 议题跟踪器停用](https://developer.atlassian.com/cloud/bitbucket/changelog/#CHANGE-3401) · [Data Center 10.2 OpenAPI](https://dac-static.atlassian.com/server/bitbucket/10.2.swagger.v3.json)

其余单元格描述的是桌面应用的实现和版本检查。测试涵盖选定的请求、固定数据和实际安装。它们并不能确定平台方在每个操作和版本上支持或拒绝什么。

---
title: "开始使用 GitComet Pro"
navTitle: "快速上手"
description: "选择 GitComet Pro 方案，将其下载并安装在免费版旁边，把计算机连接到你的账户，并保持 GitComet Pro 为最新版本。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 2
origin: ai
---

GitComet Pro 需要一个账户和一个许可证，并且要在使用它的每台计算机上进行一次性连接。你的账户、许可证、设备和下载都在 [pro.gitcomet.dev/app](https://pro.gitcomet.dev/app) 的账户应用中管理。

## 方案

| 方案 | 适用于 | 付费方式 |
| --- | --- | --- |
| **个人许可证** | 你自己的工作，个人或商业用途均可。 | 按月或按年订阅。 |
| **组织许可证** | 团队。一张发票，席位由你自己管理。 | 每个席位按月或按年订阅，每次购买 2 到 500 个席位。 |
| **抢先体验许可证（Early Access License）** | 在优惠开放期间持有抢先体验邀请码的用户。 | 一次性付款。 |

[价格页面](https://pro.gitcomet.dev/)显示当前价格。每个方案都包含 GitComet Pro 的全部功能。每个账户最多可以连接五台计算机；请参阅[连接这台计算机](#connect-this-computer)。

按月订阅可以改为按年计费。请选择 **Licence & billing** 下的 **Switch to yearly**；如果是组织许可证，则在 **Organisation → Seats & billing** 下选择。年度价格从下次续订时开始生效，切换时不会收取任何费用，并且在此之前你都可以撤销切换。

使用组织许可证时，组织管理员在账户应用的 **Organisation → Invitations** 中邀请成员。每位接受邀请的成员占用一个席位，并使用自己的账户登录。席位和账单位于 **Organisation → Seats & billing** 下。

## 创建账户并购买许可证

1. 打开 [pro.gitcomet.dev](https://pro.gitcomet.dev/) 并创建账户。
2. 验证你的电子邮件地址。购买许可证和连接计算机都需要先完成这一步。
3. 选择方案并完成付款。随后，你的许可证会显示在 **Licence & billing** 下。

我们建议在账户的安全设置中添加第二重验证，即身份验证器应用或通行密钥。它可以保护你的许可证和账单。

## 下载和安装

在账户应用中打开 **Download**，选择适合你计算机的版本。每个下载链接在十分钟后过期，页面会显示每个文件的 SHA-256 校验和，方便你验证下载内容。

| 平台 | 软件包 |
| --- | --- |
| Linux x86-64 和 ARM64 | `.deb`、`.rpm` 或 `.tar.gz` |
| macOS（Apple 芯片和 Intel） | `.dmg` |
| Windows x86-64 和 ARM64 | `.msi` |

GitComet Pro 与免费版并存安装。两个应用以及它们的设置和崩溃日志都分开保存：免费版使用 `gitcomet` 的地方，GitComet Pro 使用 `gitcomet-pro`。Linux 软件包名为 `gitcomet-pro`，不会与 `gitcomet` 冲突。

### 系统要求

- macOS 13 或更高版本。
- `git` 2.53 或更高版本，与免费版相同。请参阅[安装](/installation/#requirements)。
- 连接计算机以及不时续订许可证时需要互联网连接。

## 从 GitComet 导入设置

当 GitComet Pro 首次启动并发现免费版的设置时，会询问 **Import your GitComet settings?** 选择 **Import settings** 可复制你的仓库列表、窗口布局和主题，选择 **Skip** 则从头开始。

导入只会复制，绝不会移动任何内容。你的免费版 GitComet 安装保持原样，GitComet Pro 也绝不会写入它的文件。许可证、设备标识和凭据不会被导入。这个问题只会询问一次。

## 连接这台计算机

在计算机连接到拥有许可证的账户之前，GitComet Pro 会显示 **Sign in to GitComet Pro**，而不是你的仓库。

1. 选择 **Connect this machine**。GitComet Pro 会在浏览器中打开 [pro.gitcomet.dev/app/device](https://pro.gitcomet.dev/app/device)，并显示一个八个字符的代码。
2. 如有提示，请在浏览器中登录你的账户。输入 GitComet Pro 显示的代码，或检查它是否已自动填入，然后选择 **Connect device**。代码的有效期为十分钟。
3. 返回 GitComet Pro。它会检查你的许可证并打开你的仓库。

GitComet Pro 绝不会询问你的密码。连接显示在 Global Settings（macOS 上为 `Cmd+,`，Windows 和 Linux 上为 `Ctrl+,`）→ **Account** 下，那里也有 **Sign out**。

一个账户最多可以连接五台计算机。连接第六台时，会断开最久未使用的那一台。要自行断开某台计算机，请在账户应用中打开 **Devices** 并选择 **Revoke**。

## 许可证检查与离线工作

GitComet Pro 在后台检查你的许可证并自动续订。Global Settings → **Account** 显示许可证类型以及上次续订的时间。如果续订持续失败，面板会显示 **Renewing** 以及剩余时间。

许可证在到期之前可以离线使用：

- 订阅：上次检查后最多三天；
- 抢先体验许可证：上次检查后最多 90 天。

如果订阅付款失败，在重试付款期间，许可证会继续有效三天。

当 GitComet Pro 无法使用许可证时，会告诉你原因：

| 消息 | 处理方法 |
| --- | --- |
| **No licence on this account** | 购买许可证，或接受有空闲席位的组织的邀请，然后选择 **Open account** 或再次检查。 |
| **Licence expired** | 许可证已到期且无法续订。请连接互联网并选择 **Retry now**。 |
| **Licence refused** | 无法在此计算机上验证许可证。请重新登录以获取新的许可证。 |
| **Offline** | 无法连接到 GitComet Pro，并且没有可用的已保存许可证。请连接互联网并选择 **Retry now**。 |

## 更新

只要计算机处于登录状态，GitComet Pro 每天会检查一次新版本。有新版本时，底部栏会显示提示，Global Settings → **Account** → **Updates** 会显示新版本和 **Download** 按钮。**Check now** 可立即检查。

**Download** 会在卡片中显示进度，并提供 **Cancel**。GitComet Pro 会检查软件包的 SHA-256 校验和，然后提供 **Open package**，你运行安装程序即可完成更新。

以 `.tar.gz` 方式安装的 Linux 版本会就地更新。**Replace binaries** 会列出将要替换的文件夹和文件。检查无误后，选择 **Replace binaries**。选择 **Restart now** 可启动新版本。之前的可执行文件会以 `gitcomet-pro.previous` 的名称保留在旁边。如果选择 **Later**，底部栏会显示 **Restart to finish updating**。

## 卸载

请先在 Global Settings → **Account** 下退出登录，或在账户应用的 **Devices** 下撤销该计算机，这样它就不再计入你的五台计算机。然后移除应用：

- **Linux：** `sudo apt remove gitcomet-pro` 或 `sudo dnf remove gitcomet-pro`；如果是 `.tar.gz` 安装，则删除解压后的文件夹。
- **macOS：** 将 GitComet Pro 从“应用程序”移到废纸篓。
- **Windows：** 从 **Settings → Apps → Installed apps** 卸载 GitComet Pro。

移除 GitComet Pro 不会影响免费版及其设置。代码托管平台的凭据会保留在操作系统的钥匙串中，直到你移除每个连接；请参阅[代码托管平台连接](../forge-connections/#reconnect-disable-or-remove-a-connection)。

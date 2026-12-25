---
title: "批准仓库"
navTitle: "批准仓库"
description: "选择 GitComet Pro 的代码托管平台功能可以在此设备上使用哪些仓库，并了解批准会限制什么、不会限制什么。"
section: pro-forge-connections
sectionTitle: "代码托管平台连接"
sectionOrder: 103
order: 2
reviewedVersion: "1.0.0"
origin: ai
---

代码托管平台连接通常可以看到许多仓库。GitComet Pro 只使用你在此设备上批准的仓库。一开始没有任何仓库获得批准，重新连接也会清除已有的批准。

## 批准仓库

1. 打开 Global Settings → **Forge connections**，然后选择连接。
2. 在 **Repository access** 下，GitComet 会列出平台提供的仓库。使用 **Filter repositories** 或 **Load more repositories** 查找仓库。
3. 选择仓库即可批准它。它会显示 **Approved**。

如果列表中没有该仓库，请选择 **Verify repository URL** 并粘贴其地址。验证会检查连接能否访问该仓库，但不会批准它。之后再选择它即可批准。

**Refresh repositories** 会重新加载列表，例如在你更改了 GitHub App 可以访问的仓库之后。它会保留你的批准。

要移除批准，请选择已批准的仓库，并确认 **Remove approval for this repository?**。

## 仓库未获批准时

在连接的仓库列表中，未批准的仓库会显示 **Not approved on this device**。对于与之匹配的本地仓库，Explore 的 Pull requests、Issues 和 Actions 也会给出同样的说明，并提供前往连接设置的快捷方式，而 Review 不会列出其拉取请求。在你批准该仓库之前，不会就它向平台请求任何内容。

当本地仓库的远程仓库与多个账户上已批准的仓库匹配时，GitComet 会要求你从仓库菜单或 **Choose repository** 中选择一个。

## 批准涵盖的范围

批准限制的是 GitComet Pro 的代码托管平台功能可以做什么：列出拉取请求、读取评审和检查、发布评论和结论，以及合并。它们不会改变：

- 平台上令牌或应用的权限，
- Git 用于获取、拉取和推送的凭据，
- 你自己运行的编码智能体可以访问的内容。

如需额外保护，请同时在平台上限制访问：仅在所选仓库上安装 GitHub App，或使用细粒度或限定于项目的令牌。

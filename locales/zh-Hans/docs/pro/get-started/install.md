---
title: "安装 GitComet Pro"
navTitle: "安装 GitComet Pro"
description: "从你的账户下载适用于 Linux、macOS 或 Windows 的 GitComet Pro，将其安装在免费版旁边，并保持更新。"
section: pro-get-started
sectionTitle: "快速上手"
sectionOrder: 102
order: 2
reviewedVersion: "1.0.0"
origin: ai
---

GitComet Pro 从你的账户下载，而不是从公开的下载页面下载。

## 下载

1. 在 [pro.gitcomet.dev](https://pro.gitcomet.dev/) 登录，然后打开 **Downloads**。
2. 选择适合你计算机的版本，然后选择 **Download**。
3. 每个版本都列出其 SHA-256 校验和。如果想进行验证，请将它与你下载的文件进行比较。

| 平台 | 软件包 |
| --- | --- |
| Linux x86-64 和 ARM64 | `.deb`、`.rpm` 或 `.tar.gz` |
| macOS，Apple 芯片和 Intel | `.dmg`，已签名并经过公证 |
| Windows x86-64 和 ARM64 | `.msi`，已签名 |

与免费版一样，GitComet Pro 需要 Git 2.53 或更高版本。[安装](/installation/)页面说明了如何检查 Git 版本，以及如何选择 GitComet 使用的 Git 可执行文件。

## 与免费版并存安装

GitComet Pro 作为独立的应用 `gitcomet-pro` 安装，并在每个平台上将文件保存在自己的 `gitcomet-pro` 文件夹中。首次启动时，它会提供复制免费版的会话、主题和仓库列表的选项。它只复制而绝不移动这些内容，因此免费版保持原样，卸载 Pro 也不会影响它。

## 更新

只要设备处于登录状态，Pro 每天会检查一次新版本。Global Settings → **Account** 显示已安装的版本和上次检查的时间；选择 **Check now** 可立即检查。

有新版本时，选择 **Download**。软件包会与公布的 SHA-256 进行核对。各类软件包如何完成更新，请参阅[更新](/gitcomet-pro/getting-started/#updates)。

## 下一步

[在此设备上激活](/pro/get-started/activate/)。

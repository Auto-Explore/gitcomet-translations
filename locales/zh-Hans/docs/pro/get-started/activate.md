---
title: "在此设备上激活"
navTitle: "在此设备上激活"
description: "使用代码登录 GitComet Pro，查看已连接的设备，并了解离线工作时会发生什么。"
section: pro-get-started
sectionTitle: "快速上手"
sectionOrder: 102
order: 3
reviewedVersion: "1.0.0"
origin: ai
---

GitComet Pro 在每台设备上都需要有效的许可证。从应用登录你的 GitComet Pro 账户即可激活设备。

## 连接这台计算机

1. 打开 Global Settings → **Account**，选择 **Connect this machine**。浏览器会随之打开。
2. 应用会显示一个短代码和用于输入该代码的地址。
3. 在浏览器中，如有提示，请登录你的账户。在 **Connect a device** 中，输入 GitComet Pro 显示的代码。
4. 页面会显示 **Device connected**。返回应用；它会检查你的许可证并解锁。

在许可证通过检查之前，Pro 会显示其许可证界面。打开的仓库和未完成的工作会保留在它后面。

## 设备

你的账户在 [pro.gitcomet.dev](https://pro.gitcomet.dev/) 的 **Devices** 页面列出了 GitComet Pro 已登录你账户的每台计算机。对于不再使用或已丢失的计算机，选择旁边的 **Revoke**；它将无法再检查许可证。在设备本身上，使用 Global Settings → **Account** → **Sign out** 可退出登录。

## 离线工作

每次检查许可证时，设备都会获得一个已签名的许可证，可在离线状态下继续使用一段时间。到期后，Pro 会显示 **Your licence needs a check**：连接互联网，然后选择 **Check licence** 即可继续。

离线工作只影响许可证检查。Git 和你的代码托管平台连接使用各自的网络访问，不会经过 GitComet 的服务器。

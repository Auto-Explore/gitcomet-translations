---
title: "Windows"
description: "在 Windows 上，通过 Microsoft Store、已签名的 MSI 安装程序或便携版 ZIP 安装适用于 x86-64 或 ARM64 的 GitComet。检查 Git 要求并验证设置。"
section: Installation
sectionTitle: "安装"
sectionOrder: 2
order: 3
origin: ai
---

选择适合你的电脑的 x86-64 或 ARM64 构建。还需要安装 Git 2.53 或更高版本；GitComet 使用本地 Git 可执行文件执行仓库操作。

## Microsoft Store

{% include "store-badge.njk" %}

## MSI 安装程序

已签名的 MSI 安装程序是在 Windows 上安装 GitComet 的标准方式：

1. 从 [GitComet 发布版本](https://github.com/Auto-Explore/GitComet/releases)下载适合你的处理器的 `.msi` 安装程序。
2. 运行安装程序。
3. 按照安装向导中的步骤操作。
4. 从“开始”菜单或桌面快捷方式启动 GitComet。

## 便携版 ZIP

如果你不想运行安装程序，也可以使用便携版 `.zip`：

1. 从 [GitComet 发布版本](https://github.com/Auto-Explore/GitComet/releases)下载便携版 `.zip` 文件。
2. 将压缩包解压到你选择的文件夹。
3. 打开解压后的文件夹。
4. 从该文件夹中的可执行文件启动 GitComet。

## 图形渲染器

GitComet 的 **Automatic** 渲染器设置会在支持时尝试 DirectX 12。如果检测或初始化失败，它会改用 DirectX 11 启动，并为以后的启动保存这个兼容性偏好。如果 GitComet 运行期间 DirectX 12 出现故障，窗口会切换到 DirectX 11 而无需重启，GitComet 也会保存同样的偏好。

更新显卡驱动后，请打开 Global Settings → **General** → **Graphics** → **Graphics renderer**，选择 **Automatic** 以重新尝试 DirectX 12。更改渲染器需要重启，应用会提供 **Restart now** 或 **Later**。仅更新驱动或应用不会重置已保存的 DirectX 11 偏好。

## 验证

安装后，请确认 GitComet 能正常启动并打开本地仓库。

用 `Ctrl+,` 打开 Global Settings，然后选择 **Executables**，检查检测到的 Git 版本和路径。如果通过 **System PATH** 找不到你的 Git 安装，请使用 **Custom executable**。

要在命令行中集成差异与合并，请在安装目录或解压后的应用目录中运行 `gitcomet.exe setup`，或使用可执行文件的完整路径。参阅[差异与合并工具](/diff-and-merge-tools/)。

---
title: "项目与配置文件"
navTitle: "项目与配置文件"
description: "将仓库分组为项目，一起打开它们，并为每个项目或配置文件选择 GitComet Pro 提交时使用的 Git 姓名和电子邮件。使用项目文件共享项目。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 3
origin: ai
---

**项目**是一组命名的、可以一起打开的仓库。**配置文件**是一组项目，拥有自己的默认 Git 身份，例如工作用一个配置文件，个人仓库用一个，或每个客户各用一个。

项目与配置文件在 Global Settings（macOS 上为 `Cmd+,`，Windows 和 Linux 上为 `Ctrl+,`）→ **Pro** → **Projects and profiles** 下管理。

## 创建项目

1. 选择 **New project** 并输入 **Project name**。
2. 使用 **Add repository folder** 添加仓库，或输入 **Scan folder (absolute path)** 并选择 **Scan and add repositories**，添加该文件夹下的所有仓库。
3. 也可以为项目选择 **Profile**、Git 身份、**Default editor** 和 **Forge connection**。**Use GitComet editor** 和 **Inherit connection** 会保留默认设置。
4. 选择 **Save project**。

可以使用 **Make primary** 将项目中的一个仓库标记为 **Primary repository**。**Remove from project** 会将仓库从项目中移除，但不会改动磁盘上的仓库。

选择 **Open project** 可在当前窗口中打开该项目的所有仓库。

## Git 身份

你在 GitComet Pro 中创建的提交使用当前所在项目的身份：

1. 项目自己的 **Git name** 和 **Git email**（如果已设置）；
2. 否则使用其配置文件的 **Default Git name** 和 **Default Git email**；
3. 否则使用你原有的 Git 配置，不作更改。

将字段留空即可继承。底部栏会显示当前窗口中的提交将使用的身份。

## 配置文件

选择 **New profile**，输入 **Profile name**、其默认 Git 身份，也可以选择 **Forge connection**，然后选择 **Save profile**。Explore 和 Review 会先使用项目的平台连接；如果项目选择继承，则使用配置文件的连接。你仍然可以在那里选择其他账户。在项目编辑器中将项目分配给该配置文件，或让它保持 **Unassigned**。

删除配置文件或项目时会要求确认。删除项目会保留其在磁盘上的仓库，删除配置文件会保留其项目。

## 共享项目

**Export** 会将项目保存为 GitComet 项目文件。**Import project** 用于读取此类文件。在保存导入之前，GitComet Pro 会显示将要使用的路径、配置文件和 Git 身份，方便你检查。

不同计算机上的仓库路径各不相同。要一次性修正，请使用 **Move paths from folder**：输入路径当前开头的文件夹，再在 **To folder** 中输入应改为的开头文件夹，然后选择 **Update matching paths**。文件中会保存每个仓库的 origin URL，以便重新定位仓库。

---
title: "历史与 HEAD"
reviewedVersion: "0.4.0"
description: "了解 Git 历史、HEAD，以及当前分支或提交与提交图的关系。"
section: Getting Started
sectionTitle: "快速上手"
sectionOrder: 3
order: 11
origin: ai
---

Git 历史是仓库的提交链，而 HEAD 指的是你当前在这段历史中的位置。

这两个概念在 Git 中非常基础，因为几乎每个操作都是在历史中移动，或向历史中添加新提交。

## 什么是 Git 历史

Git 历史是仓库中随时间保存下来的提交记录。

每个[提交](../commit/)记录一个项目状态，通常指向一个父提交。第一个提交没有父提交，而合并提交有两个或更多。涉及[分支](../branch/)时，把历史理解为一张图比理解为一条直线更准确，但对初学者来说，把它看作一系列已保存的项目状态仍然很有帮助。

历史可以帮助你：

- 查看内容随时间的变化。
- 了解某项更改是何时引入的。
- 比较项目的旧版本和新版本。
- 必要时回到更早的提交。

## HEAD 的含义

`HEAD` 是 Git 对你当前在仓库历史中所处位置的称呼。

大多数时候，`HEAD` 指向你当前检出的分支。也就是说，新提交会添加到该分支，`HEAD` 也随之向前移动。

例如：

```text
A --- B --- C  main
            ^
            HEAD
```

在这个例子中，`HEAD` 位于 `main`，而 `main` 指向提交 `C`。

## HEAD 与当前分支

切换分支时，`HEAD` 会移动到你检出的分支。

```text
Before switching:

A --- B --- C  main
       \
        D --- E  feature
                ^
                HEAD

After switching to main:

A --- B --- C  main
            ^
            HEAD
       \
        D --- E  feature
```

因此，切换分支可能会改变：

- 你正在查看的提交。
- 工作区中出现的文件。
- 新提交会延续的分支。

这也是人们常把 `HEAD` 描述为你在仓库中“当前所在位置”的原因。

## 分离的 HEAD

有时 `HEAD` 直接指向某个提交，而不是分支。这称为**分离的 HEAD**（detached HEAD）状态。

如果你检出的是某个特定提交，而不是分支的顶端，就会出现这种情况。

分离的 HEAD 本身并不一定是错误或危险的，但它意味着你在那里创建的新提交不会附在普通的分支名称上，除非你为它们创建一个分支。

## GitComet 中的历史与 HEAD

GitComet 可以帮助你同时看到仓库历史和你当前所处的位置。

其中包括：

- 提交的列表或图。
- 当前分支。
- 当前检出的提交。
- 你的本地分支与远程分支的关系。

理解了历史和 `HEAD`，许多其他 Git 操作就更容易理解，尤其是切换[分支](../branch/)、[变基](../rebase/)和[解决冲突](../merge-conflicts/)。

## 筛选和查看历史

GitComet 提供多种历史模式：所有可到达的提交、第一父提交历史、不含合并、仅合并，以及所有分支。使用作者筛选或[文件历史标签页](/getting-started/reviewing-changes/#file-history)可以缩小结果范围。选择一个提交即可查看其中的文件，无需检出。焦点在历史列表时，`Up` / `Down`、`PageUp` / `PageDown` 和 `Home` / `End` 可以移动所选项。

在图中，同名的本地分支和远程分支使用相同的泳道颜色。尚未出现在任何远程分支上的提交使用虚线泳道和空心圆点。开启 Global Settings → **Git log** → **Highlight selected commit lane** 后，选择一个合并还会突出显示它的每个父提交。

右键点击历史中的一行可以打开提交菜单。该提交上的分支和标签会以分组形式显示在提交自身的操作上方；展开分组即可看到该引用的操作。提交操作包括以下子菜单：

| 子菜单 | 操作 |
| --- | --- |
| **Compare** | 将提交标记为比较对象，或将其与工作区或已标记的修订版本进行比较。 |
| **Rebase** | 常规和交互式变基到该提交。 |
| **Merge** | 默认合并和非快进合并；在其他分支上还有 **Squash into current**。 |
| **Export** | **Patch**、用于多选的 **Patch multiple commits**，以及 **Copy changes to clipboard**。 |
| **Reset** | **Reset soft**、**Reset mixed** 和 **Reset hard**。 |

右键点击本地分支、远程分支、远程仓库或标签，然后选择 **Focus**，即可显示从它可以到达的历史。你可以同时聚焦多个条目；现有的历史模式仍然适用。在条目上选择 **Stop focus** 可以将其移除，也可以从历史筛选菜单中清除聚焦。

远程仓库的右键菜单还提供 **Hide from history graph**。聚焦某个隐藏的远程仓库或它的某个分支，会让该历史重新可见。

### 隐藏的工具引用

Global Settings → **Git log** → **Hidden refs** 控制 **Hide tool and bookkeeping refs**，它默认开启。在 **All branches** 中，它会隐藏只能通过某些引用到达的历史，例如编码智能体的检查点、拉取请求引用、Git 注释和维护用引用。HEAD 以及从已显示分支可以到达的提交仍然可见。

关闭主开关可以包含这些引用，也可以更改单个命名空间的开关。要添加命名空间，请输入 `refs/review` 之类的值，然后按 Enter 或 **Add**。不支持通配符。要隐藏远程分支，请改用远程仓库的右键菜单。这些设置适用于所有工作空间窗口。有关内置的命名空间，请参阅[隐藏引用参考](https://github.com/Auto-Explore/GitComet/blob/main/docs/hidden-refs.md)。

Global Settings → **Git log** → **Show graph gradient** 可以开启或关闭图旁边的泳道颜色渐变。

要查看历史中两个时间点之间的更改，请使用[修订版本比较](/getting-started/reviewing-changes/#compare-commits-branches-and-tags)。

## 提交签名徽标

签名验证**默认关闭**，升级之后也是如此，因为它可能会使 Git 日志变慢。启用 Global Settings → **Git log** → **Verify commit signatures** 可以检查可见的提交和所选的提交。GitComet 请 Git 使用你本地的签名配置来验证签名；它不会在后台验证屏幕之外的历史。

Git 默认使用 `gpg` 验证 OpenPGP 签名，使用 `gpgsm` 验证 X.509 签名，使用 `ssh-keygen` 验证 SSH 签名。Global Settings → **Executables** 会显示 **GPG** 和 **ssh-keygen** 的状态。要为徽标使用自定义的验证程序，请在你的用户或系统 Git 设置中配置其程序。

验证程序需要能够访问签名者的公钥以及所需的信任配置。SSH 提交签名的配置与 SSH 远程仓库的身份验证是分开的。

| 徽标 | 含义 |
| --- | --- |
| Verified | 来自受信任密钥的有效签名。 |
| Untrusted key | 签名有效，但该密钥在本地不受信任。 |
| Expired | 签名已过期。 |
| Expired key | 签名密钥已过期。 |
| Bad signature | 签名与提交不匹配。 |
| Revoked key | 签名密钥已被吊销。 |
| 无徽标 | 验证已关闭、提交未签名，或验证无法完成，例如缺少密钥或验证程序。 |

导入密钥或更改信任设置之后，请在启用验证的情况下选择 Global Settings → **Executables** → **Recheck**，或重新打开仓库以刷新缓存的结果。要直接查看 Git 的结果，请在仓库中运行以下命令，并把 `COMMIT` 替换为其 SHA 或修订版本：

```bash
git log -1 --format='%G? %GK %GS' COMMIT
```

## 引用日志

引用日志（reflog）记录引用在本地的移动，包括切换分支和改写历史。打开命令面板并选择 **Show Reflog**，即可在 GitComet 的底部面板中查看这些条目。

重置或变基之后，引用日志可以帮助你找到更早的提交。它只存在于你的本地仓库，不能代替共享历史或备份。

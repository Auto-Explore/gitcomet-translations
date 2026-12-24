---
title: Getting Started
description: Open or clone a repository, review changes, stage your first commit, and synchronize with a remote in GitComet. Set up Git, your identity, and workspaces.
section: Getting Started
sectionTitle: Getting Started
sectionOrder: 3
order: 1
---

After [installing GitComet](/installation/), open a repository and work through a review, stage, and commit cycle.

## Check Git and your identity

GitComet requires Git 2.53 or newer. Open Global Settings with `Cmd+,` on macOS or `Ctrl+,` on Windows and Linux, then select **Executables** to see the detected version and path. Choose a custom executable if your preferred Git installation is not on the application's `PATH`.

Git uses your configured name and email for commits. If you have not set them, run these commands inside your repository to configure them for that repository:

```bash
git config user.name "Your Name"
git config user.email "you@example.com"
```

Use `git config --global` instead if you want the same identity as the default for all your repositories.

## Open or clone a repository

- **Open an existing repository:** press `Cmd+O` or `Ctrl+O` and choose its folder. You can also drag a repository folder into GitComet.
- **Clone a remote repository:** choose **Clone repository**, then enter the remote URL and destination. The clone dialog shows progress and lets you cancel.
- **Start a new repository:** choose **Initialize repository**, or follow [Init](/getting-started/git-concepts/init/) and open the folder in GitComet.

**Open repository**, **Clone repository** and **Initialize repository** are in the app menu and in the **+** menu after the repository tabs. The command palette (`Cmd+P` or `Ctrl+P`) has them too.

If the `gitcomet` command is available in your terminal, you can open a repository directly:

```bash
gitcomet /path/to/repo
```

On Linux and macOS, the command returns once the GitComet window opens, and the app keeps running after you close the terminal. To keep GitComet attached to the terminal, for example to watch its log output or to make a script wait until the window closes, pass `--foreground` or set `GITCOMET_FOREGROUND=1`:

```bash
gitcomet --foreground /path/to/repo
```

`git difftool` and `git mergetool` sessions always wait for the tool window to close.

GitComet opens repositories in tabs. Use `Cmd+Shift+O` or `Ctrl+Shift+O` to find open and recently closed repositories; the list keeps your 150 most recent repositories.

## Workspaces And Windows

A workspace groups the repositories in a window. Open a new window with `Cmd+N` or `Ctrl+N`, then open repositories in it. Global Settings → **Workspaces** lets you manage saved workspaces, their names, colors and theme overrides.

A workspace is saved once you open a repository in it. Giving it a name, title-bar color or theme keeps it saved even after its last repository closes.

Press `Cmd+Shift+R` or `Ctrl+Shift+R` to open a saved workspace. In an empty window it opens there; otherwise GitComet focuses or opens the workspace's own window. To reorganize your tabs, right-click a repository tab, open **Move** and choose **Move to new window** or a named workspace.

Open worktrees of the same repository share a [tab group](/getting-started/git-concepts/worktree/#worktree-tab-groups) in each window.

Workspaces group projects in GitComet. A [linked worktree](/getting-started/git-concepts/worktree/#linked-worktrees) is a separate Git checkout; you can open worktrees in workspace tabs just like other repositories.

## Name a repository

GitComet shows a repository under its folder name. To show another name, choose **Repository Settings** in the app menu, or right-click a repository tab and choose **Repository Settings**. Enter a **Repository name** and choose **Save**. Clear the field and save to return to the folder name.

The name appears in Home, the repository picker and tab group headers, and all workspaces and linked worktrees of that clone share it. GitComet stores the name on your computer. The folder, the Git configuration and the remotes stay as they are. See the [repository settings guide](https://github.com/Auto-Explore/GitComet/blob/main/docs/repository-settings.md).

## Find your way around

| Area | What you use it for |
| --- | --- |
| Repository tabs | Switch between projects without opening another application. |
| Sidebar | Browse branches, remotes, tags, worktrees, submodules, stashes, and files, or follow one file's history. |
| History | Select a commit to inspect its message and changed files. |
| Working copy and staged files | Review current edits and choose what belongs in your next commit. |
| Diff panel | Read changes, stage selected parts, edit a file, or resolve conflicts. |
| Terminal | Run shell commands in the repository alongside the graphical workflow. |
| Documents | Open recent or standalone files, including files outside a repository. |

In the sidebar's **Tags** section, select a tag to reveal its commit in History. Right-click a tag and choose **Focus** to [show history reachable from that tag](/getting-started/git-concepts/history-and-head/#filter-and-inspect-history).

Click a sidebar row to open its details and actions beneath it, or use the **⋮** button that appears on hover to open its menu. A section's header menu holds the actions that add to it, such as **Add worktree**, **Add branch**, **Add remote** and **Stash changes**. Global Settings → **Sidebar** shows or hides each section and sets their order; **Reset order** restores the default.

**Back** and **Forward** follow one timeline per window, across repository tabs, views and the commits you opened. Hold or right-click either button to list the places you can return to.

The command palette also provides actions such as **Create Branch**, **Fetch All**, **Reload Repository**, and **Open Global Settings**. Context menus on files, commits, and branches expose actions for the selected item.

## Make your first commit

1. Edit a file in your usual editor, or open a working-tree file in GitComet and press `Option+E` on macOS or `Alt+E` on Windows and Linux to enter the built-in editor. Save with `Cmd+S` or `Ctrl+S` while the editor is open.
2. Select the changed file in the working copy and review its diff.
3. Stage the file, or use the diff gutter to stage only the hunks or lines that belong together. In a working-tree diff, `Space` stages or unstages the current file and advances to an adjacent file.
4. Review the staged diff. This is the content Git will commit; later unstaged edits remain outside the commit.
5. Enter a **Summary** and, if the change needs one, a **Description**. Choose **Commit**, or **Commit & Push** to publish the commit straight away. With the message input focused, `Cmd+Enter` or `Ctrl+Enter` activates **Commit** and `Cmd+Shift+Enter` or `Ctrl+Shift+Enter` activates **Commit & Push** when they are enabled. If the commit fails, for example because a pre-commit hook rejects it, GitComet keeps your message so you can fix the problem and commit again.

### Write the commit message

The commit box has two fields, **Summary** and **Description**. `Tab` or `Enter` in the Summary moves to the Description, and `Shift+Tab` in the Description moves back. Pasting several lines into the Summary puts the first line there and the rest at the top of the Description.

The readout under the fields shows the caret position, such as **Ln 1, Col 12**. The Summary is tinted past the warning column, 50 by default, and the Description past the line limit, 72 by default. Typed text in the Description wraps at the line limit; pasted text is left as it is. Global Settings → **Change tracking** sets both columns and **Wrap commit descriptions as you type**.

Under the message, **Author** shows the name and email Git will record for the commit. **Set user.name and user.email to commit** means Git has no identity to commit with; see [Check Git and your identity](#check-git-and-your-identity).

### Amend and skip hooks

Two checkboxes under the commit message change what the buttons do:

- **Amend previous commit** replaces the last commit with the staged changes and the new message. Both fields fill with the last commit's message, and what you had typed returns when you turn amend off. The buttons become **Amend** and **Amend & Push**. Amending a commit that is already on the remote needs an explicit force push with lease.
- **Skip hooks** commits without running the repository's `pre-commit` and `commit-msg` hooks, like `git commit --no-verify`. Other hooks, such as `prepare-commit-msg` and `post-commit`, still run. **Commit & Push** then also skips the `pre-push` hook. The buttons show the choice, for example **Commit without Hooks** or **Amend & Push without Hooks**.

**Skip hooks** stays on for later commits in the same window until you turn it off. It is never saved, so a new window always runs hooks. The toolbar's **Push** always runs hooks.

Git LFS uploads file content from its `pre-push` hook. When **Commit & Push** skips that hook and the commits it publishes contain LFS files, GitComet runs `git lfs push` itself before pushing. If LFS content is missing, the push stops instead of publishing commits whose files the remote cannot serve.

See [Reviewing Changes](/getting-started/reviewing-changes/) for partial staging, comparisons, previews, and blame.

## Synchronize with a remote

**Fetch** downloads remote history so you can review incoming changes. **Pull** integrates remote changes into your current branch; GitComet offers merge, rebase, and fast-forward policies. **Push** publishes your local commits to the configured remote.

GitComet uses your Git authentication setup and can show credential, SSH passphrase, and host-verification prompts in the app. See [SSH Keys](/getting-started/ssh-keys/) for SSH remotes and [Fetch, pull, and push](/getting-started/git-concepts/fetch-pull-and-push/) for the differences between these operations.

## In this section

- [Reviewing Changes](/getting-started/reviewing-changes/)
- [Git Basics](/getting-started/git-concepts/)
- [SSH Keys](/getting-started/ssh-keys/)
- [SSH Keys for Git Hosts](/getting-started/ssh-keys-for-git-hosts/)
- [Abort or Undo a Merge](/getting-started/undoing-a-merge/)

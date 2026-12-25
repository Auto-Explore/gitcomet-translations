---
title: Worktree
reviewedVersion: "0.4.0"
description: Learn what the Git worktree is, how it differs from repository history and the staging area, and how to open linked worktrees as separate tabs in GitComet.
section: Getting Started
sectionTitle: Getting Started
sectionOrder: 3
order: 6
---

The worktree is the current set of files on disk for the [repository](../repository/) you have checked out.

In simpler terms, it is the version of the project you can see and edit in your editor right now.

## What belongs to the worktree

The worktree includes:

- Files that already belong to the repository.
- New files you have created but not committed yet.
- Files you have modified or deleted locally.

When you open a repository folder, you are looking at its worktree. If you type in a file, save a file, rename something, or delete something, those changes first happen in the worktree.

## Worktree vs repository history

It helps to separate the files on disk from the saved history in Git.

The repository includes the commit history and Git data. The worktree is just the current checkout of files from that repository, plus any local edits you have made since the last commit.

That means:

- The worktree can contain unfinished changes.
- The repository history contains saved commits.
- Changing a file does not immediately change Git history.

Until you stage and commit your edits, they are only local worktree changes.

## How the worktree relates to the staging area

The worktree and the [staging area](../staging-area/) are closely related, but they are not the same thing.

The worktree holds everything you have changed on disk. The staging area holds only the changes you have selected for the next commit.

For example:

```text
Worktree
  file-a.txt   modified
  file-b.txt   modified
  file-c.txt   modified
       |
       | stage file-b.txt
       v
Staging area
  file-b.txt   staged

Still only in worktree
  file-a.txt   unstaged
  file-c.txt   unstaged
```

This separation is what lets Git build a commit from only part of your current work.

## Why a clean worktree matters

A **clean worktree** means there are no uncommitted local changes.

That matters because some Git actions are safer or simpler when the worktree is clean. For example, switching branches, rebasing, or pulling changes is easier when Git does not need to worry about local edits being overwritten or mixed into another task.

## Worktree in GitComet

In GitComet, the worktree is what you usually notice first when files have changed.

GitComet can show you:

- Which files are changed in your worktree.
- Which changes are still unstaged.
- Which changes have already been staged for commit.
- Diffs that compare the worktree to the staged state or committed state.

## Linked worktrees

Git also supports additional linked worktrees: separate checkout directories sharing the same repository history. Each has its own checked-out branch, files, and staging area. This lets you keep a feature branch open while reviewing or fixing another branch in a different folder.

GitComet lists these in the **Worktrees** sidebar section and updates the list when worktrees are added or removed outside GitComet. Use a worktree's context menu to **Open in new tab**, **Open folder location** in your file manager, **Open in code editor**, **Copy worktree path**, or **Remove worktree**. To add one, open the **Worktrees** header menu and choose **Add worktree**.

The **Sort** icon in the **Worktrees** header orders the list by **Git order**, the default, or by **Last activity**, **Branch** or **Folder**. The choice applies to every repository and window.

Right-click a local or remote branch and choose **Open in new worktree** to open the creation dialog with that branch selected. A branch already checked out elsewhere offers **Open worktree** instead. The new worktree opens in a tab after creation. GitComet suggests a folder beside the checkout, named after it and the branch.

In the creation dialog, **Create new branch** is enabled by default. Turn it off to check out an existing branch. GitComet checks branch names and warns when a choice would start with detached HEAD. Creating a local branch from a remote branch through its context menu sets up tracking; creating a new feature branch from a starting revision does not automatically make that revision its upstream.

Removing a worktree keeps its local branch by default. Select **Also delete local branch** in the removal dialog only if you want to remove the branch too. Review uncommitted work before removing a checkout.

When Git refuses to remove a worktree, for example because it holds uncommitted changes, a notification titled **Delete worktree anyway?** shows the forced command and offers **Delete anyway** and **Cancel**. If you close the window or quit while a removal is still running, GitComet lists what is in progress and asks before stopping it.

GitComet shares repository preferences across linked worktrees and windows: history mode, sidebar pins and collapsed sections, hidden/ignored file visibility, and changed-file sorting. Changing one of these preferences in one worktree updates the other open views of the same repository. Each worktree still has its own branch, files and staging area.

### Worktree tab groups

Each window groups the open worktrees of one repository under a header that shows the [repository name](/getting-started/#name-a-repository). Each tab in the group shows its branch. A repository with a single open checkout keeps an ordinary tab.

- Click the header to collapse or expand the group, and drag it to move the whole group.
- Right-click the header, or press `Shift+F10` with it focused, for **Rename group** and **Close group**. A group name applies to that workspace only.
- A submodule's tab has a hexagon badge and stays beside its parent worktree.

Turn off Global Settings → **Appearance** → **Group worktree tabs** to show a flat tab strip.

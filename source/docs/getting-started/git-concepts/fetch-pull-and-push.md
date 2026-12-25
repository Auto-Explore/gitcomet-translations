---
title: Fetch, pull, and push
reviewedVersion: "0.4.0"
description: Understand how fetch, pull, and push differ when exchanging changes between your local repository and a remote.
section: Getting Started
sectionTitle: Getting Started
sectionOrder: 3
order: 14
---

Fetch, pull, and push are the main actions Git uses to exchange changes between your local [repository](../repository/) and a [remote](../repository/).

They sound similar, but they do different jobs. Understanding the difference is important because one action is read-only, one integrates remote work into your current [branch](../branch/), and one publishes your own [commits](../commit/).

## Fetch

**Fetch** downloads new information from a remote repository, such as new commits or updated remote branches, but it does not change your current working files automatically.

Fetch is useful when you want to see what changed on the remote before deciding what to do next.

After a fetch, you can:

- Inspect the newly downloaded commits.
- Compare your local branch to the remote branch.
- Decide whether to [merge](../merge/), [rebase](../rebase/), or wait.

Fetch is the safest way to update your view of the remote because it does not directly modify your current branch.

## Pull

**Pull** brings remote changes into your current local branch.

In many setups, pull means:

1. Fetch changes from the remote.
2. Integrate those changes into your current branch.

That integration may happen as a [merge](../merge/) or, in some setups, as a [rebase](../rebase/).

Pull is convenient, but it has a bigger effect than fetch because it changes your current local branch and may also update your worktree.

In GitComet, Pull requires the current branch to have a fetched upstream branch on a named remote. Set the upstream first if Pull is unavailable; its tooltip explains why. Pull fetches and integrates that upstream branch without first fetching all branches or pruning refs. Use **Fetch all** to refresh the other remote branches and apply your pruning preferences.

### Pull from another branch

**Pull from remote branch…** in the **Pull** menu opens a searchable list of the fetched remote branches. Picking one merges it into the checked-out branch, fast-forwarding when possible. **Pull into current** in a branch's sidebar menu does the same for that branch. Both need a checked-out branch, and neither needs an upstream.

To update a branch you have not checked out, see [Update or push a branch without checking it out](../branch/#update-or-push-a-branch-without-checking-it-out).

### Progress and cancellation

The progress card shows the current operation. **Details** opens **Git activity**, and **Stop** cancels the operation. Cancellation does not undo work Git has already completed, so inspect the repository before continuing. See [remote-operation troubleshooting](/troubleshooting/#fetch-pull-push-or-clone-fails) for stalled commands.

## Push

**Push** sends your local commits to a remote repository.

You usually push when you want to share your work with collaborators or back it up to a shared remote such as GitHub.

Push only sends commits that exist locally and are ready to publish. It does not automatically include uncommitted worktree changes.

To publish only part of the current branch in GitComet, right-click one of its commits in the history and choose **Push up to here**. GitComet pushes that commit and its ancestors and keeps the newer commits local.

In a repository with submodules, a push stops when it would publish a submodule commit that the submodule's remote does not have. See [Commit and push with submodules](../submodules/#commit-and-push-with-submodules).

## A simple way to remember them

- **Fetch**: "Download remote updates without changing my current branch."
- **Pull**: "Bring remote updates into my current branch."
- **Push**: "Send my local commits to the remote."

## A common workflow

A typical collaboration flow looks like this:

1. Fetch to see whether the remote has new work.
2. Pull when you are ready to integrate those remote changes.
3. Make local changes, stage them, and create commits.
4. Push your commits to share them.

In practice, teams may use slightly different workflows, but the basic purpose of these three actions stays the same.

## How this appears in GitComet

GitComet shows whether your branch is ahead of or behind its remote counterpart, in the sidebar and on every [repository tab](#pull-and-push-marks-on-tabs).

That helps you understand whether you likely need to:

- Fetch to refresh remote information.
- Pull to bring in upstream changes.
- Push to publish your local commits.

GitComet offers pull policies for merging, rebasing, fast-forward only, or fast-forward when possible. Choose the policy that matches your team's workflow. A fast-forward-only pull stops when local and remote histories have diverged instead of creating a merge commit.

**Commit & Push** in the commit box commits and pushes in one step. On macOS, `Cmd+Option+Down` pulls and `Cmd+Option+Up` pushes. Pushes from the toolbar always run the repository's `pre-push` hook; only **Commit & Push** with **Skip hooks** on skips it. See [Amend and skip hooks](/getting-started/#amend-and-skip-hooks).

The force-push workflow uses a lease to check the expected remote state before overwriting it. Rewriting a published branch still affects collaborators, so review the branch and remote before using it.

For authentication prompts and SSH remotes, see [SSH Keys](/getting-started/ssh-keys/).

## Automatic fetch

Enable **Automatically fetch repositories** in Global Settings → **Remotes** to keep remote information current for open repositories. It is off by default. **Fetch interval (minutes)** defaults to 30 and accepts whole numbers from 5 to 1,440. Automatic fetch uses the remote selection and pruning preferences of **Fetch all**; it does not pull, merge, rebase, or check out files.

The setting applies across open workspace windows, including inactive repository tabs, and fetching continues while GitComet is minimized. Closed workspace windows do not participate. Linked worktrees with the same fetch configuration share a fetch schedule. Inactive repositories that have no new remote changes are checked less often.

Open the **Pull** dropdown for the automatic-fetch result, last successful fetch time, and any failure or next-attempt information. Automatic fetch uses stored credentials and unlocked SSH keys without opening sign-in prompts. If a remote needs authentication, use **Fetch all** to complete it. Unreachable servers are retried after a wait; remotes needing sign-in are paused until a successful manual fetch.

See the [automatic fetch reference](https://github.com/Auto-Explore/GitComet/blob/main/docs/automatic-fetch.md) for scheduling and recovery details.

## Pull and push marks on tabs

A repository tab shows a mark in place of its initials when the current branch and its upstream differ:

| Mark | Meaning |
| --- | --- |
| **↓N** | N commits to pull. |
| **↑N** | N commits to push. |
| **↓↑** | Commits to pull and to push. |

Counts above 99 show as **99+**. Hover the tab for the branch, its upstream and the count in each direction. A gray mark is last-known information that may be out of date.

Marks show on any tab, selected or not, with automatic fetch on or off. GitComet reads the marks from the branches on disk, without contacting a remote, so new commits on the remote appear after a fetch.

## Push tags

The Push menu offers two different tag actions:

- **Push with annotated tags** publishes the branch and annotated tags reachable from its commits, using Git's `--follow-tags` behavior.
- **Push with all tags** publishes all local tags, including lightweight tags and tags outside the current branch, using `--tags`.

Review the confirmation before pushing: it lists new tags and conflicts with remote tags. These actions do not force-overwrite an existing remote tag. The preview is a dry run; the actual push uses your normal Git authentication.

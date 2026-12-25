---
title: Submodules
description: Understand what Git submodules are and why projects use them, and how GitComet keeps a submodule's checkout in step with its parent repository.
section: Getting Started
sectionTitle: Getting Started
reviewedVersion: "0.4.0"
sectionOrder: 3
order: 20
---

A submodule is a separate Git [repository](../repository/) tracked at a specific revision inside a parent repository.

In other words, one repository can include another repository as a nested dependency without merging their histories into one repository.

## Why projects use submodules

Projects use submodules when they want to include another repository while keeping it as its own independent Git project.

That can be useful when:

- A project depends on another repository maintained separately.
- A shared component is reused across multiple repositories.
- The parent project wants to control exactly which revision of the nested repository it uses.

Submodules are one way to connect repositories, but they are often more advanced than basic Git workflows.

## What the parent repository stores

The parent repository does not copy the full submodule history into its own normal file history.

Instead, it records a reference to a specific commit of the submodule repository. That means the parent repository is effectively saying, "Use that exact version of the nested repository here."

When the submodule is updated, the parent repository records a new reference to a newer submodule commit.

## Why submodules can be confusing

Submodules are powerful, but they add another layer of Git state to keep track of.

When working with submodules, you often need to remember that:

- The parent repository and the submodule are separate repositories.
- Each one has its own history and status.
- Updating the submodule contents is different from committing the parent repository's reference to it.

## What to watch for

If a repository uses submodules, common things to watch for are:

- Cloning the repository in a way that also initializes the submodules.
- Noticing when the parent repository points to a different submodule commit than the one currently checked out.
- Remembering to commit both the submodule changes and the parent repository's updated submodule reference when needed.

If you are new to Git, it is enough to understand that a submodule is a linked repository inside another repository, and that it has to be managed a little more carefully than normal files.

## Submodules in GitComet

The sidebar shows submodules and their state, such as **2 ahead**, **1 behind**, **changes** or **head mismatch**. Use **Open submodule** to work with the nested repository, **Load submodule** when it is not initialized, or **Change pointer** to select the revision tracked by the parent.

GitComet shows submodule diff summaries and inline diffs for changed pointers. It asks for repository trust before running submodule commands. After changing a pointer, review and commit the updated submodule reference in the parent repository.

### Keep submodules in step with the parent

The parent repository records one commit for each submodule. GitComet keeps the checkout of a first-level submodule on that commit when the parent moves it. Deeper submodules are left to Git.

- **After a checkout, pull, merge, hard reset or stash restore**, GitComet checks out each submodule whose recorded commit moved, if the submodule was on the old commit. A submodule with uncommitted changes stays where it is, and a notice says so. To turn this off, clear Global Settings → **Change tracking** → **Move submodules to their new commits**.
- **To return a moved submodule to the recorded commit**, right-click it and choose **Update to recorded commit**, or choose **Use recorded** in its details.
- **Discarding a submodule's row** in the unstaged list restores the pointer and checks the submodule out at that commit.

When an update or a discard could lose work in the submodule, GitComet stops and asks first. You can stash the submodule's changes, save its commit on a new `gitcomet/kept-<commit>` branch, or keep the work in place.

### Commit and push with submodules

A commit in the parent does not record uncommitted changes inside a submodule. When a submodule has uncommitted changes to tracked files, **Commit** asks whether to **Shelve and commit**, which stashes them in the submodule first, or **Leave and commit**.

When the parent is open in another tab, the commit box in a submodule's tab shows **Record in** the parent, on by default: the commit also records the new submodule commit in the parent repository. **Commit & Push** pushes the submodule first.

Before any push, GitComet checks that the submodule commits it would publish are on the submodule's remote. If some are missing, the push stops and a prompt offers to push the submodule first or to **Push anyway**. See the [submodule sections of the push guide](https://github.com/Auto-Explore/GitComet/blob/main/docs/appearance-and-push.md#unpushed-submodule-commits) for the details.

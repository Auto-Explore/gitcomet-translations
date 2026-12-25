---
title: Init
description: Understand what git init does.
section: Getting Started
sectionTitle: Getting Started
sectionOrder: 3
order: 6
---

`git init` creates a new Git repository in an existing directory.

It is the usual starting point when you already have a project folder on your machine and want Git to begin tracking it.

## What `git init` does

When you run `git init`, Git sets up the repository metadata it needs in that directory.

That usually means:

- Creating the hidden `.git` directory.
- Preparing the repository so Git can track commits, branches, and other history data.
- Turning a normal folder into a Git [repository](../repository/).

It does not automatically create a remote, download history, or publish anything online.

## When to use `git init`

Use `git init` when:

- You started a project locally and want to begin tracking it with Git.
- You received a folder of files that is not already a Git repository.
- You want to create a brand new repository before making the first [commit](../commit/).

If the repository already exists somewhere else, you usually want [clone](../clone/) instead.

## Clone vs Init

Both commands create a usable local repository, but they solve different problems.

- `git init` creates a new repository from the directory you already have.
- [Clone](../clone/) copies an existing repository, including its history and remote information.

In short, use `git init` to start a repository. Use clone to copy one that already exists.

## What happens next

After initializing a repository, common next steps are:

1. Review which files are in your [worktree](../worktree/).
2. Stage the files you want to include first.
3. Create the first [commit](../commit/).
4. Optionally add a remote later if you want to [push](../fetch-pull-and-push/) the repository somewhere else.

Once a folder has been initialized as a Git repository, GitComet can open it and show its history, branches, and file state just like any other local repository.

From a terminal in your project folder:

```bash
git init
gitcomet .
```

You can also open the folder from GitComet with `Cmd+O` / `Ctrl+O`. Follow [Getting Started](/getting-started/#make-your-first-commit) to review, stage, and create the first commit.

---
title: Diff and Merge Tools
description: Use GitComet as a standalone Git difftool or mergetool in headless or GUI mode. Set up Git integration, compare files, and resolve conflicts interactively.
section: Diff and Merge Tools
sectionTitle: Diff and Merge Tools
sectionOrder: 4
order: 1
---

## Using as a Git difftool / mergetool

GitComet can be used as a standalone diff and merge tool invoked by `git difftool` and `git mergetool`.

It supports both **headless** mode for command-line workflows and **GUI** mode for an interactive window. You can also resolve conflicts directly inside the repository browser.

## Interactive conflict resolution

1. Select a conflicted file in your repository, or launch `git mergetool --gui` after completing the setup below.
2. Review the aligned inputs and editable output. In a three-way view, **Base** is the common ancestor, **Ours** is the local input, and **Theirs** is the incoming input. During a rebase, check the pane labels carefully: Git's ours/theirs roles follow the rebase operation.
3. GitComet automatically resolves identical edits and other high-confidence cases when the file opens. The status summary reports total, auto-solved, and unsolved blocks.
4. Use `Shift+F2` and `Shift+F3` to visit unresolved conflicts. Pick an input, keep both, or edit the result. **Both** combines ours followed by theirs, so review the resulting order.
5. In the repository browser, choose **Save & stage** to write the resolved file and mark it resolved in Git. **Save** writes the result without staging. The standalone mergetool uses **Save & close** to write the merged output and finish.
6. Continue the interrupted merge, rebase, or cherry-pick after all conflicted files are resolved.

Save actions remain disabled while the output still has unresolved conflicts. The keyboard choices depend on the view:

| View | Selection keys | Numbered picks |
| --- | --- | --- |
| Three-way | `A` Base, `B` Ours, `C` Theirs, `D` Both | `Cmd+1` / `Ctrl+1` Base, `Cmd+2` / `Ctrl+2` Ours, `Cmd+3` / `Ctrl+3` Theirs |
| Two-way | `A` Local, `B` Remote, `C` Both | `Cmd+1` / `Ctrl+1` Local, `Cmd+2` / `Ctrl+2` Remote, `Cmd+3` / `Ctrl+3` Both |

The numbered picks match KDiff3 and also work while you edit the result. Add `Shift`, for example `Cmd+Shift+2` / `Ctrl+Shift+2`, to apply that input to every conflict in the file. `U` makes the active conflict unresolved again. When large moves need manual alignment, select the corresponding source lines and press `Cmd+Y` / `Ctrl+Y`. Clear manual alignments with `Cmd+Shift+Y` / `Ctrl+Shift+Y`. See [Keyboard Shortcuts](/keyboard-shortcuts/) for navigation and focus rules.

The narrow column beside the resolver is the marker map: it shows where the conflicts and changes are in the whole file, and a click jumps there.

To resolve a file in another merge tool, right-click the conflicted file and choose **Open in external merge tool**. See [Open a diff in another tool](/getting-started/reviewing-changes/#open-a-diff-in-another-tool) for how GitComet chooses the tool.

To abandon a merge in the repository browser, choose **Abort merge** beside **MERGING** in the repository action bar and confirm. This discards conflict-resolution work for the merge. See [Abort or Undo a Merge](/getting-started/undoing-a-merge/) for canceling an in-progress merge or backing out of a completed one.

## Setup / uninstall

The recommended way to integrate GitComet with Git is to let GitComet configure the tool entries for you.

Use the installed `gitcomet` command, or the full path to your executable if you installed an AppImage, portable archive, or macOS disk image manually.

```bash
# Configure Git globally to use GitComet for both difftool and mergetool
gitcomet setup

# Remove GitComet integration safely
gitcomet uninstall
```

Use `--local` to target only the current repository instead of global Git config.

Use `--dry-run` to print the commands before applying changes.

`setup` registers both headless and GUI variants with `guiDefault=auto`, so Git chooses GUI when a display is available and falls back to headless otherwise.

`setup` and `uninstall` are designed to be idempotent.

`uninstall` removes the Git integration, not the application. Setup backs up shared Git settings when necessary; uninstall restores them only if they still have the value managed by setup, preserving settings you changed afterward.

After setup, run these commands inside a repository:

```bash
# Review unstaged changes in a window
git difftool --gui

# Review staged changes in a window
git difftool --gui --cached

# Resolve files left conflicted by a merge, rebase, or cherry-pick
git mergetool --gui
```

## Difftool mode

Use difftool mode when GitComet should compare two file versions.

```bash
gitcomet difftool --local <path> --remote <path> [--path <display_name>] [--label-left <label>] [--label-right <label>]
```

When Git invokes GitComet as a difftool, GitComet can also read `LOCAL` and `REMOTE` from the environment as a fallback.

Without `--gui`, direct difftool invocation prints a diff to standard output. To compare arbitrary files in a window:

```bash
gitcomet difftool --gui --local before.txt --remote after.txt
```

The window supports both diff engines: use the cog menu in the diff toolbar to switch to [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic). Directories, binary and non-UTF-8 files, symlinks and oversized files keep the patch view.

## Mergetool mode

Use mergetool mode when GitComet should help resolve a merge conflict into the merged output file.

```bash
gitcomet mergetool --local <path> --remote <path> --merged <path> [--base <path>] [--label-local <label>] [--label-remote <label>] [--label-base <label>]
```

GitComet also reads `LOCAL`, `REMOTE`, `MERGED`, and `BASE` from the environment when invoked by Git.

`--base` is optional for add/add conflicts.

Add `--gui` to open the interactive merge window instead of resolving on the
command line. If the window cannot write the merged file, it stays open and offers **Retry** and **Save As…**. A symbolic link is refused as the output file.

### Merge options

| Option | Effect |
| --- | --- |
| `--conflict-style <STYLE>` | `merge` (default), `diff3`, or `zdiff3` |
| `--diff-algorithm <ALGORITHM>` | `myers` (default) or `histogram` |
| `--marker-size <N>` | Conflict marker width. Must be greater than 0. Default `7` |

Explicit flags take precedence. When those flags are absent, GitComet reads `merge.conflictstyle` and `diff.algorithm` from Git configuration before falling back to the defaults above.

## Automatic resolution

`gitcomet mergetool --auto` attempts to resolve every conflict without opening a
window. After the initial three-way merge it runs a set of heuristic passes:

- **identical-side detection** — both sides made the same change, so either is correct
- **single-side-change detection** — one side still matches the base and the other moved
- **whitespace-only normalization** — the sides differ only in whitespace
- **subchunk splitting** — a large conflicted block is split into line-level
  chunks, which often merge cleanly on their own

If every conflict is resolved, GitComet writes clean output and **exits 0**. If any
conflict remains, it writes conflict markers and **exits 1**, which is the
convention `git mergetool` already expects. That makes the flag usable from scripts
and CI, where the exit status is the whole answer.

Pair it with `--conflict-style diff3` or `zdiff3`. The heuristics compare each side
against the common ancestor, so without base content in the file there is much less
for them to work with.

`--auto-merge` is accepted as a Meld-compatible alias.

The interactive window applies high-confidence rules when a file opens and leaves whitespace-only differences for you to decide. The command-line `--auto` mode also enables whitespace normalization, which can hide meaningful indentation changes. Review its output before committing, especially for indentation-sensitive languages.

### Exit status

| Code | Meaning |
| --- | --- |
| `0` | The operation completed successfully; for a merge, the resolved output was written. |
| `1` | Merge conflicts remain, or the interactive merge was canceled without a completed result. |
| `2` | An argument, input/output, or internal error prevented completion. |

## Compatibility

GitComet supports KDiff3- and Meld-style invocation forms, including:

- `--L1`, `--L2`, and `--L3`
- `-o`, `--output`, and `--out`
- `--base`
- positional arguments

That makes GitComet suitable as a drop-in replacement in existing difftool and mergetool setups.

## See also

- [The GitComet merge tool](https://gitcomet.dev/merge-tool/) — how assisted conflict resolution works, and what the three-way view offers.
- [GitComet vs KDiff3](https://gitcomet.dev/compare/kdiff3/) — the argument-level compatibility, and what carries over.

---
title: Reviewing Changes
reviewedVersion: "0.4.0"
description: Review diffs, stage individual lines and hunks, compare revisions, edit files, and follow changes with blame in GitComet.
section: Getting Started
sectionTitle: Getting Started
sectionOrder: 3
order: 2
---

Select a changed file to open its diff. An unstaged diff compares the working tree with the staging area; a staged diff compares the staging area with the current commit.

## Find A Commit

With the history list active, press `Cmd+F` or `Ctrl+F`. Search matches commit summaries or authors across the whole history, including rows not yet loaded. A plain-text query of at least four hexadecimal characters also matches the start of a commit SHA. Use **Match Case**, **Whole Word** or **Regex** to refine the search; SHA-prefix matching applies while Regex is off.

Use `Enter` / `Shift+Enter` in the find bar or `F3` / `F2` to move between matches. `Escape` closes the bar. To jump directly to a known SHA, branch, tag or revision such as `HEAD~3`, use `Cmd+G` or `Ctrl+G`.

`Option+Shift+Up` / `Option+Shift+Down` on macOS, or `Alt+Shift+Up` / `Alt+Shift+Down` on Windows and Linux, select the previous or next commit. The ↑ and ↓ buttons in the **Commit details** header do the same. An open commit diff follows the selection and shows the same file in the other commit.

## Arrange Changed Files

The layout button cycles through **Flat list**, **Tree** and **Groups**; right-click it to choose directly. Groups collects files under collapsible change-kind headers. The **Sort** menu includes **Edits: Repeated first**, which puts files with matching removed and added lines together. That sort is unavailable for untracked files, which have no line diff.

Global Settings → **Change tracking** sets the default changed-file layout and sort. Changing a default replaces the choices made in individual lists.

## Read and search a diff

Use `Option+I` / `Alt+I` for an inline diff or `Option+S` / `Alt+S` for a side-by-side diff. Global Settings → **Diff** controls the default diff engine, layout, whitespace and letter-case comparison, visible whitespace characters, word wrapping, line numbers, comment style, and scroll synchronization. The cog menu in the diff toolbar changes the same options for the open diff.

Press `Cmd+F` or `Ctrl+F` to search. The search box supports **Match Case**, **Whole Word**, and **Regex**, and `Shift+Enter` inserts a newline for a multiline search. While search is open, `F2` and `F3` move through matches; otherwise they move through changes.

`Option+W` / `Alt+W` toggles visible whitespace characters; this is separate from ignoring whitespace when comparing content.

**Ignore case**, off by default, shows lines that differ only in letter case as unchanged. A collapsed hunk with nothing else in it reads **Only letter case differs.** and offers **Show changes**. The option is unavailable while a Difftastic result is shown, and it is separate from **Match Case** in search.

**Render comments as italic**, off by default, sets code comments in italics wherever GitComet highlights code.

The marker map is the narrow column beside the diff. It shows where the changes are in the whole file and frames the part you are viewing; click it to jump. Turn it off with **Show marker map** in the cog menu.

Click the file path in the diff toolbar for file actions, or click the copy icon beside it to copy the absolute path.

### Scroll through all files

The **∞** button in the diff toolbar switches between one file at a time and **Scroll through all files**, which shows every file of the selected commit, comparison or change list in one scrolling view. GitComet remembers the choice. Each file keeps its own context and layout controls; choosing **Full** or **Collapsed**, or **Inline** or **Split**, in the diff toolbar applies it to every file.

### Place the diff panel

By default the diff takes the place of History. To keep both in view, open the cog menu in the diff toolbar and choose **Panel position**:

- **Full screen** shows the diff in place of History.
- **Split above**, **Split below**, **Split left** and **Split right** put the diff beside History.
- **Left edge** and **Right edge** put it outside the sidebar or outside Details.
- **External window** opens the diff in its own window, for example on a second display.

Drag a divider to resize the panel. Each workspace remembers its placement and sizes. Closing the external window closes the diff. With that window open, `Enter` on a changed file moves the keyboard to the diff, and `Escape` returns it to the main window.

## Move through files and changes

With the diff focused, the arrow keys move through the changes in the open file:

| Keys | In a focused diff |
| --- | --- |
| `Up` / `Down` | Outline the previous or next change block. Past the first or last block, the previous or next file opens. |
| `PageUp` / `PageDown` | Scroll the diff by a page. |
| `Home` / `End` | Outline the first or last change block in the file. |
| `Option+Up` / `Option+Down` (`Alt+Up` / `Alt+Down` on Windows and Linux) | Open the previous or next file in the list the diff came from, such as a commit, comparison or status list. |
| `F1` / `F4` | Open the previous or next working-copy file. |
| `Escape` | Return focus to the file list. It closes search or leaves the file editor first. |

With a file list focused, `Up` / `Down`, `PageUp` / `PageDown` and `Home` / `End` select files and open each one in the diff, stopping at the first or last file. `Enter` moves focus into the diff, or expands and collapses a folder or group; `Left` and `Right` also collapse and expand them. `Cmd+F` or `Ctrl+F` filters the focused list, and `Shift+F10` opens the selected file's menu. `Escape` returns to the history graph.

In the history list, `Enter` moves focus to the selected commit's files. `F6` and `Shift+F6` move focus forward and back between the sidebar, the main pane (history or diff) and the visible file lists. The conflict resolver keeps its own navigation; see [Keyboard Shortcuts](/keyboard-shortcuts/#diff-conflict).

Added and deleted files show the whole existing file on one side, including image previews. There is no empty opposite pane for these changes.

## Syntax-aware diffs with Difftastic

GitComet has two diff engines. **Line by line**, the default, compares changed lines and words. **Difftastic** parses both versions and highlights only the tokens that changed, so reformatted or rewrapped code produces less noise. Choose the default in Global Settings → **Diff** → **Diff engine**. To switch a single diff viewer, open the cog menu in its toolbar and choose **Use default**, **Line by line** or **Difftastic**; that choice lasts until the viewer closes.

Difftastic works in Split and Inline layouts, with unchanged regions collapsed or shown in full. When two versions differ only in formatting, the collapsed view reports **No syntactic changes; text differs** and offers **Show full text** and **Show line changes**. Ignore whitespace is unavailable while a Difftastic result is shown; your saved whitespace setting is kept.

If Difftastic cannot compare a file, for example an unsupported language, a parse error, a source over 1 MB or a comparison that takes longer than five seconds, the viewer shows the line diff and the reason. Image, binary and conflict views are unchanged.

Partial staging still works: select whole lines, or use the gutter action on a change block, to stage, unstage or discard them. Token-level selections are not supported. See the [Difftastic guide](https://github.com/Auto-Explore/GitComet/blob/main/docs/difftastic.md) for the details.

## Stage only what belongs in the commit

GitComet supports staging and unstaging at three levels:

| Scope | How to use it |
| --- | --- |
| Whole file | Use the file's stage or unstage action, or press `Cmd+S` / `Ctrl+S` in an unstaged diff and `Cmd+U` / `Ctrl+U` in a staged one. In the raw working-tree diff, `Space` also advances to an adjacent file. |
| Hunk | Use the action for a changed block in the diff gutter, or outline the block with `Up` / `Down` and press `S` to stage it. |
| Individual lines | Use the line staging controls in the gutter, or select lines and press `S`. In a staged diff, `U` unstages the selection; in an unstaged diff, `U` discards it. |

Review the staged diff after partial staging. A file can appear in both the staged and unstaged lists because different changes in that file are selected for the next commit.

Discarding a hunk removes those working-tree edits. Unstaging keeps the edits on disk and removes them from the next commit. GitComet asks for confirmation before staging content that still contains conflict markers. `Cmd+U` / `Ctrl+U` in an unstaged diff or list discards the whole file after a confirmation. In a focused file list, `Delete` does the same as `Cmd+U` / `Ctrl+U`: it unstages the selected files in the staged list and asks to discard them in the unstaged list. On macOS, `Backspace` works too.

To remove a changed file from disk, right-click it and choose **Delete file**, then **Move to Trash**. Any staged content of the file stays staged.

When staging, unstaging or discarding leaves the open file with no changes in its list, the diff opens the next file in that list, or the previous one at the end. To stay on the file instead, turn off Global Settings → **Change tracking** → **Automatically open the next file when the current one has no changes left**. With the setting off, discarding a whole file closes its diff. `Space` and the Stage/Unstage button move to the next file either way.

## Open a diff in another tool

Right-click a committed, staged, unstaged or compared file and choose **View diff in external tool**. GitComet gives the tool temporary copies of both versions and leaves your checkout unchanged. A conflicted file offers **Open in external merge tool** beside **Resolve conflicts**.

GitComet uses the tools from your Git configuration: `diff.guitool`, then `diff.tool`, for diffs, and `merge.tool` or `merge.guitool` for merges. To use another tool, enter a command in Global Settings → **Diff** → **External diff command**, such as `meld $1 $2`, or **External merge command**, such as `kdiff3 $1 $2 $3 -o $4`.

## Encrypted and filtered files

Files that Git stores in another form, such as files encrypted with git-crypt or transcrypt, show a readable diff when their diff driver has a `textconv` command, as `git diff` does. These files are staged, unstaged and discarded whole, and **Blame** is unavailable for them. In a locked git-crypt repository the files show as binary. See the [filtered files guide](https://github.com/Auto-Explore/GitComet/blob/main/docs/filtered-files.md).

## Review Large Files

Git LFS and git-annex files have status chips in changed-file lists and commit details. Their diff cards show object information and whether the actual content is available locally. Install `git-lfs` or `git-annex` to enable their commands; Global Settings → **Executables** shows whether GitComet can find them.

For LFS files, **Download content** in a diff card fetches the displayed revisions without changing working files. The changed-file row's download action downloads and checks out that file. LFS files are staged and unstaged as whole files; line and hunk actions are unavailable because Git stores a pointer to the complete content. The [LFS guide](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-lfs.md) covers tracking, locks and transfers.

For annexed files, use **Get content** to retrieve content and **Where is it?** to inspect recorded locations. The git-annex sidebar and file menus provide copy, move, drop and special-remote actions. See the [git-annex guide](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-annex.md) for copy-count protections, adjusted branches and synchronization settings.

## Compare commits, branches, and tags

1. Right-click the first commit, branch, or tag, open **Compare** and choose **Mark … for comparison**.
2. Right-click the second item, open **Compare** and choose **Compare with …**.
3. Select a changed file to inspect its diff.

Choose **Clear comparison mark** in the same menu when you are finished. To compare a revision with your current files, choose **Compare with working tree** there. That comparison refreshes as working-tree files change.

To bring selected file changes onto the current branch, select files in a commit or eligible comparison, right-click and choose **Apply change** or **Apply changes**. The confirmation asks whether to commit immediately: **Yes** applies and commits; **No** applies without creating a commit so you can review the result first. This applies the selected changes rather than replacing each file with an entire historical snapshot.

## Edit a commit message

Select a commit and click the pencil beside its message in **Commit details**. Edit the **Summary** and **Description**, which work as they do in the [commit box](/getting-started/#write-the-commit-message), then choose **Update commit**, or press `Cmd+Enter` / `Ctrl+Enter`. **Cancel** or `Escape` discards the message edits.

The pencil tooltip explains when editing is unavailable. Older commits must be in the current branch's loaded, linear history, with no later merge blocking the rewrite; commit or stash tracked changes first. Merge and root commits can be edited only when they are HEAD.

Updating a message rewrites the commit and can rewrite its descendants. When GitComet identifies the commit as already on the configured upstream, it asks for confirmation before updating it. Coordinate changes to published history with collaborators; pushing the rewritten branch may require a force push with lease. Use the [interactive rebase editor](/getting-started/git-concepts/rebase/) when you also need to reorder, squash, or drop commits.

## Edit a working-tree file

Press `Option+E` / `Alt+E` to enter or leave the built-in editor, or right-click a text diff and choose **Edit file**. A dot beside the file path marks an unsaved edit. The editor provides syntax highlighting, and `Cmd+S` / `Ctrl+S` saves while the editor is open, wherever focus is. You can enable **Auto-save edits** in Global Settings → **File editing**.

Saving changes the file on disk. Review and stage those edits separately before committing them. Outside the editor, the same shortcut stages the current file.

Use `Cmd+Shift+E` / `Ctrl+Shift+E` to open the active repository in your configured external code editor. `Cmd+Shift+L` / `Ctrl+Shift+L` reveals the open file in GitComet's **Files** sidebar.

## Manage Files And Documents

The **Files** sidebar supports New File, New Folder, Cut, Copy, Paste, Duplicate, Rename, Trash and permanent deletion. File operations change the working tree without staging changes. With the explorer focused, use `F2` to rename and `Cmd+Z` / `Ctrl+Z` to undo a supported file operation. Permanent deletion requires confirmation and cannot be undone; the file-operation Undo history does not survive an app restart.

The bottom-bar **Documents** button opens a picker of recent and unsaved files, with **Open File** and **Save All** actions. You can open and edit documents outside a repository. Files that belong to a repository are routed to that repository's tab. See the [file-management guide](https://github.com/Auto-Explore/GitComet/blob/main/docs/file-management.md) for clipboard, drag-and-drop and recovery behavior.

Enter an absolute path or a path starting with `~/` in Documents to open a file directly. The picker remembers up to 50 recent paths across windows and sessions; removing a recent entry does not delete the file. Unsaved buffers remain available when you switch tabs or close their viewer, but save them before quitting the application.

The Files sidebar shows hidden files by default, hides ignored files and excludes `.git`. Its visibility controls let you change what is shown. Dragging files within the explorer moves them by default; hold `Option` on macOS or `Ctrl` on Windows/Linux to copy. Dropping files from another application copies by default; hold `Shift` to move. When names collide, GitComet offers choices such as keeping both, replacing or skipping.

## Preview images and Markdown

GitComet renders images, SVGs, Markdown and Mermaid diagrams, both for single files and in diffs. Return to source mode for raw diff navigation and staging controls.

### Images

Image files, image diffs and image conflict previews support zoom and pan. The bottom bar offers **Fit**, **Actual size**, zoom steps from 1% to 6400%, and a sampling menu. Drag or scroll to pan, hold `Cmd` or `Ctrl` while scrolling to zoom around the pointer, and double-click to fit. At 100%, one image pixel covers one physical screen pixel, whatever the UI scale.

The **Auto** sampling mode smooths the image below 300% and shows sharp pixels from 300% up; **Smooth** and **Pixels** keep one method at every zoom. The choice applies to every window and is kept after a restart. SVGs stay vector-rendered and have no sampling menu.

When both revisions have an image, the bottom bar offers three comparison views:

| View | What you see |
| --- | --- |
| **Side by side** | The old and new images in separate panes. This is the default. The panes share zoom and pan; turn off **Linked zoom & pan** to give each image its own controls. |
| **Swipe** | The old image left of a divider and the new image right of it. Drag the divider, or press `Left` / `Right`. |
| **Transparency** | A blend of the two images. Drag the slider, or press `Left` / `Right`, to change how much of the new image shows. |

`Tab` focuses the divider or slider, `Home` and `End` move it to either end, and a double-click returns it to 50%. **Transparency grid** draws a checkerboard behind transparent pixels. GitComet remembers the view and the grid setting.

For an animated GIF or WebP, **Pause to inspect** freezes the current frame at full detail.

### Markdown

Markdown previews also render common HTML, such as headings, emphasis, links, lists, quotes, code, tables and images. A `<details>` section starts closed unless it has an `open` attribute; click its heading, or focus the heading and press `Enter` or `Space`, to toggle it. Diff previews show every section expanded.

Drag to select text, double-click to select a word or triple-click to select a row, then copy with `Cmd+C` / `Ctrl+C`. Click a link to open its menu, or `Cmd`-click / `Ctrl`-click to follow it directly. `Cmd+F` / `Ctrl+F` searches the rendered text and opens any collapsed section that contains the current match.

### Mermaid diagrams

Markdown previews render Mermaid diagrams, and GitComet also previews standalone `.mmd` and `.mermaid` files. For Markdown, use a fenced code block labelled `mermaid` or `mmd`:

````markdown
```mermaid
flowchart LR
    Review --> Stage --> Commit
```
````

Diagrams render locally without a browser or network service. Hold `Cmd` or `Ctrl` while scrolling to zoom from 50% to 400%, and double-click to return to 100%. Drag the diagram, or use the scrollbars that appear when it runs past its box, to pan. In Markdown, plain scrolling still scrolls the document.

Each diagram in a Markdown preview has a **Preview | Code** toggle that shows its source. A diagram taller than 320 px has a **Collapse diagram** bar, and **Show full diagram** expands it again. GitComet remembers both choices for the rest of the session.

The native renderer supports 23 diagram families, including flowcharts, sequence diagrams and GitGraph. It supports a subset of mermaid.js syntax and configuration: unsupported configuration produces diagnostics, and malformed input shows its source and error. Diagram source is limited to 1 MiB.

Syntax highlighting is available in diffs and the editor for many programming, configuration, and markup languages. Language support expands between releases; see the [changelog](https://gitcomet.dev/changelog/) for additions.

## Follow a line with blame

Use **Blame / Annotate** for an open file to see which commits introduced its lines. GitComet shades annotations by recency and distinguishes staged and unstaged local changes. Select an annotation to follow the associated commit, or use [file history](#file-history) to review changes over time.

## File History

**File history** opens a **History** tab in the left sidebar, next to Branches and Files. Open it with `Ctrl+H` in the diff (on macOS too), **File history** in the diff's or a file's context menu, the **Working tree** revision badge in the diff, or the command palette, which lets you choose any tracked file.

The tab lists the commits that changed the file, following renames. Select a commit, or use `Up` / `Down` in the tab's filter, to show it in the main diff. The **Diff / File** switch in the tab header chooses between that commit's changes and the whole file at that commit. Filter by SHA, summary or author; `Escape` clears the filter, and the **×** button closes the tab. A row's context menu can open the revision or its parent, show the file's changes, reveal the commit in the main history or copy its SHA. A renamed file opens under the name it had in that commit.

For the complete key reference, see [Keyboard Shortcuts](/keyboard-shortcuts/). For conflicting files, continue to [interactive conflict resolution](/diff-and-merge-tools/#interactive-conflict-resolution).

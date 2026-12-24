---
title: Troubleshooting
reviewedVersion: "0.3.3"
description: Diagnose GitComet issues, collect useful details, and report problems. Find help with Git setup, startup issues, graphics, authentication, and merge conflicts.
section: Troubleshooting
sectionTitle: Troubleshooting
sectionOrder: 7
order: 1
---

Use this section when GitComet is not behaving as expected.

In this section:

- [Crash Reports](/troubleshooting/crash-reports/)

For an unwanted merge, see [Abort or Undo a Merge](/getting-started/undoing-a-merge/).

## Before anything else

Check whether the problem is already fixed in a newer version: the
[changelog](https://gitcomet.dev/changelog/) lists every release, and
[Download](https://gitcomet.dev/download/) has the install instructions for each platform.

## Git is missing or too old

GitComet requires Git 2.53 or newer. In Global Settings → **Executables**, check the version and path reported by the app. The desktop application's environment can differ from your terminal's environment. Older Git versions show an update notice and disable features that need newer Git, including repository maintenance.

Choose **System PATH** to use automatic discovery, or **Custom executable** to select Git explicitly. Browse to the executable, or enter its path and choose **Use Path**. If GitComet opens a Git-unavailable screen, use its **Open Global Settings** action to correct the path.

## The Linux window does not open

Launch GitComet from an active Wayland or X11 desktop session. Under WSL, use WSLg. A Wayland-only session needs both `WAYLAND_DISPLAY` and `XDG_RUNTIME_DIR`; X11 needs `DISPLAY`.

If the main window fails to open, GitComet's error message lists each underlying cause; include all of it in a report.

If a manually installed binary reports a missing Fontconfig, XCB, XKB, Vulkan, EGL or Wayland library on Debian or Ubuntu, install the runtime libraries listed in the [Linux installation guide](/installation/linux/). It includes the command and alternatives for systems that cannot run AppImages.

## No output in the terminal after `gitcomet`

On Linux and macOS, `gitcomet` started from a terminal detaches once its window opens, so later log output does not appear there and the command returns at once. Run `gitcomet --foreground`, or set `GITCOMET_FOREGROUND=1`, to keep GitComet attached to the terminal while you reproduce a problem. If the command exits with code 2, GitComet failed before its window opened; the error is printed in the terminal.

## Windows graphics problems

GitComet switches to DirectX 11 on its own when DirectX 12 fails, at startup or while running, and keeps using it. To choose it yourself, open Global Settings → **General** → **Graphics** → **Graphics renderer**, choose **DirectX 11 — compatibility** and restart. To retry DirectX 12 after a driver update, choose **Automatic** and restart; a saved DirectX 11 fallback is not reset automatically. See [Windows graphics renderer](/installation/windows/#graphics-renderer).

For a launch that fails before Global Settings opens, start GitComet from PowerShell with a temporary renderer override:

```powershell
$env:GPUI_WINDOWS_RENDERER = "dx11"
gitcomet.exe
```

Use the full executable path if it is not on `PATH`. The override lasts for that shell session and does not change the saved renderer preference.

## Repository maintenance recommendations

Global Settings → **Maintenance** controls **Recommend repository maintenance**. GitComet checks once a day whether Git recommends maintenance and offers to run it; it does not start maintenance automatically. Disable the setting to stop recommendations, or set `maintenance.auto` to `false` in a repository's Git config to skip that repository. This feature requires Git 2.53 or newer.

## Fetch, pull, push, or clone fails

Check the remote URL and the authentication prompt. For SSH remotes, confirm that the matching public key is registered with your Git host and that the private key is available to your SSH setup. See [SSH Keys](/getting-started/ssh-keys/).

Global Settings → **Security / Privacy** controls allowed Git transport protocols. GitComet can also ask you to trust a repository before running submodule operations. Review the prompt and the repository involved when an operation is blocked.

If Pull is disabled, inspect its tooltip and check that the current branch has a fetched upstream on a named remote. A same-named remote branch alone is not enough. See [Pull](/getting-started/git-concepts/fetch-pull-and-push/#pull).

For an automatic-fetch failure, open the **Pull** dropdown to read the reason. Automatic fetch does not show authentication prompts; use **Fetch all** to complete sign-in and resume a paused remote. See [Automatic fetch](/getting-started/git-concepts/fetch-pull-and-push/#automatic-fetch).

A Git command times out after 300 seconds without output or progress. Active transfers can run longer. Set `GITCOMET_GIT_COMMAND_TIMEOUT_SECS` in the environment used to launch GitComet to change this inactivity limit. Open **Git activity** for the command, last progress, and captured output. **Stop** cancels an operation but does not roll back work already completed.

## Changes in a WSL repository do not appear

Windows cannot send file change notifications for a repository opened through a WSL share, such as `\\wsl.localhost\` or `\\wsl$\`. GitComet checks these repositories for changes when its window regains focus. The changed-file lists show a crossed-out eye and a **Refresh** button for checking at once.

## A background tab reloads when you select it

To limit memory and open files, each window keeps the active repository and its two most recently used inactive tabs ready. Other tabs release their loaded data and reload it when you select them again; their selection, navigation and open documents are kept. A tab with an operation still running, such as a pull, push or commit, stays loaded until it finishes.

If the system runs out of file descriptors ("Too many open files"), GitComet releases inactive tabs for 30 seconds and reopens the active one. GitComet raises its own open-file limit toward 8192 at startup, within the system's hard limit. If the error keeps appearing with many large repositories open, close some tabs or raise the hard limit for your session.

## Abort merge is missing after merging the wrong branch

**Abort merge** appears beside **MERGING** while a merge is in progress. A merge that completes without conflicts, including a fast-forward, leaves nothing to abort. Right-click the commit your current branch pointed to before the merge and choose a reset mode, or create a new branch from that commit. See [Abort or Undo a Merge](/getting-started/undoing-a-merge/) before resetting, especially if you have local edits or already pushed the merge.

## A merge result cannot be saved

The merge view blocks Save while the result still contains unresolved conflicts. Use `Shift+F2` / `Shift+F3` to find the remaining conflicts, choose the intended inputs or edit the output, then save. In a repository, **Save & stage** also marks the file resolved in Git. See [interactive conflict resolution](/diff-and-merge-tools/#interactive-conflict-resolution).

## Commit signature badges are missing

Enable Global Settings → **Git log** → **Verify commit signatures**. **Executables** shows **GPG** and **ssh-keygen** as **Not checked** while verification is off. Check that the verifier for the signature format is installed and has access to the signer's public key. See [Commit signature badges](/getting-started/git-concepts/history-and-head/#commit-signature-badges) for verifier settings, badge meanings, and how to refresh cached results.

## Difftastic shows a line diff

When Difftastic cannot compare a file, the viewer falls back to the line engine and shows the reason. Causes include an unsupported language, a parse error, a source over 1 MB and a comparison that takes longer than five seconds. Your Difftastic preference stays selected for other files. See [Syntax-aware diffs with Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic).

## A custom theme does not appear

Place the `.json` bundle in the [user themes directory](/themes/custom-themes/#theme-file-location), declare `"schema_version": 2`, and give it a filename and theme key that do not collide with a built-in theme. Global Settings → **Appearance** lists skipped files and themes with their path and reason. The expanded built-in collection reserves filenames such as `github.json`, `nord.json`, `catppuccin.json` and `eldritch.json`; rename a conflicting custom file and give its themes unique keys. See [theme validation](/themes/custom-themes/#overrides-and-validation-behavior).

## Report a reproducible problem

Include your GitComet version, operating system, Git version, installation method, exact error, and steps to reproduce in a [GitHub issue](https://github.com/Auto-Explore/GitComet/issues). For an unexpected exit, use the [crash report and log files](/troubleshooting/crash-reports/).

---
title: Crash Reports
description: Find crash logs and report crashes with the details needed to investigate them.
section: Troubleshooting
sectionTitle: Troubleshooting
sectionOrder: 7
order: 2
---

## Crash logs

GitComet records Rust panics, runtime errors, and recovery information for sessions that ended unexpectedly. Logs are stored in:

- Linux: `$XDG_STATE_HOME/gitcomet/crashes/` (fallback: `~/.local/state/gitcomet/crashes/`)
- macOS: `~/Library/Logs/gitcomet/crashes/`
- Windows: `%LOCALAPPDATA%\gitcomet\crashes\` (fallback: `%APPDATA%\gitcomet\crashes\`)

| File | What it contains |
| --- | --- |
| `panic-*.log` | Rust panic details and a backtrace. A panic inside Difftastic writes no log; that file falls back to the line diff instead. |
| `session-in-progress-<pid>.log` | A process-specific session marker. It can remain after a native abort, terminated process, or unexpected UI exit. |
| `last-runtime-error-<pid>.log` | The most recent recorded runtime error, including its call site and any available message. |
| `pending-startup-report.log` | Recovered crash information kept for the next startup notification. |

A session marker can belong to a still-running GitComet instance. Recovery ignores those instances instead of treating them as crashes.

An unfinished session on its own records no stack or cause. On Linux the report can identify an error returned by the X11 or Wayland event loop. A Rust panic can provide a stack at the panic itself.

## Report a crash

1. Launch GitComet again. The next UI launch presents the recovered report. If you launched from a terminal, GitComet also prints the prefilled issue URL and log path there; on Linux and macOS, use `gitcomet --foreground` so the terminal stays attached and shows output from the whole session.
2. Open the report and review the prefilled [GitHub issue](https://github.com/Auto-Explore/GitComet/issues). It includes the application version, platform, available failure details and any captured backtrace. GitComet Pro opens its own [Contact Support form](/gitcomet-pro/privacy-and-support/) instead.
3. Add the steps that led to the crash and the action you were performing. Include the installation method and relevant repository characteristics, such as a large diff or an active merge.
4. Review any paths or other sensitive details before submitting the issue, and attach the relevant log if needed.

In the free edition, opening the GitHub issue leaves the notification available until you dismiss it. In Pro, a successful submission acknowledges the reviewed incident. A failed subsequent launch retains the pending report.

If the app cannot stay open long enough to show a notification, open the log directory directly and create an issue manually with the same details.

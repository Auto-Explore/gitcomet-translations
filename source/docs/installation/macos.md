---
title: macOS
description: Install GitComet on macOS 13 or newer using Homebrew or a disk image for Apple Silicon or Intel. Verify Git setup and troubleshoot common launch problems.
section: Installation
sectionTitle: Installation
sectionOrder: 2
order: 2
---

## Homebrew

GitComet supports macOS 13 Ventura or newer on Apple Silicon and Intel Macs.

Install the desktop app and `gitcomet` command with the [Homebrew cask](https://formulae.brew.sh/cask/gitcomet):

```bash
brew install --cask gitcomet
```

The cask includes the command used by `gitcomet setup`, `difftool`, and `mergetool`; a separate CLI package is not needed.

## Disk image (.dmg)

If you do not want to use Homebrew, you can also install GitComet manually from the macOS disk image:

1. Download the `.dmg` file for `arm64` (Apple Silicon) or `x86_64` (Intel) from [GitComet releases](https://github.com/Auto-Explore/GitComet/releases).
2. Open the disk image.
3. Drag GitComet to your Applications folder.
4. Launch GitComet from Applications.

Dragging the app into Applications does not install a shell command. You can invoke the bundled executable directly:

```bash
/Applications/GitComet.app/Contents/MacOS/gitcomet --help
```

Use that same path with `setup` to register the app as your [Git diff and merge tool](/diff-and-merge-tools/).

## macOS troubleshooting

Current public macOS downloads are distributed as notarized disk images. If macOS reports that an app is damaged or cannot be opened, download a fresh copy of the latest release for your processor and replace the older app. Include the release filename and exact macOS message in a report if the problem persists.

If GitComet cannot find Git, open Global Settings → **Executables** and check the detected version and path. Select a Git 2.53-or-newer executable; the Git version supplied by your existing development tools may be older.

When you start GitComet from Finder, the Dock or `open`, macOS gives it a minimal `PATH`. GitComet then adds the directories a terminal would normally have: Homebrew (`/opt/homebrew/bin`, `/usr/local/bin`), MacPorts (`/opt/local/bin`) and the entries in `/etc/paths` and `/etc/paths.d`. This lets Git find helpers such as `git-lfs`, credential managers and `gpg`. Tools in directories that only your shell profile adds, such as `~/.cargo/bin` or a version manager's directory, are still not found. Name those helpers by absolute path in your Git configuration, or start GitComet from a terminal with `gitcomet`.

## Verify

```bash
git --version
gitcomet --help
```

For a disk-image installation, use the bundled executable path above. Launch GitComet from Applications and open a repository to finish verification.

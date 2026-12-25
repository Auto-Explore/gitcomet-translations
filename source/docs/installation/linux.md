---
title: Linux
description: Install GitComet on Linux with apt, Fedora RPM, AUR, GURU, Nix, Homebrew, AppImage, deb packages, or release tarballs, and check desktop runtime requirements.
section: Installation
sectionTitle: Installation
sectionOrder: 2
order: 4
---

Choose a package for your distribution and processor: x86-64 or ARM64. GitComet requires Git 2.53 or newer and a graphical session for the desktop app.

## apt (Debian/Ubuntu)

Use the official apt repository on Debian-based systems.

```bash
curl -fsSL https://apt.gitcomet.dev/gitcomet-archive-keyring.gpg | sudo tee /usr/share/keyrings/gitcomet-archive-keyring.gpg >/dev/null
curl -fsSL https://apt.gitcomet.dev/gitcomet.sources | sudo tee /etc/apt/sources.list.d/gitcomet.sources >/dev/null
sudo apt update
sudo apt install gitcomet
```

The official apt package declares its GUI runtime dependencies. For a manually downloaded tarball or binary on Debian, Ubuntu, or WSLg, install them separately. GitComet uses Fontconfig for font discovery, Vulkan or EGL for rendering, and the Wayland libraries in Wayland sessions:

```bash
sudo apt install libfontconfig1 libxcb1 libxkbcommon0 libxkbcommon-x11-0 libvulkan1 libegl1 libwayland-client0 libwayland-egl1
```

## RPM (Fedora)

Download the `.rpm` for your processor from [GitComet releases](https://github.com/Auto-Explore/GitComet/releases). Choose `x86_64` for an x86-64 system or `aarch64` for ARM64. Install it from the download directory, replacing the example filename with the package you downloaded:

```bash
sudo dnf install ./name-of-downloaded-file.rpm
```

The RPM supports Fedora 42 and newer and requires glibc 2.35 or newer. RHEL 9 and its rebuilds use glibc 2.34 and cannot install this package.

## AUR (Arch Linux)

The `gitcomet-bin` package installs the release binaries on Arch-based systems, for x86-64 and ARM64.

```bash
git clone https://aur.archlinux.org/gitcomet-bin.git
cd gitcomet-bin && makepkg -si
```

Package page:

- [GitComet AUR package](https://aur.archlinux.org/packages/gitcomet-bin)

## GURU (Gentoo Linux)

Use GURU on Gentoo systems.

```bash
emerge --ask dev-vcs/gitcomet
```

## Homebrew

The GitComet Homebrew cask installs the Linux AppImage and provides the `gitcomet` command:

```bash
brew tap auto-explore/gitcomet
brew install --cask gitcomet
```

If AppImages do not run on your system, choose apt, the Fedora RPM, the AUR package, a `.deb`, or a release tarball instead.

## Nix and NixOS

Run GitComet without installing it:

```bash
nix run nixpkgs#gitcomet
```

Or add it to your user profile:

```bash
nix profile install nixpkgs#gitcomet
```

On NixOS, add GitComet to your system configuration:

```nix
environment.systemPackages = with pkgs; [
  gitcomet
];
```

Apply the configuration with `sudo nixos-rebuild switch`. See the [Nixpkgs package listing](https://search.nixos.org/packages?show=gitcomet&query=gitcomet) for package availability in your channel.

## AppImage

You can also install GitComet manually using the Linux AppImage:

1. Download the `.AppImage` for your architecture from [GitComet releases](https://github.com/Auto-Explore/GitComet/releases).
2. Make the file executable.
3. Run the AppImage.

```bash
chmod +x gitcomet-v*-linux-*.AppImage
./gitcomet-v*-linux-*.AppImage
```

Run these commands in the download directory with only the AppImage you intend to launch matching the pattern. Opening an AppImage directly does not add `gitcomet` to your `PATH`; use its full path for [difftool and mergetool setup](/diff-and-merge-tools/).

## Debian package or release tarball

GitHub Releases also provides `.deb` packages and `.tar.gz` archives. Choose the Linux artifact for your architecture. Install a downloaded `.deb` with `sudo apt install ./name-of-downloaded-file.deb`, replacing the filename with the actual package name.

For a tarball, extract the archive and launch the `gitcomet` binary inside it. Install the runtime libraries above if you are using Debian or Ubuntu.

## Wayland, X11, and WSLg

GitComet prefers Wayland and falls back to X11 when needed. Under WSL, use a WSLg session and install the Linux build and runtime libraries inside the distribution. A terminal-only WSL session does not provide the display required by the desktop app.

## Verify

```bash
git --version
gitcomet --help
```

For an AppImage or extracted binary, use its actual path in place of `gitcomet`. Then launch the app and open a local repository to verify the graphical environment as well.

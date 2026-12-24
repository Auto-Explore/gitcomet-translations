---
title: "Linux"
description: "LinuxにGitCometをapt、Fedora RPM、AUR、GURU、Nix、Homebrew、AppImage、debパッケージ、リリースのtarballでインストールし、デスクトップの実行環境の要件を確認します。"
section: Installation
sectionTitle: "インストール"
sectionOrder: 2
order: 4
origin: ai
---

ディストリビューションとプロセッサー（x86-64またはARM64）に合ったパッケージを選んでください。GitCometにはGit 2.53以降が必要で、デスクトップアプリにはグラフィカルセッションも必要です。

## apt（Debian/Ubuntu）

Debian系のシステムでは、公式のaptリポジトリを使います。

```bash
curl -fsSL https://apt.gitcomet.dev/gitcomet-archive-keyring.gpg | sudo tee /usr/share/keyrings/gitcomet-archive-keyring.gpg >/dev/null
curl -fsSL https://apt.gitcomet.dev/gitcomet.sources | sudo tee /etc/apt/sources.list.d/gitcomet.sources >/dev/null
sudo apt update
sudo apt install gitcomet
```

公式のaptパッケージは、GUIの実行に必要な依存パッケージを宣言しています。Debian、Ubuntu、WSLgでtarballやバイナリを手動でダウンロードした場合は、別途インストールしてください。GitCometは、フォントの検索にFontconfig、描画にVulkanまたはEGL、WaylandセッションではWaylandのライブラリを使います。

```bash
sudo apt install libfontconfig1 libxcb1 libxkbcommon0 libxkbcommon-x11-0 libvulkan1 libegl1 libwayland-client0 libwayland-egl1
```

## RPM（Fedora）

[GitCometのリリース](https://github.com/Auto-Explore/GitComet/releases)から、プロセッサーに合った`.rpm`をダウンロードします。x86-64なら`x86_64`、ARM64なら`aarch64`を選びます。ダウンロードしたディレクトリで、例のファイル名を実際のパッケージ名に置き換えてインストールしてください。

```bash
sudo dnf install ./name-of-downloaded-file.rpm
```

このRPMはFedora 42以降に対応し、glibc 2.35以降が必要です。RHEL 9とその互換ディストリビューションはglibc 2.34を使うため、このパッケージをインストールできません。

## AUR（Arch Linux）

`gitcomet-bin`パッケージは、Arch系のシステムにリリース版のバイナリをインストールします。x86-64とARM64に対応しています。

```bash
git clone https://aur.archlinux.org/gitcomet-bin.git
cd gitcomet-bin && makepkg -si
```

パッケージのページ:

- [GitCometのAURパッケージ](https://aur.archlinux.org/packages/gitcomet-bin)

## GURU（Gentoo Linux）

GentooではGURUを使います。

```bash
emerge --ask dev-vcs/gitcomet
```

## Homebrew

GitCometのHomebrew caskは、LinuxのAppImageをインストールし、`gitcomet`コマンドを使えるようにします。

```bash
brew tap auto-explore/gitcomet
brew install --cask gitcomet
```

お使いのシステムでAppImageが動かない場合は、apt、Fedora RPM、AURパッケージ、`.deb`、リリースのtarballのいずれかを選んでください。

## NixとNixOS

インストールせずにGitCometを実行します。

```bash
nix run nixpkgs#gitcomet
```

または、ユーザープロファイルに追加します。

```bash
nix profile install nixpkgs#gitcomet
```

NixOSでは、システム設定にGitCometを追加します。

```nix
environment.systemPackages = with pkgs; [
  gitcomet
];
```

`sudo nixos-rebuild switch`で設定を適用します。お使いのチャンネルで利用できるかどうかは、[Nixpkgsのパッケージ一覧](https://search.nixos.org/packages?show=gitcomet&query=gitcomet)をご覧ください。

## AppImage

LinuxのAppImageを使って、GitCometを手動でインストールすることもできます。

1. [GitCometのリリース](https://github.com/Auto-Explore/GitComet/releases)から、アーキテクチャに合った`.AppImage`をダウンロードします。
2. ファイルを実行可能にします。
3. AppImageを実行します。

```bash
chmod +x gitcomet-v*-linux-*.AppImage
./gitcomet-v*-linux-*.AppImage
```

これらのコマンドは、起動したいAppImageだけがパターンに一致する状態で、ダウンロードしたディレクトリで実行してください。AppImageを直接開いても、`gitcomet`は`PATH`に追加されません。[difftoolとmergetoolの設定](/diff-and-merge-tools/)では、フルパスを使ってください。

## Debianパッケージまたはリリースのtarball

GitHub Releasesでは、`.deb`パッケージと`.tar.gz`アーカイブも配布しています。アーキテクチャに合ったLinux用のファイルを選んでください。ダウンロードした`.deb`は、ファイル名を実際のパッケージ名に置き換えて`sudo apt install ./name-of-downloaded-file.deb`でインストールします。

tarballの場合は、アーカイブを展開し、中の`gitcomet`バイナリを起動します。DebianやUbuntuでは、上記のランタイムライブラリをインストールしてください。

## Wayland、X11、WSLg

GitCometはWaylandを優先し、必要に応じてX11を使います。WSLでは、WSLgのセッションを使い、ディストリビューション内にLinux版と実行に必要なライブラリをインストールしてください。ターミナルだけのWSLセッションには、デスクトップアプリに必要な画面表示の環境がありません。

## 確認

```bash
git --version
gitcomet --help
```

AppImageや展開したバイナリの場合は、`gitcomet`の代わりに実際のパスを使います。続けてアプリを起動し、ローカルのリポジトリを開いて、グラフィカル環境も確認してください。

---
title: "プロジェクトとプロファイル"
navTitle: "プロジェクトとプロファイル"
description: "リポジトリをプロジェクトにまとめて一緒に開き、プロジェクトまたはプロファイルごとに、GitComet Proがcommitに使うGitの名前とメールアドレスを選びます。プロジェクトはプロジェクトファイルで共有できます。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 3
origin: ai
---

**プロジェクト**は、名前を付けて一緒に開くリポジトリのグループです。**プロファイル**は、独自の既定のGitユーザー情報を持つプロジェクトの集まりです。たとえば、仕事用と個人のリポジトリ用に1つずつ、または顧客ごとに1つ作ります。

プロジェクトとプロファイルは、Global Settings（macOSでは`Cmd+,`、WindowsとLinuxでは`Ctrl+,`）→ **Pro** → **Projects and profiles**で管理します。

## プロジェクトの作成

1. **New project**を選び、**Project name**を入力します。
2. **Add repository folder**でリポジトリを追加します。または、**Scan folder (absolute path)**を入力して**Scan and add repositories**を選ぶと、そのフォルダーにあるすべてのリポジトリが追加されます。
3. 必要に応じて、プロジェクトの**Profile**、Gitのユーザー情報、**Default editor**、**Forge connection**を選びます。**Use GitComet editor**と**Inherit connection**は既定値のままにします。
4. **Save project**を選びます。

**Make primary**で、プロジェクト内の1つのリポジトリを**Primary repository**にできます。**Remove from project**は、ディスク上のリポジトリに触れずに、プロジェクトから外します。

**Open project**を選ぶと、プロジェクトのすべてのリポジトリが現在のウィンドウで開きます。

## Gitのユーザー情報

GitComet Proで作成するcommitには、作業中のプロジェクトのユーザー情報が使われます。

1. プロジェクト自体に**Git name**と**Git email**が設定されていれば、それを使います。
2. なければ、プロファイルの**Default Git name**と**Default Git email**を使います。
3. それもなければ、Gitの設定をそのまま使います。

引き継ぐ場合は、フィールドを空のままにします。現在のウィンドウのcommitで使われるユーザー情報は、下部のバーに表示されます。

## プロファイル

**New profile**を選び、**Profile name**、既定のGitユーザー情報、必要に応じて**Forge connection**を入力して、**Save profile**を選びます。ExploreとReviewは、最初にプロジェクトの接続を使い、プロジェクトが引き継ぐ設定の場合はプロファイルの接続を使います。その画面で別のアカウントを選ぶこともできます。プロジェクトの編集画面でプロジェクトをプロファイルに割り当てるか、**Unassigned**のままにします。

プロファイルやプロジェクトを削除するときは、確認を求められます。プロジェクトを削除してもディスク上のリポジトリは残り、プロファイルを削除してもプロジェクトは残ります。

## プロジェクトの共有

**Export**は、プロジェクトをGitCometのプロジェクトファイルとして保存します。**Import project**は、そのファイルを読み込みます。インポートを保存する前に、使われるパス、プロファイル、Gitのユーザー情報がGitComet Proに表示されるので、内容を確認できます。

リポジトリのパスは、コンピューターによって異なります。まとめて修正するには、**Move paths from folder**を使います。現在のパスの先頭にあるフォルダーを入力し、**To folder**に新しい先頭のフォルダーを入力して、**Update matching paths**を選びます。リポジトリの場所を見つけ直せるように、ファイルには各リポジトリのorigin URLが保存されます。

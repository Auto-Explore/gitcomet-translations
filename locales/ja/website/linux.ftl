# Git GUIs on Linux page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
linux-page = 計測で選ぶ、2026年のLinux向けGit GUI | GitComet
    .description = Linuxに最適なGit GUIはどれでしょうか？10のクライアントでChromiumのリポジトリを開く時間を計測し、完了したもの、クラッシュしたもの、それぞれのメモリ使用量をまとめました。
    .og-title = 計測で選ぶ、Linux向けGit GUI
    .og-description = 10のGit GUIクライアントがLinuxでChromiumのリポジトリを開く時間を計測しました。3つは完了しませんでした。
    .breadcrumb = Linux向けGit GUI

# Git GUIs on Linux page: the page heading.
# origin: ai
linux-heading = 計測で選ぶ、Linux向けGit GUI

# Git GUIs on Linux page: the introduction under the heading.
# origin: ai
linux-intro = 2026年4月の計測では、Chromiumのリポジトリの履歴が閲覧できるようになるまでの時間は、GitCometとGitFiendが同着で最短でした。現在のGitCometのテストについては、<a class="feature-inline-link" href="/compare/#benchmark">計測結果を見てベンチマークを再現</a>できます。

# Git GUIs on Linux page, Results section: the small label above the section heading.
# origin: ai
linux-results-kicker = 結果

# Git GUIs on Linux page, Results section: the section heading.
# origin: ai
linux-results-title = 10のクライアント、1つのリポジトリ

# Git GUIs on Linux page, Results section: the introduction.
# origin: ai
linux-results-lead = すべてのクライアントで、同じマシン上の同じローカルcloneを使い、起動してから履歴を閲覧できるようになるまでの時間を計測しました。最大メモリ使用量も同じ区間で記録しています。

# Git GUIs on Linux page, Results section: a note.
# origin: ai
linux-results-note = これらの時間は、表に示したバージョンのものです。branchの切り替えや<a class="feature-inline-link" href="/git-gui-for-large-repositories/">大きな差分のレビュー</a>など、ご自身がよく行う作業で試してください。

# Git GUIs on Linux page, Reading it section: the small label above the section heading.
# origin: ai
linux-reading-kicker = 結果の読み方

# Git GUIs on Linux page, Reading it section: the section heading.
# origin: ai
linux-reading-title = ワークフローに合うLinuxクライアントの選び方

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
# origin: ai
linux-reading-repository-size = リポジトリの規模
    .body = 100万件のcommitを持つリポジトリでは、履歴の閲覧が試されます。追跡対象外のファイルが多いリポジトリでは、ステータスの更新が日々の作業で遅い部分になることがあります。

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
# origin: ai
linux-reading-memory = メモリ
    .body = このテストの最大値は、Megitが14.4 GB、SmartGitが4.8 GBでした。エディター、ビルドツール、ブラウザーを開いた状態で、どれだけメモリが残るかを確認してください。

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
# origin: ai
linux-reading-incomplete-runs = 完了しなかった計測
    .body = このテストでは、gitg、ungit、guitarがクラッシュしました。より小さなリポジトリでのこれらのバージョンの計測値はありません。

# Git GUIs on Linux page, Reading it section: a card, its title and its text.
# origin: ai
linux-reading-pull-requests-issues = プルリクエストとissue
    .body = 無料版のGitCometは、ローカルのGit作業をカバーします。<a href="/pro/#review">GitComet Pro</a>では、6つのホスティングサービスでのレビューと、GitHub、GitLab、Gitea、Forgejoでのissueのワークフローが加わります。<a href="/compare/gitkraken/">GitKrakenのJira連携と比較する</a>。

# Git GUIs on Linux page, Why section: the small label above the section heading.
# origin: ai
linux-why-fast-kicker = 理由

# Git GUIs on Linux page, Why section: the section heading.
# origin: ai
linux-why-fast-title = GitCometの数字の理由

# Git GUIs on Linux page, Why section: a card, its title and its text.
# origin: ai
linux-why-fast-reads-git-directly = Gitのデータを直接読む
    .body = リポジトリは、Rust製の<a class="feature-inline-link" href="https://github.com/GitoxideLabs/gitoxide" target="_blank" rel="noreferrer noopener">gitoxide</a>で読み取ります。GitCometは、システムにインストールされたGitの実行ファイルも使います。

# Git GUIs on Linux page, Why section: a card, its title and its text.
# origin: ai
linux-why-fast-renders-gpu = GPUで描画する
    .body = 画面はGPUが描画します。GitCometは、スクロールに合わせて履歴一覧の見えている行だけを描画します。

# Git GUIs on Linux page, Why section: a card, its title and its text.
# origin: ai
linux-why-fast-streams = ストリーミングする
    .body = 履歴はページごとに読み込まれ、走査が続いている間も表示されるため、リポジトリ全体を読み終える前からウィンドウを使えます。

# Git GUIs on Linux page, FAQ section: the section heading.
# origin: ai
linux-faq-title = Linux向けGit GUIに関する質問

# Git GUIs on Linux page: the section heading.
# origin: ai
linux-try-title = apt、RPM、AUR、GURU、Nix、Homebrew、AppImage。

# Git GUIs on Linux page: text.
# origin: ai
linux-try-x86-64-arm64-under = x86-64とARM64、WaylandとX11に対応。

# Git GUIs on Linux page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
linux-question-which-git-gui-clients = 実際にLinuxで動くGit GUIクライアントはどれですか？
    .answer = 多くのまとめ記事が紹介するよりもたくさんあります。ここで計測した10のクライアントにはすべてLinux版があります。GitComet、GitFiend、SourceGit、SmartGit、GitKraken、Megit、Gittyup、gitg、ungit、guitarです。SourcetreeとForkにはLinux版がありません。

# Git GUIs on Linux page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
linux-question-which-git-guis-opened = Linuxでの比較で、Chromiumを最も速く開いたGit GUIはどれですか？
    .answer = 2026年4月のLinuxでのテストでは、GitComet v0.1.6とGitFiend v0.45.3が、どちらも約1秒でChromiumのリポジトリを開きました。SourceGitは約3.5秒でした。SmartGit、GitKraken、Megit、Gittyupは18秒以上かかり、gitg、ungit、guitarは完了しませんでした。

# Git GUIs on Linux page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
linux-question-how-do-i-install = LinuxにGit GUIをインストールするにはどうすればよいですか？
    .answer = GitCometは、DebianとUbuntuのapt、ArchのAUR、Gentoo GURU、Nixpkgs、Homebrewのパッケージのほか、AppImage、.deb、Fedora RPMとして、x86-64とARM64の両方で提供しています。Waylandで動作し、必要に応じて自動的にX11に切り替わります。WSLgでも動作します。

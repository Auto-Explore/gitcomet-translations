---
title: "クラッシュレポート"
description: "クラッシュログの場所と、調査に必要な情報を添えてクラッシュを報告する方法です。"
section: Troubleshooting
sectionTitle: "トラブルシューティング"
sectionOrder: 7
order: 2
origin: ai
---

## クラッシュログ

GitCometは、Rustのパニック、実行時エラー、予期せず終了したセッションの復旧情報を記録します。ログの保存場所は次のとおりです。

- Linux：`$XDG_STATE_HOME/gitcomet/crashes/`（代わりの場所：`~/.local/state/gitcomet/crashes/`）
- macOS：`~/Library/Logs/gitcomet/crashes/`
- Windows：`%LOCALAPPDATA%\gitcomet\crashes\`（代わりの場所：`%APPDATA%\gitcomet\crashes\`）

| ファイル | 内容 |
| --- | --- |
| `panic-*.log` | Rustのパニックの詳細とバックトレース。Difftasticの内部で起きたパニックはログに書かれず、そのファイルは行単位の差分で表示されます。 |
| `session-in-progress-<pid>.log` | プロセスごとのセッションマーカー。ネイティブコードの異常終了、プロセスの強制終了、UIの予期しない終了の後に残ることがあります。 |
| `last-runtime-error-<pid>.log` | 最後に記録された実行時エラー。呼び出し箇所と、あればメッセージも含みます。 |
| `pending-startup-report.log` | 次回起動時の通知のために保存された、復旧済みのクラッシュ情報。 |

セッションマーカーは、まだ実行中のGitCometのものである場合があります。復旧処理では、それらをクラッシュとして扱わず、無視します。

正常に終わらなかったセッションだけでは、スタックも原因も記録されません。Linuxでは、X11またはWaylandのイベントループが返したエラーをレポートで特定できます。Rustのパニックでは、パニックが起きた時点のスタックを確認できます。

## クラッシュの報告

1. GitCometをもう一度起動してください。次にUIが起動したとき、復旧したレポートが表示されます。ターミナルから起動した場合は、入力済みのissueのURLとログのパスもターミナルに表示されます。LinuxとmacOSでは`gitcomet --foreground`を使うと、ターミナルがGitCometにつながったままになり、セッション全体の出力を確認できます。
2. レポートを開き、入力済みの[GitHubのissue](https://github.com/Auto-Explore/GitComet/issues)を確認してください。アプリのバージョン、プラットフォーム、わかっている障害の詳細、記録されたバックトレースが含まれます。GitComet Proでは、代わりに専用の[サポートへのお問い合わせフォーム](/gitcomet-pro/privacy-and-support/)が開きます。
3. クラッシュに至った手順と、そのとき行っていた操作を書き加えてください。インストール方法と、大きな差分や進行中のmergeなど、関係するリポジトリの特徴も書いてください。
4. issueを送信する前に、パスなどの機密情報が含まれていないかを確認し、必要に応じて関連するログを添付してください。

無料版では、GitHubのissueを開いた後も、閉じるまで通知が残ります。Proでは、送信に成功すると、確認したインシデントは対応済みになります。その後の起動が失敗した場合、未送信のレポートは保持されます。

通知が表示される前にアプリが終了してしまう場合は、ログのディレクトリを直接開き、同じ情報を書いたissueを手動で作成してください。

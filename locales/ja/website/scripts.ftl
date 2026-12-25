# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = メニューを開く
    .close = メニューを閉じる

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = ライトテーマに切り替え
    .dark = ダークテーマに切り替え

# Home page, Community goal section: the heading while the goal is open and once it is reached, and a badge close to the goal and once it is reached.
# $goal: how many GitHub stars we hope for, such as 1,000.
# origin: ai
script-stars =
    .open = GitHubのスター{ $goal }個まで、応援をお願いします
    .reached = スター{ $goal }個を突破しました。ありがとうございます！
    .almost = あと少しです！
    .complete = 達成しました！

# Newsletter form: what the form answers.
# origin: ai
script-newsletter =
    .invalid = 登録するには、有効なメールアドレスを入力してください。
    .failed = 現在送信できません。もう一度お試しください。
    .subscribed = 登録が完了しました。GitCometをフォローしていただきありがとうございます！

# Newsletter form: what it answers to a comment.
# origin: ai
script-comment =
    .empty = コメントまたは質問を入力してから送信してください。
    .sending = 送信中…
    .sent = ご意見をお寄せいただきありがとうございます。
    .failed = 現在ご意見を送信できません。もう一度お試しください。

# Installation section on phones: the button that shows and hides the installers.
# origin: ai
script-installers =
    .show = デスクトップ版のインストーラーを表示
    .hide = デスクトップ版のインストーラーを隠す

# Installation section on phones: the button that copies the link to the download page, and what it says afterwards.
# origin: ai
script-link =
    .copy = ダウンロードリンクをコピー
    .copied = リンクをコピーしました
    .failed = gitcomet.dev/download/ を手動でコピーしてください

# The button that closes a large video, for screen readers.
# origin: ai
script-video-close = 動画を閉じる

# A screenshot: the button that shows it larger, the large view and the button that closes it. Mostly for screen readers.
# $image: what the screenshot shows.
# origin: ai
script-image =
    .expand = 原寸に拡大: { $image }
    .hint = クリックして拡大
    .expanded = 拡大したスクリーンショット
    .expanded-image = 拡大したスクリーンショット: { $image }
    .close = 画像を閉じる

# A row of pictures: its buttons and what screen readers say when the picture changes.
# $number: the number of a picture, such as 2.
# $count: how many pictures there are.
# $label: the name of a picture.
# origin: ai
script-pictures =
    .label = 画像{ $number }
    .previous = 前の画像
    .next = 次の画像
    .show = { $label }を表示
    .position = { $count }枚中{ $number }枚目: { $label }

# The Copy button beside a block of commands, after it was used.
# $what: what it copies, such as “Homebrew install command”.
# origin: ai
script-copy =
    .copied = コピーしました
    .copied-what = { $what }をコピーしました
    .retry = 再試行
    .failed-what = { $what }をコピーできませんでした

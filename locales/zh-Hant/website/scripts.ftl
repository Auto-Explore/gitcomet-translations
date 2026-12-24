# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = 開啟選單
    .close = 關閉選單

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = 切換到淺色主題
    .dark = 切換到深色主題

# Home page, Community goal section: the heading while the goal is open and once it is reached, and a badge close to the goal and once it is reached.
# $goal: how many GitHub stars we hope for, such as 1,000.
# origin: ai
script-stars =
    .open = 幫助我們在 GitHub 上達到 { $goal } 顆星
    .reached = 已超過 { $goal } 顆星，還在增加中。謝謝你！
    .almost = 就快到了！
    .complete = 我們做到了！

# Newsletter form: what the form answers.
# origin: ai
script-newsletter =
    .invalid = 請輸入有效的電子郵件地址以訂閱。
    .failed = 目前無法送出，請再試一次。
    .subscribed = 訂閱成功。感謝你關注 GitComet！

# Newsletter form: what it answers to a comment.
# origin: ai
script-comment =
    .empty = 請先輸入意見或問題再送出。
    .sending = 傳送中…
    .sent = 感謝你的回饋。
    .failed = 目前無法送出回饋，請再試一次。

# Installation section on phones: the button that shows and hides the installers.
# origin: ai
script-installers =
    .show = 顯示桌面版安裝程式
    .hide = 隱藏桌面版安裝程式

# Installation section on phones: the button that copies the link to the download page, and what it says afterwards.
# origin: ai
script-link =
    .copy = 複製下載連結
    .copied = 已複製連結
    .failed = 請手動複製 gitcomet.dev/download/

# The button that closes a large video, for screen readers.
# origin: ai
script-video-close = 關閉影片

# A screenshot: the button that shows it larger, the large view and the button that closes it. Mostly for screen readers.
# $image: what the screenshot shows.
# origin: ai
script-image =
    .expand = 放大到完整尺寸：{ $image }
    .hint = 按一下放大
    .expanded = 放大的螢幕截圖
    .expanded-image = 放大的螢幕截圖：{ $image }
    .close = 關閉圖片

# A row of pictures: its buttons and what screen readers say when the picture changes.
# $number: the number of a picture, such as 2.
# $count: how many pictures there are.
# $label: the name of a picture.
# origin: ai
script-pictures =
    .label = 圖片 { $number }
    .previous = 上一張圖片
    .next = 下一張圖片
    .show = 顯示 { $label }
    .position = 第 { $number } 張，共 { $count } 張：{ $label }

# The Copy button beside a block of commands, after it was used.
# $what: what it copies, such as “Homebrew install command”.
# origin: ai
script-copy =
    .copied = 已複製
    .copied-what = 已複製 { $what }
    .retry = 重試
    .failed-what = 無法複製 { $what }

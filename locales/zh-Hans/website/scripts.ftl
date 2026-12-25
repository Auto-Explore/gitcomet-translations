# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = 打开菜单
    .close = 关闭菜单

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = 切换到浅色主题
    .dark = 切换到深色主题

# Home page, Community goal section: the heading while the goal is open and once it is reached, and a badge close to the goal and once it is reached.
# $goal: how many GitHub stars we hope for, such as 1,000.
# origin: ai
script-stars =
    .open = 帮助我们在 GitHub 上达到 { $goal } 颗星
    .reached = 已超过 { $goal } 颗星，还在增长。谢谢你！
    .almost = 就快到了！
    .complete = 我们做到了！

# Newsletter form: what the form answers.
# origin: ai
script-newsletter =
    .invalid = 请输入有效的电子邮箱地址以订阅。
    .failed = 暂时无法提交，请重试。
    .subscribed = 订阅成功。感谢关注 GitComet！

# Newsletter form: what it answers to a comment.
# origin: ai
script-comment =
    .empty = 请先输入评论或问题再发送。
    .sending = 正在发送…
    .sent = 感谢你的反馈。
    .failed = 暂时无法发送反馈，请重试。

# Installation section on phones: the button that shows and hides the installers.
# origin: ai
script-installers =
    .show = 显示桌面版安装程序
    .hide = 隐藏桌面版安装程序

# Installation section on phones: the button that copies the link to the download page, and what it says afterwards.
# origin: ai
script-link =
    .copy = 复制下载链接
    .copied = 链接已复制
    .failed = 请手动复制 gitcomet.dev/download/

# The button that closes a large video, for screen readers.
# origin: ai
script-video-close = 关闭视频

# A screenshot: the button that shows it larger, the large view and the button that closes it. Mostly for screen readers.
# $image: what the screenshot shows.
# origin: ai
script-image =
    .expand = 放大到完整尺寸：{ $image }
    .hint = 点击放大
    .expanded = 放大的截图
    .expanded-image = 放大的截图：{ $image }
    .close = 关闭图片

# A row of pictures: its buttons and what screen readers say when the picture changes.
# $number: the number of a picture, such as 2.
# $count: how many pictures there are.
# $label: the name of a picture.
# origin: ai
script-pictures =
    .label = 图片 { $number }
    .previous = 上一张图片
    .next = 下一张图片
    .show = 显示 { $label }
    .position = 第 { $number } 张，共 { $count } 张：{ $label }

# The Copy button beside a block of commands, after it was used.
# $what: what it copies, such as “Homebrew install command”.
# origin: ai
script-copy =
    .copied = 已复制
    .copied-what = 已复制 { $what }
    .retry = 重试
    .failed-what = 无法复制 { $what }

# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = Открыть меню
    .close = Закрыть меню

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = Включить светлую тему
    .dark = Включить тёмную тему

# Home page, Community goal section: the heading while the goal is open and once it is reached, and a badge close to the goal and once it is reached.
# $goal: how many GitHub stars we hope for, such as 1,000.
# origin: ai
script-stars =
    .open = Помогите нам собрать { $goal } звёзд на GitHub
    .reached = Уже больше { $goal } звёзд. Спасибо!
    .almost = Почти получилось!
    .complete = У нас получилось!

# Newsletter form: what the form answers.
# origin: ai
script-newsletter =
    .invalid = Чтобы подписаться, введите действительный адрес электронной почты.
    .failed = Сейчас не удалось отправить. Попробуйте ещё раз.
    .subscribed = Вы подписались. Спасибо, что следите за GitComet!

# Newsletter form: what it answers to a comment.
# origin: ai
script-comment =
    .empty = Прежде чем отправить, введите комментарий или вопрос.
    .sending = Отправка…
    .sent = Спасибо за отзыв.
    .failed = Сейчас не удалось отправить отзыв. Попробуйте ещё раз.

# Installation section on phones: the button that shows and hides the installers.
# origin: ai
script-installers =
    .show = Показать установщики для компьютера
    .hide = Скрыть установщики для компьютера

# Installation section on phones: the button that copies the link to the download page, and what it says afterwards.
# origin: ai
script-link =
    .copy = Скопировать ссылку для скачивания
    .copied = Ссылка скопирована
    .failed = Скопируйте gitcomet.dev/download/ вручную

# The button that closes a large video, for screen readers.
# origin: ai
script-video-close = Закрыть видео

# A screenshot: the button that shows it larger, the large view and the button that closes it. Mostly for screen readers.
# $image: what the screenshot shows.
# origin: ai
script-image =
    .expand = Открыть в полном размере: { $image }
    .hint = Нажмите, чтобы увеличить
    .expanded = Увеличенный снимок экрана
    .expanded-image = Увеличенный снимок экрана: { $image }
    .close = Закрыть изображение

# A row of pictures: its buttons and what screen readers say when the picture changes.
# $number: the number of a picture, such as 2.
# $count: how many pictures there are.
# $label: the name of a picture.
# origin: ai
script-pictures =
    .label = Изображение { $number }
    .previous = Предыдущее изображение
    .next = Следующее изображение
    .show = Показать: { $label }
    .position = { $number } из { $count }: { $label }

# The Copy button beside a block of commands, after it was used.
# $what: what it copies, such as “Homebrew install command”.
# origin: ai
script-copy =
    .copied = Скопировано
    .copied-what = Скопировано: { $what }
    .retry = Повторить
    .failed-what = Не удалось скопировать: { $what }

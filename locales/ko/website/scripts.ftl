# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = 메뉴 열기
    .close = 메뉴 닫기

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = 밝은 테마로 전환
    .dark = 어두운 테마로 전환

# Home page, Community goal section: the heading while the goal is open and once it is reached, and a badge close to the goal and once it is reached.
# $goal: how many GitHub stars we hope for, such as 1,000.
# origin: ai
script-stars =
    .open = GitHub 별 { $goal }개 달성을 도와주십시오
    .reached = 별 { $goal }개를 넘어 계속 늘고 있습니다. 감사합니다!
    .almost = 거의 다 왔습니다!
    .complete = 해냈습니다!

# Newsletter form: what the form answers.
# origin: ai
script-newsletter =
    .invalid = 구독하려면 올바른 이메일 주소를 입력하십시오.
    .failed = 지금은 제출할 수 없습니다. 다시 시도하십시오.
    .subscribed = 구독했습니다. GitComet에 관심을 가져 주셔서 감사합니다!

# Newsletter form: what it answers to a comment.
# origin: ai
script-comment =
    .empty = 의견이나 질문을 입력한 후 보내십시오.
    .sending = 보내는 중…
    .sent = 의견을 보내 주셔서 감사합니다.
    .failed = 지금은 피드백을 보낼 수 없습니다. 다시 시도하십시오.

# Installation section on phones: the button that shows and hides the installers.
# origin: ai
script-installers =
    .show = 데스크톱 설치 프로그램 표시
    .hide = 데스크톱 설치 프로그램 숨기기

# Installation section on phones: the button that copies the link to the download page, and what it says afterwards.
# origin: ai
script-link =
    .copy = 다운로드 링크 복사
    .copied = 링크를 복사했습니다
    .failed = gitcomet.dev/download/ 주소를 직접 복사하십시오

# The button that closes a large video, for screen readers.
# origin: ai
script-video-close = 동영상 닫기

# A screenshot: the button that shows it larger, the large view and the button that closes it. Mostly for screen readers.
# $image: what the screenshot shows.
# origin: ai
script-image =
    .expand = 전체 크기로 확대: { $image }
    .hint = 클릭하여 확대
    .expanded = 확대한 스크린샷
    .expanded-image = 확대한 스크린샷: { $image }
    .close = 이미지 닫기

# A row of pictures: its buttons and what screen readers say when the picture changes.
# $number: the number of a picture, such as 2.
# $count: how many pictures there are.
# $label: the name of a picture.
# origin: ai
script-pictures =
    .label = 이미지 { $number }
    .previous = 이전 이미지
    .next = 다음 이미지
    .show = { $label } 표시
    .position = { $count }개 중 { $number }번째: { $label }

# The Copy button beside a block of commands, after it was used.
# $what: what it copies, such as “Homebrew install command”.
# origin: ai
script-copy =
    .copied = 복사됨
    .copied-what = 복사됨: { $what }
    .retry = 다시 시도
    .failed-what = 복사하지 못함: { $what }

# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = 탐색 메뉴 열기
    .close = 탐색 메뉴 닫기

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = 밝은 모드로 전환
    .dark = 어두운 모드로 전환

# The search window while it loads, before anything is typed, and when it does not work.
# origin: ai
script-search =
    .loading = 문서 색인을 불러오는 중…
    .browse = 문서 둘러보기
    .nothing-yet = 아직 사용할 수 있는 문서 페이지가 없습니다.
    .failed = 지금은 검색을 사용할 수 없습니다.
    .section = 문서

# How many pages the search found. `.one` is for a single result and `.many` for more; when the word changes with the number in other ways, write it so that it does not, for example "Results: 3".
# $count: a number, such as 3.
# $query: what the reader typed.
# origin: ai
script-search-results =
    .none = “{ $query }”에 대한 결과가 없습니다.
    .one = “{ $query }” 검색 결과 { $count }건
    .many = “{ $query }” 검색 결과 { $count }건

# The link beside a heading, for screen readers.
# $heading: the heading.
# origin: ai
script-heading-link = { $heading } 링크

# The button that copies a code example, and what it says afterwards.
# origin: ai
script-copy = 복사
    .label = 코드 복사
    .copied = 복사됨
    .failed = 복사할 수 없습니다. 코드를 선택해 복사하십시오.

# A code example, for screen readers.
# $language: the name of its language, such as bash.
# origin: ai
script-code = { $language } 코드

# A wide table, for screen readers.
# $number: its place among the tables of the page, such as 2.
# origin: ai
script-table = 표 { $number }, 가로로 스크롤하면 열을 더 볼 수 있음

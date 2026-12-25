# KDiff3 comparison: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-kdiff3-page = git mergetool로 쓸 수 있는 KDiff3 대체 도구 | GitComet
    .description = GitComet은 KDiff3의 명령줄 인수를 그대로 받아들이므로, 스크립트나 Git 설정을 바꾸지 않고 git mergetool과 difftool로 대체할 수 있습니다.
    .og-title = GitComet과 KDiff3 비교
    .og-description = 수동 줄 맞춤, 3방향 병합, 해결 지원을 제공하며, KDiff3와 호환되는 인수를 쓰므로 기존 설정이 그대로 동작합니다.
    .breadcrumb = GitComet과 KDiff3

# KDiff3 comparison: the small label above the heading.
# origin: ai
compare-kdiff3-kicker = 비교

# KDiff3 comparison: the page heading.
# origin: ai
compare-kdiff3-heading = GitComet과 KDiff3 비교

# KDiff3 comparison: the introduction under the heading.
# origin: ai
compare-kdiff3-intro = KDiff3는 20년 동안 믿을 수 있는 3방향 병합 도구였고, 수동 줄 맞춤은 지금도 다른 도구에 없는 기능입니다. GitComet은 그 기능을 유지하고, KDiff3의 인수를 그대로 받아들이며, 뻔한 충돌은 미리 해결해 둡니다.

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-swap = 바꿔 사용하기

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-how-resolution-works = 충돌 해결 방식

# KDiff3 comparison, Swap section: the small label above the section heading.
# origin: ai
compare-kdiff3-swap-kicker = 교체

# KDiff3 comparison, Swap section: the section heading.
# origin: ai
compare-kdiff3-swap-title = 다른 것은 바꿀 필요 없음

# KDiff3 comparison, Swap section: the introduction.
# origin: ai
compare-kdiff3-swap-lead = GitComet은 KDiff3와 Meld의 호출 형식을 받아들입니다. 레이블 플래그 <code>--L1</code>, <code>--L2</code>, <code>--L3</code>, 출력 플래그 <code>-o</code>와 <code>--output</code>, 위치로 지정하는 경로를 모두 지원합니다. KDiff3를 호출하는 스크립트와 Git 설정은 실제 프로그램이 GitComet으로 바뀌어도 그대로 동작합니다.

# KDiff3 comparison, Swap section: the title above a block of commands, and what its Copy button copies.
# origin: ai
compare-kdiff3-swap-register-git = Git에 등록
    .copy = mergetool 설정 명령

# KDiff3 comparison, Swap section: a note.
# origin: ai
compare-kdiff3-swap-note = 화면 없는 항목과 그래픽 항목을 모두 기록하고 <code>guiDefault</code>를 <code>auto</code>로 설정하므로, Git은 디스플레이가 있으면 창을 열고 없으면 알고리즘으로 처리합니다. 여러 번 실행해도 결과가 같고, 바꾸는 값은 모두 백업하며, <code>gitcomet uninstall</code>로 이전 설정을 되돌릴 수 있습니다.

# KDiff3 comparison, Kept section: the small label above the section heading.
# origin: ai
compare-kdiff3-kept-kicker = 그대로 유지

# KDiff3 comparison, Kept section: the section heading.
# origin: ai
compare-kdiff3-kept-title = KDiff3에서 이어받은 것

# KDiff3 comparison, Kept section: a link.
# origin: ai
compare-kdiff3-kept-watch-gitcomet-resolve-merge = GitComet이 병합을 해결하는 과정을 글로 된 설명과 함께 확인하십시오.

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-manual-line-alignment = 수동 줄 맞춤
    .body = <kbd>Ctrl</kbd>+<kbd>Y</kbd>는 선택한 줄을 맞춥니다. 자동 정렬이 큰 이동을 잘못 읽었을 때 사용합니다. <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd>는 정렬을 지웁니다. KDiff3의 수동 diff 정렬 기능이며, 사람들이 아직도 KDiff3를 찾는 이유이기도 합니다.

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-three-columns-overview = 세 개의 열과 개요
    .body = 기준, 로컬, 리모트가 나란히 놓이고, 가장자리의 개요 열에서 해결되지 않은 작업의 위치를 볼 수 있습니다. KDiff3가 확립한 배치입니다.

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-split-join-conflicts = 충돌 나누기와 합치기
    .body = 관련 없는 수정이 함께 묶였다면 충돌 하나를 둘로 나누고, 함께 결정해야 하는 이웃한 충돌은 합치십시오.

# KDiff3 comparison, Added section: the small label above the section heading.
# origin: ai
compare-kdiff3-added-kicker = 추가

# KDiff3 comparison, Added section: the section heading.
# origin: ai
compare-kdiff3-added-title = 달라진 점

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-starts-partly-done = 일부가 끝난 상태로 시작
    .body = 양쪽이 같은 경우, 한쪽만 바뀐 경우, 공백만 다른 경우는 파일을 열 때 해결됩니다. 큰 충돌을 줄 단위 조각으로 나누어 깔끔하게 병합되게 할 수도 있습니다. 나머지는 모두 직접 결정하도록 남겨 둡니다.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-syntax-highlighting = 구문 강조
    .body = 프로그래밍, 설정, 마크업 언어를 지원하며, 세 개의 원본 열과 편집할 수 있는 해결 결과 모두에 적용됩니다.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-undo-across-session = 세션 전체의 실행 취소
    .body = 지금 있는 입력란만이 아니라 해결 작업 전체에 실행 취소와 다시 실행 기록이 있습니다.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-not-just-text-conflicts = 텍스트 충돌만이 아닌 지원
    .body = 바이너리 충돌, 유지할지 삭제할지 정하는 충돌, 공통 조상이 없는 add/add 충돌에는 각각 그 결정에 맞춘 화면이 있습니다.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-full-git-client-behind = 뒤에는 완전한 Git 클라이언트
    .body = 원한다면 히스토리, 스테이징, 리베이스, blame까지 갖춘 완전한 Git GUI로도 쓸 수 있습니다. <a href="/features/">할 수 있는 다른 일 보기</a>.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-tested-against-libgit2 = libgit2 사례로 테스트
    .body = 병합 엔진은 서로 다른 병합 사례 212개로 테스트하며, 그 대부분은 libgit2의 테스트 모음에서 옮겨 온 것입니다. 또한 변경할 때마다 Git의 병합 테스트 모음과 결과가 같은지 확인합니다.

# KDiff3 comparison, Added section: a note.
# origin: ai
compare-kdiff3-added-note = KDiff3는 여전히 자유 소프트웨어이고, 어디서나 패키지로 구할 수 있으며, 20년 동안 검증된 도구입니다. 잘 쓰고 있다면 서둘러 바꿀 이유는 없습니다.

# KDiff3 comparison, FAQ section: the section heading.
# origin: ai
compare-kdiff3-faq-title = KDiff3를 대체하는 것에 관한 질문

# KDiff3 comparison: the section heading.
# origin: ai
compare-kdiff3-try-title = Git에 연결하고 직접 확인해 보십시오.

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-try-gitcomet-uninstall-puts-everything = <code>gitcomet uninstall</code>을 실행하면 모든 것이 이전 상태 그대로 돌아갑니다.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-can-gitcomet-replace-kdiff3 = GitComet이 git mergetool로서 KDiff3를 대체할 수 있습니까?
    .answer = 예. gitcomet setup을 실행하면 그래픽 방식과 화면 없는 방식 모두로 mergetool과 difftool에 등록되고, 디스플레이가 있는지에 따라 둘 중 하나가 선택됩니다. 레이블 플래그 L1, L2, L3와 출력 플래그를 포함한 KDiff3의 호출 형식도 받아들이므로 기존 스크립트와 Git 설정이 바뀌지 않고 그대로 동작합니다.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-does-gitcomet-have-kdiff3 = GitComet에 KDiff3의 수동 정렬이 있습니까?
    .answer = 예. 서로 짝이 되는 줄을 선택하고 Ctrl-Y를 누르면 직접 맞출 수 있습니다. KDiff3가 제공하는 수동 diff 정렬과 같습니다. Ctrl-Shift-Y는 모든 수동 정렬을 지웁니다.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-what-does-gitcomet-add = GitComet에는 KDiff3와 비교해 무엇이 추가되었습니까?
    .answer = 모든 충돌을 보여 주는 대신 결과가 분명한 충돌은 파일을 열 때 해결합니다. 프로그래밍, 설정, 마크업 언어의 구문 강조, 편집할 수 있는 해결 결과 창, 해결 세션 전체의 실행 취소와 다시 실행도 있습니다.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-can-gitcomet-merge-without = 그래픽 세션 없이도 GitComet으로 병합할 수 있습니까?
    .answer = 예. gitcomet mergetool에 --auto 플래그를 붙이면 안전하게 해결할 수 있는 것을 해결하고, 파일이 깨끗하면 0으로, 충돌 표시가 남아 있으면 1로 종료합니다. 그래서 스크립트와 CI에서 사용할 수 있습니다.

# Merge tool page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
merge-tool-page = Git 병합 도구와 difftool | GitComet
    .description = 뻔한 충돌은 대신 해결해 주는 3방향 병합 도구입니다. git mergetool과 git difftool로 KDiff3와 Meld를 그대로 대체할 수 있습니다.
    .og-title = GitComet 병합 도구
    .og-description = 3방향 충돌 해결 지원, 수동 줄 맞춤, 그리고 CI에서 화면 없이도 실행되는 git mergetool과 difftool 대체 도구.
    .breadcrumb = 병합 도구

# Merge tool page: the page heading.
# origin: ai
merge-tool-heading = 직접 판단해야 하는 충돌을 위한 Git 병합 도구

# Merge tool page: the introduction under the heading.
# origin: ai
merge-tool-intro = 공백만 옮겨졌습니다. 한쪽만 바뀌고 다른 쪽은 그대로입니다. 같은 수정이 두 번 들어왔습니다. GitComet은 파일을 여는 순간 이런 충돌을 해결하고, 정말로 결정이 필요한 것만 남깁니다.

# Merge tool page: text.
# origin: ai
merge-tool-use-as-mergetool = mergetool로 사용하기

# Merge tool page: text.
# origin: ai
merge-tool-how-resolution-works = 충돌 해결 방식

# Merge tool page: a name for screen readers.
# origin: ai
merge-tool-shot-merge-conflict-demonstration-label = 병합 충돌 데모

# Merge tool page, Resolution section: the small label above the section heading.
# origin: ai
merge-tool-resolver-kicker = 충돌 해결

# Merge tool page, Resolution section: the section heading.
# origin: ai
merge-tool-resolver-title = 자동이 아닌 도움

# Merge tool page, Resolution section: the introduction.
# origin: ai
merge-tool-resolver-lead = 충돌이 있는 파일을 열면 GitComet은 몇 가지 규칙을 적용합니다. 각 규칙은 결과가 분명할 때만 동작하므로, 직접 해결했을 때와 같은 결과가 나옵니다.

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-identical-sides = 양쪽이 같음
    .body = 두 브랜치가 같은 변경을 했습니다. 고를 것이 없습니다.

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-only-one-side-changed = 한쪽만 바뀜
    .body = 한 브랜치는 공통 조상과 같고 다른 브랜치만 바뀌었습니다. 어느 쪽이든 그 변경이 답입니다.

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-split-into-smaller-chunks = 더 작은 조각으로 나누기
    .body = 큰 충돌을 줄 단위 조각으로 나누고, 더 이상 충돌하지 않는 조각은 병합합니다.

# Merge tool page, Resolution section: a note.
# origin: ai
merge-tool-resolver-note = 나머지는 모두 해결되지 않은 상태로 결정을 기다립니다.

# Merge tool page, Controls section: the small label above the section heading.
# origin: ai
merge-tool-controls-kicker = 조작

# Merge tool page, Controls section: the section heading.
# origin: ai
merge-tool-controls-title = 나머지는 직접 결정

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-three-columns-output = 세 개의 열과 결과
    .body = 기준, 로컬, 리모트를 나란히 보여 주고, 해결된 결과는 아래의 편집할 수 있는 창에 표시합니다. 행이 서로 맞춰져 있어 세 열에서 같은 줄을 비교할 수 있습니다. 2방향 보기로도 바로 전환할 수 있습니다.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-pick-side-both = 한쪽 또는 양쪽 선택
    .body = <kbd>A</kbd>, <kbd>B</kbd>, <kbd>C</kbd>, <kbd>D</kbd>로 기준, 내 쪽(ours), 상대 쪽(theirs) 또는 양쪽을 가져옵니다. 한 번의 선택을 남은 모든 충돌에 적용하거나, 세션 전용 실행 취소 기록으로 결정 하나만 되돌릴 수 있습니다.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-jump-what-unresolved = 해결되지 않은 곳으로 이동
    .body = <kbd>Shift</kbd>+<kbd>F2</kbd>와 <kbd>Shift</kbd>+<kbd>F3</kbd>은 이미 정리된 부분을 모두 건너뜁니다. 옆의 개요 열에서 남은 작업의 위치를 볼 수 있습니다.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-align-lines-by-hand = 직접 줄 맞추기
    .body = 자동 정렬이 큰 이동을 잘못 읽었다면 서로 짝이 되는 줄을 선택하고 <kbd>Ctrl</kbd>+<kbd>Y</kbd>를 누르십시오. KDiff3의 수동 diff 정렬과 같은 기능입니다. <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd>로 모든 정렬을 지웁니다.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-split-join-conflicts = 충돌 나누기와 합치기
    .body = 관련 없는 수정이 함께 묶였다면 충돌 하나를 둘로 나누고, 함께 결정해야 한다면 옆의 충돌과 합치십시오.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-not-just-text = 텍스트만이 아닌 지원
    .body = 바이너리 충돌, 유지할지 삭제할지 정하는 충돌, 공통 조상이 없는 add/add 충돌에는 빽빽한 표시 대신 그 결정에 맞춘 화면이 나옵니다.

# Merge tool page, Setup section: the small label above the section heading.
# origin: ai
merge-tool-setup-kicker = 설정

# Merge tool page, Setup section: the section heading.
# origin: ai
merge-tool-setup-title = KDiff3와 Meld를 그대로 대체

# Merge tool page, Setup section: the introduction.
# origin: ai
merge-tool-setup-lead = 명령 하나로 GitComet을 <code>git mergetool</code>과 <code>git difftool</code>에 모두 등록합니다. 화면 없는 항목과 그래픽 항목을 함께 기록하고 <code>guiDefault</code>를 <code>auto</code>로 설정하므로, Git은 디스플레이가 있으면 창을, 없으면 알고리즘을 사용합니다.

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-configure-git = Git 설정
    .copy = mergetool 설정 명령

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note = 현재 저장소만 설정하려면 <code>--local</code>을, 적용하지 않고 명령만 출력하려면 <code>--dry-run</code>을 추가하십시오. 설정은 여러 번 실행해도 결과가 같으며, 바꾸는 값은 모두 백업합니다.

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-undo = 되돌리기
    .copy = mergetool 제거 명령

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note-2 = 제거하면 이전 설정이 복원되고, 직접 바꾼 설정은 그대로 둡니다.

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-existing-scripts-keep-working = 기존 스크립트가 그대로 동작
    .body = GitComet은 KDiff3와 Meld의 인수 형식을 받아들입니다. 레이블 플래그 <code>--L1</code>, <code>--L2</code>, <code>--L3</code>, 출력 플래그 <code>-o</code>와 <code>--output</code>, 위치로 지정하는 경로를 모두 지원합니다.

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-works-without-display = 디스플레이 없이도 동작
    .body = <code>gitcomet mergetool --auto</code>는 안전하게 해결할 수 있는 것을 해결하고, 파일이 깨끗하면 0으로, 충돌 표시가 남으면 1로 종료합니다. 스크립트나 CI 작업에서 사용할 수 있습니다.

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-configurable-match-team = 팀에 맞춘 설정
    .body = 충돌 표시는 <code>merge</code>, <code>diff3</code>, <code>zdiff3</code> 형식 중에서, diff 알고리즘은 Myers와 histogram 중에서 고르고, 표시 길이도 정할 수 있습니다.

# Merge tool page, Correctness section: the small label above the section heading.
# origin: ai
merge-tool-correctness-kicker = 정확성

# Merge tool page, Correctness section: the section heading.
# origin: ai
merge-tool-correctness-title = 병합 도구는 정확해야 합니다

# Merge tool page, Correctness section: the introduction.
# origin: ai
merge-tool-correctness-lead = 해결을 돕는 기능은 믿을 수 있을 때만 의미가 있습니다. GitComet의 병합 엔진은 서로 다른 병합 사례 212개로 테스트하며, 그 대부분은 <a class="feature-inline-link" href="https://github.com/libgit2/libgit2" target="_blank" rel="noreferrer noopener">libgit2</a>의 병합 테스트 모음에서 옮겨 온 것입니다.

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-parity-git = Git과 같은 결과
    .body = 변경할 때마다 지속적 통합에서 GitComet의 병합 결과를 Git의 병합 테스트 모음과 대조합니다.

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-end-end-tool-tests = 도구 종단 간 테스트
    .body = 별도의 작업이 실제 <code>git mergetool</code>과 <code>git difftool</code> 호출로 GitComet을 실행합니다.

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-regression-corpus = 회귀 테스트 모음
    .body = 테스트 자료 전체를 모든 풀 리퀘스트에서 실행하므로, 어제 옳았던 해결 결과는 오늘도 옳습니다.

# Merge tool page, FAQ section: the section heading.
# origin: ai
merge-tool-faq-title = 병합 도구로 사용하는 것에 관한 질문

# Merge tool page: the section heading.
# origin: ai
merge-tool-try-title = mergetool로 설정해 보십시오.

# Merge tool page: text.
# origin: ai
merge-tool-try-then-find-out-next = 그러면 다음 충돌에서 굳이 볼 필요가 없었던 것이 얼마나 되는지 알 수 있습니다.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-i-use-gitcomet = GitComet을 git mergetool로 사용할 수 있습니까?
    .answer = 예. gitcomet setup을 실행하면 GitComet이 화면 없는 방식과 GUI 방식의 mergetool과 difftool로 모두 등록되고 guiDefault가 auto로 설정됩니다. Git은 디스플레이가 있으면 그래픽 버전을, 없으면 화면 없는 버전을 선택합니다. 이 명령은 여러 번 실행해도 결과가 같으며, gitcomet uninstall로 이전 설정을 복원할 수 있습니다.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-gitcomet-drop-replacement-kdiff3 = GitComet이 KDiff3나 Meld를 그대로 대체할 수 있습니까?
    .answer = 예. GitComet은 레이블 플래그 L1, L2, L3와 출력 플래그, 위치 인수를 포함한 KDiff3와 Meld의 호출 형식을 받아들이므로 기존 스크립트와 Git 설정이 그대로 동작합니다.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-does-merge-tool-resolve = 병합 도구가 충돌을 자동으로 해결합니까?
    .answer = 충돌이 있는 파일을 열면 GitComet은 신중한 규칙 몇 가지를 적용합니다. 양쪽이 같은 경우, 공통 조상과 비교해 한쪽만 바뀐 경우, 공백만 다른 경우입니다. 큰 충돌을 더 작은 줄 단위 조각으로 나누어 깔끔하게 병합되게 할 수도 있습니다. 확신할 수 없는 것은 직접 결정할 수 있도록 그대로 남겨 둡니다.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-gitcomet-merge-without = 그래픽 세션 없이도 GitComet으로 병합할 수 있습니까?
    .answer = 예. mergetool 명령에는 --auto 모드가 있어, 해결할 수 있는 것을 해결하고 파일이 완전히 해결되면 상태 0으로, 충돌 표시가 남아 있으면 1로 종료합니다. 그래서 스크립트와 CI에서 사용할 수 있습니다.

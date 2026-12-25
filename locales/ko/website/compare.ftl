# Comparison page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-page = GitComet과 다른 Git GUI 클라이언트 비교
    .description = GitComet을 GitHub Desktop, GitKraken, Sourcetree, KDiff3와 비교해 보십시오. Linux 벤치마크를 확인하고 Chromium 테스트를 직접 재현할 수 있습니다.
    .og-title = GitComet과 다른 Git 클라이언트
    .og-description = 지원하는 워크플로, 리뷰 도구, 대규모 Git 저장소에서 측정한 성능을 비교합니다.
    .breadcrumb = 비교

# Comparison page: the page heading.
# origin: ai
compare-heading = GitComet과 다른 Git 클라이언트를 나란히 비교

# Comparison page: the introduction under the heading.
# origin: ai
compare-intro = 데스크톱 플랫폼, Git 워크플로, 풀 리퀘스트 도구를 비교하십시오. Chromium으로 GitComet을 측정한 방법과 테스트를 재현하는 방법도 확인할 수 있습니다.

# Comparison page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-kicker = Chromium 벤치마크 · { $date }

# Comparison page: the section heading.
# origin: ai
compare-benchmark-title = GitComet이 Chromium을 여는 데 얼마나 걸립니까?

# Comparison page: the introduction.
# $version: a version, such as v0.3.4.
# $seconds: a measured time in seconds, such as 1.05.
# $count: how many runs were measured.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# origin: ai
compare-benchmark-lead = Linux에서 { $count }회 실행했을 때 GitComet { $version }에서 히스토리와 작업 폴더 상태를 불러오는 시간의 중앙값은 <strong>{ $seconds }초</strong>입니다. 저장소에는 커밋 { $commits }개와 추적 항목 { $files }개가 있습니다.

# Comparison page: a card, its title and its text.
# origin: ai
compare-benchmark-what-we-timed = 측정한 구간
    .body = GitComet 프로세스를 시작한 때부터 active_repo_ready 신호가 나올 때까지입니다. 저장소가 열리고, 상태와 히스토리의 첫 페이지가 준비되고, 포그라운드 작업이 끝난 시점입니다. 백그라운드 인덱싱은 계속될 수 있습니다.

# Comparison page: a card, its title and its text.
# $range: the shortest and longest time with its unit.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
compare-benchmark-what-we-measured = 측정한 내용
    .body = 실행 시간의 범위는 { $range }입니다. 준비 완료 시점의 상주 메모리 중앙값은 { $residentGiB } GiB입니다. 이 Linux RSS 값에는 상주 파일 매핑과 공유 페이지가 포함됩니다. 최대 메모리와 전용 메모리 값은 다를 수 있습니다.

# Comparison page: a card, its title and its text.
# $cpu: the name of a processor.
# $memoryGiB: a number, such as 125.7.
# $kernel: a version number.
# $git: a version number.
# origin: ai
compare-benchmark-test-machine = 테스트 컴퓨터
    .body = { $cpu }, 인식된 RAM { $memoryGiB } GiB, Linux { $kernel }, Git { $git }. 1600 × 1000 Xvfb 디스플레이를 사용했고, 실행할 때마다 새 GitComet 프로필을 사용했습니다.

# Comparison page: a note.
# origin: ai
compare-benchmark-note = 집계하지 않는 준비 실행을 한 번 한 뒤 다섯 번씩 실행하는 묶음을 두 차례 진행했습니다. 운영 체제의 파일 캐시는 채워진 상태로 유지했습니다. 재부팅 후 첫 실행, 다른 GPU, 변경이 많은 작업 폴더에서는 결과가 달라질 수 있습니다. <a class="feature-inline-link" href="/git-gui-for-large-repositories/">자신의 저장소를 평가하는 방법</a>을 참고하십시오.

# Comparison page: text.
# $count: how many runs were measured.
# origin: ai
compare-benchmark-repeat-benchmark-inspect-all = 벤치마크를 재현하고 { $count }회 전체 결과 보기

# Comparison page: text.
# $commit: the full id of a commit, in an address.
# $short: the first characters of that id.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-start-full-local-clone = <a href="https://chromium.googlesource.com/chromium/src/+/{ $commit }">{ $short } 시점의 Chromium</a> 전체 로컬 복제본을 준비하십시오. Linux에 GitComet { $version }, Git, Node.js, Xvfb를 설치합니다. <a href="/benchmarks/benchmark-chromium.mjs" download>benchmark-chromium.mjs</a>를 빈 작업 디렉터리에 다운로드합니다. 첫 번째 명령의 경로를 로컬 복제본의 경로로 바꾸십시오. 테스트용 체크아웃이 Git 객체를 공유하므로 그동안 복제본을 그대로 두십시오.

# Comparison page: text.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-run-last-command-twice = 마지막 명령을 두 번 실행하십시오. 스크립트는 업데이트 확인을 끈 상태로 정식 데스크톱 클라이언트를 시작하고 <a href="https://github.com/Auto-Explore/GitComet/blob/{ $version }/crates/gitcomet-ui-gpui/src/startup_probe.rs">시작 프로브</a>를 읽습니다. 활성 저장소가 준비되면 매번 종료합니다. 경과 시간 열 개의 중앙값과, 이와 별도로 RSS 값 열 개의 중앙값을 구합니다.

# Comparison page: a name for screen readers.
# origin: ai
compare-benchmark-chromium-launch-measurements-label = Chromium 실행 측정값

# Comparison page: the caption of a table of measurements.
# $version: a version, such as v0.3.4.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-caption = GitComet { $version }, { $date }

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-batch = 묶음

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-run = 실행

# Comparison page: a column heading.
# origin: ai
compare-benchmark-ready-ms = 준비(ms)

# Comparison page: a column heading. RSS is resident set size, a measure of memory.
# origin: ai
compare-benchmark-rss-kib = RSS(KiB)

# Comparison page: the small label above the section heading.
# $date: a year and month, such as 2026-04.
# origin: ai
compare-archive-kicker = 이전 기록 · { $date }

# Comparison page: the section heading.
# origin: ai
compare-archive-title = 이전에 진행한 Linux Git 클라이언트 열 개의 테스트

# Comparison page: the introduction.
# origin: ai
compare-archive-lead = 2026년 4월에 같은 Chromium 복제본에서 히스토리를 살펴볼 수 있게 되기까지 걸린 시간을 클라이언트마다 쟀습니다. GitComet과 GitFiend가 약 1초로 같았습니다. 클라이언트 세 개는 비정상 종료되었습니다. 이 측정은 위의 테스트와 버전, 종료 시점, 메모리 지표가 다릅니다.

# Comparison page, Side by side section: the small label above the section heading.
# origin: ai
compare-per-client-kicker = 나란히 비교

# Comparison page, Side by side section: the section heading.
# origin: ai
compare-per-client-title = 특정 클라이언트와 비교

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-github-desktop = GitComet과 GitHub Desktop
    .body = Linux, 부분 커밋, 풀 리퀘스트 체크아웃, 여러 호스팅 서비스에서의 리뷰에 어떤 앱을 쓸지 알아봅니다.

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-gitkraken = GitComet과 GitKraken
    .body = 가장 잘 알려진 크로스 플랫폼 Git GUI입니다. 속도, 라이선스, 무료 버전의 범위에서 어떻게 다른지 비교합니다.

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-sourcetree = GitComet과 Sourcetree
    .body = Atlassian의 오래된 무료 클라이언트이며, Linux 빌드가 나온 적이 없는 클라이언트이기도 합니다.

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-kdiff3 = GitComet과 KDiff3
    .body = 병합 도구만 비교합니다. GitComet은 KDiff3의 인수를 그대로 받아들이므로 스크립트를 바꾸지 않고 대체할 수 있습니다.

# Comparison page: the section heading.
# origin: ai
compare-try-title = 직접 테스트해 보십시오.

# Comparison page: text.
# origin: ai
compare-try-point-at-largest-repository = 가지고 있는 가장 큰 저장소로 시험해 보십시오. 의미 있는 벤치마크는 그것뿐입니다.

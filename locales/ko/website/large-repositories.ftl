# Large repositories page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
large-repositories-page = 대규모 저장소와 모노레포를 위한 Git GUI | GitComet
    .description = GitComet이 Chromium 히스토리를 불러오고, 커밋을 필터링하고, 큰 diff를 보여 주는 모습을 확인하십시오. 직접 사용하는 모노레포에서 시작 시간, 상태, 메모리를 비교해 보십시오.
    .breadcrumb = 대규모 저장소

# Large repositories page: the page heading.
# origin: ai
large-repositories-heading = 대규모 저장소와 모노레포를 위한 Git GUI

# Large repositories page: the introduction under the heading.
# origin: ai
large-repositories-intro = GitComet은 히스토리를 페이지 단위로 불러오므로 백그라운드 작업이 진행되는 동안에도 최신 커밋을 살펴볼 수 있습니다. 그래프를 브랜치, 작성자 또는 파일 하나로 필터링하고 필요한 변경 사항만 리뷰하십시오.

# Large repositories page: a button.
# origin: ai
large-repositories-watch-history-search = 히스토리 검색 동영상 보기

# Large repositories page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
large-repositories-chromium-kicker = Chromium · { $date }

# Large repositories page: the section heading.
# $seconds: a measured time in seconds, such as 1.05.
# origin: ai
large-repositories-chromium-title = Linux에서 히스토리와 상태 표시까지 { $seconds }초

# Large repositories page: the introduction.
# $version: a version, such as v0.3.4.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# $count: how many runs were measured.
# $seconds: a measured time in seconds, such as 1.05.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
large-repositories-chromium-lead = GitComet { $version }(으)로 커밋 { $commits }개와 추적 항목 { $files }개가 있는 Chromium 저장소를 열었습니다. 웜 캐시 상태로 { $count }회 실행한 중앙값은 { $seconds }초, 준비 완료 시점의 상주 메모리 중앙값은 { $residentGiB } GiB입니다. <a class="feature-inline-link" href="/compare/#benchmark">하드웨어, 원시 측정값, 벤치마크 스크립트 보기</a>.

# Large repositories page: the caption of a screenshot.
# origin: ai
large-repositories-chromium-filtering-commit-graph-caption = 예제 저장소에서 커밋 그래프를 작성자로 필터링한 모습.

# Large repositories page, On your machine section: the small label above the section heading.
# origin: ai
large-repositories-evaluate-kicker = 내 컴퓨터에서

# Large repositories page, On your machine section: the section heading.
# origin: ai
large-repositories-evaluate-title = 워크플로에서 시간이 걸리는 부분 시험하기

# Large repositories page, On your machine section: the introduction.
# origin: ai
large-repositories-evaluate-lead = 각 Git 클라이언트에서 같은 저장소와 브랜치를 사용하십시오. 변경 사항이 없는 작업 폴더로 시작한 다음, 평소의 로컬 변경 사항이 있는 상태로 반복하십시오. 첫 실행은 반복 실행과 따로 기록하십시오.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-find-older-commit = 오래된 커밋 찾기
    .body = 기억나는 변경 사항을 하나 고르고 제목이나 SHA 앞부분으로 검색하십시오. 그런 다음 <a href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history">히스토리를 파일로 필터링</a>해 그 변경의 작성자까지 따라가 보십시오.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-refresh-working-tree = 작업 폴더 새로 고침
    .body = 추적 중인 파일 하나를 편집하고 클라이언트로 돌아와 수정됨으로 표시되는 시점을 확인하십시오. 일반적인 빌드 후에도 반복해 생성된 파일과 추적하지 않는 경로도 시험에 포함하십시오.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-review-large-diff = 큰 diff 리뷰
    .body = 각 클라이언트에서 여러 파일을 바꾼 같은 커밋을 선택하십시오. 그중 가장 큰 텍스트 파일을 열고 파일을 오가며 <a href="/features/#review">diff 보기</a>를 비교하십시오. 히스토리의 첫 페이지가 빠르다고 해서 이 단계도 빠르다고 볼 수는 없습니다.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-separate-work-progress = 진행 중인 작업 분리
    .body = 리뷰할 두 번째 브랜치를 <a href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees">연결된 worktree</a>에서 여십시오. 끝나지 않은 편집은 첫 번째 작업 폴더에 그대로 남습니다.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-check-memory-over-time = 시간에 따른 메모리 확인
    .body = 히스토리가 처음 나타났을 때, 백그라운드 작업이 끝난 후, 큰 diff를 여러 개 연 후의 프로세스 메모리를 기록하십시오. 두 클라이언트에서 같은 메모리 지표를 사용하십시오.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-include-large-assets = 대용량 파일도 포함
    .body = 저장소에서 <a href="/features/#repository">Git LFS 또는 git-annex</a>를 사용한다면 어떤 파일이 이미 로컬에 있는지 확인하십시오. 첫 원격 전송 시간은 로컬 사본을 보는 시간과 따로 측정하십시오.

# Large repositories page, Questions section: the heading above the questions.
# origin: ai
large-repositories-questions-title = 대규모 Git 저장소에 관한 질문

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-gitcomet-need-entire = GitComet이 히스토리 전체를 불러와야 살펴보기 시작할 수 있습니까?
    .answer = 아니요. GitComet은 히스토리를 페이지 단위로 불러옵니다. 백그라운드 작업이 진행되는 동안 첫 페이지가 준비될 수 있습니다. 오래된 커밋을 찾거나 큰 diff를 여는 것은 별도의 작업입니다.

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-can-i-narrow-monorepo = 모노레포를 우리 팀의 변경 사항으로만 좁힐 수 있습니까?
    .answer = 히스토리를 브랜치, 작성자, 파일로 필터링하거나 제목 또는 SHA 앞부분으로 검색할 수 있습니다. 필터는 보기만 바꾸며 작업 폴더와 브랜치 히스토리는 그대로 둡니다.

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-free-client-support = 무료 클라이언트가 Git LFS와 git-annex를 지원합니까?
    .answer = 예. 해당 명령줄 도구를 설치하면 무료 클라이언트에서 Git LFS 다운로드, 잠금, 추적 기능이나 git-annex 전송과 special remote를 사용할 수 있습니다.

# The headings of the first columns.
# origin: ai
matrix-operation = 작업
    .area = 영역
    .release = GitComet Pro 릴리스

# Above a table with a selection of operations.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-selected = Pro { $release }의 주요 작업

# Above a table: the forge, the area, and the release of GitComet Pro.
# $forge: the name of a forge, such as GitHub.
# $area: an area, such as Pull requests.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-of-forge = { $forge } · Pro { $release }의 { $area }

# Above a table that compares releases of GitComet Pro.
# origin: ai
matrix-private = 승인된 비공개 풀 리퀘스트 열기

# In that table: a release of GitComet Pro and the day it came out.
# $release: a version number, such as 1.0.4.
# $date: a date, such as 10 November 2026.
# origin: ai
matrix-released = Pro { $release }, { $date } 릴리스

# A GitHub Enterprise Server (GHES) whose version GitComet could not find out.
# origin: ai
matrix-ghes-undetected = GHES 버전 감지 안 됨
    .heading = 버전이 감지되지 않은 GHES

# $product: the name of a forge, such as Gitea.
# $version: a version number, such as 1.26.
# origin: ai
matrix-requires = { $product } { $version } 이상이 필요합니다.

# In the list of versions: a heading.
# $release: a forge and its version, such as Gitea 1.26.
# origin: ai
matrix-and-later = { $release } 이상

# A condition after either of the two texts above.
# origin: ai
matrix-condition =
    .if-enabled = 프로젝트에서 merge trains를 사용하도록 설정해야 합니다.
    .licensed-feature = 프로젝트에 이 라이선스 기능이 있는지 GitLab이 확인해야 합니다.

# HTTP 405 is an error code. The text ends with a link.
# origin: ai
matrix-issue-threads = <strong>Gitea 1.23.0, 1.24.0, 1.25.0 · 리뷰 스레드.</strong> 스레드를 해결하거나 다시 열면 HTTP 405가 반환되고 상태가 바뀌지 않습니다. 관리자에게 Gitea 1.26 이상을 문의하십시오. 1.26.0과 1.27.1에서는 두 작업이 모두 동작했습니다.
    .link = Gitea 리뷰 경로

# HTTP 404 is an error code. Gitea Actions is a name. The text ends with a link.
# origin: ai
matrix-issue-runs = <strong>Gitea 1.27.1 · 워크플로 실행.</strong> GitComet에서 대기 중인 실행을 취소하거나 보류된 포크 실행을 승인하면 HTTP 404가 반환됩니다. 실행은 대기 중이거나 승인을 기다리는 상태로 남습니다. Gitea Actions에서 해당 실행을 열어 상태를 확인하십시오.
    .link = Gitea Actions 경로

# An area: signing in to a forge and choosing repositories.
# origin: ai
matrix-connection = 연결

# An area: a repository on the forge.
# origin: ai
matrix-repository = 저장소

# An area: Explore is GitComet Pro's view of pull requests and issues. The word is the name of that view.
# origin: ai
matrix-explore = Explore

# An area: issues in the issue tracker.
# origin: ai
matrix-issues = 이슈

# An area: labels and assignees of issues.
# origin: ai
matrix-issues-and-labels = 이슈와 레이블

# An area: a pull request as a whole.
# origin: ai
matrix-pull-requests = 풀 리퀘스트

# An area: the comments on a pull request.
# origin: ai
matrix-conversation = 대화

# An area: reviewing the changes of a pull request.
# origin: ai
matrix-review = 리뷰

# An area: a verdict is a reviewer's decision about a pull request.
# origin: ai
matrix-review-verdict = 리뷰 판정

# An area: tasks, suggested changes and attachments.
# origin: ai
matrix-review-tools = 리뷰 도구

# An area: merging a pull request and what happens to its branch.
# origin: ai
matrix-merge-and-history = 병합과 히스토리

# An area: a stack is a chain of pull requests where each one builds on the one below. PR means pull request.
# origin: ai
matrix-pr-stacks = PR 스택

# An area: CI means continuous integration: automatic builds and tests.
# origin: ai
matrix-ci-workflows = CI 워크플로

# An area: a run consists of jobs, and each job writes a log.
# origin: ai
matrix-ci-jobs-and-logs = CI 작업과 로그

# An area: what a person can do with a run.
# origin: ai
matrix-ci-run-actions = CI 실행 동작

# An operation in the area “Connection”.
# origin: ai
matrix-connect-with-a-token = 토큰으로 연결

# An operation in the area “Connection”.
# origin: ai
matrix-connect-using-browser-sign-in = 브라우저 로그인으로 연결

# An operation in the area “Connection”.
# origin: ai
matrix-discover-repositories-accessible-to-the-account = 계정으로 접근할 수 있는 저장소 찾기

# An operation in the area “Connection”. Approve: allow GitComet to work with the repository.
# origin: ai
matrix-approve-a-discovered-repository-on-this-device = 찾은 저장소를 이 기기에서 승인

# An operation in the area “Repository”.
# origin: ai
matrix-check-the-current-account-s-access-to-an-approved-repository = 승인된 저장소에 대한 현재 계정의 접근 권한 확인

# An operation in the area “Repository”.
# origin: ai
matrix-publish-a-new-repository = 새 저장소 게시

# An operation in the area “Repository”.
# origin: ai
matrix-read-issue-and-pull-request-templates = 이슈 및 풀 리퀘스트 템플릿 읽기

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-pull-requests-or-merge-requests = 풀 리퀘스트 또는 병합 요청 목록 보기와 열기

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-issues = 이슈 목록 보기와 열기

# An operation in the area “Explore”.
# origin: ai
matrix-search-pull-requests-and-supported-issue-lists = 풀 리퀘스트와 지원되는 이슈 목록 검색

# An operation in the area “Issues”.
# origin: ai
matrix-create-an-issue = 이슈 만들기

# An operation in the area “Issues”.
# origin: ai
matrix-edit-the-title-or-body-of-an-issue = 이슈의 제목 또는 본문 편집

# An operation in the area “Issues”.
# origin: ai
matrix-close-or-reopen-an-issue = 이슈 닫기 또는 다시 열기

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-repository-labels = 저장소 레이블 목록 보기

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-labels-on-an-issue-or-pull-request = 이슈 또는 풀 리퀘스트에 레이블 설정

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-eligible-issue-assignees = 지정할 수 있는 이슈 담당자 목록 보기

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-issue-assignees = 이슈 담당자 설정

# An operation in the area “Pull requests”.
# origin: ai
matrix-create-a-pull-request = 풀 리퀘스트 만들기

# An operation in the area “Pull requests”.
# origin: ai
matrix-edit-a-pull-request = 풀 리퀘스트 편집

# An operation in the area “Pull requests”.
# origin: ai
matrix-close-or-decline-a-pull-request = 풀 리퀘스트 닫기 또는 거절

# An operation in the area “Pull requests”.
# origin: ai
matrix-reopen-a-closed-or-declined-pull-request = 닫거나 거절한 풀 리퀘스트 다시 열기

# An operation in the area “Pull requests”.
# origin: ai
matrix-convert-a-pull-request-to-draft = 풀 리퀘스트를 초안으로 전환

# An operation in the area “Pull requests”.
# origin: ai
matrix-mark-a-draft-pull-request-ready-for-review = 초안 풀 리퀘스트를 리뷰 준비 완료로 표시

# An operation in the area “Pull requests”. Head: the newest commit of the pull request. Worktree: a second working folder of a Git repository.
# origin: ai
matrix-check-out-the-reviewed-head-into-a-worktree = 리뷰한 최신 커밋을 worktree에 체크아웃

# An operation in the area “Pull requests”. Either side: the old and the new version of a file.
# origin: ai
matrix-list-changed-files-and-read-either-side-of-a-change = 바뀐 파일 목록을 보고 변경의 어느 쪽이든 읽기

# An operation in the area “Pull requests”.
# origin: ai
matrix-list-commits-in-a-pull-request = 풀 리퀘스트의 커밋 목록 보기

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-a-single-commit-diff-from-the-forge = 호스팅 서비스에서 커밋 하나의 diff 읽기

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-commit-checks-or-policy-status-for-a-pull-request = 풀 리퀘스트의 커밋 검사 또는 정책 상태 읽기

# An operation in the area “Pull requests”. Check: the result of an automatic test on a commit.
# origin: ai
matrix-read-check-summaries-for-several-pull-requests = 여러 풀 리퀘스트의 검사 요약 읽기

# An operation in the area “Pull requests”. Annotation: a note that an automatic check leaves on a line of code.
# origin: ai
matrix-read-individual-check-annotations = 개별 검사 주석 읽기

# An operation in the area “Pull requests”. Job log: the output of an automatic test.
# origin: ai
matrix-open-a-verified-check-s-matching-job-log = 확인된 검사와 일치하는 작업 로그 열기

# An operation in the area “Conversation”.
# origin: ai
matrix-read-the-pull-request-conversation = 풀 리퀘스트 대화 읽기

# An operation in the area “Conversation”.
# origin: ai
matrix-post-a-comment = 의견 게시

# An operation in the area “Conversation”.
# origin: ai
matrix-edit-a-posted-comment = 게시한 의견 편집

# An operation in the area “Conversation”.
# origin: ai
matrix-delete-a-posted-comment = 게시한 의견 삭제

# An operation in the area “Conversation”.
# origin: ai
matrix-add-or-remove-a-reaction = 반응 추가 또는 제거

# An operation in the area “Conversation”.
# origin: ai
matrix-read-pull-request-activity = 풀 리퀘스트 활동 읽기

# An operation in the area “Conversation”. Subscription: whether the person gets notifications about it.
# origin: ai
matrix-read-or-change-a-pull-request-subscription = 풀 리퀘스트 알림 구독 확인 또는 변경

# An operation in the area “Review”.
# origin: ai
matrix-read-review-threads-and-their-comments = 리뷰 스레드와 의견 읽기

# An operation in the area “Review”.
# origin: ai
matrix-post-an-inline-review-comment = 줄에 다는 리뷰 의견 게시

# An operation in the area “Review”.
# origin: ai
matrix-reply-to-an-existing-review-thread = 기존 리뷰 스레드에 답글 달기

# An operation in the area “Review”.
# origin: ai
matrix-resolve-or-reopen-a-review-thread = 리뷰 스레드 해결 또는 다시 열기

# An operation in the area “Review”. Pending review: comments that only their author sees until the review is submitted.
# origin: ai
matrix-keep-a-pending-review-until-submission = 제출할 때까지 리뷰를 보류 상태로 유지

# An operation in the area “Review”.
# origin: ai
matrix-submit-an-existing-pending-review-on-the-forge = 호스팅 서비스에 있는 보류 중인 리뷰 제출

# An operation in the area “Review”.
# origin: ai
matrix-discard-an-existing-pending-review-on-the-forge = 호스팅 서비스에 있는 보류 중인 리뷰 삭제

# An operation in the area “Review”.
# origin: ai
matrix-append-a-comment-to-an-existing-pending-review-on-the-forge = 호스팅 서비스에 있는 보류 중인 리뷰에 의견 추가

# An operation in the area “Review”.
# origin: ai
matrix-read-or-submit-a-review = 리뷰 읽기 또는 제출

# An operation in the area “Review”.
# origin: ai
matrix-dismiss-a-submitted-review = 제출된 리뷰 무효화

# An operation in the area “Review”.
# origin: ai
matrix-mark-or-unmark-a-file-as-viewed = 파일을 확인함으로 표시 또는 해제

# An operation in the area “Review”.
# origin: ai
matrix-list-candidate-reviewers = 리뷰어 후보 목록 보기

# An operation in the area “Review”.
# origin: ai
matrix-request-or-remove-individual-reviewers = 개인 리뷰어 요청 또는 제거

# An operation in the area “Review”.
# origin: ai
matrix-look-up-teams-and-request-or-remove-team-reviewers = 팀을 찾아 팀 리뷰어 요청 또는 제거

# An operation in the area “Review verdict”.
# origin: ai
matrix-comment-without-a-verdict = 판정 없이 의견 남기기

# An operation in the area “Review verdict”. The verdict: the changes are good.
# origin: ai
matrix-approve = 승인

# An operation in the area “Review verdict”. The verdict: something has to change first.
# origin: ai
matrix-request-changes = 변경 요청

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-approval = 승인 철회

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-a-request-for-changes = 변경 요청 철회

# An operation in the area “Review verdict”. A verdict of Azure DevOps. Shown there as “Approve with suggestions”.
# origin: ai
matrix-approve-with-suggestions = 제안과 함께 승인

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the reviewer waits for the author. Shown there as “Wait for author”.
# origin: ai
matrix-vote-waiting-for-author = 작성자 대기로 투표

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the changes are refused.
# origin: ai
matrix-reject = 거부

# An operation in the area “Review verdict”. Take a verdict back, on Azure DevOps.
# origin: ai
matrix-clear-the-review-vote = 리뷰 투표 지우기

# An operation in the area “Review tools”.
# origin: ai
matrix-list-structured-review-tasks = 구조화된 리뷰 할 일 목록 보기

# An operation in the area “Review tools”.
# origin: ai
matrix-create-or-edit-a-review-task = 리뷰 할 일 만들기 또는 편집

# An operation in the area “Review tools”.
# origin: ai
matrix-resolve-or-reopen-a-review-task = 리뷰 할 일 해결 또는 다시 열기

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-review-task = 리뷰 할 일 삭제

# An operation in the area “Review tools”.
# origin: ai
matrix-read-suggested-changes = 제안된 변경 읽기

# An operation in the area “Review tools”.
# origin: ai
matrix-apply-a-suggested-change-to-the-pull-request = 제안된 변경을 풀 리퀘스트에 적용

# An operation in the area “Review tools”.
# origin: ai
matrix-list-pull-request-attachments = 풀 리퀘스트 첨부 파일 목록 보기

# An operation in the area “Review tools”.
# origin: ai
matrix-upload-a-file-for-a-pull-request = 풀 리퀘스트에 파일 업로드

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-pull-request-attachment = 풀 리퀘스트 첨부 파일 삭제

# An operation in the area “Merge and history”.
# origin: ai
matrix-merge-a-pull-request-with-a-merge-commit = 병합 커밋으로 풀 리퀘스트 병합

# An operation in the area “Merge and history”. Squash: combine all commits into one.
# origin: ai
matrix-squash-and-merge-a-pull-request = 풀 리퀘스트를 스쿼시해서 병합

# An operation in the area “Merge and history”.
# origin: ai
matrix-rebase-and-merge-a-pull-request = 풀 리퀘스트를 리베이스해서 병합

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-merging-the-base = 기준 브랜치를 병합해 PR 브랜치 업데이트

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-rebasing = 리베이스로 PR 브랜치 업데이트

# An operation in the area “Merge and history”.
# origin: ai
matrix-enable-or-disable-auto-merge-or-auto-complete = 자동 병합 또는 자동 완료 켜기 또는 끄기

# An operation in the area “Merge and history”.
# origin: ai
matrix-join-a-github-merge-queue = GitHub 병합 대기열에 들어가기

# An operation in the area “Merge and history”.
# origin: ai
matrix-leave-a-github-merge-queue = GitHub 병합 대기열에서 나가기

# An operation in the area “Merge and history”. Merge train: GitLab's queue of merge requests. MR means merge request.
# origin: ai
matrix-read-a-gitlab-merge-train-or-add-or-remove-an-mr = GitLab merge train 읽기 또는 MR 추가, 제거

# An operation in the area “Merge and history”.
# origin: ai
matrix-create-a-draft-revert-pull-request = 되돌리기 풀 리퀘스트를 초안으로 만들기

# An operation in the area “Merge and history”.
# origin: ai
matrix-delete-a-merged-pull-request-s-branch = 병합된 풀 리퀘스트의 브랜치 삭제

# An operation in the area “PR stacks”.
# origin: ai
matrix-discover-a-stack-of-prs-linked-by-their-branches = 브랜치로 이어진 PR 스택 찾기

# An operation in the area “PR stacks”.
# origin: ai
matrix-read-native-github-stack-metadata = GitHub 자체 스택 메타데이터 읽기

# An operation in the area “PR stacks”. Give a pull request in the stack another base branch.
# origin: ai
matrix-retarget-a-layer-in-a-stack = 스택의 한 층의 대상 브랜치 변경

# An operation in the area “PR stacks”.
# origin: ai
matrix-merge-the-bottom-pull-request-in-a-stack = 스택의 맨 아래 풀 리퀘스트 병합

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-workflows-or-pipeline-definitions = 워크플로 또는 파이프라인 정의 목록 보기

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-and-open-repository-runs-or-builds = 저장소의 실행 또는 빌드 목록 보기와 열기

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-runs-for-one-specific-workflow = 특정 워크플로의 실행 목록 보기

# An operation in the area “CI workflows”.
# origin: ai
matrix-read-inputs-at-the-selected-ref-and-start-a-workflow = 선택한 ref의 입력을 읽고 워크플로 시작

# An operation in the area “CI workflows”. workflow_dispatch is a name in GitHub's workflow files. Keep it as it is.
# origin: ai
matrix-maximum-github-workflow-dispatch-inputs = GitHub workflow_dispatch 입력의 최대 개수

# An operation in the area “CI workflows”.
# origin: ai
matrix-find-the-new-github-run-after-manual-dispatch = 수동 실행 후 새 GitHub 실행 찾기

# An operation in the area “CI workflows”. spec:inputs is a name in GitLab's pipeline files. Keep it as it is.
# origin: ai
matrix-start-a-gitlab-pipeline-that-declares-spec-inputs = spec:inputs를 선언한 GitLab 파이프라인 시작

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-the-jobs-or-steps-of-a-run = 실행의 작업 또는 단계 목록 보기

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-a-completed-job-log = 완료된 작업의 로그 읽기

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-the-log-while-a-job-is-running = 작업이 실행되는 동안 로그 읽기

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-and-download-run-artifacts = 실행 아티팩트 목록 보기와 다운로드

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-whole-existing-run = 기존 실행 전체 다시 실행

# An operation in the area “CI run actions”. Run again is a button in GitComet Pro.
# origin: ai
matrix-start-a-new-pipeline-at-the-same-commit-using-run-again = Run again으로 같은 커밋에서 새 파이프라인 시작

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-failed-jobs-of-a-run = 실행에서 실패한 작업 다시 실행

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-one-selected-job = 선택한 작업 하나 다시 실행

# An operation in the area “CI run actions”.
# origin: ai
matrix-cancel-a-run = 실행 취소

# An operation in the area “CI run actions”. Held: the run waits until a person allows it.
# origin: ai
matrix-approve-a-held-workflow-run-from-a-fork = 포크에서 온 보류된 워크플로 실행 승인

# In a cell: GitComet offers the action.
# origin: ai
matrix-yes = 예

# In a cell: GitComet tries the action, and the server decides whether it works.
# origin: ai
matrix-best-effort = 가능한 범위

# In a cell: the server has to offer version 7.1 of its programming interface, which is called REST.
# origin: ai
matrix-needs-rest-7-1 = REST 7.1 필요

# In a cell: signing in needs GitComet to be registered with the forge.
# origin: ai
matrix-registered-app = 등록된 앱

# In a cell: GitComet does not offer the action here.
# origin: ai
matrix-no = 아니요

# In a cell: works on the forge's own website, such as Gitea.com, and not on servers that people run themselves.
# origin: ai
matrix-hosted-only = 공식 호스팅만

# In a cell: the forge's server searches.
# origin: ai
matrix-server-search = 서버 검색

# In a cell: only what GitComet has already loaded is searched.
# origin: ai
matrix-loaded-rows = 불러온 행

# In a cell: one request for several pull requests. GraphQL is a name.
# origin: ai
matrix-batched-graphql = 일괄 GraphQL

# In a cell: one request for each pull request (PR). REST is a name.
# origin: ai
matrix-per-pr-rest = PR별 REST

# In a cell: the action does not work at the moment. The word leads to an explanation.
# origin: ai
matrix-known-issue = 알려진 문제

# In a cell: the forge itself keeps the review until it is submitted.
# origin: ai
matrix-native-review = 자체 리뷰

# In a cell: GitLab keeps each comment as a draft until it is published.
# origin: ai
matrix-draft-notes = 초안 메모

# In a cell: kept only on this device.
# origin: ai
matrix-local = 로컬

# In a cell: kept in step with the forge.
# origin: ai
matrix-synced = 동기화됨

# In a cell: needs a paid plan of GitLab.
# origin: ai
matrix-licensed-feature = 라이선스 기능

# In a cell: the file becomes an upload of the GitLab project.
# origin: ai
matrix-project-upload = 프로젝트 업로드

# In a cell: a part of GitComet can do it, but the action is not offered. An adapter is the part that talks to one forge.
# origin: ai
matrix-adapter-only = 어댑터만

# In a cell: works when the project has turned it on.
# origin: ai
matrix-if-enabled = 켜져 있는 경우

# In a cell: works for pipelines that are written in YAML files.
# origin: ai
matrix-yaml-only = YAML만

# In a cell: a number that GitComet assumes, because the server does not say.
# origin: ai
matrix-25-assumed = 25(추정값)

# In a cell: not applicable: the row is about another product.
# origin: ai
matrix-n-a = 해당 없음

# In a cell: the server answers with the number (ID) of the new run.
# origin: ai
matrix-run-id = 실행 ID

# In a cell: it depends on the server.
# origin: ai
matrix-server-dependent = 서버에 따라 다름

# In a cell: GitComet searches for the new run.
# origin: ai
matrix-run-lookup = 실행 조회

# In a cell: works for pipelines that ask for no input values.
# origin: ai
matrix-no-inputs = 입력 없음

# In a cell: GitComet opens the forge's website for this action.
# origin: ai
matrix-browser = 브라우저

# In a cell: the action is available.
# origin: ai
matrix-enabled = 사용 가능

# In a cell: Explore, a view of GitComet Pro, does not open.
# origin: ai
matrix-explore-unavailable = Explore 사용 불가

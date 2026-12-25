### The tables on the page “Forge support matrix”: what GitComet Pro can do with each forge.
### A forge is a website or server that hosts Git repositories, such as GitHub or GitLab.
### The English text of these messages is also the key in src/_data/forgeSupportMatrix.js.

## The tables.

# The headings of the first columns.
matrix-operation = Operation
    .area = Area
    .release = GitComet Pro release

# Above a table with a selection of operations.
# $release: a version of GitComet Pro, such as 1.0.5.
matrix-selected = Selected operations in Pro { $release }

# Above a table: the forge, the area, and the release of GitComet Pro.
# $forge: the name of a forge, such as GitHub.
# $area: an area, such as Pull requests.
# $release: a version of GitComet Pro, such as 1.0.5.
matrix-of-forge = { $forge } · { $area } in Pro { $release }

# Above a table that compares releases of GitComet Pro.
matrix-private = Open an approved private pull request

# In that table: a release of GitComet Pro and the day it came out.
# $release: a version number, such as 1.0.4.
# $date: a date, such as 10 November 2026.
matrix-released = Pro { $release }, released { $date }

# A GitHub Enterprise Server (GHES) whose version GitComet could not find out.
matrix-ghes-undetected = GHES undetected
    .heading = Undetected GHES

## From which version of a forge an action works.

# $product: the name of a forge, such as Gitea.
# $version: a version number, such as 1.26.
matrix-requires = Requires { $product } { $version } or later.

# In the list of versions: a heading.
# $release: a forge and its version, such as Gitea 1.26.
matrix-and-later = { $release } and later

# A condition after either of the two texts above.
matrix-condition =
    .if-enabled = The project must enable merge trains.
    .licensed-feature = GitLab must confirm that the project has the licensed feature.

## The two known issues.

# HTTP 405 is an error code. The text ends with a link.
matrix-issue-threads = <strong>Gitea 1.23.0, 1.24.0 and 1.25.0 · Review threads.</strong> Resolving or reopening a thread returns HTTP 405 and leaves its state unchanged. Ask your administrator about Gitea 1.26 or later. Both actions worked on 1.26.0 and 1.27.1.
    .link = Gitea review routes

# HTTP 404 is an error code. Gitea Actions is a name. The text ends with a link.
matrix-issue-runs = <strong>Gitea 1.27.1 · Workflow runs.</strong> Cancelling a queued run or approving a held fork run from GitComet returns HTTP 404. The run stays queued or waiting for approval. Open the run in Gitea Actions to check its status.
    .link = Gitea Actions routes

## Areas. Each one is the heading of a group of operations.

# An area: signing in to a forge and choosing repositories.
matrix-connection = Connection

# An area: a repository on the forge.
matrix-repository = Repository

# An area: Explore is GitComet Pro's view of pull requests and issues. The word is the name of that view.
matrix-explore = Explore

# An area: issues in the issue tracker.
matrix-issues = Issues

# An area: labels and assignees of issues.
matrix-issues-and-labels = Issues and labels

# An area: a pull request as a whole.
matrix-pull-requests = Pull requests

# An area: the comments on a pull request.
matrix-conversation = Conversation

# An area: reviewing the changes of a pull request.
matrix-review = Review

# An area: a verdict is a reviewer's decision about a pull request.
matrix-review-verdict = Review verdict

# An area: tasks, suggested changes and attachments.
matrix-review-tools = Review tools

# An area: merging a pull request and what happens to its branch.
matrix-merge-and-history = Merge and history

# An area: a stack is a chain of pull requests where each one builds on the one below. PR means pull request.
matrix-pr-stacks = PR stacks

# An area: CI means continuous integration: automatic builds and tests.
matrix-ci-workflows = CI workflows

# An area: a run consists of jobs, and each job writes a log.
matrix-ci-jobs-and-logs = CI jobs and logs

# An area: what a person can do with a run.
matrix-ci-run-actions = CI run actions

## Operations in the area “Connection”.

# An operation in the area “Connection”.
matrix-connect-with-a-token = Connect with a token

# An operation in the area “Connection”.
matrix-connect-using-browser-sign-in = Connect using browser sign-in

# An operation in the area “Connection”.
matrix-discover-repositories-accessible-to-the-account = Discover repositories accessible to the account

# An operation in the area “Connection”. Approve: allow GitComet to work with the repository.
matrix-approve-a-discovered-repository-on-this-device = Approve a discovered repository on this device

## Operations in the area “Repository”.

# An operation in the area “Repository”.
matrix-check-the-current-account-s-access-to-an-approved-repository = Check the current account's access to an approved repository

# An operation in the area “Repository”.
matrix-publish-a-new-repository = Publish a new repository

# An operation in the area “Repository”.
matrix-read-issue-and-pull-request-templates = Read issue and pull request templates

## Operations in the area “Explore”.

# An operation in the area “Explore”.
matrix-list-and-open-pull-requests-or-merge-requests = List and open pull requests or merge requests

# An operation in the area “Explore”.
matrix-list-and-open-issues = List and open issues

# An operation in the area “Explore”.
matrix-search-pull-requests-and-supported-issue-lists = Search pull requests and supported issue lists

## Operations in the area “Issues”.

# An operation in the area “Issues”.
matrix-create-an-issue = Create an issue

# An operation in the area “Issues”.
matrix-edit-the-title-or-body-of-an-issue = Edit the title or body of an issue

# An operation in the area “Issues”.
matrix-close-or-reopen-an-issue = Close or reopen an issue

## Operations in the area “Issues and labels”.

# An operation in the area “Issues and labels”.
matrix-list-repository-labels = List repository labels

# An operation in the area “Issues and labels”.
matrix-set-labels-on-an-issue-or-pull-request = Set labels on an issue or pull request

# An operation in the area “Issues and labels”.
matrix-list-eligible-issue-assignees = List eligible issue assignees

# An operation in the area “Issues and labels”.
matrix-set-issue-assignees = Set issue assignees

## Operations in the area “Pull requests”.

# An operation in the area “Pull requests”.
matrix-create-a-pull-request = Create a pull request

# An operation in the area “Pull requests”.
matrix-edit-a-pull-request = Edit a pull request

# An operation in the area “Pull requests”.
matrix-close-or-decline-a-pull-request = Close or decline a pull request

# An operation in the area “Pull requests”.
matrix-reopen-a-closed-or-declined-pull-request = Reopen a closed or declined pull request

# An operation in the area “Pull requests”.
matrix-convert-a-pull-request-to-draft = Convert a pull request to draft

# An operation in the area “Pull requests”.
matrix-mark-a-draft-pull-request-ready-for-review = Mark a draft pull request ready for review

# An operation in the area “Pull requests”. Head: the newest commit of the pull request. Worktree: a second working folder of a Git repository.
matrix-check-out-the-reviewed-head-into-a-worktree = Check out the reviewed head into a worktree

# An operation in the area “Pull requests”. Either side: the old and the new version of a file.
matrix-list-changed-files-and-read-either-side-of-a-change = List changed files and read either side of a change

# An operation in the area “Pull requests”.
matrix-list-commits-in-a-pull-request = List commits in a pull request

# An operation in the area “Pull requests”.
matrix-read-a-single-commit-diff-from-the-forge = Read a single commit diff from the forge

# An operation in the area “Pull requests”.
matrix-read-commit-checks-or-policy-status-for-a-pull-request = Read commit checks or policy status for a pull request

# An operation in the area “Pull requests”. Check: the result of an automatic test on a commit.
matrix-read-check-summaries-for-several-pull-requests = Read check summaries for several pull requests

# An operation in the area “Pull requests”. Annotation: a note that an automatic check leaves on a line of code.
matrix-read-individual-check-annotations = Read individual check annotations

# An operation in the area “Pull requests”. Job log: the output of an automatic test.
matrix-open-a-verified-check-s-matching-job-log = Open a verified check's matching job log

## Operations in the area “Conversation”.

# An operation in the area “Conversation”.
matrix-read-the-pull-request-conversation = Read the pull request conversation

# An operation in the area “Conversation”.
matrix-post-a-comment = Post a comment

# An operation in the area “Conversation”.
matrix-edit-a-posted-comment = Edit a posted comment

# An operation in the area “Conversation”.
matrix-delete-a-posted-comment = Delete a posted comment

# An operation in the area “Conversation”.
matrix-add-or-remove-a-reaction = Add or remove a reaction

# An operation in the area “Conversation”.
matrix-read-pull-request-activity = Read pull request activity

# An operation in the area “Conversation”. Subscription: whether the person gets notifications about it.
matrix-read-or-change-a-pull-request-subscription = Read or change a pull request subscription

## Operations in the area “Review”.

# An operation in the area “Review”.
matrix-read-review-threads-and-their-comments = Read review threads and their comments

# An operation in the area “Review”.
matrix-post-an-inline-review-comment = Post an inline review comment

# An operation in the area “Review”.
matrix-reply-to-an-existing-review-thread = Reply to an existing review thread

# An operation in the area “Review”.
matrix-resolve-or-reopen-a-review-thread = Resolve or reopen a review thread

# An operation in the area “Review”. Pending review: comments that only their author sees until the review is submitted.
matrix-keep-a-pending-review-until-submission = Keep a pending review until submission

# An operation in the area “Review”.
matrix-submit-an-existing-pending-review-on-the-forge = Submit an existing pending review on the forge

# An operation in the area “Review”.
matrix-discard-an-existing-pending-review-on-the-forge = Discard an existing pending review on the forge

# An operation in the area “Review”.
matrix-append-a-comment-to-an-existing-pending-review-on-the-forge = Append a comment to an existing pending review on the forge

# An operation in the area “Review”.
matrix-read-or-submit-a-review = Read or submit a review

# An operation in the area “Review”.
matrix-dismiss-a-submitted-review = Dismiss a submitted review

# An operation in the area “Review”.
matrix-mark-or-unmark-a-file-as-viewed = Mark or unmark a file as viewed

# An operation in the area “Review”.
matrix-list-candidate-reviewers = List candidate reviewers

# An operation in the area “Review”.
matrix-request-or-remove-individual-reviewers = Request or remove individual reviewers

# An operation in the area “Review”.
matrix-look-up-teams-and-request-or-remove-team-reviewers = Look up teams and request or remove team reviewers

## Operations in the area “Review verdict”.

# An operation in the area “Review verdict”.
matrix-comment-without-a-verdict = Comment without a verdict

# An operation in the area “Review verdict”. The verdict: the changes are good.
matrix-approve = Approve

# An operation in the area “Review verdict”. The verdict: something has to change first.
matrix-request-changes = Request changes

# An operation in the area “Review verdict”.
matrix-withdraw-approval = Withdraw approval

# An operation in the area “Review verdict”.
matrix-withdraw-a-request-for-changes = Withdraw a request for changes

# An operation in the area “Review verdict”. A verdict of Azure DevOps. Shown there as “Approve with suggestions”.
matrix-approve-with-suggestions = Approve with suggestions

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the reviewer waits for the author. Shown there as “Wait for author”.
matrix-vote-waiting-for-author = Vote waiting for author

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the changes are refused.
matrix-reject = Reject

# An operation in the area “Review verdict”. Take a verdict back, on Azure DevOps.
matrix-clear-the-review-vote = Clear the review vote

## Operations in the area “Review tools”.

# An operation in the area “Review tools”.
matrix-list-structured-review-tasks = List structured review tasks

# An operation in the area “Review tools”.
matrix-create-or-edit-a-review-task = Create or edit a review task

# An operation in the area “Review tools”.
matrix-resolve-or-reopen-a-review-task = Resolve or reopen a review task

# An operation in the area “Review tools”.
matrix-delete-a-review-task = Delete a review task

# An operation in the area “Review tools”.
matrix-read-suggested-changes = Read suggested changes

# An operation in the area “Review tools”.
matrix-apply-a-suggested-change-to-the-pull-request = Apply a suggested change to the pull request

# An operation in the area “Review tools”.
matrix-list-pull-request-attachments = List pull request attachments

# An operation in the area “Review tools”.
matrix-upload-a-file-for-a-pull-request = Upload a file for a pull request

# An operation in the area “Review tools”.
matrix-delete-a-pull-request-attachment = Delete a pull request attachment

## Operations in the area “Merge and history”.

# An operation in the area “Merge and history”.
matrix-merge-a-pull-request-with-a-merge-commit = Merge a pull request with a merge commit

# An operation in the area “Merge and history”. Squash: combine all commits into one.
matrix-squash-and-merge-a-pull-request = Squash and merge a pull request

# An operation in the area “Merge and history”.
matrix-rebase-and-merge-a-pull-request = Rebase and merge a pull request

# An operation in the area “Merge and history”.
matrix-update-the-pr-branch-by-merging-the-base = Update the PR branch by merging the base

# An operation in the area “Merge and history”.
matrix-update-the-pr-branch-by-rebasing = Update the PR branch by rebasing

# An operation in the area “Merge and history”.
matrix-enable-or-disable-auto-merge-or-auto-complete = Enable or disable auto-merge or auto-complete

# An operation in the area “Merge and history”.
matrix-join-a-github-merge-queue = Join a GitHub merge queue

# An operation in the area “Merge and history”.
matrix-leave-a-github-merge-queue = Leave a GitHub merge queue

# An operation in the area “Merge and history”. Merge train: GitLab's queue of merge requests. MR means merge request.
matrix-read-a-gitlab-merge-train-or-add-or-remove-an-mr = Read a GitLab merge train or add or remove an MR

# An operation in the area “Merge and history”.
matrix-create-a-draft-revert-pull-request = Create a draft revert pull request

# An operation in the area “Merge and history”.
matrix-delete-a-merged-pull-request-s-branch = Delete a merged pull request's branch

## Operations in the area “PR stacks”.

# An operation in the area “PR stacks”.
matrix-discover-a-stack-of-prs-linked-by-their-branches = Discover a stack of PRs linked by their branches

# An operation in the area “PR stacks”.
matrix-read-native-github-stack-metadata = Read native GitHub stack metadata

# An operation in the area “PR stacks”. Give a pull request in the stack another base branch.
matrix-retarget-a-layer-in-a-stack = Retarget a layer in a stack

# An operation in the area “PR stacks”.
matrix-merge-the-bottom-pull-request-in-a-stack = Merge the bottom pull request in a stack

## Operations in the area “CI workflows”.

# An operation in the area “CI workflows”.
matrix-list-workflows-or-pipeline-definitions = List workflows or pipeline definitions

# An operation in the area “CI workflows”.
matrix-list-and-open-repository-runs-or-builds = List and open repository runs or builds

# An operation in the area “CI workflows”.
matrix-list-runs-for-one-specific-workflow = List runs for one specific workflow

# An operation in the area “CI workflows”.
matrix-read-inputs-at-the-selected-ref-and-start-a-workflow = Read inputs at the selected ref and start a workflow

# An operation in the area “CI workflows”. workflow_dispatch is a name in GitHub's workflow files. Keep it as it is.
matrix-maximum-github-workflow-dispatch-inputs = Maximum GitHub workflow_dispatch inputs

# An operation in the area “CI workflows”.
matrix-find-the-new-github-run-after-manual-dispatch = Find the new GitHub run after manual dispatch

# An operation in the area “CI workflows”. spec:inputs is a name in GitLab's pipeline files. Keep it as it is.
matrix-start-a-gitlab-pipeline-that-declares-spec-inputs = Start a GitLab pipeline that declares spec:inputs

## Operations in the area “CI jobs and logs”.

# An operation in the area “CI jobs and logs”.
matrix-list-the-jobs-or-steps-of-a-run = List the jobs or steps of a run

# An operation in the area “CI jobs and logs”.
matrix-read-a-completed-job-log = Read a completed job log

# An operation in the area “CI jobs and logs”.
matrix-read-the-log-while-a-job-is-running = Read the log while a job is running

# An operation in the area “CI jobs and logs”.
matrix-list-and-download-run-artifacts = List and download run artifacts

## Operations in the area “CI run actions”.

# An operation in the area “CI run actions”.
matrix-rerun-the-whole-existing-run = Rerun the whole existing run

# An operation in the area “CI run actions”. Run again is a button in GitComet Pro.
matrix-start-a-new-pipeline-at-the-same-commit-using-run-again = Start a new pipeline at the same commit using Run again

# An operation in the area “CI run actions”.
matrix-rerun-the-failed-jobs-of-a-run = Rerun the failed jobs of a run

# An operation in the area “CI run actions”.
matrix-rerun-one-selected-job = Rerun one selected job

# An operation in the area “CI run actions”.
matrix-cancel-a-run = Cancel a run

# An operation in the area “CI run actions”. Held: the run waits until a person allows it.
matrix-approve-a-held-workflow-run-from-a-fork = Approve a held workflow run from a fork

## The words in the cells of the tables. Keep them short.

# In a cell: GitComet offers the action.
matrix-yes = Yes

# In a cell: GitComet tries the action, and the server decides whether it works.
matrix-best-effort = Best effort

# In a cell: the server has to offer version 7.1 of its programming interface, which is called REST.
matrix-needs-rest-7-1 = Needs REST 7.1

# In a cell: signing in needs GitComet to be registered with the forge.
matrix-registered-app = Registered app

# In a cell: GitComet does not offer the action here.
matrix-no = No

# In a cell: works on the forge's own website, such as Gitea.com, and not on servers that people run themselves.
matrix-hosted-only = Hosted only

# In a cell: the forge's server searches.
matrix-server-search = Server search

# In a cell: only what GitComet has already loaded is searched.
matrix-loaded-rows = Loaded rows

# In a cell: one request for several pull requests. GraphQL is a name.
matrix-batched-graphql = Batched GraphQL

# In a cell: one request for each pull request (PR). REST is a name.
matrix-per-pr-rest = Per-PR REST

# In a cell: the action does not work at the moment. The word leads to an explanation.
matrix-known-issue = Known issue

# In a cell: the forge itself keeps the review until it is submitted.
matrix-native-review = Native review

# In a cell: GitLab keeps each comment as a draft until it is published.
matrix-draft-notes = Draft notes

# In a cell: kept only on this device.
matrix-local = Local

# In a cell: kept in step with the forge.
matrix-synced = Synced

# In a cell: needs a paid plan of GitLab.
matrix-licensed-feature = Licensed feature

# In a cell: the file becomes an upload of the GitLab project.
matrix-project-upload = Project upload

# In a cell: a part of GitComet can do it, but the action is not offered. An adapter is the part that talks to one forge.
matrix-adapter-only = Adapter only

# In a cell: works when the project has turned it on.
matrix-if-enabled = If enabled

# In a cell: works for pipelines that are written in YAML files.
matrix-yaml-only = YAML only

# In a cell: a number that GitComet assumes, because the server does not say.
matrix-25-assumed = 25 (assumed)

# In a cell: not applicable: the row is about another product.
matrix-n-a = N/A

# In a cell: the server answers with the number (ID) of the new run.
matrix-run-id = Run ID

# In a cell: it depends on the server.
matrix-server-dependent = Server dependent

# In a cell: GitComet searches for the new run.
matrix-run-lookup = Run lookup

# In a cell: works for pipelines that ask for no input values.
matrix-no-inputs = No inputs

# In a cell: GitComet opens the forge's website for this action.
matrix-browser = Browser

# In a cell: the action is available.
matrix-enabled = Enabled

# In a cell: Explore, a view of GitComet Pro, does not open.
matrix-explore-unavailable = Explore unavailable

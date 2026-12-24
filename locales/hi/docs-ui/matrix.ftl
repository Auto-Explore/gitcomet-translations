# The headings of the first columns.
# origin: ai
matrix-operation = काम
    .area = क्षेत्र
    .release = GitComet Pro रिलीज़

# Above a table with a selection of operations.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-selected = Pro { $release } के चुने हुए काम

# Above a table: the forge, the area, and the release of GitComet Pro.
# $forge: the name of a forge, such as GitHub.
# $area: an area, such as Pull requests.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-of-forge = { $forge } · Pro { $release } में { $area }

# Above a table that compares releases of GitComet Pro.
# origin: ai
matrix-private = मंज़ूर किया हुआ निजी pull request खोलना

# In that table: a release of GitComet Pro and the day it came out.
# $release: a version number, such as 1.0.4.
# $date: a date, such as 10 November 2026.
# origin: ai
matrix-released = Pro { $release }, जारी { $date }

# A GitHub Enterprise Server (GHES) whose version GitComet could not find out.
# origin: ai
matrix-ghes-undetected = GHES का संस्करण पता नहीं चला
    .heading = अज्ञात संस्करण वाला GHES

# $product: the name of a forge, such as Gitea.
# $version: a version number, such as 1.26.
# origin: ai
matrix-requires = { $product } { $version } या उससे नया चाहिए।

# In the list of versions: a heading.
# $release: a forge and its version, such as Gitea 1.26.
# origin: ai
matrix-and-later = { $release } और उसके बाद

# A condition after either of the two texts above.
# origin: ai
matrix-condition =
    .if-enabled = प्रोजेक्ट में merge trains चालू होना ज़रूरी है।
    .licensed-feature = GitLab को पुष्टि करनी होगी कि प्रोजेक्ट के पास यह लाइसेंस वाली सुविधा है।

# HTTP 405 is an error code. The text ends with a link.
# origin: ai
matrix-issue-threads = <strong>Gitea 1.23.0, 1.24.0 और 1.25.0 · समीक्षा के threads।</strong> Thread को resolve करने या फिर से खोलने पर HTTP 405 मिलता है और उसकी स्थिति नहीं बदलती। अपने administrator से Gitea 1.26 या उससे नए संस्करण के बारे में पूछें। 1.26.0 और 1.27.1 पर दोनों काम करते थे।
    .link = Gitea के समीक्षा routes

# HTTP 404 is an error code. Gitea Actions is a name. The text ends with a link.
# origin: ai
matrix-issue-runs = <strong>Gitea 1.27.1 · Workflow runs।</strong> GitComet से कतार में लगे run को रद्द करने या fork के रोके गए run को मंज़ूरी देने पर HTTP 404 मिलता है। Run कतार में या मंज़ूरी के इंतज़ार में बना रहता है। उसकी स्थिति जाँचने के लिए run को Gitea Actions में खोलें।
    .link = Gitea Actions के routes

# An area: signing in to a forge and choosing repositories.
# origin: ai
matrix-connection = कनेक्शन

# An area: a repository on the forge.
# origin: ai
matrix-repository = Repository

# An area: Explore is GitComet Pro's view of pull requests and issues. The word is the name of that view.
# origin: ai
matrix-explore = Explore

# An area: issues in the issue tracker.
# origin: ai
matrix-issues = Issues

# An area: labels and assignees of issues.
# origin: ai
matrix-issues-and-labels = Issues और labels

# An area: a pull request as a whole.
# origin: ai
matrix-pull-requests = Pull requests

# An area: the comments on a pull request.
# origin: ai
matrix-conversation = बातचीत

# An area: reviewing the changes of a pull request.
# origin: ai
matrix-review = समीक्षा

# An area: a verdict is a reviewer's decision about a pull request.
# origin: ai
matrix-review-verdict = समीक्षा का फ़ैसला

# An area: tasks, suggested changes and attachments.
# origin: ai
matrix-review-tools = समीक्षा के टूल

# An area: merging a pull request and what happens to its branch.
# origin: ai
matrix-merge-and-history = Merge और इतिहास

# An area: a stack is a chain of pull requests where each one builds on the one below. PR means pull request.
# origin: ai
matrix-pr-stacks = PR stacks

# An area: CI means continuous integration: automatic builds and tests.
# origin: ai
matrix-ci-workflows = CI workflows

# An area: a run consists of jobs, and each job writes a log.
# origin: ai
matrix-ci-jobs-and-logs = CI jobs और logs

# An area: what a person can do with a run.
# origin: ai
matrix-ci-run-actions = CI run के काम

# An operation in the area “Connection”.
# origin: ai
matrix-connect-with-a-token = Token से कनेक्ट करना

# An operation in the area “Connection”.
# origin: ai
matrix-connect-using-browser-sign-in = ब्राउज़र से साइन-इन करके कनेक्ट करना

# An operation in the area “Connection”.
# origin: ai
matrix-discover-repositories-accessible-to-the-account = वे repositories ढूँढना जिन तक खाते की पहुँच है

# An operation in the area “Connection”. Approve: allow GitComet to work with the repository.
# origin: ai
matrix-approve-a-discovered-repository-on-this-device = मिले हुए repository को इस डिवाइस पर मंज़ूरी देना

# An operation in the area “Repository”.
# origin: ai
matrix-check-the-current-account-s-access-to-an-approved-repository = मंज़ूर किए हुए repository तक मौजूदा खाते की पहुँच जाँचना

# An operation in the area “Repository”.
# origin: ai
matrix-publish-a-new-repository = नया repository प्रकाशित करना

# An operation in the area “Repository”.
# origin: ai
matrix-read-issue-and-pull-request-templates = Issue और pull request के templates पढ़ना

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-pull-requests-or-merge-requests = Pull requests या merge requests की सूची देखना और उन्हें खोलना

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-issues = Issues की सूची देखना और उन्हें खोलना

# An operation in the area “Explore”.
# origin: ai
matrix-search-pull-requests-and-supported-issue-lists = Pull requests और समर्थित issue सूचियों में खोजना

# An operation in the area “Issues”.
# origin: ai
matrix-create-an-issue = Issue बनाना

# An operation in the area “Issues”.
# origin: ai
matrix-edit-the-title-or-body-of-an-issue = Issue का शीर्षक या विवरण बदलना

# An operation in the area “Issues”.
# origin: ai
matrix-close-or-reopen-an-issue = Issue बंद करना या फिर से खोलना

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-repository-labels = Repository के labels की सूची देखना

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-labels-on-an-issue-or-pull-request = Issue या pull request पर labels लगाना

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-eligible-issue-assignees = Issue सौंपने लायक़ लोगों की सूची देखना

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-issue-assignees = Issue किसी को सौंपना

# An operation in the area “Pull requests”.
# origin: ai
matrix-create-a-pull-request = Pull request बनाना

# An operation in the area “Pull requests”.
# origin: ai
matrix-edit-a-pull-request = Pull request बदलना

# An operation in the area “Pull requests”.
# origin: ai
matrix-close-or-decline-a-pull-request = Pull request बंद या अस्वीकार करना

# An operation in the area “Pull requests”.
# origin: ai
matrix-reopen-a-closed-or-declined-pull-request = बंद या अस्वीकार किया हुआ pull request फिर से खोलना

# An operation in the area “Pull requests”.
# origin: ai
matrix-convert-a-pull-request-to-draft = Pull request को ड्राफ़्ट में बदलना

# An operation in the area “Pull requests”.
# origin: ai
matrix-mark-a-draft-pull-request-ready-for-review = ड्राफ़्ट pull request को समीक्षा के लिए तैयार चिह्नित करना

# An operation in the area “Pull requests”. Head: the newest commit of the pull request. Worktree: a second working folder of a Git repository.
# origin: ai
matrix-check-out-the-reviewed-head-into-a-worktree = समीक्षा किए गए सबसे नए commit को worktree में checkout करना

# An operation in the area “Pull requests”. Either side: the old and the new version of a file.
# origin: ai
matrix-list-changed-files-and-read-either-side-of-a-change = बदली हुई फ़ाइलों की सूची देखना और बदलाव की कोई भी तरफ़ पढ़ना

# An operation in the area “Pull requests”.
# origin: ai
matrix-list-commits-in-a-pull-request = Pull request के commits की सूची देखना

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-a-single-commit-diff-from-the-forge = होस्टिंग सेवा से एक commit का diff पढ़ना

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-commit-checks-or-policy-status-for-a-pull-request = Pull request के commit checks या policy की स्थिति पढ़ना

# An operation in the area “Pull requests”. Check: the result of an automatic test on a commit.
# origin: ai
matrix-read-check-summaries-for-several-pull-requests = कई pull requests के checks का सारांश पढ़ना

# An operation in the area “Pull requests”. Annotation: a note that an automatic check leaves on a line of code.
# origin: ai
matrix-read-individual-check-annotations = Checks की अलग-अलग टिप्पणियाँ पढ़ना

# An operation in the area “Pull requests”. Job log: the output of an automatic test.
# origin: ai
matrix-open-a-verified-check-s-matching-job-log = पुष्टि किए गए check से मेल खाता job log खोलना

# An operation in the area “Conversation”.
# origin: ai
matrix-read-the-pull-request-conversation = Pull request की बातचीत पढ़ना

# An operation in the area “Conversation”.
# origin: ai
matrix-post-a-comment = टिप्पणी भेजना

# An operation in the area “Conversation”.
# origin: ai
matrix-edit-a-posted-comment = भेजी हुई टिप्पणी बदलना

# An operation in the area “Conversation”.
# origin: ai
matrix-delete-a-posted-comment = भेजी हुई टिप्पणी हटाना

# An operation in the area “Conversation”.
# origin: ai
matrix-add-or-remove-a-reaction = Reaction जोड़ना या हटाना

# An operation in the area “Conversation”.
# origin: ai
matrix-read-pull-request-activity = Pull request की गतिविधि पढ़ना

# An operation in the area “Conversation”. Subscription: whether the person gets notifications about it.
# origin: ai
matrix-read-or-change-a-pull-request-subscription = Pull request की subscription देखना या बदलना

# An operation in the area “Review”.
# origin: ai
matrix-read-review-threads-and-their-comments = समीक्षा के threads और उनकी टिप्पणियाँ पढ़ना

# An operation in the area “Review”.
# origin: ai
matrix-post-an-inline-review-comment = किसी लाइन पर समीक्षा टिप्पणी भेजना

# An operation in the area “Review”.
# origin: ai
matrix-reply-to-an-existing-review-thread = मौजूदा समीक्षा thread में जवाब देना

# An operation in the area “Review”.
# origin: ai
matrix-resolve-or-reopen-a-review-thread = समीक्षा thread को resolve करना या फिर से खोलना

# An operation in the area “Review”. Pending review: comments that only their author sees until the review is submitted.
# origin: ai
matrix-keep-a-pending-review-until-submission = भेजने तक समीक्षा को रोककर रखना

# An operation in the area “Review”.
# origin: ai
matrix-submit-an-existing-pending-review-on-the-forge = होस्टिंग सेवा पर रुकी हुई समीक्षा भेजना

# An operation in the area “Review”.
# origin: ai
matrix-discard-an-existing-pending-review-on-the-forge = होस्टिंग सेवा पर रुकी हुई समीक्षा हटाना

# An operation in the area “Review”.
# origin: ai
matrix-append-a-comment-to-an-existing-pending-review-on-the-forge = होस्टिंग सेवा पर रुकी हुई समीक्षा में टिप्पणी जोड़ना

# An operation in the area “Review”.
# origin: ai
matrix-read-or-submit-a-review = समीक्षा पढ़ना या भेजना

# An operation in the area “Review”.
# origin: ai
matrix-dismiss-a-submitted-review = भेजी हुई समीक्षा ख़ारिज करना

# An operation in the area “Review”.
# origin: ai
matrix-mark-or-unmark-a-file-as-viewed = फ़ाइल को देखा हुआ चिह्नित करना या निशान हटाना

# An operation in the area “Review”.
# origin: ai
matrix-list-candidate-reviewers = संभावित समीक्षकों की सूची देखना

# An operation in the area “Review”.
# origin: ai
matrix-request-or-remove-individual-reviewers = किसी व्यक्ति से समीक्षा माँगना या उसे हटाना

# An operation in the area “Review”.
# origin: ai
matrix-look-up-teams-and-request-or-remove-team-reviewers = टीमें ढूँढना, और टीम से समीक्षा माँगना या उसे हटाना

# An operation in the area “Review verdict”.
# origin: ai
matrix-comment-without-a-verdict = बिना फ़ैसले के टिप्पणी करना

# An operation in the area “Review verdict”. The verdict: the changes are good.
# origin: ai
matrix-approve = मंज़ूरी देना

# An operation in the area “Review verdict”. The verdict: something has to change first.
# origin: ai
matrix-request-changes = बदलाव माँगना

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-approval = मंज़ूरी वापस लेना

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-a-request-for-changes = बदलाव की माँग वापस लेना

# An operation in the area “Review verdict”. A verdict of Azure DevOps. Shown there as “Approve with suggestions”.
# origin: ai
matrix-approve-with-suggestions = सुझावों के साथ मंज़ूरी देना

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the reviewer waits for the author. Shown there as “Wait for author”.
# origin: ai
matrix-vote-waiting-for-author = लेखक के इंतज़ार का वोट देना

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the changes are refused.
# origin: ai
matrix-reject = अस्वीकार करना

# An operation in the area “Review verdict”. Take a verdict back, on Azure DevOps.
# origin: ai
matrix-clear-the-review-vote = समीक्षा का वोट हटाना

# An operation in the area “Review tools”.
# origin: ai
matrix-list-structured-review-tasks = समीक्षा के कामों की सूची देखना

# An operation in the area “Review tools”.
# origin: ai
matrix-create-or-edit-a-review-task = समीक्षा का काम बनाना या बदलना

# An operation in the area “Review tools”.
# origin: ai
matrix-resolve-or-reopen-a-review-task = समीक्षा के काम को resolve करना या फिर से खोलना

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-review-task = समीक्षा का काम हटाना

# An operation in the area “Review tools”.
# origin: ai
matrix-read-suggested-changes = सुझाए गए बदलाव पढ़ना

# An operation in the area “Review tools”.
# origin: ai
matrix-apply-a-suggested-change-to-the-pull-request = सुझाया गया बदलाव pull request पर लागू करना

# An operation in the area “Review tools”.
# origin: ai
matrix-list-pull-request-attachments = Pull request के attachments की सूची देखना

# An operation in the area “Review tools”.
# origin: ai
matrix-upload-a-file-for-a-pull-request = Pull request के लिए फ़ाइल अपलोड करना

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-pull-request-attachment = Pull request का attachment हटाना

# An operation in the area “Merge and history”.
# origin: ai
matrix-merge-a-pull-request-with-a-merge-commit = Pull request को merge commit के साथ merge करना

# An operation in the area “Merge and history”. Squash: combine all commits into one.
# origin: ai
matrix-squash-and-merge-a-pull-request = Pull request को squash करके merge करना

# An operation in the area “Merge and history”.
# origin: ai
matrix-rebase-and-merge-a-pull-request = Pull request को rebase करके merge करना

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-merging-the-base = Base को merge करके PR branch अपडेट करना

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-rebasing = Rebase से PR branch अपडेट करना

# An operation in the area “Merge and history”.
# origin: ai
matrix-enable-or-disable-auto-merge-or-auto-complete = Auto-merge या auto-complete चालू या बंद करना

# An operation in the area “Merge and history”.
# origin: ai
matrix-join-a-github-merge-queue = GitHub की merge queue में जुड़ना

# An operation in the area “Merge and history”.
# origin: ai
matrix-leave-a-github-merge-queue = GitHub की merge queue से निकलना

# An operation in the area “Merge and history”. Merge train: GitLab's queue of merge requests. MR means merge request.
# origin: ai
matrix-read-a-gitlab-merge-train-or-add-or-remove-an-mr = GitLab का merge train पढ़ना, या MR जोड़ना या हटाना

# An operation in the area “Merge and history”.
# origin: ai
matrix-create-a-draft-revert-pull-request = ड्राफ़्ट revert pull request बनाना

# An operation in the area “Merge and history”.
# origin: ai
matrix-delete-a-merged-pull-request-s-branch = Merge हो चुके pull request का branch हटाना

# An operation in the area “PR stacks”.
# origin: ai
matrix-discover-a-stack-of-prs-linked-by-their-branches = Branches से जुड़े PRs का stack पहचानना

# An operation in the area “PR stacks”.
# origin: ai
matrix-read-native-github-stack-metadata = GitHub के अपने stack का metadata पढ़ना

# An operation in the area “PR stacks”. Give a pull request in the stack another base branch.
# origin: ai
matrix-retarget-a-layer-in-a-stack = Stack की किसी परत का लक्ष्य branch बदलना

# An operation in the area “PR stacks”.
# origin: ai
matrix-merge-the-bottom-pull-request-in-a-stack = Stack के सबसे नीचे वाले pull request को merge करना

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-workflows-or-pipeline-definitions = Workflows या pipeline definitions की सूची देखना

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-and-open-repository-runs-or-builds = Repository के runs या builds की सूची देखना और उन्हें खोलना

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-runs-for-one-specific-workflow = किसी एक workflow के runs की सूची देखना

# An operation in the area “CI workflows”.
# origin: ai
matrix-read-inputs-at-the-selected-ref-and-start-a-workflow = चुने हुए ref पर inputs पढ़ना और workflow शुरू करना

# An operation in the area “CI workflows”. workflow_dispatch is a name in GitHub's workflow files. Keep it as it is.
# origin: ai
matrix-maximum-github-workflow-dispatch-inputs = GitHub workflow_dispatch के अधिकतम inputs

# An operation in the area “CI workflows”.
# origin: ai
matrix-find-the-new-github-run-after-manual-dispatch = हाथ से शुरू करने के बाद नया GitHub run ढूँढना

# An operation in the area “CI workflows”. spec:inputs is a name in GitLab's pipeline files. Keep it as it is.
# origin: ai
matrix-start-a-gitlab-pipeline-that-declares-spec-inputs = spec:inputs घोषित करने वाली GitLab pipeline शुरू करना

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-the-jobs-or-steps-of-a-run = किसी run के jobs या steps की सूची देखना

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-a-completed-job-log = पूरे हो चुके job का log पढ़ना

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-the-log-while-a-job-is-running = Job चलते समय उसका log पढ़ना

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-and-download-run-artifacts = Run के artifacts की सूची देखना और डाउनलोड करना

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-whole-existing-run = पूरे मौजूदा run को फिर से चलाना

# An operation in the area “CI run actions”. Run again is a button in GitComet Pro.
# origin: ai
matrix-start-a-new-pipeline-at-the-same-commit-using-run-again = Run again से उसी commit पर नई pipeline शुरू करना

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-failed-jobs-of-a-run = Run के विफल jobs फिर से चलाना

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-one-selected-job = चुने हुए एक job को फिर से चलाना

# An operation in the area “CI run actions”.
# origin: ai
matrix-cancel-a-run = Run रद्द करना

# An operation in the area “CI run actions”. Held: the run waits until a person allows it.
# origin: ai
matrix-approve-a-held-workflow-run-from-a-fork = Fork के रोके गए workflow run को मंज़ूरी देना

# In a cell: GitComet offers the action.
# origin: ai
matrix-yes = हाँ

# In a cell: GitComet tries the action, and the server decides whether it works.
# origin: ai
matrix-best-effort = जहाँ तक संभव

# In a cell: the server has to offer version 7.1 of its programming interface, which is called REST.
# origin: ai
matrix-needs-rest-7-1 = REST 7.1 चाहिए

# In a cell: signing in needs GitComet to be registered with the forge.
# origin: ai
matrix-registered-app = पंजीकृत ऐप

# In a cell: GitComet does not offer the action here.
# origin: ai
matrix-no = नहीं

# In a cell: works on the forge's own website, such as Gitea.com, and not on servers that people run themselves.
# origin: ai
matrix-hosted-only = सिर्फ़ hosted

# In a cell: the forge's server searches.
# origin: ai
matrix-server-search = Server पर खोज

# In a cell: only what GitComet has already loaded is searched.
# origin: ai
matrix-loaded-rows = लोड की हुई पंक्तियाँ

# In a cell: one request for several pull requests. GraphQL is a name.
# origin: ai
matrix-batched-graphql = एक साथ GraphQL

# In a cell: one request for each pull request (PR). REST is a name.
# origin: ai
matrix-per-pr-rest = हर PR पर REST

# In a cell: the action does not work at the moment. The word leads to an explanation.
# origin: ai
matrix-known-issue = ज्ञात समस्या

# In a cell: the forge itself keeps the review until it is submitted.
# origin: ai
matrix-native-review = सेवा की अपनी समीक्षा

# In a cell: GitLab keeps each comment as a draft until it is published.
# origin: ai
matrix-draft-notes = ड्राफ़्ट notes

# In a cell: kept only on this device.
# origin: ai
matrix-local = लोकल

# In a cell: kept in step with the forge.
# origin: ai
matrix-synced = Sync में

# In a cell: needs a paid plan of GitLab.
# origin: ai
matrix-licensed-feature = लाइसेंस वाली सुविधा

# In a cell: the file becomes an upload of the GitLab project.
# origin: ai
matrix-project-upload = प्रोजेक्ट में अपलोड

# In a cell: a part of GitComet can do it, but the action is not offered. An adapter is the part that talks to one forge.
# origin: ai
matrix-adapter-only = सिर्फ़ adapter

# In a cell: works when the project has turned it on.
# origin: ai
matrix-if-enabled = चालू होने पर

# In a cell: works for pipelines that are written in YAML files.
# origin: ai
matrix-yaml-only = सिर्फ़ YAML

# In a cell: a number that GitComet assumes, because the server does not say.
# origin: ai
matrix-25-assumed = 25 (अनुमानित)

# In a cell: not applicable: the row is about another product.
# origin: ai
matrix-n-a = लागू नहीं

# In a cell: the server answers with the number (ID) of the new run.
# origin: ai
matrix-run-id = Run ID

# In a cell: it depends on the server.
# origin: ai
matrix-server-dependent = Server पर निर्भर

# In a cell: GitComet searches for the new run.
# origin: ai
matrix-run-lookup = Run की खोज

# In a cell: works for pipelines that ask for no input values.
# origin: ai
matrix-no-inputs = कोई inputs नहीं

# In a cell: GitComet opens the forge's website for this action.
# origin: ai
matrix-browser = ब्राउज़र

# In a cell: the action is available.
# origin: ai
matrix-enabled = चालू

# In a cell: Explore, a view of GitComet Pro, does not open.
# origin: ai
matrix-explore-unavailable = Explore उपलब्ध नहीं

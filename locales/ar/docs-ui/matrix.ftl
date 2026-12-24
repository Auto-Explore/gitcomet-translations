# The headings of the first columns.
# origin: ai
matrix-operation = العملية
    .area = المجال
    .release = إصدار GitComet Pro

# Above a table with a selection of operations.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-selected = عمليات مختارة في Pro { $release }

# Above a table: the forge, the area, and the release of GitComet Pro.
# $forge: the name of a forge, such as GitHub.
# $area: an area, such as Pull requests.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-of-forge = { $forge } · { $area } في Pro { $release }

# Above a table that compares releases of GitComet Pro.
# origin: ai
matrix-private = فتح طلب سحب خاص موافَق عليه

# In that table: a release of GitComet Pro and the day it came out.
# $release: a version number, such as 1.0.4.
# $date: a date, such as 10 November 2026.
# origin: ai
matrix-released = Pro { $release }، صدر في { $date }

# A GitHub Enterprise Server (GHES) whose version GitComet could not find out.
# origin: ai
matrix-ghes-undetected = إصدار GHES غير مكتشف
    .heading = GHES بإصدار غير مكتشف

# $product: the name of a forge, such as Gitea.
# $version: a version number, such as 1.26.
# origin: ai
matrix-requires = يتطلب { $product } { $version } أو أحدث.

# In the list of versions: a heading.
# $release: a forge and its version, such as Gitea 1.26.
# origin: ai
matrix-and-later = { $release } وما بعده

# A condition after either of the two texts above.
# origin: ai
matrix-condition =
    .if-enabled = يجب أن تكون merge trains مفعّلة في المشروع.
    .licensed-feature = يجب أن يؤكد GitLab أن المشروع يملك هذه الميزة المرخّصة.

# HTTP 405 is an error code. The text ends with a link.
# origin: ai
matrix-issue-threads = <strong>Gitea 1.23.0 و1.24.0 و1.25.0 · سلاسل المراجعة.</strong> يؤدي حلّ سلسلة أو إعادة فتحها إلى إرجاع HTTP 405 وبقاء حالتها كما هي. ينبغي سؤال مسؤول الخادم عن Gitea 1.26 أو أحدث. نجح الإجراءان في 1.26.0 و1.27.1.
    .link = مسارات المراجعة في Gitea

# HTTP 404 is an error code. Gitea Actions is a name. The text ends with a link.
# origin: ai
matrix-issue-runs = <strong>Gitea 1.27.1 · تشغيلات مسارات العمل.</strong> يؤدي إلغاء تشغيل منتظر أو الموافقة على تشغيل موقوف من fork عبر GitComet إلى إرجاع HTTP 404. ويبقى التشغيل في قائمة الانتظار أو في انتظار الموافقة. يمكن فتح التشغيل في Gitea Actions للتحقق من حالته.
    .link = مسارات Gitea Actions

# An area: signing in to a forge and choosing repositories.
# origin: ai
matrix-connection = الاتصال

# An area: a repository on the forge.
# origin: ai
matrix-repository = المستودع

# An area: Explore is GitComet Pro's view of pull requests and issues. The word is the name of that view.
# origin: ai
matrix-explore = Explore

# An area: issues in the issue tracker.
# origin: ai
matrix-issues = المشكلات

# An area: labels and assignees of issues.
# origin: ai
matrix-issues-and-labels = المشكلات والتصنيفات

# An area: a pull request as a whole.
# origin: ai
matrix-pull-requests = طلبات السحب

# An area: the comments on a pull request.
# origin: ai
matrix-conversation = المحادثة

# An area: reviewing the changes of a pull request.
# origin: ai
matrix-review = المراجعة

# An area: a verdict is a reviewer's decision about a pull request.
# origin: ai
matrix-review-verdict = حكم المراجعة

# An area: tasks, suggested changes and attachments.
# origin: ai
matrix-review-tools = أدوات المراجعة

# An area: merging a pull request and what happens to its branch.
# origin: ai
matrix-merge-and-history = Merge والسجل

# An area: a stack is a chain of pull requests where each one builds on the one below. PR means pull request.
# origin: ai
matrix-pr-stacks = مكدّسات PR

# An area: CI means continuous integration: automatic builds and tests.
# origin: ai
matrix-ci-workflows = مسارات عمل CI

# An area: a run consists of jobs, and each job writes a log.
# origin: ai
matrix-ci-jobs-and-logs = مهام CI وسجلاتها

# An area: what a person can do with a run.
# origin: ai
matrix-ci-run-actions = إجراءات تشغيل CI

# An operation in the area “Connection”.
# origin: ai
matrix-connect-with-a-token = الاتصال برمز

# An operation in the area “Connection”.
# origin: ai
matrix-connect-using-browser-sign-in = الاتصال بتسجيل الدخول عبر المتصفح

# An operation in the area “Connection”.
# origin: ai
matrix-discover-repositories-accessible-to-the-account = اكتشاف المستودعات التي يصل إليها الحساب

# An operation in the area “Connection”. Approve: allow GitComet to work with the repository.
# origin: ai
matrix-approve-a-discovered-repository-on-this-device = الموافقة على مستودع مكتشَف على هذا الجهاز

# An operation in the area “Repository”.
# origin: ai
matrix-check-the-current-account-s-access-to-an-approved-repository = التحقق من وصول الحساب الحالي إلى مستودع موافَق عليه

# An operation in the area “Repository”.
# origin: ai
matrix-publish-a-new-repository = نشر مستودع جديد

# An operation in the area “Repository”.
# origin: ai
matrix-read-issue-and-pull-request-templates = قراءة قوالب المشكلات وطلبات السحب

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-pull-requests-or-merge-requests = عرض طلبات السحب أو merge requests وفتحها

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-issues = عرض المشكلات وفتحها

# An operation in the area “Explore”.
# origin: ai
matrix-search-pull-requests-and-supported-issue-lists = البحث في طلبات السحب وفي قوائم المشكلات المدعومة

# An operation in the area “Issues”.
# origin: ai
matrix-create-an-issue = إنشاء مشكلة

# An operation in the area “Issues”.
# origin: ai
matrix-edit-the-title-or-body-of-an-issue = تعديل عنوان مشكلة أو نصّها

# An operation in the area “Issues”.
# origin: ai
matrix-close-or-reopen-an-issue = إغلاق مشكلة أو إعادة فتحها

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-repository-labels = عرض تصنيفات المستودع

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-labels-on-an-issue-or-pull-request = ضبط التصنيفات على مشكلة أو طلب سحب

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-eligible-issue-assignees = عرض من يمكن تكليفهم بالمشكلة

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-issue-assignees = تحديد المكلَّفين بالمشكلة

# An operation in the area “Pull requests”.
# origin: ai
matrix-create-a-pull-request = إنشاء طلب سحب

# An operation in the area “Pull requests”.
# origin: ai
matrix-edit-a-pull-request = تعديل طلب سحب

# An operation in the area “Pull requests”.
# origin: ai
matrix-close-or-decline-a-pull-request = إغلاق طلب سحب أو رفضه

# An operation in the area “Pull requests”.
# origin: ai
matrix-reopen-a-closed-or-declined-pull-request = إعادة فتح طلب سحب مغلق أو مرفوض

# An operation in the area “Pull requests”.
# origin: ai
matrix-convert-a-pull-request-to-draft = تحويل طلب سحب إلى مسودة

# An operation in the area “Pull requests”.
# origin: ai
matrix-mark-a-draft-pull-request-ready-for-review = جعل طلب سحب في حالة مسودة جاهزًا للمراجعة

# An operation in the area “Pull requests”. Head: the newest commit of the pull request. Worktree: a second working folder of a Git repository.
# origin: ai
matrix-check-out-the-reviewed-head-into-a-worktree = تنفيذ checkout لأحدث commit تمت مراجعته في worktree

# An operation in the area “Pull requests”. Either side: the old and the new version of a file.
# origin: ai
matrix-list-changed-files-and-read-either-side-of-a-change = عرض الملفات المتغيّرة وقراءة أي من جانبي التغيير

# An operation in the area “Pull requests”.
# origin: ai
matrix-list-commits-in-a-pull-request = عرض الـ commits في طلب سحب

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-a-single-commit-diff-from-the-forge = قراءة فروق commit واحد من المنصة

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-commit-checks-or-policy-status-for-a-pull-request = قراءة فحوص الـ commit أو حالة السياسات لطلب سحب

# An operation in the area “Pull requests”. Check: the result of an automatic test on a commit.
# origin: ai
matrix-read-check-summaries-for-several-pull-requests = قراءة ملخصات الفحوص لعدة طلبات سحب

# An operation in the area “Pull requests”. Annotation: a note that an automatic check leaves on a line of code.
# origin: ai
matrix-read-individual-check-annotations = قراءة تعليقات الفحوص التوضيحية كلٍّ على حدة

# An operation in the area “Pull requests”. Job log: the output of an automatic test.
# origin: ai
matrix-open-a-verified-check-s-matching-job-log = فتح سجل المهمة المطابق لفحص جرى التحقق منه

# An operation in the area “Conversation”.
# origin: ai
matrix-read-the-pull-request-conversation = قراءة محادثة طلب السحب

# An operation in the area “Conversation”.
# origin: ai
matrix-post-a-comment = نشر تعليق

# An operation in the area “Conversation”.
# origin: ai
matrix-edit-a-posted-comment = تعديل تعليق منشور

# An operation in the area “Conversation”.
# origin: ai
matrix-delete-a-posted-comment = حذف تعليق منشور

# An operation in the area “Conversation”.
# origin: ai
matrix-add-or-remove-a-reaction = إضافة تفاعل أو إزالته

# An operation in the area “Conversation”.
# origin: ai
matrix-read-pull-request-activity = قراءة نشاط طلب السحب

# An operation in the area “Conversation”. Subscription: whether the person gets notifications about it.
# origin: ai
matrix-read-or-change-a-pull-request-subscription = قراءة الاشتراك في طلب سحب أو تغييره

# An operation in the area “Review”.
# origin: ai
matrix-read-review-threads-and-their-comments = قراءة سلاسل المراجعة وتعليقاتها

# An operation in the area “Review”.
# origin: ai
matrix-post-an-inline-review-comment = نشر تعليق مراجعة على سطر

# An operation in the area “Review”.
# origin: ai
matrix-reply-to-an-existing-review-thread = الرد على سلسلة مراجعة موجودة

# An operation in the area “Review”.
# origin: ai
matrix-resolve-or-reopen-a-review-thread = حلّ سلسلة مراجعة أو إعادة فتحها

# An operation in the area “Review”. Pending review: comments that only their author sees until the review is submitted.
# origin: ai
matrix-keep-a-pending-review-until-submission = إبقاء المراجعة معلّقة حتى إرسالها

# An operation in the area “Review”.
# origin: ai
matrix-submit-an-existing-pending-review-on-the-forge = إرسال مراجعة معلّقة موجودة على المنصة

# An operation in the area “Review”.
# origin: ai
matrix-discard-an-existing-pending-review-on-the-forge = تجاهل مراجعة معلّقة موجودة على المنصة

# An operation in the area “Review”.
# origin: ai
matrix-append-a-comment-to-an-existing-pending-review-on-the-forge = إضافة تعليق إلى مراجعة معلّقة موجودة على المنصة

# An operation in the area “Review”.
# origin: ai
matrix-read-or-submit-a-review = قراءة مراجعة أو إرسالها

# An operation in the area “Review”.
# origin: ai
matrix-dismiss-a-submitted-review = إلغاء مراجعة مُرسَلة

# An operation in the area “Review”.
# origin: ai
matrix-mark-or-unmark-a-file-as-viewed = تعليم ملف كأنه عُرض أو إزالة العلامة

# An operation in the area “Review”.
# origin: ai
matrix-list-candidate-reviewers = عرض المراجعين المحتملين

# An operation in the area “Review”.
# origin: ai
matrix-request-or-remove-individual-reviewers = طلب مراجعين أفراد أو إزالتهم

# An operation in the area “Review”.
# origin: ai
matrix-look-up-teams-and-request-or-remove-team-reviewers = البحث عن فرق وطلب فرق مراجِعة أو إزالتها

# An operation in the area “Review verdict”.
# origin: ai
matrix-comment-without-a-verdict = التعليق دون حكم

# An operation in the area “Review verdict”. The verdict: the changes are good.
# origin: ai
matrix-approve = الموافقة

# An operation in the area “Review verdict”. The verdict: something has to change first.
# origin: ai
matrix-request-changes = طلب تغييرات

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-approval = سحب الموافقة

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-a-request-for-changes = سحب طلب التغييرات

# An operation in the area “Review verdict”. A verdict of Azure DevOps. Shown there as “Approve with suggestions”.
# origin: ai
matrix-approve-with-suggestions = الموافقة مع اقتراحات

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the reviewer waits for the author. Shown there as “Wait for author”.
# origin: ai
matrix-vote-waiting-for-author = التصويت بانتظار المؤلف

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the changes are refused.
# origin: ai
matrix-reject = الرفض

# An operation in the area “Review verdict”. Take a verdict back, on Azure DevOps.
# origin: ai
matrix-clear-the-review-vote = مسح تصويت المراجعة

# An operation in the area “Review tools”.
# origin: ai
matrix-list-structured-review-tasks = عرض مهام المراجعة المنظّمة

# An operation in the area “Review tools”.
# origin: ai
matrix-create-or-edit-a-review-task = إنشاء مهمة مراجعة أو تعديلها

# An operation in the area “Review tools”.
# origin: ai
matrix-resolve-or-reopen-a-review-task = حلّ مهمة مراجعة أو إعادة فتحها

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-review-task = حذف مهمة مراجعة

# An operation in the area “Review tools”.
# origin: ai
matrix-read-suggested-changes = قراءة التغييرات المقترحة

# An operation in the area “Review tools”.
# origin: ai
matrix-apply-a-suggested-change-to-the-pull-request = تطبيق تغيير مقترح على طلب السحب

# An operation in the area “Review tools”.
# origin: ai
matrix-list-pull-request-attachments = عرض مرفقات طلب السحب

# An operation in the area “Review tools”.
# origin: ai
matrix-upload-a-file-for-a-pull-request = رفع ملف لطلب سحب

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-pull-request-attachment = حذف مرفق من طلب السحب

# An operation in the area “Merge and history”.
# origin: ai
matrix-merge-a-pull-request-with-a-merge-commit = تنفيذ merge لطلب سحب عبر merge commit

# An operation in the area “Merge and history”. Squash: combine all commits into one.
# origin: ai
matrix-squash-and-merge-a-pull-request = تنفيذ squash وmerge لطلب سحب

# An operation in the area “Merge and history”.
# origin: ai
matrix-rebase-and-merge-a-pull-request = تنفيذ rebase وmerge لطلب سحب

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-merging-the-base = تحديث الـ branch الخاص بـ PR عبر merge من الأساس

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-rebasing = تحديث الـ branch الخاص بـ PR عبر rebase

# An operation in the area “Merge and history”.
# origin: ai
matrix-enable-or-disable-auto-merge-or-auto-complete = تفعيل merge التلقائي أو الإكمال التلقائي أو إيقافه

# An operation in the area “Merge and history”.
# origin: ai
matrix-join-a-github-merge-queue = الانضمام إلى قائمة انتظار merge في GitHub

# An operation in the area “Merge and history”.
# origin: ai
matrix-leave-a-github-merge-queue = مغادرة قائمة انتظار merge في GitHub

# An operation in the area “Merge and history”. Merge train: GitLab's queue of merge requests. MR means merge request.
# origin: ai
matrix-read-a-gitlab-merge-train-or-add-or-remove-an-mr = قراءة merge train في GitLab، أو إضافة MR أو إزالته

# An operation in the area “Merge and history”.
# origin: ai
matrix-create-a-draft-revert-pull-request = إنشاء طلب سحب revert في حالة مسودة

# An operation in the area “Merge and history”.
# origin: ai
matrix-delete-a-merged-pull-request-s-branch = حذف الـ branch الخاص بطلب سحب نُفّذ له merge

# An operation in the area “PR stacks”.
# origin: ai
matrix-discover-a-stack-of-prs-linked-by-their-branches = اكتشاف مكدّس من PRs مرتبطة عبر branches

# An operation in the area “PR stacks”.
# origin: ai
matrix-read-native-github-stack-metadata = قراءة بيانات المكدّسات الأصلية في GitHub

# An operation in the area “PR stacks”. Give a pull request in the stack another base branch.
# origin: ai
matrix-retarget-a-layer-in-a-stack = تغيير الـ branch الهدف لطبقة في مكدّس

# An operation in the area “PR stacks”.
# origin: ai
matrix-merge-the-bottom-pull-request-in-a-stack = تنفيذ merge لأسفل طلب سحب في المكدّس

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-workflows-or-pipeline-definitions = عرض تعريفات مسارات العمل أو pipelines

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-and-open-repository-runs-or-builds = عرض تشغيلات المستودع أو عمليات البناء وفتحها

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-runs-for-one-specific-workflow = عرض تشغيلات مسار عمل محدد

# An operation in the area “CI workflows”.
# origin: ai
matrix-read-inputs-at-the-selected-ref-and-start-a-workflow = قراءة المدخلات عند المرجع المحدد وبدء مسار عمل

# An operation in the area “CI workflows”. workflow_dispatch is a name in GitHub's workflow files. Keep it as it is.
# origin: ai
matrix-maximum-github-workflow-dispatch-inputs = الحد الأقصى لمدخلات workflow_dispatch في GitHub

# An operation in the area “CI workflows”.
# origin: ai
matrix-find-the-new-github-run-after-manual-dispatch = العثور على تشغيل GitHub الجديد بعد البدء اليدوي

# An operation in the area “CI workflows”. spec:inputs is a name in GitLab's pipeline files. Keep it as it is.
# origin: ai
matrix-start-a-gitlab-pipeline-that-declares-spec-inputs = بدء GitLab pipeline يعلن spec:inputs

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-the-jobs-or-steps-of-a-run = عرض مهام تشغيل أو خطواته

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-a-completed-job-log = قراءة سجل مهمة مكتملة

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-the-log-while-a-job-is-running = قراءة السجل أثناء عمل المهمة

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-and-download-run-artifacts = عرض نواتج التشغيل وتنزيلها

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-whole-existing-run = إعادة التشغيل الموجود كاملًا

# An operation in the area “CI run actions”. Run again is a button in GitComet Pro.
# origin: ai
matrix-start-a-new-pipeline-at-the-same-commit-using-run-again = بدء pipeline جديد على الـ commit نفسه عبر Run again

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-failed-jobs-of-a-run = إعادة تشغيل المهام الفاشلة في تشغيل

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-one-selected-job = إعادة تشغيل مهمة واحدة محددة

# An operation in the area “CI run actions”.
# origin: ai
matrix-cancel-a-run = إلغاء تشغيل

# An operation in the area “CI run actions”. Held: the run waits until a person allows it.
# origin: ai
matrix-approve-a-held-workflow-run-from-a-fork = الموافقة على تشغيل موقوف لمسار عمل من fork

# In a cell: GitComet offers the action.
# origin: ai
matrix-yes = نعم

# In a cell: GitComet tries the action, and the server decides whether it works.
# origin: ai
matrix-best-effort = بحسب الإمكان

# In a cell: the server has to offer version 7.1 of its programming interface, which is called REST.
# origin: ai
matrix-needs-rest-7-1 = يتطلب REST 7.1

# In a cell: signing in needs GitComet to be registered with the forge.
# origin: ai
matrix-registered-app = تطبيق مسجّل

# In a cell: GitComet does not offer the action here.
# origin: ai
matrix-no = لا

# In a cell: works on the forge's own website, such as Gitea.com, and not on servers that people run themselves.
# origin: ai
matrix-hosted-only = المستضاف رسميًا فقط

# In a cell: the forge's server searches.
# origin: ai
matrix-server-search = بحث الخادم

# In a cell: only what GitComet has already loaded is searched.
# origin: ai
matrix-loaded-rows = الصفوف المحمّلة

# In a cell: one request for several pull requests. GraphQL is a name.
# origin: ai
matrix-batched-graphql = GraphQL مجمّع

# In a cell: one request for each pull request (PR). REST is a name.
# origin: ai
matrix-per-pr-rest = REST لكل PR

# In a cell: the action does not work at the moment. The word leads to an explanation.
# origin: ai
matrix-known-issue = مشكلة معروفة

# In a cell: the forge itself keeps the review until it is submitted.
# origin: ai
matrix-native-review = مراجعة أصلية

# In a cell: GitLab keeps each comment as a draft until it is published.
# origin: ai
matrix-draft-notes = ملاحظات مسودة

# In a cell: kept only on this device.
# origin: ai
matrix-local = محلي

# In a cell: kept in step with the forge.
# origin: ai
matrix-synced = متزامن

# In a cell: needs a paid plan of GitLab.
# origin: ai
matrix-licensed-feature = ميزة مرخّصة

# In a cell: the file becomes an upload of the GitLab project.
# origin: ai
matrix-project-upload = رفع إلى المشروع

# In a cell: a part of GitComet can do it, but the action is not offered. An adapter is the part that talks to one forge.
# origin: ai
matrix-adapter-only = المحوّل فقط

# In a cell: works when the project has turned it on.
# origin: ai
matrix-if-enabled = إذا كان مفعّلًا

# In a cell: works for pipelines that are written in YAML files.
# origin: ai
matrix-yaml-only = YAML فقط

# In a cell: a number that GitComet assumes, because the server does not say.
# origin: ai
matrix-25-assumed = 25 (مفترض)

# In a cell: not applicable: the row is about another product.
# origin: ai
matrix-n-a = لا ينطبق

# In a cell: the server answers with the number (ID) of the new run.
# origin: ai
matrix-run-id = معرّف التشغيل

# In a cell: it depends on the server.
# origin: ai
matrix-server-dependent = بحسب الخادم

# In a cell: GitComet searches for the new run.
# origin: ai
matrix-run-lookup = البحث عن التشغيل

# In a cell: works for pipelines that ask for no input values.
# origin: ai
matrix-no-inputs = دون مدخلات

# In a cell: GitComet opens the forge's website for this action.
# origin: ai
matrix-browser = المتصفح

# In a cell: the action is available.
# origin: ai
matrix-enabled = مفعّل

# In a cell: Explore, a view of GitComet Pro, does not open.
# origin: ai
matrix-explore-unavailable = Explore غير متاح

### Self-hosted review page: https://gitcomet.dev/pro/self-hosted-pull-request-review/

# Self-hosted review page: the browser title, the description for search engines and the page's name in the breadcrumb.
self-hosted-page = Self-hosted pull request review | GitComet Pro
    .description = Review pull requests from your desktop on GitHub Enterprise Server, GitLab Self-Managed, Azure DevOps Server, Bitbucket Data Center, Gitea and Forgejo.
    .breadcrumb = Self-hosted review

# Self-hosted review page: the page heading.
self-hosted-heading = Review pull requests on your own Git server

# Self-hosted review page: the introduction under the heading.
self-hosted-intro = GitComet Pro connects your desktop directly to six self-hosted Git platforms. Read the diff, comment on a line and submit a review. On GitLab, open a merge request in the same workspace.

# Self-hosted review page: a button.
self-hosted-watch-review = Watch a review

# Self-hosted review page: a button.
self-hosted-compare-pro-licences = Compare Pro licences

## Compatibility

# Self-hosted review page, Compatibility section: the small label above the section heading.
self-hosted-hosts-kicker = Compatibility

# Self-hosted review page, Compatibility section: the section heading.
self-hosted-hosts-title = Which self-hosted services can I connect?

# Self-hosted review page, Compatibility section: the introduction.
self-hosted-hosts-lead = Check your server version, project settings and permissions in the <a class="feature-inline-link" href="https://docs.gitcomet.dev/gitcomet-pro/forge-support-matrix/">forge support matrix</a>. Available verdicts, draft handling and merge controls vary across hosts.

## Setup

# Self-hosted review page, Setup section: the small label above the section heading.
self-hosted-connect-kicker = Setup

# Self-hosted review page, Setup section: the section heading.
self-hosted-connect-title = From an existing clone to your first review

# Self-hosted review page, Setup section: the introduction.
self-hosted-connect-lead = <a class="feature-inline-link" href="/pro/#get-started">Install and activate the separate Pro client</a>. Open your usual checkout on a computer that can reach the server.

# Self-hosted review page, Setup section: a card, its title and its text.
self-hosted-connect-connect-host = 1. Connect the host
    .body = In Global Settings, open Forge connections and choose Create connection. Select the host type, choose Use a token and follow the <a href="https://docs.gitcomet.dev/gitcomet-pro/forge-connections/">token and server URL guide</a> for your service.

# Self-hosted review page, Setup section: a card, its title and its text.
self-hosted-connect-approve-one-repository = 2. Approve one repository
    .body = Open Repository access for the connection and select the project. In <a href="https://docs.gitcomet.dev/gitcomet-pro/explore/">Explore</a>, open its pull requests. If the list is empty, check the project approval and filters.

# Self-hosted review page, Setup section: a card, its title and its text.
self-hosted-connect-submit-review = 3. Submit the review
    .body = Open a request and choose Review. Mark files as you read, add comments and choose Finish review. <a href="https://docs.gitcomet.dev/gitcomet-pro/review/">Submit the available verdict</a>. Check the pipeline and branch rules before merging separately.

# Self-hosted review page, Setup section: a note.
self-hosted-connect-note = If an action is missing, check <a class="feature-inline-link" href="/pro/changelog/">your client version</a>, token permissions and server support. Read <a class="feature-inline-link" href="/pro/#privacy">how Pro handles review data</a>.

## Questions

# Self-hosted review page, Questions section: the heading above the questions.
self-hosted-questions-title = Questions about self-hosted reviews

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
self-hosted-question-does-my-self-hosted = Does my self-hosted Git service have to be publicly accessible?
    .answer = GitComet Pro makes forge requests directly from the desktop. Your computer needs access to the server, for example through a VPN. The separate GitComet account service handles licence activation and periodic licence checks.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
self-hosted-question-does-connecting-forge-give = Does connecting a forge give GitComet Pro access to every repository?
    .answer = No. Approve each repository on each device. The forge still applies account permissions, token scopes and project rules. Git fetch and push keep using your existing Git authentication.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
self-hosted-question-where-do-forge-tokens = Where do forge tokens and review comments go?
    .answer = Forge credentials are stored in the operating system keychain. Published comments, approvals and merges go directly to the code host. Optional AI requests go to your chosen provider when you enable those features.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
self-hosted-question-gitcomet-pro-licence-required = Is a GitComet Pro licence required for review?
    .answer = Yes, to review and submit pull requests from GitComet. The free desktop edition can browse local branches, compare changes and resolve merge conflicts.

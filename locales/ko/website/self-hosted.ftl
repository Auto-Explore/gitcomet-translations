# Self-hosted review page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
self-hosted-page = 자체 호스팅 풀 리퀘스트 리뷰 | GitComet Pro
    .description = GitHub Enterprise Server, GitLab Self-Managed, Azure DevOps Server, Bitbucket Data Center, Gitea, Forgejo의 풀 리퀘스트를 데스크톱에서 리뷰하십시오.
    .breadcrumb = 자체 호스팅 리뷰

# Self-hosted review page: the page heading.
# origin: ai
self-hosted-heading = 자체 Git 서버의 풀 리퀘스트 리뷰

# Self-hosted review page: the introduction under the heading.
# origin: ai
self-hosted-intro = GitComet Pro는 데스크톱을 여섯 가지 자체 호스팅 Git 플랫폼에 직접 연결합니다. diff를 읽고, 줄에 의견을 남기고, 리뷰를 제출하십시오. GitLab에서는 같은 작업 공간에서 병합 요청(merge request)을 열 수 있습니다.

# Self-hosted review page: a button.
# origin: ai
self-hosted-watch-review = 리뷰 동영상 보기

# Self-hosted review page: a button.
# origin: ai
self-hosted-compare-pro-licences = Pro 라이선스 비교

# Self-hosted review page, Compatibility section: the small label above the section heading.
# origin: ai
self-hosted-hosts-kicker = 호환성

# Self-hosted review page, Compatibility section: the section heading.
# origin: ai
self-hosted-hosts-title = 어떤 자체 호스팅 서비스를 연결할 수 있습니까?

# Self-hosted review page, Compatibility section: the introduction.
# origin: ai
self-hosted-hosts-lead = 서버 버전, 프로젝트 설정, 권한은 <a class="feature-inline-link" href="https://docs.gitcomet.dev/gitcomet-pro/forge-support-matrix/">호스팅 서비스 지원 표</a>에서 확인하십시오. 사용할 수 있는 판정, 초안 처리 방식, 병합 기능은 서비스마다 다릅니다.

# Self-hosted review page, Setup section: the small label above the section heading.
# origin: ai
self-hosted-connect-kicker = 설정

# Self-hosted review page, Setup section: the section heading.
# origin: ai
self-hosted-connect-title = 기존 복제본에서 첫 리뷰까지

# Self-hosted review page, Setup section: the introduction.
# origin: ai
self-hosted-connect-lead = <a class="feature-inline-link" href="/pro/#get-started">별도의 Pro 클라이언트를 설치하고 활성화</a>하십시오. 서버에 접속할 수 있는 컴퓨터에서 평소 쓰는 저장소를 여십시오.

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-connect-host = 1. 호스팅 서비스 연결
    .body = Global Settings에서 Forge connections를 열고 Create connection을 선택합니다. 서비스 종류를 고르고 Use a token을 선택한 다음, 해당 서비스의 <a href="https://docs.gitcomet.dev/gitcomet-pro/forge-connections/">토큰 및 서버 URL 안내</a>를 따르십시오.

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-approve-one-repository = 2. 저장소 하나 승인
    .body = 연결의 Repository access를 열고 프로젝트를 선택합니다. <a href="https://docs.gitcomet.dev/gitcomet-pro/explore/">Explore</a>에서 해당 풀 리퀘스트를 여십시오. 목록이 비어 있으면 프로젝트 승인과 필터를 확인하십시오.

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-submit-review = 3. 리뷰 제출
    .body = 요청을 열고 Review를 선택합니다. 읽으면서 파일을 표시하고 의견을 추가한 다음 Finish review를 선택합니다. <a href="https://docs.gitcomet.dev/gitcomet-pro/review/">사용할 수 있는 판정을 제출</a>하십시오. 병합은 별도의 단계이므로 그 전에 파이프라인과 브랜치 규칙을 확인하십시오.

# Self-hosted review page, Setup section: a note.
# origin: ai
self-hosted-connect-note = 필요한 작업이 보이지 않으면 <a class="feature-inline-link" href="/pro/changelog/">클라이언트 버전</a>, 토큰 권한, 서버 지원 여부를 확인하십시오. <a class="feature-inline-link" href="/pro/#privacy">Pro가 리뷰 데이터를 다루는 방식</a>도 읽어 보십시오.

# Self-hosted review page, Questions section: the heading above the questions.
# origin: ai
self-hosted-questions-title = 자체 호스팅 리뷰에 관한 질문

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-my-self-hosted = 자체 호스팅 Git 서비스가 외부에 공개되어 있어야 합니까?
    .answer = 아니요. GitComet Pro는 데스크톱에서 호스팅 서비스로 직접 요청을 보냅니다. VPN 등을 통해 컴퓨터가 서버에 접속할 수 있으면 됩니다. 라이선스 활성화와 정기적인 라이선스 확인은 별도의 GitComet 계정 서비스가 처리합니다.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-connecting-forge-give = 호스팅 서비스를 연결하면 GitComet Pro가 모든 저장소에 접근할 수 있습니까?
    .answer = 아니요. 저장소는 기기마다 하나씩 승인합니다. 호스팅 서비스는 계정 권한, 토큰 범위, 프로젝트 규칙을 계속 적용합니다. Git 가져오기와 푸시는 기존 Git 인증을 그대로 사용합니다.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-where-do-forge-tokens = 호스팅 서비스 토큰과 리뷰 의견은 어디로 갑니까?
    .answer = 호스팅 서비스의 자격 증명은 운영 체제의 키체인에 저장됩니다. 게시한 의견, 승인, 병합은 호스팅 서비스로 직접 전송됩니다. 선택적 AI 기능을 켜면 그 요청은 선택한 제공업체로 전송됩니다.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-gitcomet-pro-licence-required = 리뷰에 GitComet Pro 라이선스가 필요합니까?
    .answer = 예. GitComet에서 풀 리퀘스트를 리뷰하고 제출하려면 필요합니다. 무료 데스크톱 버전에서는 로컬 브랜치를 살펴보고, 변경 사항을 비교하고, 병합 충돌을 해결할 수 있습니다.

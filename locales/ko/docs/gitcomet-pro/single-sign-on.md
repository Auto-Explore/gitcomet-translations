---
title: "싱글 사인온"
navTitle: "싱글 사인온"
description: "조직의 OpenID Connect ID 공급자를 GitComet Pro에 연결하고, 이메일 도메인을 확인하고, 싱글 사인온을 필수로 설정합니다. Microsoft Entra ID, Okta, Google Workspace, Keycloak의 클레임과 토큰 구성도 설명합니다."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 8
origin: ai
---

싱글 사인온을 사용하면 GitComet Pro 조직의 구성원이 GitComet Pro 비밀번호 대신 회사의 ID 공급자를 통해 로그인할 수 있습니다. 계정 앱에서 직접 공급자를 연결하고, 회사 이메일 도메인을 소유하고 있음을 증명하면, 모든 구성원에게 싱글 사인온을 요구할 수 있습니다.

GitComet Pro는 Microsoft Entra ID, Okta, Google Workspace, Keycloak을 비롯해 **OpenID Connect(OIDC)**를 사용하는 모든 ID 공급자를 지원합니다. SAML은 지원하지 않습니다.

## 시작하기 전에

다음이 필요합니다.

- 시트가 있는 **조직 라이선스**([요금제](../getting-started/#plans) 참고). 조직에 시트가 생기기 전까지 싱글 사인온 페이지에는 제공하는 기능만 표시되며, 모든 변경에는 시트가 필요합니다.
- 조직의 **관리자** 권한. 구성원에게는 싱글 사인온 페이지가 보이지 않습니다.
- 자신의 계정에 설정한 **2단계 인증 수단**(인증 앱 또는 보안 키). 싱글 사인온을 변경할 때 확인을 요청하며, 이것이 없으면 싱글 사인온을 필수로 설정할 수 없습니다.
- 애플리케이션을 등록하기 위한 ID 공급자 관리 콘솔 접근 권한.
- TXT 레코드 하나를 추가하기 위한 도메인 DNS 접근 권한.

[pro.gitcomet.dev/app](https://pro.gitcomet.dev/app)에서 계정 앱을 열고 **Organisation**으로 이동한 다음 **Single sign-on** 탭을 선택하십시오. 바로 가는 주소는 [pro.gitcomet.dev/app/organisation/sso](https://pro.gitcomet.dev/app/organisation/sso)입니다.

## 작동 방식

1. ID 공급자에 GitComet Pro를 애플리케이션으로 등록하고, 그 세부 정보를 **Single sign-on** 페이지에 입력합니다.
2. `example.com` 같은 회사 이메일 도메인을 추가하고, DNS TXT 레코드로 소유를 증명합니다.
3. 누군가 확인된 도메인의 주소로 로그인하면 GitComet Pro가 그 사용자를 ID 공급자로 보냅니다. 공급자는 사용자를 인증하고 누구인지 GitComet Pro에 알려 줍니다.
4. 원하면 확인된 도메인의 사용자가 처음 로그인할 때, 시트가 남아 있는 한 자동으로 조직에 참여하게 할 수 있습니다.
5. 원하면 싱글 사인온을 필수로 설정해, 확인된 도메인의 구성원이 더 이상 비밀번호로 로그인하지 못하게 할 수 있습니다.

도메인은 확인되기 전까지 아무도 이동시키지 않습니다. 확인된 도메인은 GitComet Pro 조직 하나에만 속합니다.

## 1단계: ID 공급자에 GitComet Pro 등록하기

ID 공급자에서 다음 설정으로 애플리케이션(흔히 *앱 등록*(app registration), *앱 통합*(app integration) 또는 *클라이언트*(client)라고 함)을 만드십시오.

| 설정 | 값 |
| --- | --- |
| 프로토콜 | OpenID Connect |
| 애플리케이션 유형 | 웹 애플리케이션(기밀 클라이언트라고도 함), **클라이언트 시크릿** 사용 |
| 권한 부여 유형 | 권한 부여 코드. GitComet Pro는 항상 PKCE(`S256`)를 추가합니다 |
| 리디렉션 URI | 싱글 사인온 페이지의 **Register this redirect URL with your identity provider** 아래에 표시되는 URL |
| 범위 | `openid`, `profile`, `email` |

공백이나 줄 바꿈이 함께 들어가지 않도록 리디렉션 URL은 옆에 있는 복사 버튼으로 복사하십시오. 공개 클라이언트(클라이언트 시크릿 없음)와 암시적 흐름은 지원하지 않습니다.

마치면 공급자의 세 가지 값인 **발급자 URL**, **클라이언트 ID**, **클라이언트 시크릿**을 적어 두십시오.

## 클레임과 토큰 구성

싱글 사인온 설정은 대부분 여기서 잘못되므로, 테스트하기 전에 읽어 두는 것이 좋습니다.

### GitComet Pro가 클레임을 읽는 위치

GitComet Pro는 공급자의 **userinfo 엔드포인트**에서 사용자의 클레임을 읽습니다. 공급자의 디스커버리 문서(`<issuer>/.well-known/openid-configuration`)에 `userinfo_endpoint`로 표시된 엔드포인트입니다. ID 토큰에서는 프로필 클레임을 읽지 **않습니다**.

따라서 "선택적 클레임"이나 "토큰 구성" 화면 등에서 ID 토큰에만 추가한 클레임은 GitComet Pro가 보지 못합니다. `openid`, `profile`, `email` 범위가 부여되었을 때 아래 클레임이 userinfo에서 반환되는지 확인하십시오.

### 사용하는 클레임

| 클레임 | 필수 | GitComet Pro에서의 용도 |
| --- | --- | --- |
| `sub` | 예 | 공급자에서 사용자를 나타내는 변하지 않는 식별자입니다. 사용자의 GitComet Pro 계정을 공급자와 연결합니다. 이후 로그인할 때마다 같은 `sub`를 제시해야 합니다. |
| `email` | 예 | 사용자의 이메일 주소입니다. 확인된 도메인에서는 이 값이 주소의 증거가 됩니다. 사용자는 정확히 이 주소로만 로그인하며 확인 코드는 전송되지 않습니다. |
| `given_name`, `family_name` | 아니요 | 계정의 이름과 성이며, 계정을 만들 때 설정됩니다. |
| `name` | 아니요 | 이름과 성이 없을 때 표시 이름으로 사용됩니다. |
| `email_verified` | 아니요 | 확인된 도메인에서는 필요하지 않습니다. 다른 도메인의 주소에서는 `true`이면 확인 코드를 건너뛸 수 있고, 그렇지 않으면 GitComet Pro가 코드를 이메일로 보냅니다. |

여기에서 다음과 같은 결과가 따릅니다.

- **주소가 정확히 일치해야 합니다.** 확인된 도메인에서는 공급자가 보내는 것과 다른 주소를 입력할 수 없습니다. 다른 주소를 입력하면 *"the address must be the one your identity provider signed in with."*라는 메시지가 표시됩니다.
- **`email`이 없으면 계정도 없습니다.** 공급자가 어떤 사용자의 `email`을 보내지 않으면, 그 사용자는 확인된 도메인에서 로그인을 마칠 수 없습니다. GitComet Pro를 사용할 모든 사람의 이메일 주소가 디렉터리에 있는지 확인하십시오.
- **`sub`를 그대로 유지하십시오.** 많은 공급자가 애플리케이션마다 다른 `sub`를 발급합니다. 애플리케이션을 삭제하고 새로 등록하면 기존 사용자가 새 `sub`를 받아 자신의 계정에 들어가지 못할 수 있습니다. 자격 증명을 바꾸려면 같은 애플리케이션에서 새 클라이언트 시크릿을 만드십시오.
- **이름은 한 번만 가져옵니다.** GitComet Pro는 계정을 만들 때 이름을 복사합니다. 이후 공급자에서 바뀐 내용은 복사되지 않으므로, 사용자가 GitComet Pro에서 자신의 이름을 직접 편집할 수 있습니다.

### 발급자 URL

발급자는 `/.well-known/openid-configuration`에서 OpenID Connect 디스커버리 문서를 제공하는 `https://` URL이어야 하며, 문서의 `issuer` 값이 입력한 값과 정확히 일치해야 합니다. GitComet Pro는 호스트가 사설 네트워크 주소로 확인되는 발급자를 거부하므로, 공급자는 인터넷에서 접근할 수 있어야 합니다.

## 2단계: GitComet Pro에 연결 저장하기

**Single sign-on** 페이지의 **Connection** 아래에 다음을 입력하십시오.

- **Display name**: 로그인 페이지에 표시되는 이름. 예: "Example Microsoft"
- **Issuer URL (https)**: 1단계의 값.
- **Client ID**: 1단계의 값.
- **Client secret**: 1단계의 값.

**Save connection**을 선택하고 2단계 인증을 확인하십시오. 누군가 이 연결로 로그인하기 전까지 연결에 **Waiting for the first sign-in**이 표시됩니다.

클라이언트 시크릿은 GitComet Pro의 인증 서비스에 한 번만 전달되며 다시 표시되지 않습니다. 나중에 표시 이름, 발급자, 클라이언트 ID를 바꾸려면 필드를 편집하고 저장하십시오. 현재 시크릿을 유지하려면 **Client secret**을 비워 두십시오. 시크릿을 교체하려면 공급자에서 새 시크릿을 만들어 붙여 넣고, 이전 시크릿이 만료되기 전에 저장하십시오.

## 3단계: 이메일 도메인 확인하기

**Company email domains** 아래에 `example.com` 같은 도메인을 입력하고 **Add domain**을 선택하십시오. GitComet Pro가 게시할 TXT 레코드를 보여 줍니다.

| 필드 | 값 |
| --- | --- |
| 이름 | `_gitcomet-verify.example.com` |
| 값 | `gitcomet-verify=` 뒤에 조직마다 고유한 토큰이 붙은 값 |

복사 버튼을 사용해 각 값을 정확히 복사하십시오. DNS 제공업체에서 레코드를 추가한 다음 **Verify**를 선택하십시오. 레코드가 아직 보이지 않으면 페이지에 **Verification failed**가 표시되고 레코드는 화면에 그대로 남습니다. DNS 변경이 전파되는 데 시간이 걸릴 수 있으니 기다렸다가 다시 시도하십시오.

알아 두면 좋은 점은 다음과 같습니다.

- 한 조직은 도메인을 20개까지 확인할 수 있습니다. `example.com`과 `example.co.uk`처럼 사용자의 주소에 쓰이는 도메인을 모두 추가하십시오.
- 영역의 같은 이름에 다른 TXT 레코드가 있어도 됩니다. GitComet Pro는 자신의 값과 정확히 일치하는 레코드를 찾습니다.
- **레코드를 그대로 두십시오.** GitComet Pro는 확인된 모든 도메인을 30일마다 다시 검사합니다. 레코드가 없어지면 도메인의 확인 상태가 사라지고, 자동 참여와 필수 싱글 사인온이 꺼지며, 조직 관리자에게 이메일이 전송됩니다.

## 4단계: 로그인 테스트하기

연결을 저장하면 페이지에 **Test sign-in** 링크가 표시됩니다. 이 링크는 조직의 로그인 페이지를 새 탭에서 엽니다. 이메일 주소가 확인된 도메인에 속하는 ID 공급자 계정으로 로그인하십시오.

처음으로 로그인에 성공하면 연결이 **Verified**로 표시됩니다. 실패하면 [자주 발생하는 문제](#common-problems)를 참고하십시오.

## 5단계: 참여할 수 있는 사람과 구성원의 로그인 방법 선택하기

**Access** 아래에 스위치가 두 개 있습니다.

### 확인된 도메인의 사용자가 자동으로 참여하도록 허용하기

"Let people at a verified domain join automatically" 스위치는 기본적으로 꺼져 있습니다. 켜면 확인된 도메인의 주소로 공급자를 통해 처음 로그인하는 사람이, 빈 시트가 있는 한 조직에 구성원으로 참여합니다. 자동 참여로 시트가 구매되는 일은 없습니다. 모든 시트가 사용 중이면 로그인은 되지만, 시트를 추가하거나 하나를 비울 때까지 라이선스가 없습니다.

꺼져 있으면 평소처럼 **Invitations** 탭에서 사용자를 초대하십시오.

### 구성원에게 싱글 사인온 요구하기

"Require single sign-on for members"를 켜면 확인된 도메인의 주소를 가진 구성원은 ID 공급자를 통해 로그인해야 합니다. GitComet Pro는 이들의 비밀번호, 패스키, 비밀번호 등록, 비밀번호 복구를 거부하고, 로그인 페이지에서 해당 옵션을 숨깁니다. 스위치를 켜면 공급자를 거치지 않은 구성원의 현재 세션이 종료됩니다.

다음 조건을 충족한 후에만 켤 수 있습니다.

- 누군가 이 연결로 로그인한 적이 있음(4단계)
- 확인된 도메인이 하나 이상 있음
- 자신의 계정에 2단계 인증 수단이 있음

이 가운데 아직 충족하지 못한 조건이 페이지에 표시됩니다.

**관리자에게는 대체 수단이 남습니다.** 관리자는 계속 비밀번호와 2단계 인증으로 로그인할 수 있으므로, ID 공급자에 장애가 생겨도 조직 전체가 로그인하지 못하는 일은 없습니다. 같은 이유로 싱글 사인온이 필수인 동안에는 2단계 인증 수단이 있는 구성원만 관리자로 지정할 수 있고, 마지막으로 남은 확인된 도메인은 제거할 수 없습니다.

## 공급자별 안내

### Microsoft Entra ID

1. [Microsoft Entra 관리 센터](https://entra.microsoft.com)에서 **Identity → Applications → App registrations → New registration**으로 이동합니다.
2. 이름을 입력합니다. 예: "GitComet Pro"
3. **Supported account types**에서 **Accounts in this organizational directory only**(단일 테넌트)를 선택합니다.
4. **Redirect URI**에서 플랫폼으로 **Web**을 선택하고 싱글 사인온 페이지의 리디렉션 URL을 붙여 넣습니다. **Register**를 선택합니다.
5. **Certificates & secrets → Client secrets → New client secret**으로 이동합니다. 시크릿의 **Value**를 복사합니다(*Secret ID*가 아님). Entra 시크릿은 최대 24개월 후에 만료되므로, 교체할 날짜를 캘린더에 알림으로 등록해 두십시오.
6. **Overview**에서 **Application (client) ID**와 **Directory (tenant) ID**를 복사합니다.
7. GitComet Pro에서 다음 발급자를 사용합니다.

   ```text
   https://login.microsoftonline.com/<Directory (tenant) ID>/v2.0
   ```

   테넌트 ID 대신 `common`이나 `organizations`를 사용하지 마십시오. 이 엔드포인트들은 테넌트의 발급자가 아니라 발급자 템플릿을 게시하므로 로그인 검증에 실패합니다.

**Entra ID의 클레임.** Entra의 userinfo 엔드포인트는 `sub`, `name`, `given_name`, `family_name`, `email`을 반환합니다. `email`은 이메일 주소가 있는 사용자에게만 반환됩니다. Microsoft 문서에는 userinfo 응답을 사용자 지정할 수 없다고 나와 있습니다.

- 로그인할 **모든 사용자의 Email 필드를 확인하십시오.** **Users**에서 사용자를 열고 **Properties → Contact information → Email**로 이동합니다. 사서함이 있는 사용자는 대개 이미 값이 있지만, 사서함이 없는 계정은 없는 경우가 많습니다.
- **Token configuration의 선택적 클레임은 도움이 되지 않습니다.** 선택적 클레임은 ID 토큰과 액세스 토큰을 바꾸는데, GitComet Pro는 여기서 프로필 클레임을 읽지 않습니다. 선택적 클레임을 추가할 필요는 없습니다.
- **Entra는 `email_verified`를 보내지 않습니다.** 확인된 도메인에서는 문제가 되지 않습니다. Entra 이메일이 아직 확인하지 않은 도메인에 속하는 사용자는 대신 확인 코드를 받습니다.
- **`sub`는 앱 등록마다 다릅니다.** 싱글 사인온을 사용하는 동안에는 같은 앱 등록을 유지하고, 새로 바꾸는 대신 시크릿을 교체하십시오.

기본으로 위임되는 Microsoft Graph 권한인 **User.Read**면 충분하며, 추가 권한에 대한 관리자 동의는 필요하지 않습니다. GitComet Pro를 사용할 수 있는 사람을 제한하려면 **Enterprise applications**를 열어 앱을 찾고, **Properties → Assignment required?**를 **Yes**로 설정한 다음 **Users and groups**에서 사용자나 그룹을 할당하십시오.

### Okta

1. Okta Admin Console에서 **Applications → Applications → Create App Integration**으로 이동합니다.
2. **OIDC - OpenID Connect**와 **Web Application**을 선택합니다.
3. **Grant type**에서 **Authorization Code**를 그대로 둡니다.
4. **Sign-in redirect URIs**에 싱글 사인온 페이지의 리디렉션 URL을 붙여 넣습니다. 로그아웃용 예시 URI가 필요 없으면 제거합니다.
5. **Assignments**에서 앱을 사용할 수 있는 사람을 선택하고 저장합니다.
6. 앱의 **General** 탭에서 **Client ID**와 **Client secret**을 복사합니다.
7. 발급자로 Okta 조직의 URL을 사용합니다. 예: `https://example.okta.com`. 사용자 지정 권한 부여 서버를 사용한다면 `https://example.okta.com/oauth2/default`처럼 그 서버의 발급자를 대신 사용합니다.

Okta의 userinfo 엔드포인트는 `email`과 `profile` 범위가 부여되면 `email`, `email_verified`, 프로필 이름을 반환합니다. 각 사용자의 **Primary email**이 확인된 도메인의 주소인지 확인하십시오.

### Google Workspace

1. [Google Cloud 콘솔](https://console.cloud.google.com)에서 Workspace 조직이 소유한 프로젝트를 선택하거나 새로 만듭니다.
2. **Google Auth Platform**(OAuth 동의 화면)을 엽니다. **Audience**에서 **Internal**을 선택하면 Workspace의 계정만 로그인할 수 있습니다.
3. **Clients**에서 **Create client**를 선택하고 **Web application**을 선택한 다음, **Authorized redirect URIs**에 싱글 사인온 페이지의 리디렉션 URL을 추가합니다.
4. **Client ID**와 **Client secret**을 복사합니다.
5. 발급자로 `https://accounts.google.com`을 사용합니다.

Google의 userinfo 엔드포인트는 Workspace 계정에 대해 `email`, `email_verified`, 프로필 이름을 반환합니다. 추가 구성은 필요하지 않습니다.

### Keycloak

1. 사용자가 로그인하는 realm에서 **Clients → Create client**로 이동합니다.
2. **OpenID Connect**를 선택하고 클라이언트 ID를 입력합니다. 예: `gitcomet-pro`
3. **Client authentication**을 켜고 **Standard flow**만 사용하도록 둡니다.
4. **Valid redirect URIs**에 싱글 사인온 페이지의 리디렉션 URL을 붙여 넣습니다.
5. 원하면 **Advanced → Proof Key for Code Exchange Code Challenge Method**에서 **S256**을 선택합니다. GitComet Pro는 항상 PKCE 챌린지를 보냅니다.
6. 클라이언트의 **Credentials** 탭에서 시크릿을 복사합니다.
7. realm의 발급자를 사용합니다. `https://<keycloak host>/realms/<realm>`

클라이언트 범위 `profile`과 `email`은 클라이언트에 **Default**로 할당된 상태로 두십시오. 모든 사용자에게 **Email**이 필요합니다. 주소가 확인된 도메인에 속하지 않는 사용자에게는 **Email verified**를 켜십시오. 그러지 않으면 확인 코드를 받게 됩니다.

## 자주 발생하는 문제

**회사 주소로 로그인하는 사용자가 ID 공급자로 이동하지 않습니다.** 도메인이 아직 확인되지 않았거나 주소가 다른 도메인에 속합니다. **Company email domains** 아래에서 도메인에 **Verified**가 표시되는지 확인하십시오.

**Verify를 선택하면 "Verification failed"가 표시됩니다.** GitComet Pro가 아직 TXT 레코드를 찾지 못했습니다. 불필요한 따옴표나 공백 없이 레코드의 이름과 값이 페이지와 같은지 확인하고, DNS가 전파된 후 다시 시도하십시오. `dig TXT _gitcomet-verify.example.com` 또는 `nslookup -type=TXT _gitcomet-verify.example.com`으로 직접 확인할 수 있습니다.

**"The address must be the one your identity provider signed in with."** 입력한 주소가 공급자가 보낸 `email`과 다르거나, 공급자가 `email`을 보내지 않았습니다. Entra ID에서는 사용자의 Email 필드를 확인하십시오. 다른 공급자에서는 `email` 범위가 부여되었는지, userinfo가 `email`을 반환하는지 확인하십시오.

**코드로 이메일을 확인하라는 요청이 표시됩니다.** 주소가 확인된 도메인에 속하지 않고, 공급자가 `email_verified: true`를 보내지 않았습니다. 도메인을 확인하거나, 사용자에게 코드를 한 번 입력하도록 안내하십시오.

**"Require single sign-on for members"를 켤 수 없습니다.** 부족한 항목이 페이지에 표시됩니다. 성공한 테스트 로그인, 확인된 도메인, 자신의 계정에 설정한 2단계 인증 수단 중 하나입니다.

**ID 공급자에서 제거한 사용자가 여전히 GitComet Pro를 사용할 수 있습니다.** 공급자에서 사용자를 제거하면 다음 로그인이 차단됩니다. 이미 열려 있는 세션은 만료될 때까지 유지됩니다. GitComet Pro의 조직에서도 사용자를 제거하십시오. 그러면 시트도 비워집니다.

**공급자에서 애플리케이션을 다시 만든 후 로그인에 실패합니다.** 새 애플리케이션이 사용자에게 새 `sub`를 발급해 계정과 더 이상 일치하지 않을 수 있습니다. 가능하면 원래 애플리케이션으로 돌아가십시오. 그럴 수 없으면 지원팀에 문의하십시오.

해결되지 않으면 조직 이름과 오류에 표시된 참조 번호(있는 경우)를 적어 [gitcomet@gitcomet.dev](mailto:gitcomet@gitcomet.dev)로 문의하십시오.

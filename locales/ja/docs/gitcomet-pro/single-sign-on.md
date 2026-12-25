---
title: "シングルサインオン"
navTitle: "シングルサインオン"
description: "組織のOpenID Connect対応IDプロバイダーをGitComet Proに接続し、メールドメインを確認して、シングルサインオンを必須にします。Microsoft Entra ID、Okta、Google Workspace、Keycloakでのクレームとトークンの設定も説明します。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 8
origin: ai
---

シングルサインオンを使うと、GitComet Proの組織のメンバーは、GitComet Proのパスワードの代わりに会社のIDプロバイダーを通してサインインできます。アカウントアプリから自分でプロバイダーを接続し、会社のメールドメインを所有していることを証明すれば、すべてのメンバーにシングルサインオンを必須にできます。

GitComet Proは、Microsoft Entra ID、Okta、Google Workspace、Keycloakなど、**OpenID Connect (OIDC)**に対応したすべてのIDプロバイダーで使えます。SAMLには対応していません。

## 始める前に

必要なもの：

- シートのある**組織ライセンス**（[プラン](../getting-started/#plans)を参照）。組織にシートがない間、シングルサインオンのページには機能の説明だけが表示されます。変更にはすべてシートが必要です。
- 組織の**管理者**であること。メンバーにはシングルサインオンのページは表示されません。
- 自分のアカウントの**2要素目の認証**（認証アプリまたはセキュリティキー）。シングルサインオンの変更時に確認を求められます。これがないと、シングルサインオンを必須にできません。
- アプリケーションを登録するための、IDプロバイダーの管理コンソールへのアクセス。
- TXTレコードを1つ追加するための、ドメインのDNSへのアクセス。

[pro.gitcomet.dev/app](https://pro.gitcomet.dev/app)でアカウントアプリを開き、**Organisation**に移動して、**Single sign-on**タブを選びます。直接のアドレスは[pro.gitcomet.dev/app/organisation/sso](https://pro.gitcomet.dev/app/organisation/sso)です。

## 仕組み

1. IDプロバイダーにGitComet Proをアプリケーションとして登録し、その情報を**Single sign-on**ページに入力します。
2. `example.com`のような会社のメールドメインを追加し、DNSのTXTレコードで所有を証明します。
3. 確認済みドメインのアドレスで誰かがサインインすると、GitComet ProはそのユーザーをIDプロバイダーに送ります。プロバイダーが本人を認証し、誰であるかをGitComet Proに伝えます。
4. 必要に応じて、確認済みドメインのユーザーが初めてサインインしたときに、シートが残っている限り自動的に組織に参加するようにできます。
5. 必要に応じて、シングルサインオンを必須にし、確認済みドメインのメンバーがパスワードでサインインできないようにします。

ドメインは、確認されるまで誰も転送しません。確認済みのドメインは、1つのGitComet Proの組織だけに属します。

## 手順1：IDプロバイダーにGitComet Proを登録する

IDプロバイダーで、次の設定のアプリケーションを作成します（*アプリの登録* (app registration)、*アプリ統合* (app integration)、*クライアント* (client)などと呼ばれます）。

| 設定 | 値 |
| --- | --- |
| プロトコル | OpenID Connect |
| アプリケーションの種類 | Webアプリケーション（コンフィデンシャルクライアントとも呼ばれます）。**クライアントシークレット**が必要です |
| グラントタイプ | 認可コード。GitComet Proは常にPKCE (`S256`)を加えます |
| リダイレクトURI | シングルサインオンのページの**Register this redirect URL with your identity provider**の下に表示されるURL |
| スコープ | `openid`, `profile`, `email` |

空白や改行が入らないように、リダイレクトURLは横にあるコピーボタンでコピーしてください。パブリッククライアント（クライアントシークレットなし）とインプリシットフローには対応していません。

終わったら、プロバイダーの3つの値を控えておきます。**発行者のURL**、**クライアントID**、**クライアントシークレット**です。

## クレームとトークンの設定

シングルサインオンの設定は、ほとんどの場合ここでつまずきます。テストの前に読んでおくことをおすすめします。

### GitComet Proがクレームを読み取る場所

GitComet Proは、プロバイダーの**userinfoエンドポイント**からユーザーのクレームを読み取ります。これは、`<issuer>/.well-known/openid-configuration`にあるプロバイダーのディスカバリードキュメントで`userinfo_endpoint`と示されているものです。IDトークンからはプロフィールのクレームを読み取り**ません**。

そのため、「オプションのクレーム」や「トークン構成」の画面などでIDトークンだけに追加したクレームは、GitComet Proには見えません。`openid`、`profile`、`email`のスコープが許可されたときに、userinfoから次のクレームが返ることを確認してください。

### 使用するクレーム

| クレーム | 必須 | GitComet Proでの使い方 |
| --- | --- | --- |
| `sub` | はい | プロバイダーでのユーザーの安定した識別子です。ユーザーのGitComet Proアカウントをプロバイダーに結び付けます。以後のサインインでは、毎回同じ`sub`が必要です。 |
| `email` | はい | ユーザーのメールアドレスです。確認済みドメインでは、これがアドレスの証明になります。ユーザーはこのアドレスでだけサインインし、確認コードは送られません。 |
| `given_name`, `family_name` | いいえ | アカウントの名と姓です。アカウントの作成時に設定されます。 |
| `name` | いいえ | 名と姓がないときに、表示名として使います。 |
| `email_verified` | いいえ | 確認済みドメインでは不要です。ほかのドメインのアドレスでは、`true`なら確認コードを省略できます。それ以外の場合は、GitComet Proがコードをメールで送ります。 |

ここから、次のことがいえます。

- **アドレスは完全に一致する必要があります。** 確認済みドメインでは、プロバイダーが送るものと違うアドレスは入力できません。入力すると、*「the address must be the one your identity provider signed in with.」*と表示されます。
- **`email`がなければ、アカウントは作れません。** プロバイダーがあるユーザーの`email`を送らない場合、そのユーザーは確認済みドメインでのサインインを完了できません。GitComet Proを使う全員のメールアドレスがディレクトリにあることを確認してください。
- **`sub`を変えないでください。** 多くのプロバイダーは、アプリケーションごとに異なる`sub`を発行します。アプリケーションを削除して新しく登録すると、既存のユーザーの`sub`が変わり、自分のアカウントに入れなくなることがあります。認証情報を変えるときは、同じアプリケーションで新しいクライアントシークレットを作成してください。
- **名前が取り込まれるのは一度だけです。** GitComet Proは、アカウントの作成時に名前をコピーします。その後のプロバイダーでの変更は反映されないため、ユーザーは自分の名前をGitComet Proで編集できます。

### 発行者のURL

発行者は、`/.well-known/openid-configuration`でOpenID Connectのディスカバリードキュメントを提供する`https://`のURLでなければなりません。また、その`issuer`の値は、入力した値と完全に一致する必要があります。GitComet Proは、ホストがプライベートネットワークのアドレスに解決される発行者を拒否します。そのため、プロバイダーにはインターネットから到達できる必要があります。

## 手順2：GitComet Proに接続を保存する

**Single sign-on**ページの**Connection**で、次の項目を入力します。

- **Display name**：サインインページに表示される名前。例：「Example Microsoft」
- **Issuer URL (https)**：手順1の値。
- **Client ID**：手順1の値。
- **Client secret**：手順1の値。

**Save connection**を選び、2要素目の認証を確認します。誰かがこの接続でサインインするまで、接続には**Waiting for the first sign-in**と表示されます。

クライアントシークレットは、GitComet Proの認証サービスに一度だけ渡され、再び表示されることはありません。表示名、発行者、クライアントIDを後で変更するには、フィールドを編集して保存します。今のシークレットをそのまま使う場合は、**Client secret**を空のままにします。シークレットをローテーションするには、プロバイダーで新しいシークレットを作成して貼り付け、古いものの期限が切れる前に保存します。

## 手順3：メールドメインを確認する

**Company email domains**に、`example.com`のようなドメインを入力し、**Add domain**を選びます。公開するTXTレコードが、GitComet Proに表示されます。

| フィールド | 値 |
| --- | --- |
| 名前 | `_gitcomet-verify.example.com` |
| 値 | `gitcomet-verify=`に、組織に固有のトークンを続けたもの |

コピーボタンを使って、それぞれの値を正確にコピーします。DNSプロバイダーでレコードを追加してから、**Verify**を選びます。レコードがまだ見えない場合は、ページに**Verification failed**と表示され、レコードは画面に残ります。DNSの変更が行き渡るまで時間がかかることがあります。しばらく待ってから、もう一度試してください。

知っておきたいこと：

- 1つの組織で確認できるドメインは20個までです。`example.com`と`example.co.uk`のように、ユーザーのアドレスで使うドメインをすべて追加してください。
- ゾーンの同じ名前に、ほかのTXTレコードがあってもかまいません。GitComet Proは、値が完全に一致するものを探します。
- **レコードは残しておいてください。** GitComet Proは、確認済みのドメインを30日ごとに確認し直します。レコードがなくなっていると、そのドメインは確認済みではなくなり、自動参加とシングルサインオンの必須化がオフになり、組織の管理者にメールが届きます。

## 手順4：サインインをテストする

接続を保存すると、ページに**Test sign-in**リンクが表示されます。リンクを選ぶと、組織のサインインページが新しいタブで開きます。メールアドレスが確認済みドメインのものである、IDプロバイダーのアカウントでサインインしてください。

最初のサインインに成功すると、接続に**Verified**と表示されます。失敗した場合は、[よくある問題](#common-problems)をご覧ください。

## 手順5：参加できるユーザーとサインインの方法を選ぶ

**Access**には2つのスイッチがあります。

### 確認済みドメインのユーザーの自動参加を許可する

スイッチ「Let people at a verified domain join automatically」は、初期状態ではオフです。オンにすると、確認済みドメインのアドレスを持つユーザーがプロバイダーを通して初めてサインインしたときに、空いているシートがあれば、メンバーとして組織に参加します。自動参加でシートが購入されることはありません。すべてのシートが使われている場合、ユーザーはサインインできますが、シートを追加するか空けるまでライセンスはありません。

オフのときは、これまでどおり**Invitations**タブからユーザーを招待します。

### メンバーにシングルサインオンを必須にする

「Require single sign-on for members」をオンにすると、確認済みドメインのアドレスを持つメンバーは、IDプロバイダーを通してサインインする必要があります。GitComet Proは、そのメンバーのパスワード、パスキー、パスワードの登録、パスワードの復旧を拒否し、サインインページでこれらの選択肢を隠します。オンにした時点で、プロバイダーを通していないメンバーの現在のセッションは終了します。

オンにできるのは、次の条件をすべて満たした後だけです。

- 誰かがこの接続でサインインしたことがある（手順4）
- 少なくとも1つのドメインが確認済みである
- 自分のアカウントに2要素目の認証がある

まだ満たしていない条件は、ページに表示されます。

**管理者には予備の方法が残ります。** 管理者は引き続きパスワードと2要素目の認証でサインインできるため、IDプロバイダーに障害が起きても、組織が締め出されることはありません。同じ理由で、シングルサインオンが必須の間は、2要素目の認証があるメンバーだけを管理者にでき、最後の確認済みドメインは削除できません。

## プロバイダー別のガイド

### Microsoft Entra ID

1. [Microsoft Entra管理センター](https://entra.microsoft.com)で、**Identity → Applications → App registrations → New registration**に移動します。
2. 名前を入力します。例：「GitComet Pro」
3. **Supported account types**で、**Accounts in this organizational directory only**（シングルテナント）を選びます。
4. **Redirect URI**で、プラットフォームに**Web**を選び、シングルサインオンのページのリダイレクトURLを貼り付けます。**Register**を選びます。
5. **Certificates & secrets → Client secrets → New client secret**に移動します。シークレットの**Value**をコピーします（*Secret ID*ではありません）。Entraのシークレットには最長24か月の期限があります。ローテーションを忘れないように、カレンダーに予定を入れておいてください。
6. **Overview**から、**Application (client) ID**と**Directory (tenant) ID**をコピーします。
7. GitComet Proでは、次の発行者を使います。

   ```text
   https://login.microsoftonline.com/<Directory (tenant) ID>/v2.0
   ```

   テナントIDの代わりに`common`や`organizations`を使わないでください。これらのエンドポイントは、テナントの発行者ではなく発行者のテンプレートを公開しているため、サインインの検証に失敗します。

**Entra IDのクレーム。** Entraのuserinfoエンドポイントは、`sub`、`name`、`given_name`、`family_name`、`email`を返します。`email`が返るのは、メールアドレスを持つユーザーだけです。Microsoftのドキュメントには、userinfoの応答はカスタマイズできないと書かれています。

- **サインインする全ユーザーのEmailフィールドを確認してください。** **Users**でユーザーを開き、**Properties → Contact information → Email**を見ます。メールボックスのあるユーザーには、たいていすでに入っています。メールボックスのないアカウントでは、入っていないことがよくあります。
- **Token configurationのオプションのクレームは役に立ちません。** そこで変わるのはIDトークンとアクセストークンですが、GitComet Proはプロフィールのクレームをそこから読み取りません。オプションのクレームを追加する必要はありません。
- **Entraは`email_verified`を送りません。** 確認済みドメインでは問題になりません。Entraのメールアドレスがまだ確認していないドメインのものである場合、そのユーザーには確認コードが届きます。
- **`sub`はアプリの登録に固有です。** シングルサインオンを使う間は同じアプリの登録を使い続け、置き換えるのではなくシークレットをローテーションしてください。

既定で委任されるMicrosoft Graphのアクセス許可**User.Read**で十分です。追加のアクセス許可に対する管理者の同意は必要ありません。GitComet Proを使えるユーザーを制限するには、**Enterprise applications**を開いてアプリを見つけ、**Properties → Assignment required?**を**Yes**にして、**Users and groups**でユーザーまたはグループを割り当てます。

### Okta

1. Okta Admin Consoleで、**Applications → Applications → Create App Integration**に移動します。
2. **OIDC - OpenID Connect**と**Web Application**を選びます。
3. **Grant type**は、**Authorization Code**のままにします。
4. **Sign-in redirect URIs**に、シングルサインオンのページのリダイレクトURLを貼り付けます。サインアウト用の例のURIは、不要なら削除します。
5. **Assignments**で、アプリを使えるユーザーを選んで保存します。
6. アプリの**General**タブから、**Client ID**と**Client secret**をコピーします。
7. 発行者には、OktaのOrganizationのURLを使います。例：`https://example.okta.com`。カスタム認可サーバーを使っている場合は、代わりにその発行者を使います。例：`https://example.okta.com/oauth2/default`

Oktaのuserinfoエンドポイントは、`email`と`profile`のスコープが許可されていると、`email`、`email_verified`、プロフィールの名前を返します。各ユーザーの**Primary email**が、確認済みドメインのアドレスになっていることを確認してください。

### Google Workspace

1. [Google Cloudコンソール](https://console.cloud.google.com)で、Workspaceの組織が所有するプロジェクトを選ぶか、作成します。
2. **Google Auth Platform**（OAuth同意画面）を開きます。**Audience**で**Internal**を選ぶと、Workspaceのアカウントだけがサインインできます。
3. **Clients**で**Create client**を選び、**Web application**を選んで、**Authorized redirect URIs**にシングルサインオンのページのリダイレクトURLを追加します。
4. **Client ID**と**Client secret**をコピーします。
5. 発行者には`https://accounts.google.com`を使います。

Googleのuserinfoエンドポイントは、Workspaceアカウントに対して`email`、`email_verified`、プロフィールの名前を返します。追加の設定は必要ありません。

### Keycloak

1. ユーザーがサインインするrealmで、**Clients → Create client**に移動します。
2. **OpenID Connect**を選び、クライアントIDを入力します。例：`gitcomet-pro`
3. **Client authentication**をオンにし、**Standard flow**だけを有効にしておきます。
4. **Valid redirect URIs**に、シングルサインオンのページのリダイレクトURLを貼り付けます。
5. 必要に応じて、**Advanced → Proof Key for Code Exchange Code Challenge Method**で**S256**を選びます。GitComet Proは常にPKCEのチャレンジを送ります。
6. クライアントの**Credentials**タブからシークレットをコピーします。
7. realmの発行者を使います：`https://<keycloak host>/realms/<realm>`

クライアントスコープの`profile`と`email`は、クライアントに**Default**として割り当てたままにします。すべてのユーザーに**Email**が必要です。アドレスが確認済みドメインのものでないユーザーについては、**Email verified**をオンにします。オンにしないと、確認コードが送られます。

## よくある問題

**会社のアドレスでサインインしたユーザーが、IDプロバイダーに送られない。** ドメインがまだ確認されていないか、アドレスが別のドメインのものです。**Company email domains**で、そのドメインに**Verified**と表示されていることを確認してください。

**Verifyで「Verification failed」と表示される。** GitComet ProがTXTレコードをまだ見つけられません。余分な引用符や空白がないか、レコードの名前と値をページと照らし合わせ、DNSの変更が行き渡ってからもう一度試してください。`dig TXT _gitcomet-verify.example.com`または`nslookup -type=TXT _gitcomet-verify.example.com`で自分でも確認できます。

**「The address must be the one your identity provider signed in with.」** 入力したアドレスが、プロバイダーの送った`email`と違うか、プロバイダーが`email`を送っていません。Entra IDでは、ユーザーのEmailフィールドを確認してください。それ以外では、`email`のスコープが許可されていることと、userinfoが`email`を返すことを確認してください。

**コードによるメールアドレスの確認を求められる。** アドレスが確認済みドメインのものではなく、プロバイダーが`email_verified: true`を送っていません。ドメインを確認済みにするか、コードを一度入力してもらってください。

**「Require single sign-on for members」をオンにできない。** 足りないものがページに表示されます。サインインのテストの成功、確認済みドメイン、自分のアカウントの2要素目の認証のいずれかです。

**IDプロバイダーから削除したユーザーが、まだGitComet Proを使える。** プロバイダーから削除すると、次回のサインインができなくなります。すでに開いているセッションは、期限が切れるまで続きます。GitComet Proの組織からも削除してください。そのシートも空きます。

**プロバイダーでアプリケーションを作り直した後、サインインに失敗する。** 新しいアプリケーションでは、ユーザーに新しい`sub`が割り当てられ、アカウントと一致しなくなることがあります。できれば元のアプリケーションに戻してください。戻せない場合は、サポートにご連絡ください。

解決しない場合は、組織名と、エラーに参照番号が表示されていればその番号を添えて、[gitcomet@gitcomet.dev](mailto:gitcomet@gitcomet.dev)にご連絡ください。

---
title: "Inicio de sesión único"
navTitle: "Inicio de sesión único"
description: "Conecta el proveedor de identidad OpenID Connect de tu organización con GitComet Pro, verifica tu dominio de correo y exige el inicio de sesión único. Incluye la configuración de claims y tokens para Microsoft Entra ID, Okta, Google Workspace y Keycloak."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 8
origin: ai
---

Con el inicio de sesión único, las personas de tu organización de GitComet Pro entran a través del proveedor de identidad de tu empresa en lugar de usar una contraseña de GitComet Pro. Conectas el proveedor desde la aplicación de cuenta, demuestras que el dominio de correo de la empresa es tuyo y después puedes exigir el inicio de sesión único a todos los miembros.

GitComet Pro admite cualquier proveedor de identidad que use **OpenID Connect (OIDC)**, como Microsoft Entra ID, Okta, Google Workspace y Keycloak. No se admite SAML.

## Antes de empezar

Necesitas:

- una **Licencia para organizaciones** con puestos (consulta los [planes](../getting-started/#plans)). Mientras la organización no tenga puestos, la página de inicio de sesión único solo muestra lo que ofrece, y todos los cambios los requieren.
- ser **administrador** de la organización. Los miembros no ven la página de inicio de sesión único.
- un **segundo factor** (una aplicación de autenticación o una llave de seguridad) en tu propia cuenta. Los cambios del inicio de sesión único piden que lo confirmes, y sin él no puedes exigir el inicio de sesión único.
- acceso a la consola de administración de tu proveedor de identidad, para registrar una aplicación.
- acceso al DNS de tu dominio, para añadir un registro TXT.

Abre la aplicación de cuenta en [pro.gitcomet.dev/app](https://pro.gitcomet.dev/app), ve a **Organisation** y elige la pestaña **Single sign-on**. La dirección directa es [pro.gitcomet.dev/app/organisation/sso](https://pro.gitcomet.dev/app/organisation/sso).

## Cómo funciona

1. Registras GitComet Pro como aplicación en tu proveedor de identidad e introduces sus datos en la página **Single sign-on**.
2. Añades el dominio de correo de tu empresa, por ejemplo `example.com`, y demuestras que es tuyo con un registro TXT de DNS.
3. Cuando alguien inicia sesión con una dirección de un dominio verificado, GitComet Pro lo envía a tu proveedor de identidad. Tu proveedor autentica a esa persona y le dice a GitComet Pro quién es.
4. Si quieres, las personas de un dominio verificado se unen automáticamente a la organización la primera vez que inician sesión, mientras queden puestos.
5. Si quieres, exiges el inicio de sesión único para que los miembros de un dominio verificado ya no puedan entrar con contraseña.

Un dominio no redirige a nadie hasta que está verificado. Un dominio verificado pertenece a una sola organización de GitComet Pro.

## Paso 1: registrar GitComet Pro en tu proveedor de identidad

Crea una aplicación (a menudo llamada *registro de aplicación* (app registration), *integración de aplicación* (app integration) o *cliente* (client)) en tu proveedor de identidad con estos ajustes:

| Ajuste | Valor |
| --- | --- |
| Protocolo | OpenID Connect |
| Tipo de aplicación | Aplicación web, también llamada cliente confidencial, con un **secreto de cliente** |
| Tipo de concesión | Código de autorización. GitComet Pro siempre añade PKCE (`S256`) |
| URI de redirección | La URL que aparece bajo **Register this redirect URL with your identity provider** en la página de inicio de sesión único |
| Alcances | `openid`, `profile`, `email` |

Copia la URL de redirección con el botón de copiar que tiene al lado, para que no se añadan espacios ni saltos de línea. No se admiten los clientes públicos (sin secreto de cliente) ni el flujo implícito.

Al terminar, anota tres valores de tu proveedor: la **URL del emisor**, el **ID de cliente** y el **secreto de cliente**.

## Configuración de claims y tokens

Aquí es donde falla la mayoría de las configuraciones de inicio de sesión único, así que conviene leer esta sección antes de hacer pruebas.

### De dónde lee GitComet Pro los claims

GitComet Pro lee los claims de la persona en el **endpoint userinfo** de tu proveedor, el que aparece como `userinfo_endpoint` en el documento de descubrimiento del proveedor, en `<issuer>/.well-known/openid-configuration`. **No** lee los claims del perfil en el token de ID.

Por eso, GitComet Pro no ve un claim que solo añadas al token de ID, por ejemplo en una pantalla de «claims opcionales» o de «configuración de tokens». Asegúrate de que userinfo devuelva los claims siguientes cuando se conceden los alcances `openid`, `profile` y `email`.

### Los claims

| Claim | Obligatorio | Qué hace GitComet Pro con él |
| --- | --- | --- |
| `sub` | Sí | El identificador estable de la persona en tu proveedor. Vincula su cuenta de GitComet Pro con tu proveedor: todos los inicios de sesión posteriores deben presentar el mismo `sub`. |
| `email` | Sí | La dirección de correo de la persona. En un dominio verificado, sirve como prueba de la dirección: la persona entra exactamente con esta dirección y no recibe un código de confirmación. |
| `given_name`, `family_name` | No | El nombre y los apellidos de la cuenta, que se establecen al crearla. |
| `name` | No | Se usa como nombre visible cuando faltan el nombre y los apellidos. |
| `email_verified` | No | No hace falta en un dominio verificado. Para una dirección de cualquier otro dominio, `true` permite omitir el código de confirmación; si no, GitComet Pro envía uno por correo. |

De esto se derivan algunas consecuencias:

- **La dirección debe coincidir exactamente.** En un dominio verificado, nadie puede escribir una dirección distinta de la que envía tu proveedor. Si alguien lo intenta, ve *«the address must be the one your identity provider signed in with.»*
- **Sin `email` no hay cuenta.** Si tu proveedor no envía ningún `email` para alguien, esa persona no puede terminar de iniciar sesión en un dominio verificado. Comprueba que todas las personas que vayan a usar GitComet Pro tengan una dirección de correo en tu directorio.
- **Mantén estable `sub`.** Muchos proveedores emiten un `sub` distinto para cada aplicación. Si eliminas la aplicación y registras otra, las personas que ya la usaban pueden recibir un `sub` nuevo y dejar de tener acceso a sus cuentas. Para cambiar las credenciales, crea un secreto de cliente nuevo en la misma aplicación.
- **Los nombres se importan una sola vez.** GitComet Pro copia los nombres al crear la cuenta. Los cambios posteriores en tu proveedor no se copian, así que cada persona puede editar su propio nombre en GitComet Pro.

### URL del emisor

El emisor debe ser una URL `https://` que sirva un documento de descubrimiento de OpenID Connect en `/.well-known/openid-configuration`, y su valor `issuer` debe coincidir exactamente con lo que introduzcas. GitComet Pro rechaza un emisor cuyo host se resuelva en una dirección de red privada, así que el proveedor debe ser accesible desde internet.

## Paso 2: guardar la conexión en GitComet Pro

En la página **Single sign-on**, bajo **Connection**, introduce:

- **Display name**: lo que ven las personas en la página de inicio de sesión, por ejemplo «Example Microsoft».
- **Issuer URL (https)**: del paso 1.
- **Client ID**: del paso 1.
- **Client secret**: del paso 1.

Selecciona **Save connection** y confirma tu segundo factor. La conexión muestra **Waiting for the first sign-in** hasta que alguien inicia sesión a través de ella.

El secreto de cliente se pasa una sola vez al servicio de identidad de GitComet Pro y no se vuelve a mostrar nunca. Para cambiar más adelante el nombre visible, el emisor o el ID de cliente, edita los campos y guarda; deja **Client secret** vacío para conservar el secreto actual. Para rotar el secreto, crea uno nuevo en tu proveedor, pégalo y guarda antes de que caduque el anterior.

## Paso 3: verificar tu dominio de correo

Bajo **Company email domains**, introduce tu dominio, por ejemplo `example.com`, y selecciona **Add domain**. GitComet Pro muestra un registro TXT para publicar:

| Campo | Valor |
| --- | --- |
| Nombre | `_gitcomet-verify.example.com` |
| Valor | `gitcomet-verify=` seguido de un token exclusivo de tu organización |

Usa los botones de copiar para copiar cada valor con exactitud. Añade el registro en tu proveedor de DNS y después selecciona **Verify**. Si el registro todavía no es visible, la página muestra **Verification failed** y mantiene el registro en pantalla. Los cambios de DNS pueden tardar en propagarse; espera y vuelve a intentarlo.

Conviene saber lo siguiente:

- Una organización puede verificar hasta 20 dominios. Añade todos los dominios que usen las direcciones de tu gente, por ejemplo `example.com` y `example.co.uk`.
- Tu zona puede tener otros registros TXT con el mismo nombre. GitComet Pro busca una coincidencia exacta con su valor.
- **Mantén el registro en su sitio.** GitComet Pro vuelve a comprobar cada dominio verificado cada 30 días. Si el registro ya no está, el dominio pierde la verificación, se desactivan la incorporación automática y el inicio de sesión único obligatorio, y los administradores de la organización reciben un correo.

## Paso 4: probar el inicio de sesión

Una vez guardada la conexión, la página muestra el enlace **Test sign-in**. Abre la página de inicio de sesión de tu organización en una pestaña nueva. Inicia sesión con una cuenta de tu proveedor de identidad cuya dirección de correo sea de un dominio verificado.

El primer inicio de sesión correcto marca la conexión como **Verified**. Si falla, consulta los [problemas frecuentes](#common-problems).

## Paso 5: elegir quién puede unirse y cómo entran los miembros

Bajo **Access** hay dos interruptores.

### Permitir que las personas de un dominio verificado se unan automáticamente

El interruptor «Let people at a verified domain join automatically» está desactivado de forma predeterminada. Cuando está activado, una persona que inicia sesión por primera vez a través de tu proveedor con una dirección de un dominio verificado se une a la organización como miembro, siempre que haya un puesto libre. La incorporación automática nunca compra un puesto: si todos están ocupados, la persona inicia sesión pero no tiene licencia hasta que añadas puestos o liberes uno.

Cuando está desactivado, invita a las personas desde la pestaña **Invitations** como siempre.

### Exigir el inicio de sesión único a los miembros

Cuando «Require single sign-on for members» está activado, los miembros con una dirección de un dominio verificado deben iniciar sesión a través de tu proveedor de identidad. GitComet Pro rechaza su contraseña, su clave de acceso, el registro de una contraseña y su recuperación, y oculta esas opciones en la página de inicio de sesión. Al activarlo, terminan las sesiones abiertas de los miembros que no vinieron a través de tu proveedor.

Solo puedes activarlo cuando:

- alguien haya iniciado sesión a través de la conexión (paso 4),
- haya al menos un dominio verificado y
- tengas un segundo factor en tu propia cuenta.

La página enumera lo que todavía falta.

**Los administradores conservan una alternativa.** Los administradores pueden seguir entrando con su contraseña y su segundo factor, así que una caída de tu proveedor de identidad no puede dejar fuera a tu organización. Por la misma razón, mientras el inicio de sesión único sea obligatorio, un miembro solo puede pasar a ser administrador si tiene un segundo factor, y no se puede quitar el último dominio verificado.

## Guías por proveedor

### Microsoft Entra ID

1. En el [centro de administración de Microsoft Entra](https://entra.microsoft.com), ve a **Identity → Applications → App registrations → New registration**.
2. Introduce un nombre, por ejemplo «GitComet Pro».
3. En **Supported account types**, elige **Accounts in this organizational directory only** (un solo inquilino).
4. En **Redirect URI**, elige la plataforma **Web** y pega la URL de redirección de la página de inicio de sesión único. Selecciona **Register**.
5. Ve a **Certificates & secrets → Client secrets → New client secret**. Copia el **Value** del secreto (no el *Secret ID*). Los secretos de Entra caducan, como máximo a los 24 meses; pon un recordatorio en tu calendario para rotarlo.
6. En **Overview**, copia el **Application (client) ID** y el **Directory (tenant) ID**.
7. En GitComet Pro, usa el emisor:

   ```text
   https://login.microsoftonline.com/<Directory (tenant) ID>/v2.0
   ```

   No uses `common` ni `organizations` en lugar del ID del inquilino. Esos endpoints publican una plantilla de emisor y no el emisor de tu inquilino, y el inicio de sesión no supera la validación.

**Claims en Entra ID.** El endpoint userinfo de Entra devuelve `sub`, `name`, `given_name`, `family_name` y `email`. Solo devuelve `email` para un usuario que tenga una dirección de correo. Microsoft documenta que la respuesta de userinfo no se puede personalizar:

- **Comprueba el campo Email de cada usuario** que vaya a iniciar sesión: en **Users**, abre el usuario y después **Properties → Contact information → Email**. Los usuarios con buzón suelen tenerlo ya; las cuentas sin buzón, a menudo no.
- **Los claims opcionales de Token configuration no ayudan.** Cambian los tokens de ID y de acceso, y GitComet Pro no lee en ellos los claims del perfil. No necesitas añadir ningún claim opcional.
- **Entra no envía `email_verified`.** En un dominio verificado, esto no importa. Si el correo de alguien en Entra es de un dominio que no has verificado, esa persona recibe un código de confirmación.
- **`sub` es específico del registro de la aplicación.** Conserva el mismo registro mientras uses el inicio de sesión único, y rota su secreto en lugar de reemplazar el registro.

El permiso delegado predeterminado de Microsoft Graph, **User.Read**, es suficiente; no hace falta el consentimiento de un administrador para permisos adicionales. Para limitar quién puede usar GitComet Pro, abre **Enterprise applications**, busca la aplicación, pon **Properties → Assignment required?** en **Yes** y asigna usuarios o grupos en **Users and groups**.

### Okta

1. En la Okta Admin Console, ve a **Applications → Applications → Create App Integration**.
2. Elige **OIDC - OpenID Connect** y **Web Application**.
3. En **Grant type**, deja **Authorization Code**.
4. En **Sign-in redirect URIs**, pega la URL de redirección de la página de inicio de sesión único. Quita el URI de ejemplo para cerrar sesión si no lo necesitas.
5. En **Assignments**, elige quién puede usar la aplicación y guarda.
6. Copia el **Client ID** y un **Client secret** de la pestaña **General** de la aplicación.
7. Usa como emisor la URL de tu organización de Okta, por ejemplo `https://example.okta.com`. Si usas un servidor de autorización personalizado, usa su emisor, por ejemplo `https://example.okta.com/oauth2/default`.

El endpoint userinfo de Okta devuelve `email`, `email_verified` y los nombres del perfil cuando se conceden los alcances `email` y `profile`. Asegúrate de que el **Primary email** de cada usuario sea su dirección en tu dominio verificado.

### Google Workspace

1. En la [consola de Google Cloud](https://console.cloud.google.com), elige o crea un proyecto que pertenezca a tu organización de Workspace.
2. Abre **Google Auth Platform** (la pantalla de consentimiento de OAuth). En **Audience**, elige **Internal**, para que solo puedan iniciar sesión las cuentas de tu Workspace.
3. En **Clients**, selecciona **Create client**, elige **Web application** y añade la URL de redirección de la página de inicio de sesión único en **Authorized redirect URIs**.
4. Copia el **Client ID** y el **Client secret**.
5. Usa el emisor `https://accounts.google.com`.

El endpoint userinfo de Google devuelve `email`, `email_verified` y los nombres del perfil para las cuentas de Workspace. No hace falta ninguna configuración adicional.

### Keycloak

1. En el realm en el que inicia sesión tu gente, ve a **Clients → Create client**.
2. Elige **OpenID Connect** e introduce un ID de cliente, por ejemplo `gitcomet-pro`.
3. Activa **Client authentication** y deja habilitado solo **Standard flow**.
4. En **Valid redirect URIs**, pega la URL de redirección de la página de inicio de sesión único.
5. Si quieres, en **Advanced → Proof Key for Code Exchange Code Challenge Method**, elige **S256**. GitComet Pro siempre envía un desafío PKCE.
6. Copia el secreto de la pestaña **Credentials** del cliente.
7. Usa el emisor del realm: `https://<keycloak host>/realms/<realm>`.

Mantén los alcances de cliente `profile` y `email` asignados al cliente como **Default**. Todos los usuarios necesitan un **Email**. Activa **Email verified** para los usuarios cuyas direcciones no sean de un dominio verificado; si no, recibirán un código de confirmación.

## Problemas frecuentes

**Alguien que inicia sesión con una dirección de la empresa no llega al proveedor de identidad.** El dominio todavía no está verificado, o la dirección es de otro dominio. Comprueba que el dominio muestre **Verified** en **Company email domains**.

**Verify muestra «Verification failed».** GitComet Pro todavía no ha encontrado el registro TXT. Comprueba que el nombre y el valor del registro coincidan con los de la página, sin comillas ni espacios de más, y vuelve a intentarlo cuando tu DNS se haya propagado. Puedes comprobarlo tú mismo con `dig TXT _gitcomet-verify.example.com` o `nslookup -type=TXT _gitcomet-verify.example.com`.

**«The address must be the one your identity provider signed in with.»** La persona escribió una dirección distinta del `email` que envió tu proveedor, o tu proveedor no envió ningún `email`. En Entra ID, comprueba el campo Email del usuario. En otros proveedores, comprueba que el alcance `email` esté concedido y que userinfo devuelva `email`.

**Se pide a las personas que confirmen su correo con un código.** Su dirección no es de un dominio verificado, y tu proveedor no envió `email_verified: true`. Verifica el dominio o pídeles que introduzcan el código una vez.

**No se puede activar «Require single sign-on for members».** La página enumera lo que falta: un inicio de sesión de prueba correcto, un dominio verificado o un segundo factor en tu propia cuenta.

**Se quitó a una persona del proveedor de identidad, pero todavía puede usar GitComet Pro.** Quitar a alguien de tu proveedor impide su próximo inicio de sesión. Una sesión que ya está abierta sigue hasta que caduca. Quita también a esa persona de la organización en GitComet Pro, lo que además libera su puesto.

**El inicio de sesión falla después de volver a crear la aplicación en el proveedor.** La aplicación nueva puede dar a las personas un `sub` nuevo, que ya no coincide con sus cuentas. Vuelve a la aplicación original si puedes. Si no, contacta con el soporte.

Si no consigues resolverlo, escribe a [gitcomet@gitcomet.dev](mailto:gitcomet@gitcomet.dev) e indica el nombre de la organización y la referencia que aparezca en el error, si la hay.

---
title: "Primeros pasos con GitComet Pro"
navTitle: "Primeros pasos"
description: "Elige un plan de GitComet Pro, descárgalo e instálalo junto a la edición gratuita, conecta tu equipo a tu cuenta y mantén GitComet Pro al día."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 2
origin: ai
---

GitComet Pro necesita una cuenta, una licencia y una conexión, que se hace una sola vez, en cada equipo donde lo uses. Tu cuenta, tu licencia, tus dispositivos y tus descargas se gestionan en la aplicación de cuenta, en [pro.gitcomet.dev/app](https://pro.gitcomet.dev/app).

## Planes

| Plan | Para | Cómo se paga |
| --- | --- | --- |
| **Licencia personal** | Tu propio trabajo, personal o comercial. | Suscripción mensual o anual. |
| **Licencia para organizaciones** | Equipos. Una sola factura y puestos que gestionas tú. | Suscripción mensual o anual por puesto, de 2 a 500 puestos por compra. |
| **Licencia de acceso anticipado (Early Access License)** | Quienes tengan un código de invitación de acceso anticipado, mientras la oferta esté abierta. | Un pago único. |

La [página de precios](https://pro.gitcomet.dev/) muestra los precios actuales. Todos los planes incluyen todas las funciones de GitComet Pro. Cada cuenta puede conectar hasta cinco equipos; consulta [Conectar este equipo](#connect-this-computer).

Una suscripción mensual puede pasar a facturación anual. Elige **Switch to yearly** en **Licence & billing**, o en **Organisation → Seats & billing** si es una licencia para organizaciones. El precio anual empieza en la próxima renovación, no se cobra nada al hacer el cambio y puedes deshacerlo hasta entonces.

Con una licencia para organizaciones, un administrador de la organización invita a los miembros desde **Organisation → Invitations** en la aplicación de cuenta. Cada miembro que acepta ocupa un puesto e inicia sesión con su propia cuenta. Los puestos y la facturación están en **Organisation → Seats & billing**.

## Crear una cuenta y comprar una licencia

1. Abre [pro.gitcomet.dev](https://pro.gitcomet.dev/) y crea una cuenta.
2. Verifica tu dirección de correo. Es necesario tanto para comprar una licencia como para conectar un equipo.
3. Elige un plan y completa el pago. Tu licencia aparece entonces en **Licence & billing**.

Recomendamos añadir un segundo factor, una aplicación de autenticación o una clave de acceso, en los ajustes de seguridad de tu cuenta. Protege tu licencia y tu facturación.

## Descargar e instalar

Abre **Download** en la aplicación de cuenta y elige la versión para tu equipo. Cada enlace de descarga caduca a los diez minutos, y la página muestra la suma de comprobación SHA-256 de cada archivo para que puedas verificar la descarga.

| Plataforma | Paquete |
| --- | --- |
| Linux x86-64 y ARM64 | `.deb`, `.rpm` o `.tar.gz` |
| macOS (Apple silicon e Intel) | `.dmg` |
| Windows x86-64 y ARM64 | `.msi` |

GitComet Pro se instala junto a la edición gratuita. Las dos aplicaciones, sus ajustes y sus registros de fallos se guardan por separado: GitComet Pro usa `gitcomet-pro` donde la edición gratuita usa `gitcomet`. Los paquetes para Linux se llaman `gitcomet-pro` y no entran en conflicto con `gitcomet`.

### Requisitos del sistema

- macOS 13 o posterior.
- `git` 2.53 o posterior, igual que la edición gratuita. Consulta [Instalación](/installation/#requirements).
- Conexión a internet para conectar un equipo y para renovar la licencia de vez en cuando.

## Traer tus ajustes de GitComet

Cuando GitComet Pro se inicia por primera vez y encuentra los ajustes de la edición gratuita, pregunta **Import your GitComet settings?** Elige **Import settings** para copiar tu lista de repositorios, la disposición de las ventanas y los temas, o **Skip** para empezar de cero.

La importación copia; nunca mueve nada. Tu instalación gratuita de GitComet queda exactamente como estaba y GitComet Pro nunca escribe en sus archivos. No se importan la licencia, la identidad del dispositivo ni las credenciales. La pregunta se hace una sola vez.

## Conectar este equipo

Hasta que el equipo no está conectado a una cuenta con licencia, GitComet Pro muestra **Sign in to GitComet Pro** en lugar de tus repositorios.

1. Elige **Connect this machine**. GitComet Pro abre tu navegador en [pro.gitcomet.dev/app/device](https://pro.gitcomet.dev/app/device) y muestra un código de ocho caracteres.
2. Inicia sesión en tu cuenta en el navegador si se te pide. Escribe el código que muestra GitComet Pro, o comprueba que ya está rellenado, y elige **Connect device**. Un código es válido durante diez minutos.
3. Vuelve a GitComet Pro. Comprueba tu licencia y abre tus repositorios.

GitComet Pro nunca te pide la contraseña. La conexión aparece en Global Settings (`Cmd+,` en macOS, `Ctrl+,` en Windows y Linux) → **Account**, donde también está **Sign out**.

Puedes conectar hasta cinco equipos a una cuenta. Al conectar el sexto se desconecta el que llevas más tiempo sin usar. Para desconectar un equipo tú, abre **Devices** en la aplicación de cuenta y elige **Revoke**.

## Comprobación de la licencia y trabajo sin conexión

GitComet Pro comprueba tu licencia en segundo plano y la renueva automáticamente. Global Settings → **Account** muestra el tipo de licencia y cuándo se renovó por última vez. Si la renovación sigue fallando, el panel muestra **Renewing** con el tiempo que queda.

Una licencia sigue funcionando sin conexión hasta que se agota:

- una suscripción, hasta tres días después de la última comprobación;
- una licencia de acceso anticipado, hasta 90 días después de la última comprobación.

Si falla el pago de una suscripción, la licencia sigue funcionando tres días más mientras se reintenta el cobro.

Cuando GitComet Pro no puede usar la licencia, te dice por qué:

| Mensaje | Qué hacer |
| --- | --- |
| **No licence on this account** | Compra una licencia o acepta una invitación a una organización con un puesto libre, y después elige **Open account** o vuelve a comprobar. |
| **Licence expired** | La licencia se agotó y no se pudo renovar. Conéctate a internet y elige **Retry now**. |
| **Licence refused** | No se pudo verificar la licencia en este equipo. Vuelve a iniciar sesión para obtener una nueva. |
| **Offline** | No se pudo contactar con GitComet Pro y no hay ninguna licencia guardada disponible. Conéctate a internet y elige **Retry now**. |

## Actualizaciones

GitComet Pro busca una versión nueva una vez al día mientras el equipo tenga la sesión iniciada. Cuando hay una, la barra inferior lo indica y Global Settings → **Account** → **Updates** muestra la versión nueva con un botón **Download**. **Check now** lo comprueba al momento.

**Download** muestra su progreso en una tarjeta, con **Cancel**. GitComet Pro comprueba la suma SHA-256 del paquete, ofrece **Open package** y tú ejecutas el instalador para terminar de actualizar.

Una instalación `.tar.gz` de Linux se actualiza en su propia carpeta. **Replace binaries** indica la carpeta y los archivos que va a reemplazar. Compruébalos y elige **Replace binaries**. Elige **Restart now** para iniciar la versión nueva. El ejecutable anterior se conserva al lado como `gitcomet-pro.previous`. Si eliges **Later**, la barra inferior muestra **Restart to finish updating**.

## Desinstalar

Primero cierra la sesión en Global Settings → **Account**, o revoca el equipo en **Devices**, en la aplicación de cuenta, para que deje de contar entre tus cinco equipos. Después elimina la aplicación:

- **Linux:** `sudo apt remove gitcomet-pro` o `sudo dnf remove gitcomet-pro`, o borra la carpeta extraída de una instalación `.tar.gz`.
- **macOS:** mueve GitComet Pro de Aplicaciones a la Papelera.
- **Windows:** desinstala GitComet Pro desde **Settings → Apps → Installed apps**.

Eliminar GitComet Pro no afecta a la edición gratuita ni a sus ajustes. Las credenciales de las plataformas se quedan en el llavero de tu sistema operativo hasta que quites cada conexión; consulta [Conexiones con plataformas](../forge-connections/#reconnect-disable-or-remove-a-connection).

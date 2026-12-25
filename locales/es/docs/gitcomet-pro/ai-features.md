---
title: "Funciones de IA"
description: "Activa las funciones opcionales de IA de GitComet Pro, elige como proveedor un modelo local, un servicio con API o la CLI de un agente de programación, y usa mensajes de commit con IA, explicaciones, notas de IA, informes de revisión de la IA, ayuda con conflictos de fusión y el estado de las sesiones de los agentes de programación."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 7
reviewedVersion: "1.1.0"
origin: ai
---

Las funciones de IA de GitComet Pro son opcionales y están **desactivadas de forma predeterminada**. No se ejecuta nada relacionado con la IA ni se envía nada a ningún sitio hasta que las actives y configures un proveedor. Cada acción que envía una solicitud de IA lleva una marca de IA para que puedas distinguirla del resto de la aplicación.

## Activar la IA y elegir un proveedor

1. Abre Global Settings (`Cmd+,` en macOS, `Ctrl+,` en Windows y Linux) y elige **AI Providers**.
2. Activa **AI features**.
3. Selecciona la tarjeta de un proveedor, rellena sus ajustes y elige **Save**. **Test connection** envía al proveedor una solicitud de prueba corta.

| Proveedor | Qué usa |
| --- | --- |
| **Local model** | Un servidor de modelos en este equipo. Las solicitudes no salen de este equipo. |
| **OpenAI compatible** | Cualquier API que use el formato de OpenAI. Escribe su **Endpoint** (la URL base, con `/v1` si hace falta), el **Model name** y la **API key**. |
| **Anthropic Messages** | La API Messages de Anthropic, con tu propia clave de API. |
| **Claude Code CLI**, **Codex CLI**, **OpenCode CLI**, **GitHub Copilot CLI** | La CLI del agente de programación instalada en este equipo, con tu propia sesión iniciada en ella. GitComet Pro la encuentra en tu `PATH`; escribe una **Binary path** para usar otra. |

Cada proveedor tiene su propio interruptor. Cuando hay varios activados, las solicitudes van al marcado como **Default**; elige **Make default** para cambiarlo. La línea **Network**, en la parte superior de la página, siempre dice adónde van las solicitudes, por ejemplo **Requests stay on this machine** o **Requests go to** y un host.

Las claves de API se guardan en el llavero de tu sistema operativo, nunca en el archivo de ajustes de GitComet Pro. **Remove** elimina un proveedor y su clave guardada.

Al desactivar **AI features** se detienen de inmediato todas las vías de la IA y las vistas de IA quedan vacías.

### Proveedores de CLI en Windows

En Windows, una CLI instalada con npm se inicia mediante su archivo `.cmd`. Si GitComet Pro no puede iniciar una CLI, escribe la ruta de su archivo `.exe` o `.cmd` en **Binary path**.

## Mensajes de commit con IA

Con cambios en stage, elige el botón de IA del cuadro de commit, junto a **Previous commit messages**. GitComet Pro escribe un mensaje para los cambios en stage y lo pone en el cuadro de commit, donde puedes editarlo antes de hacer el commit.

## Explicar un cambio

Abre el cambio de un archivo en History y ejecuta **Explain this change** desde la paleta de comandos, o pulsa `Cmd+Option+E` en macOS o `Ctrl+Alt+E` en Windows y Linux. La explicación aparece en la pestaña **AI** de la barra lateral.

**Annotate this change** pide una nota corta sobre cada fragmento del commit seleccionado o de los cambios de tu árbol de trabajo, con un nivel de riesgo para cada uno. Selecciona una nota para abrir su archivo en el diff. Las notas son la lectura que el modelo hace del cambio, no un veredicto.

## Resolver conflictos de fusión con IA

Cuando una fusión se detiene por conflictos, History muestra **Resolve using AI** junto a **Abort merge**. Necesita uno de los proveedores de CLI; un modelo por API no puede editar archivos por sí solo.

1. GitComet resuelve primero lo que puede resolver con seguridad y hace stage de los archivos que resolvió por completo.
2. Después, GitComet Pro inicia la CLI como agente en tu copia de trabajo, con los conflictos que quedan, un resumen de las dos ramas y las instrucciones que añadas.
3. Sigue la conversación en el panel que se abre. Puedes cambiar el modelo, el nivel de esfuerzo y el nivel de acceso mientras se ejecuta.

| Acceso | Qué puede hacer el agente |
| --- | --- |
| **Sandboxed** | Editar archivos y ejecutar comandos. GitComet Pro rechaza los comandos de Git que cambian el historial. |
| **Ask first** | Cada comando y cada edición esperan tu aprobación. |
| **Full access** (predeterminado) | Todo lo que permita la propia CLI. GitComet Pro no protege el historial. |

GitComet Pro hace stage de los archivos que resuelve el agente y nunca crea commits. Algunos archivos nunca se entregan al agente y se indican junto con el motivo: entre otros, los eliminados, añadidos o renombrados en un solo lado, los submódulos, los enlaces simbólicos, los archivos de Git LFS, los que `.gitattributes` fusiona de otra forma, el texto que no es UTF-8 y los que cambiaron en el disco desde que se detuvo la fusión.

**Stop and close** termina la sesión. Si minimizas el panel, el agente sigue trabajando. La pestaña del repositorio muestra una marca de la sesión: trabajando, necesita atención, terminada o fallida. Al salir, o al cerrar la ventana o la pestaña, se pide confirmación mientras el agente siga trabajando.

## Informes de revisión de la IA

En una pull request, en [Review](../review/), la pestaña **Report** contiene el informe de la IA. Cada CLI de agente de programación que elijas revisa la pull request, y un modelo coordinador combina sus respuestas en hallazgos vinculados a líneas. El informe da hallazgos, nunca un veredicto, y no publica nada en la plataforma.

### Configurar y ejecutar una revisión

1. Abre la pestaña **Report**. En **Reviewers**, elige las CLI que revisan, y elige un **Manager**. Codex, Claude Code, GitHub Copilot y OpenCode 1 pueden revisar. Un modelo por API puede ser el coordinador, pero no un revisor.
2. Elige los **Permissions** de esta ejecución. El mismo nivel se aplica a todos los revisores.
3. En **Instructions**, marca las instrucciones que deben seguir los revisores.
4. Comprueba el worktree que aparece encima del botón de ejecución y elige **Run review**. Con **Full permissions**, el botón dice **Run · Full access**.

Cada revisor hace su propia revisión en un mismo worktree, con el último commit de la pull request. GitComet Pro añade un worktree para la ejecución cuando no hay ninguno limpio y lo conserva después.

| Permisos | Qué pueden hacer los revisores |
| --- | --- |
| **Read only** | Leer archivos de la copia local y ejecutar comandos de inspección reconocidos. GitComet Pro rechaza las ediciones y pregunta por todo lo demás. |
| **Auto** | Además, leer archivos fuera de la copia local sin preguntar. Esto puede exponer archivos privados. |
| **Full permissions** | Leer y editar archivos fuera del worktree, ejecutar comandos y hacer push de commits sin preguntar. Úsalo solo con cambios en los que confíes. |

El valor predeterminado es **Full permissions**. Define **Default permissions**, los revisores predeterminados y el coordinador en Global Settings → **Code Review** → **AI report**. Lo que elijas en la pestaña Report se aplica a una sola ejecución.

Para escribir una instrucción, abre Global Settings → **Code Review** → **Instructions** y elige **Add instruction**. Ponle un nombre y el texto que deben leer los revisores. **Include by default** la selecciona en cada ejecución nueva. Las instrucciones se guardan como texto sin formato en este dispositivo, así que no incluyas secretos.

Si la pull request cambia la configuración de un agente de programación, por ejemplo archivos en `.claude` o `.codex`, la ejecución espera hasta que elijas **Review with these files in effect**.

### Mientras se ejecuta una revisión

Cada revisor tiene su propia conversación, donde respondes a sus preguntas y aprobaciones o lo detienes con **Stop**. **Finish with N reviews** detiene a los demás revisores y entrega al coordinador las N revisiones que ya terminaron. **Cancel review** acaba la ejecución sin informe.

Puedes seguir trabajando mientras se ejecuta una revisión. La vista previa de la pull request en Explore y la sección **Coding agents** de la barra lateral muestran su estado. Si sales durante una ejecución, **Save and quit** guarda en este dispositivo las respuestas terminadas para que más tarde puedas elegir **Resume review** en la pestaña Report, y **Discard and quit** descarta la ejecución sin terminar.

### Leer el informe

**Where to look**, al principio del informe, enumera los archivos cambiados e indica cuántos hallazgos nombran cada uno, cuántos commits recientes lo cambiaron y cómo varió la complejidad de sus funciones modificadas. Después vienen los hallazgos, cada uno con su gravedad y el número de revisores que lo señalaron.

- **Show in code** abre las líneas que nombra un hallazgo, y Atrás vuelve al informe.
- **Comment** abre el editor de comentarios de Review con el texto del hallazgo, para que lo edites y lo publiques.
- **Dismiss** pliega un hallazgo y **Undo** lo recupera. **Copy findings** copia los que no has descartado.
- **Reviewer results** muestra la respuesta de cada revisor.

Cuando la pull request tiene commits nuevos, el informe dice para qué versión se hizo. Los hallazgos siguen a sus líneas, y un hallazgo cuyas líneas ya no existen se puede publicar como comentario de archivo. **Review again** inicia una ejecución nueva.

Si el coordinador no da ningún resumen, **Summarise again** se lo pide una vez más con las mismas revisiones. No se ofrece cuando la pull request ha cambiado.

## Sesiones de agentes de programación

GitComet Pro muestra los agentes de programación que ejecutas tú, en sus propias aplicaciones o terminales, mientras trabajan en un repositorio: Claude Code, Codex, OpenCode y GitHub Copilot CLI. No los inicia ni los controla.

Con la IA activada y el proveedor de CLI del agente activado:

- History marca el commit desde el que trabaja cada sesión activa, con un color según su estado: en ejecución, esperándote o inactiva.
- La sección **Coding agents** de la barra lateral y un elemento de estado enumeran las sesiones.
- El menú de una sesión puede traer su ventana al frente o abrirla en la aplicación del agente, reanudarla en un terminal, copiar su comando para reanudar o su identificador, y abrir su worktree.

### Hooks de estado de sesión

Sin hooks, GitComet Pro lee el estado de lo que registra cada agente. Para Claude Code y Codex, también puedes instalar hooks que avisan cuando una sesión te espera. En Global Settings → **AI Providers**, selecciona el agente y elige **Install hooks**. GitComet Pro los escribe en el archivo de ajustes del propio agente y antes hace una copia del archivo como `*.before-gitcomet-pro`:

- Claude Code: `~/.claude/settings.json` (o la carpeta de `CLAUDE_CONFIG_DIR`);
- Codex: `~/.codex/hooks.json` (o la carpeta de `CODEX_HOME`). Codex te pide que confíes en los hooks nuevos en `/hooks` antes de ejecutarlos.

Cada hook ejecuta un comando propio de GitComet Pro, que solo registra el identificador, la carpeta y el estado de una sesión, nunca un prompt. **Uninstall hooks** los quita. Si mueves la aplicación, instala los hooks de nuevo.

### Ventanas de terminal en GNOME

En GNOME, solo GNOME Shell puede traer al frente la ventana de otra aplicación. Para que un clic en un agente traiga al frente la ventana de terminal en la que se ejecuta, elige **Install GNOME extension** en **AI Providers**. La extensión enumera las ventanas y trae al frente la que pide GitComet Pro, nada más. GNOME activa una extensión nueva después de cerrar la sesión y volver a iniciarla.

## Privacidad

- **Las solicitudes van directamente al proveedor que elegiste.** No pasan por los servidores de GitComet Pro. Con un modelo local, se quedan en tu equipo.
- **De las sesiones de los agentes solo se leen metadatos.** GitComet Pro lee los identificadores, carpetas, estado, horas y títulos de las sesiones en lo que los agentes dejan en el disco, nunca prompts ni mensajes. No escribe nada en los ajustes de un agente salvo que instales hooks.

Lo que puede hacer un proveedor de CLI depende de la función:

| Función | Dónde se ejecuta la CLI y su límite |
| --- | --- |
| Mensajes de commit, explicaciones y notas | Una carpeta vacía, una vez por solicitud, con sus herramientas desactivadas; no conserva nada. |
| Resolve using AI | Tu copia de trabajo. El nivel de acceso la limita; **Full access** deja el límite en manos de la CLI. |
| Informes de revisión de la IA | La copia local de la pull request. **Auto** también lee archivos fuera de ella. **Full permissions**, el valor predeterminado, además los edita. |

Una CLI usa tu propia sesión y su propio proveedor.

### Qué envía y qué conserva un informe de la IA

Cada CLI revisora lee por sí misma la copia local de la pull request. En **GitComet's notes**, marca las notas que también reciben los revisores. Global Settings → **Code Review** define qué notas aparecen marcadas al principio.

Las notas abarcan el título y la descripción de la pull request, los asuntos de los commits, las comprobaciones y las rutas y el número de líneas de los archivos cambiados. También abarcan las medidas propias de GitComet, como la complejidad, el historial y los propietarios del código. No contienen código fuente.

Los revisores también reciben el texto de cada instrucción que marques.

El coordinador recibe las respuestas de los revisores y las rutas de los archivos cambiados.

Los informes y las respuestas de los revisores se guardan en este dispositivo. Se eliminan cuando cierras la sesión, quitas la conexión con la plataforma o revocas la aprobación del repositorio.

---
title: "Solución de problemas"
reviewedVersion: "0.3.3"
description: "Diagnostica problemas de GitComet, reúne los datos útiles e informa de los fallos. Encuentra ayuda sobre la configuración de Git, el arranque, los gráficos, la autenticación y los conflictos de fusión."
section: Troubleshooting
sectionTitle: "Solución de problemas"
sectionOrder: 7
order: 1
origin: ai
---

Usa esta sección cuando GitComet no se comporte como esperas.

En esta sección:

- [Informes de fallos](/troubleshooting/crash-reports/)

Si hiciste una fusión que no querías, consulta [Cancelar o deshacer una fusión](/getting-started/undoing-a-merge/).

## Antes de nada

Comprueba si el problema ya está corregido en una versión más reciente: el [registro de cambios](https://gitcomet.dev/changelog/) enumera todas las versiones y [Descargar](https://gitcomet.dev/download/) tiene las instrucciones de instalación de cada plataforma.

## Falta Git o es demasiado antiguo

GitComet necesita Git 2.53 o posterior. En Global Settings → **Executables**, comprueba la versión y la ruta que indica la aplicación. El entorno de la aplicación de escritorio puede ser distinto del entorno de tu terminal. Con versiones anteriores de Git se muestra un aviso de actualización y se desactivan las funciones que necesitan un Git más reciente, incluido el mantenimiento del repositorio.

Elige **System PATH** para usar la detección automática o **Custom executable** para indicar Git de forma explícita. Busca el ejecutable o escribe su ruta y elige **Use Path**. Si GitComet abre una pantalla que avisa de que Git no está disponible, usa su acción **Open Global Settings** para corregir la ruta.

## La ventana de Linux no se abre

Inicia GitComet desde una sesión de escritorio activa de Wayland o X11. En WSL, usa WSLg. Una sesión solo de Wayland necesita tanto `WAYLAND_DISPLAY` como `XDG_RUNTIME_DIR`; X11 necesita `DISPLAY`.

Si la ventana principal no se abre, el mensaje de error de GitComet enumera todas las causas; inclúyelo completo en el informe.

Si un binario instalado a mano indica que falta una biblioteca de Fontconfig, XCB, XKB, Vulkan, EGL o Wayland en Debian o Ubuntu, instala las bibliotecas que figuran en la [guía de instalación de Linux](/installation/linux/). Incluye el comando y alternativas para los sistemas que no pueden ejecutar AppImage.

## La terminal no muestra nada después de `gitcomet`

En Linux y macOS, `gitcomet` se separa de la terminal en cuanto se abre su ventana, así que los registros posteriores no aparecen allí y el comando termina de inmediato. Ejecuta `gitcomet --foreground`, o define `GITCOMET_FOREGROUND=1`, para que GitComet siga unido a la terminal mientras reproduces un problema. Si el comando termina con el código 2, GitComet falló antes de abrir su ventana; el error se imprime en la terminal.

## Problemas gráficos en Windows

GitComet cambia a DirectX 11 por su cuenta cuando DirectX 12 falla, al iniciar o durante el uso, y lo sigue usando. Para elegirlo a mano, abre Global Settings → **General** → **Graphics** → **Graphics renderer**, elige **DirectX 11 — compatibility** y reinicia. Para volver a probar DirectX 12 después de actualizar el controlador, elige **Automatic** y reinicia; una preferencia guardada de DirectX 11 no se restablece sola. Consulta [Motor gráfico de Windows](/installation/windows/#graphics-renderer).

Si el inicio falla antes de que se pueda abrir Global Settings, inicia GitComet desde PowerShell con un motor gráfico temporal:

```powershell
$env:GPUI_WINDOWS_RENDERER = "dx11"
gitcomet.exe
```

Usa la ruta completa del ejecutable si no está en `PATH`. El cambio dura lo que dure esa sesión de la terminal y no modifica la preferencia guardada.

## Recomendaciones de mantenimiento del repositorio

Global Settings → **Maintenance** controla **Recommend repository maintenance**. GitComet comprueba una vez al día si Git recomienda mantenimiento y ofrece ejecutarlo; no lo inicia de forma automática. Desactiva la opción para no recibir recomendaciones, o pon `maintenance.auto` en `false` en la configuración de Git de un repositorio para omitir solo ese repositorio. Esta función necesita Git 2.53 o posterior.

## Falla un fetch, un pull, un push o una clonación

Comprueba la URL del remoto y la solicitud de autenticación. En los remotos SSH, confirma que la clave pública correspondiente está registrada en tu plataforma de Git y que tu configuración de SSH tiene acceso a la clave privada. Consulta [Claves SSH](/getting-started/ssh-keys/).

Global Settings → **Security / Privacy** controla los protocolos de transporte de Git permitidos. GitComet también puede pedirte que confíes en un repositorio antes de ejecutar operaciones con submódulos. Cuando se bloquee una operación, revisa la solicitud y el repositorio afectado.

Si Pull está desactivado, lee su descripción emergente y comprueba que la rama actual tiene un upstream ya descargado en un remoto con nombre. No basta con que exista una rama remota con el mismo nombre. Consulta [Pull](/getting-started/git-concepts/fetch-pull-and-push/#pull).

Si falla un fetch automático, abre el menú desplegable **Pull** para leer el motivo. El fetch automático no muestra solicitudes de autenticación; usa **Fetch all** para iniciar sesión y reanudar un remoto en pausa. Consulta [Fetch automático](/getting-started/git-concepts/fetch-pull-and-push/#automatic-fetch).

Un comando de Git se interrumpe tras 300 segundos sin salida ni progreso. Las transferencias activas pueden durar más. Para cambiar este límite de inactividad, define `GITCOMET_GIT_COMMAND_TIMEOUT_SECS` en el entorno con el que inicias GitComet. Abre **Git activity** para ver el comando, el último progreso y la salida capturada. **Stop** cancela una operación, pero no revierte el trabajo ya terminado.

## Los cambios de un repositorio de WSL no aparecen

Windows no puede enviar avisos de cambios en archivos para un repositorio abierto a través de un recurso compartido de WSL, como `\\wsl.localhost\` o `\\wsl$\`. GitComet busca cambios en estos repositorios cuando su ventana vuelve a tener el foco. Las listas de archivos modificados muestran un ojo tachado y un botón **Refresh** para comprobarlo al momento.

## Una pestaña en segundo plano se vuelve a cargar al seleccionarla

Para limitar la memoria y los archivos abiertos, cada ventana mantiene listos el repositorio activo y las dos pestañas inactivas usadas más recientemente. Las demás pestañas liberan los datos cargados y los vuelven a cargar cuando las seleccionas; se conservan su selección, su navegación y sus documentos abiertos. Una pestaña con una operación en curso, como un pull, un push o un commit, sigue cargada hasta que termina.

Si el sistema se queda sin descriptores de archivo ("Too many open files"), GitComet libera las pestañas inactivas durante 30 segundos y vuelve a abrir la activa. Al iniciar, GitComet eleva su propio límite de archivos abiertos hacia 8192, sin superar el límite máximo del sistema. Si el error sigue apareciendo con muchos repositorios grandes abiertos, cierra algunas pestañas o aumenta el límite máximo de tu sesión.

## Abort merge no aparece después de fusionar la rama equivocada

**Abort merge** aparece junto a **MERGING** mientras hay una fusión en curso. Una fusión que termina sin conflictos, incluido un fast-forward, no deja nada que cancelar. Haz clic derecho en el commit al que apuntaba tu rama actual antes de la fusión y elige un modo de reset, o crea una rama nueva desde ese commit. Consulta [Cancelar o deshacer una fusión](/getting-started/undoing-a-merge/) antes de hacer el reset, sobre todo si tienes cambios locales o ya hiciste push de la fusión.

## No se puede guardar el resultado de una fusión

La vista de fusión impide guardar mientras el resultado tenga conflictos sin resolver. Usa `Shift+F2` / `Shift+F3` para encontrar los conflictos que quedan, elige las versiones que quieras o edita el resultado y guarda. En un repositorio, **Save & stage** también marca el archivo como resuelto en Git. Consulta [resolución interactiva de conflictos](/diff-and-merge-tools/#interactive-conflict-resolution).

## Faltan los distintivos de firma de los commits

Activa Global Settings → **Git log** → **Verify commit signatures**. Mientras la verificación esté desactivada, **Executables** muestra **GPG** y **ssh-keygen** como **Not checked**. Comprueba que el verificador del formato de la firma está instalado y tiene acceso a la clave pública de quien firmó. Consulta [Distintivos de firma de los commits](/getting-started/git-concepts/history-and-head/#commit-signature-badges) para ver los ajustes del verificador, el significado de los distintivos y cómo actualizar los resultados guardados.

## Difftastic muestra un diff por líneas

Cuando Difftastic no puede comparar un archivo, el visor recurre al motor por líneas y muestra el motivo. Entre las causas están un lenguaje no compatible, un error de análisis, un archivo de más de 1 MB y una comparación que tarda más de cinco segundos. Tu preferencia por Difftastic se mantiene para los demás archivos. Consulta [Diffs que entienden la sintaxis con Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic).

## Un tema personalizado no aparece

Coloca el paquete `.json` en el [directorio de temas del usuario](/themes/custom-themes/#theme-file-location), declara `"schema_version": 2` y usa un nombre de archivo y una clave de tema que no coincidan con los de un tema integrado. Global Settings → **Appearance** enumera los archivos y temas omitidos con su ruta y el motivo. La colección integrada ampliada reserva nombres de archivo como `github.json`, `nord.json`, `catppuccin.json` y `eldritch.json`; cambia el nombre del archivo que entre en conflicto y da claves únicas a sus temas. Consulta [validación de temas](/themes/custom-themes/#overrides-and-validation-behavior).

## Informar de un problema reproducible

Incluye tu versión de GitComet, el sistema operativo, la versión de Git, el método de instalación, el error exacto y los pasos para reproducirlo en una [incidencia de GitHub](https://github.com/Auto-Explore/GitComet/issues). Si la aplicación se cerró de forma inesperada, usa el [informe de fallos y los archivos de registro](/troubleshooting/crash-reports/).

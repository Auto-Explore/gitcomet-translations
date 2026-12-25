---
title: "Informes de fallos"
description: "Encuentra los registros de fallos e informa de ellos con los datos necesarios para investigarlos."
section: Troubleshooting
sectionTitle: "Solución de problemas"
sectionOrder: 7
order: 2
origin: ai
---

## Registros de fallos

GitComet registra los panics de Rust, los errores en ejecución y la información de recuperación de las sesiones que terminaron de forma inesperada. Los registros se guardan en:

- Linux: `$XDG_STATE_HOME/gitcomet/crashes/` (alternativa: `~/.local/state/gitcomet/crashes/`)
- macOS: `~/Library/Logs/gitcomet/crashes/`
- Windows: `%LOCALAPPDATA%\gitcomet\crashes\` (alternativa: `%APPDATA%\gitcomet\crashes\`)

| Archivo | Qué contiene |
| --- | --- |
| `panic-*.log` | Los detalles de un panic de Rust y la traza de la pila. Un panic dentro de Difftastic no escribe ningún registro; ese archivo pasa a mostrarse con el diff por líneas. |
| `session-in-progress-<pid>.log` | Un marcador de sesión propio de cada proceso. Puede quedar después de un cierre nativo forzado, de un proceso terminado o de un cierre inesperado de la interfaz. |
| `last-runtime-error-<pid>.log` | El último error en ejecución registrado, con el punto de la llamada y el mensaje si lo hay. |
| `pending-startup-report.log` | La información de fallo recuperada que se guarda para el aviso del siguiente inicio. |

Un marcador de sesión puede pertenecer a una instancia de GitComet que sigue en ejecución. La recuperación ignora esas instancias en lugar de tratarlas como fallos.

Una sesión sin terminar no registra por sí sola ninguna pila ni causa. En Linux, el informe puede identificar un error devuelto por el bucle de eventos de X11 o Wayland. Un panic de Rust puede aportar la pila del propio panic.

## Informar de un fallo

1. Vuelve a iniciar GitComet. El siguiente inicio de la interfaz presenta el informe recuperado. Si lo iniciaste desde una terminal, GitComet también imprime allí la URL de la incidencia ya rellenada y la ruta del registro; en Linux y macOS, usa `gitcomet --foreground` para que la terminal siga unida y muestre la salida de toda la sesión.
2. Abre el informe y revisa la [incidencia de GitHub](https://github.com/Auto-Explore/GitComet/issues) ya rellenada. Incluye la versión de la aplicación, la plataforma, los detalles disponibles del fallo y la traza de la pila si se capturó. GitComet Pro abre en su lugar su propio [formulario de contacto con el soporte](/gitcomet-pro/privacy-and-support/).
3. Añade los pasos que llevaron al fallo y la acción que estabas haciendo. Incluye el método de instalación y las características relevantes del repositorio, como un diff grande o una fusión en curso.
4. Revisa las rutas y otros datos sensibles antes de enviar la incidencia y adjunta el registro correspondiente si hace falta.

En la edición gratuita, abrir la incidencia de GitHub deja el aviso disponible hasta que lo cierres. En Pro, un envío correcto da por atendido el incidente revisado. Si un inicio posterior falla, el informe pendiente se conserva.

Si la aplicación no permanece abierta el tiempo suficiente para mostrar un aviso, abre directamente el directorio de registros y crea una incidencia a mano con los mismos datos.

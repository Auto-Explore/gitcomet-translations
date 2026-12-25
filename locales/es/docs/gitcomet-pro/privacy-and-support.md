---
title: "Privacidad y soporte"
navTitle: "Privacidad y soporte"
description: "Qué guarda GitComet Pro en tu equipo y qué envía, cómo contactar con el soporte desde la aplicación y cómo funcionan los informes de fallos en GitComet Pro."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 9
origin: ai
---

## Qué se queda en tu equipo

- **Tus repositorios.** GitComet Pro trabaja con tus repositorios de Git en local. Tú eliges los archivos que quieres compartir con el soporte.
- **Credenciales de las plataformas.** Los tokens y los inicios de sesión de tus plataformas se guardan en el llavero de tu sistema operativo. GitComet Pro se comunica con cada plataforma directamente desde tu equipo, y las credenciales nunca llegan a los servidores de GitComet Pro. Consulta [Conexiones con plataformas](../forge-connections/#connections-stay-on-your-device).
- **Las claves de los proveedores de IA** también se guardan en el llavero, y las solicitudes de IA van directamente al proveedor que elegiste. La IA está desactivada de forma predeterminada. Consulta [Funciones de IA](../ai-features/#privacy).
- **Los ajustes y las revisiones** se guardan en las carpetas `gitcomet-pro` propias de GitComet Pro, separadas de las de la edición gratuita.

GitComet Pro contacta con sus propios servidores para conectar un equipo a tu cuenta, renovar tu licencia y buscar actualizaciones.

## Contactar con el soporte

Elige **Contact Support** en la barra inferior para avisar de algo que no funciona, compartir una idea de mejora o informar de un fallo.

1. Elige un tipo de informe y describe qué pasó.
2. Deja marcado **Send anonymously** para no incluir una dirección de respuesta. Si quieres que el soporte te responda, desmárcalo y escribe tu dirección de correo. Si lo vuelves a marcar, la dirección se borra.
3. Revisa el contenido de los archivos que quieras compartir y después elige **Add files** o **Paste screenshot**. Puedes adjuntar hasta cinco archivos de cualquier tipo, con un total de 10 MiB antes de comprimir. Puedes quitar archivos sueltos antes de enviar.
4. Elige **Review report**. Comprueba el texto, los nombres de los archivos, los tamaños y las miniaturas de las imágenes. Un informe anónimo puede identificarte igualmente por los detalles que decidas compartir.
5. Elige **Send report**. Si el envío falla, puedes reintentarlo con los mismos archivos ya revisados.

El formulario incluye la versión, la compilación y la plataforma de GitComet Pro. No busca el correo de la cuenta ni incluye registros sin procesar. Los archivos llegan con sus nombres y su contenido originales. La aplicación puede comprimirlos sin pérdida para la transferencia.

Puedes minimizar un informe sin terminar y continuarlo más tarde desde **Contact Support**. También puedes escribir a [gitcomet@gitcomet.dev](mailto:gitcomet@gitcomet.dev).

## Informes de fallos

Cuando GitComet Pro se detiene de forma inesperada, lo indica en el siguiente inicio y ofrece enviar un informe de fallo con el mismo formulario. A diferencia de la edición gratuita, no abre una incidencia de GitHub.

El aviso al iniciar significa que la última sesión dejó un registro sin terminar. Un fallo de conexión con la pantalla puede identificar el bucle de eventos de X11 o Wayland implicado. Si la única prueba es el registro de la sesión, la aplicación indica que la causa es desconocida. Ese registro por sí solo no permite saber si el proceso terminó por la suspensión del equipo, por el apagado del sistema o por otro motivo.

**Include crash diagnostics** comparte el motivo de salida observado, si lo hay, y las posiciones numéricas de la pila cuando la misma sesión capturó un panic. Un proceso terminado desde fuera puede no dejar ninguna pila. Puedes desactivar el diagnóstico y enviar igualmente tu descripción. Al enviar un informe con éxito o descartar el aviso de forma explícita, desaparece el aviso de la sesión que revisaste.

Los registros de fallos se guardan en local, en los mismos lugares que los de la edición gratuita, pero en `gitcomet-pro` en vez de `gitcomet`. Por ejemplo, en Linux están en `~/.local/state/gitcomet-pro/crashes/`. Consulta [Informes de fallos](/troubleshooting/crash-reports/) para las demás plataformas.

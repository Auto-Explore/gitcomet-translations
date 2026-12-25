---
title: "Qué se envía y cómo desactivar la IA"
navTitle: "IA"
description: "Las funciones de IA de GitComet Pro están desactivadas de forma predeterminada. Mira qué proveedores puedes usar, qué envía cada acción de IA y cómo desactivar la IA por completo."
section: pro-ai
sectionTitle: "IA"
sectionOrder: 105
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Pro funciona sin IA. Sus funciones de IA están desactivadas hasta que las actives y usan un proveedor que tú eliges y pagas. Los servidores de GitComet nunca reciben tu código ni tus solicitudes.

## Activar o desactivar la IA

Abre Global Settings → **AI Providers**. El interruptor **AI features** controla todas las vías de la IA. Mientras está desactivado, no se ejecuta nada relacionado con la IA y las vistas de IA quedan vacías.

La línea **Network**, debajo del interruptor, dice con palabras sencillas adónde van las solicitudes ahora mismo. Por ejemplo: «AI features are off. Nothing is contacted.» o «Requests go to api.example.com.»

## Proveedores

Cada proveedor tiene su propia tarjeta y su interruptor. Cuando hay más de uno activado, las solicitudes van al marcado como **Default**; selecciona **Make default** para elegirlo.

- **Local model**: un servidor en tu equipo, como Ollama, llama.cpp o LM Studio. Las solicitudes no salen de este equipo.
- **OpenAI compatible**: cualquier servicio que use la API de OpenAI, como OpenRouter, con tu propia clave.
- **Anthropic Messages**: la API de Anthropic con tu propia clave.
- Las herramientas de línea de comandos **Claude Code**, **Codex**, **OpenCode** y **GitHub Copilot** que tengas instaladas y con la sesión iniciada.

Una herramienta de línea de comandos envía las solicitudes a su propio proveedor con tu sesión, así que se aplican las condiciones de ese proveedor. Para mensajes de commit, explicaciones y borradores se ejecuta una vez por solicitud, en este dispositivo, en una carpeta vacía y con sus herramientas desactivadas. **Resolve using AI** y los informes de revisión de IA la ejecutan como agente en una copia local, con el acceso que elijas.

Las claves que escribes se guardan en el llavero de tu sistema operativo.

## Qué envía cada acción de IA

Todas las acciones que envían una solicitud de IA llevan la marca de IA. Su descripción emergente dice, antes de que la selecciones, qué pide, qué envía y qué proveedor, modelo y nivel de esfuerzo responderán. Por ejemplo, un borrador de mensaje de commit envía el diff en stage y los asuntos de los commits recientes.

Las acciones de IA de GitComet Pro son:

- redactar un mensaje de commit, con **Write a commit message with AI**,
- las notas sobre cada fragmento y **Explain this change**, en la pestaña **AI** de History,
- **Explain**, en el menú contextual de Review, para las líneas en las que hiciste clic o que seleccionaste,
- un borrador de resumen de todo un cambio, en la pestaña **Context** de Review,
- redactar el título y la descripción de una pull request, en Explore,
- un [informe de revisión de la IA](/gitcomet-pro/ai-features/#ai-review-reports) sobre una pull request, en el que la revisan los agentes de programación que elijas y un modelo coordinador combina sus respuestas en hallazgos,
- **Resolve using AI**, junto a **Abort merge**, mientras una fusión tenga conflictos que GitComet no puede resolver por sí mismo. Ejecuta tu agente de programación como una sesión que puedes seguir y nunca crea commits.

No se envía nada en segundo plano. Una solicitud solo empieza cuando seleccionas una acción que lleva la marca.

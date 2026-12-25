---
title: "Instalar GitComet Pro"
navTitle: "Instalar GitComet Pro"
description: "Descarga GitComet Pro para Linux, macOS o Windows desde tu cuenta, instálalo junto a la edición gratuita y mantenlo al día."
section: pro-get-started
sectionTitle: "Primeros pasos"
sectionOrder: 102
order: 2
reviewedVersion: "1.0.0"
origin: ai
---

GitComet Pro se descarga desde tu cuenta, no desde la página pública de descargas.

## Descarga

1. Inicia sesión en [pro.gitcomet.dev](https://pro.gitcomet.dev/) y abre **Downloads**.
2. Elige la versión para tu equipo y selecciona **Download**.
3. Cada versión indica su suma de comprobación SHA-256. Compárala con el archivo descargado si quieres verificarlo.

| Plataforma | Paquete |
| --- | --- |
| Linux x86-64 y ARM64 | `.deb`, `.rpm` o `.tar.gz` |
| macOS, Apple silicon e Intel | `.dmg`, firmado y notarizado |
| Windows x86-64 y ARM64 | `.msi`, firmado |

GitComet Pro necesita Git 2.53 o posterior, igual que la edición gratuita. En [Instalación](/installation/) se explica cómo comprobar tu versión de Git y elegir el ejecutable de Git que usa GitComet.

## Instalar junto a la edición gratuita

GitComet Pro se instala como una aplicación propia, `gitcomet-pro`, y guarda sus archivos en su propia carpeta `gitcomet-pro` en todas las plataformas. La primera vez que se inicia, ofrece copiar la sesión, los temas y la lista de repositorios de la edición gratuita. Los copia y nunca los mueve, así que la edición gratuita queda como estaba y desinstalar Pro no la toca.

## Actualizaciones

Pro busca una versión nueva una vez al día mientras el dispositivo tenga la sesión iniciada. Global Settings → **Account** muestra la versión instalada y cuándo se comprobó por última vez; selecciona **Check now** para mirarlo al momento.

Cuando haya una versión nueva, selecciona **Download**. El paquete se comprueba con su SHA-256 publicado. Consulta [Actualizaciones](/gitcomet-pro/getting-started/#updates) para ver cómo termina la actualización cada tipo de paquete.

## Siguiente paso

[Activar en este dispositivo](/pro/get-started/activate/).

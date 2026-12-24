---
title: "Windows"
description: "Instala GitComet en Windows desde Microsoft Store, con un instalador MSI firmado o un ZIP portátil para x86-64 o ARM64. Comprueba los requisitos de Git y verifica la configuración."
section: Installation
sectionTitle: "Instalación"
sectionOrder: 2
order: 3
origin: ai
---

Elige la versión x86-64 o ARM64 para tu PC. Instala también Git 2.53 o posterior; GitComet usa un ejecutable local de Git para las operaciones del repositorio.

## Microsoft Store

{% include "store-badge.njk" %}

## Instalador MSI

El instalador MSI firmado es la forma habitual de instalar GitComet en Windows:

1. Descarga el instalador `.msi` para tu procesador desde las [versiones de GitComet](https://github.com/Auto-Explore/GitComet/releases).
2. Ejecuta el instalador.
3. Sigue los pasos del asistente de instalación.
4. Inicia GitComet desde el menú Inicio o el acceso directo del escritorio.

## ZIP portátil

También puedes usar la versión portátil en `.zip` si no quieres ejecutar un instalador:

1. Descarga el archivo `.zip` portátil desde las [versiones de GitComet](https://github.com/Auto-Explore/GitComet/releases).
2. Extrae el contenido en la carpeta que quieras.
3. Abre la carpeta extraída.
4. Inicia GitComet con el ejecutable de esa carpeta.

## Motor gráfico

El ajuste **Automatic** del motor gráfico de GitComet prueba DirectX 12 cuando es compatible. Si la detección o la inicialización falla, arranca con DirectX 11 y guarda esa preferencia de compatibilidad para los próximos inicios. Si DirectX 12 falla con GitComet en marcha, la ventana cambia a DirectX 11 sin reiniciar y GitComet guarda la misma preferencia.

Después de actualizar un controlador gráfico, abre Global Settings → **General** → **Graphics** → **Graphics renderer** y elige **Automatic** para probar de nuevo DirectX 12. Los cambios de motor gráfico requieren reiniciar; la aplicación ofrece **Restart now** o **Later**. Actualizar solo el controlador o la aplicación no restablece una preferencia guardada de DirectX 11.

## Verificar

Tras la instalación, comprueba que GitComet se inicia correctamente y puede abrir un repositorio local.

Abre Global Settings con `Ctrl+,` y selecciona **Executables** para comprobar la versión y la ruta de Git detectadas. Usa **Custom executable** si no se encuentra tu instalación de Git con **System PATH**.

Para integrar el diff y la fusión en la línea de comandos, ejecuta `gitcomet.exe setup` desde el directorio de la aplicación instalada o extraída, o usa la ruta completa del ejecutable. Consulta [Herramientas de diff y fusión](/diff-and-merge-tools/).

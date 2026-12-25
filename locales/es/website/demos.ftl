# Video “GitComet in 44 Seconds”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-intro = GitComet en 44 segundos
    .search-title = GitComet en 44 segundos: recorrido por una GUI de Git rápida
    .search-description = Un recorrido de 44 segundos por GitComet, una GUI de Git rápida y de código abierto: abre repositorios en pestañas, encuentra un commit, revisa su diff y haz un commit bien enfocado.
    .description = Abre repositorios y worktrees en pestañas, encuentra un commit, revisa sus cambios y haz un commit bien enfocado. Este breve recorrido sigue un flujo de trabajo diario de Git en GitComet.
    .feature = Explorar las funciones de GitComet
    .step-1 = Pulsa Ctrl+N para abrir una ventana nueva. Arrastra varias carpetas de repositorios a la pantalla de bienvenida para abrirlas como pestañas.
    .step-2 = Abre repositorios y worktrees vinculados desde la barra lateral. Usa Ctrl+Tab para cambiar de pestaña.
    .step-3 = Pulsa Ctrl+F para buscar commits en el historial y selecciona uno para revisar sus cambios.
    .step-4 = Usa Alt+Down para ir al siguiente cambio y F4 para ir al siguiente archivo.
    .step-5 = Pulsa Space para hacer stage de un archivo y seguir. Escribe un mensaje de commit y pulsa Ctrl+Enter para hacer commit de los cambios en stage.

# Video “Worktrees, Files and Branches”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-worktrees = Worktrees, archivos y ramas
    .search-title = Worktrees, archivos y ramas de Git en una GUI de Git
    .search-description = Mira desde el historial los cambios sin commit de otro worktree de Git, duplica y cambia el nombre de archivos y crea una rama sin salir de GitComet.
    .description = Inspecciona desde el historial los cambios sin commit de otro worktree, duplica un archivo y cámbiale el nombre en la barra lateral, y luego crea una rama y haz checkout de ella sin salir de GitComet.
    .feature = Explorar el flujo de trabajo diario
    .step-1 = Selecciona Worktree changes en el historial para inspeccionar los archivos sin commit de un worktree vinculado sin abrir otra pestaña.
    .step-2 = Usa Alt+Down para recorrer los cambios en el diff.
    .step-3 = Abre la barra lateral Files, selecciona un archivo y pulsa Ctrl+D para duplicarlo. Cambia el nombre de la copia ahí mismo.
    .step-4 = Pulsa Ctrl+P para abrir la paleta de comandos y elige el comando para crear una rama.
    .step-5 = Escribe el nombre de la rama nueva con Checkout seleccionado y pulsa Enter para crearla y cambiar a ella.

# Video “Travel Through Your History”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-history = Viaja por tu historial
    .search-title = Revertir una fusión de Git y explorar el historial de forma visual
    .search-description = Cambia de vista del historial de Git, revierte una fusión equivocada conservando el historial y crea una rama hotfix desde una versión anterior en GitComet.
    .description = Elige una vista del historial, revierte una fusión equivocada conservando el historial y crea una rama hotfix desde una versión anterior. GitComet también muestra los cambios de otro worktree directamente en el historial.
    .feature = Explorar el historial y las comparaciones
    .step-1 = Cambia el modo del historial a First-parent para seguir la línea principal, a Merges only para inspeccionar las fusiones o a All branches para ver el grafo completo.
    .step-2 = Selecciona la fusión equivocada y pulsa R para revertirla. Elige el padre que pertenece a main como la línea principal que se conserva.
    .step-3 = Confirma la reversión. GitComet crea un commit nuevo que deshace los cambios de la fusión y mantiene intacto el historial anterior.
    .step-4 = Haz clic derecho en un commit de una versión anterior y elige Create branch from this commit. Ponle nombre a la rama hotfix y haz checkout de ella.
    .step-5 = Selecciona los cambios de otro worktree en el historial para ver su trabajo en curso sin cambiar de pestaña.

# Video “Merge Conflicts, Solved”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-merge = Conflictos de fusión, resueltos
    .search-title = Resolver conflictos de fusión de Git de forma visual
    .search-description = GitComet resuelve por ti los conflictos de fusión de Git que no dejan dudas y, en el resto, te deja elegir un lado o conservar ambos antes de hacer el commit.
    .description = Resuelve una fusión de Git con dos archivos en conflicto. GitComet se ocupa de los conflictos que no dejan dudas y después te deja elegir un lado o conservar ambos cambios antes de hacer commit del resultado.
    .feature = Explorar la herramienta de fusión
    .step-1 = Fusiona la rama de la función en main. GitComet muestra los archivos que todavía tienen conflictos.
    .step-2 = Abre el primer archivo. Sus conflictos sin dudas ya están resueltos; revisa el resultado, guárdalo y haz stage de él.
    .step-3 = Abre el otro archivo en conflicto. Revisa las versiones base, local y remota junto al resultado resuelto.
    .step-4 = Pulsa C para tomar el lado remoto en el conflicto actual. Pulsa Shift+F3 para ir al siguiente conflicto y luego D para conservar ambos lados.
    .step-5 = Revisa el resultado combinado, guarda el archivo, haz stage de él y haz el commit de la fusión.

# Video “Rewrite History, Cleanly”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-rebase = Reescribe el historial con limpieza
    .search-title = Rebase interactivo de Git: squash, reordenar, reword
    .search-description = Limpia una rama con el rebase interactivo de GitComet: aplica autosquash a los commits fixup, arrastra commits para reordenarlos y reescribe los mensajes poco claros.
    .description = Limpia una rama con el editor de rebase interactivo de GitComet. Integra los commits fixup en los commits que corrigen, reordena los demás y sustituye un mensaje de commit poco claro antes de completar el rebase.
    .feature = Explorar la reescritura del historial
    .step-1 = Abre un rebase interactivo para la rama de la función desde el menú de acciones del commit.
    .step-2 = Usa autosquash para integrar los commits fixup en los commits que corrigen. Revisa la secuencia resultante en el editor.
    .step-3 = Arrastra los commits hasta dejarlos en el orden en que quieres que aparezcan en el historial de la rama.
    .step-4 = Elige Reword para el mensaje de commit poco claro y continúa el rebase. Cuando se te pida, escribe un mensaje descriptivo y guárdalo.
    .step-5 = Revisa el historial de la rama ya terminado para confirmar que los commits tienen el orden y los nombres que querías.

# Video “Stage Only What Matters”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-staging = Haz stage solo de lo que importa
    .search-title = Stage de líneas sueltas en Git (stage parcial)
    .search-description = Haz stage solo de las líneas que quieras de un archivo, descarta una línea de depuración, corrige una errata ahí mismo y haz un commit para cada cambio en GitComet.
    .description = Convierte varias ediciones de un archivo en commits bien enfocados. Selecciona y haz stage solo de la corrección, descarta una línea de depuración y corrige una errata directamente en GitComet antes de hacer commit del resto.
    .feature = Explorar el stage por líneas
    .step-1 = Selecciona en el diff las líneas cambiadas que pertenecen a la corrección y haz stage solo de ellas.
    .step-2 = Descarta la línea de depuración que sobró y conserva las demás ediciones que querías.
    .step-3 = Escribe un mensaje para la corrección en stage y pulsa Ctrl+Enter para hacer un commit solo con ella.
    .step-4 = Pulsa Alt+E para corregir ahí mismo la errata que queda. Pulsa Ctrl+S para guardar el archivo y volver al diff.
    .step-5 = Pulsa Space para hacer stage del cambio que falta y haz un commit aparte. Ahora el historial contiene dos commits bien enfocados.

# Video “Pick the Fix, Leave the Rest”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-cherry-pick = Toma la corrección, deja el resto
    .search-title = Cherry-pick y squash de commits de Git en una GUI
    .search-description = Haz cherry-pick de una corrección desde una rama de función a main en GitComet y luego une dos commits sin enviar en uno solo antes del push.
    .description = Lleva una corrección desde una rama de función a main sin fusionar el resto de la rama. Luego une con squash dos commits sin enviar en uno solo antes del push.
    .feature = Explorar cherry-pick y squash
    .step-1 = Marca main para comparar y compara con ella la rama de la función para identificar la corrección que necesitas.
    .step-2 = Con checkout de main, haz clic derecho en el commit de la corrección y elige Cherry-pick. Solo los cambios de ese commit llegan a main.
    .step-3 = Revisa el commit nuevo y el otro commit sin enviar en main.
    .step-4 = Selecciona los dos commits con Shift, abre su menú de acciones y elige Squash 2 commits.
    .step-5 = Revisa el mensaje combinado y completa el squash. Los cambios seleccionados son ahora un solo commit, listo para el push.

# Video “Make It Yours”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-themes = Hazlo tuyo
    .search-title = Temas, tamaño del texto y espacios de trabajo en una GUI de Git
    .search-description = Cambia el tamaño del texto, alterna entre 31 temas integrados y dale a cada espacio de trabajo de GitComet su propio aspecto. Los cambios se aplican mientras trabajas.
    .description = Ajusta el tamaño del texto, alterna entre los temas integrados de GitComet y abre otro espacio de trabajo con su propia apariencia. Los cambios de tema se ven al instante mientras trabajas.
    .feature = Explorar los temas y la personalización
    .step-1 = Pulsa Ctrl+, para abrir Settings y selecciona Appearance.
    .step-2 = Ajusta el tamaño del texto de la interfaz para que la aplicación se lea con comodidad.
    .step-3 = Elige entre los 31 temas integrados que se muestran en esta grabación. La aplicación se actualiza al seleccionar un tema.
    .step-4 = Pulsa Ctrl+Shift+R para abrir el selector de repositorios y espacios de trabajo, y elige otro espacio de trabajo.
    .step-5 = Fíjate en que cada espacio de trabajo conserva su propio tema, lo que ayuda a distinguir los dos contextos de trabajo.

# Video “Borrow Changes, Commit Later”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-apply-changes = Toma cambios prestados, haz commit después
    .search-title = Copiar archivos de otra rama de Git, sin commit
    .search-description = Trae archivos seleccionados de otra rama de Git sin sus commits. GitComet los deja en stage para que puedas revisarlos antes de hacer el commit.
    .description = Aplica archivos seleccionados de otra rama sin traer sus commits. GitComet pone en stage los cambios elegidos en tu rama actual para que puedas revisarlos antes de crear un commit.
    .feature = Explorar las acciones del repositorio
    .step-1 = Con checkout de main, compara la rama de la función con main para ver qué archivos son distintos.
    .step-2 = Haz Ctrl+clic en los archivos cambiados que quieras traer y deja los demás sin seleccionar.
    .step-3 = Elige Apply changes. Cuando se te pregunte si quieres hacer commit de los cambios aplicados, elige No.
    .step-4 = Vuelve al árbol de trabajo. Los cambios seleccionados están en stage en main y no se ha creado ningún commit.
    .step-5 = Revisa el diff en stage, ajusta los cambios si hace falta y haz el commit cuando quieras.

# Video “Diffs You Can Actually Read”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-diffs = Diffs que de verdad se pueden leer
    .search-title = Diffs de Markdown, Mermaid e imágenes en Git
    .search-description = Revisa Markdown renderizado, diagramas de Mermaid, tablas y cambios de imágenes lado a lado en GitComet, o vuelve al texto fuente.
    .description = Revisa Markdown renderizado, diagramas de Mermaid, tablas y cambios de imágenes en GitComet. Compara el antes y el después lado a lado, o vuelve al texto fuente cuando necesites ver la edición exacta.
    .feature = Explorar las herramientas de diff y vista previa
    .step-1 = Abre en el diff un documento Markdown que haya cambiado. Su vista previa muestra el documento renderizado, con tablas y diagramas de Mermaid.
    .step-2 = Pulsa Alt+S para comparar lado a lado las versiones renderizadas de antes y después.
    .step-3 = Cambia al texto fuente para inspeccionar qué cambió exactamente en el Markdown y en la sintaxis del diagrama.
    .step-4 = Abre la imagen SVG que cambió para comparar visualmente las dos versiones, lado a lado.

# Video “Diff the Code, Not the Lines”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-difftastic = Compara el código, no las líneas
    .search-title = Diffs estructurales de Difftastic integrados en una GUI de Git
    .search-description = Los diffs estructurales de Difftastic vienen integrados en GitComet: mira los tokens que cambiaron, no las líneas, y detecta los cambios que son solo de formato. Sin instalar nada más.
    .description = Compara la estructura del código con Difftastic, integrado en GitComet 0.3.1. Mira los tokens que cambiaron en un componente envuelto, detecta una edición en HTML reformateado y reconoce los cambios que son solo de formato. Disponible en las vistas dividida y en línea, sin instalar nada más.
    .feature = Explorar Difftastic en GitComet
    .step-1 = Abre el componente TSX que cambió en el diff línea por línea. Un contenedor nuevo y los cambios de sangría marcan como cambiada gran parte del componente.
    .step-2 = Abre el engranaje del visor de diffs y elige Difftastic en Diff engine. Ahora el resaltado se centra en los tokens que cambiaron y el código sin cambios sigue siendo legible.
    .step-3 = Abre el archivo HTML reformateado. Difftastic resalta que la longitud mínima de la contraseña pasa de 8 a 12 entre todos los saltos de línea.
    .step-4 = Abre la función reformateada que da formato a los precios. GitComet indica «No syntactic changes; text differs», y Show line changes permite inspeccionar las ediciones del texto.
    .step-5 = Pulsa Ctrl+, para abrir Settings, selecciona Diff y elige Difftastic en Diff engine para que sea tu opción predeterminada. Funciona en las vistas dividida y en línea.

# Video “Don’t Miss What’s New, Fetch Automatically”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-auto-fetch = No te pierdas nada nuevo: fetch automático
    .search-title = git fetch automático para cada repositorio abierto
    .search-description = Activa el fetch automático y GitComet hará fetch en segundo plano de cada repositorio abierto, para que los commits nuevos aparezcan en cada pestaña.
    .description = Activa el fetch automático y GitComet hará fetch en segundo plano de cada repositorio abierto, para que los commits nuevos se vean en cada pestaña. GitComet 0.3.3 también te permite corregir el mensaje de un commit anterior, ocultar un remoto, centrar el historial en una rama y abrir una rama en un worktree.
    .feature = Explorar las acciones del repositorio
    .step-1 = Pulsa Ctrl+, para abrir Settings, selecciona Remotes y activa «Automatically fetch repositories». Indica cuántos minutos esperar entre un fetch y el siguiente.
    .step-2 = GitComet hace fetch de cada repositorio abierto en segundo plano sin hacer pull. La pestaña de cada repositorio muestra cuántos commits entrantes tiene, y la barra lateral muestra cuánto está main por detrás y por delante.
    .step-3 = Selecciona un commit de hace tres commits y haz clic en el lápiz de Commit details. Corrige la errata del mensaje y pulsa Ctrl+Enter para actualizar el commit.
    .step-4 = Haz clic derecho en un remoto de la barra lateral y elige Hide from history graph. Sus ramas dejan de aparecer en el historial.
    .step-5 = Haz clic derecho en una rama y elige Focus para mostrar solo su historial. Stop focus vuelve al grafo completo.
    .step-6 = Haz clic derecho en una rama, elige Open in new worktree y pulsa Enter para añadirlo. Si la rama ya está en un worktree, elige Open worktree para ir directamente a su pestaña.

# Video “Keep Your Hands on the Keyboard”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-keyboard = Sin levantar las manos del teclado
    .search-title = Atajos de teclado de Git: revisar, hacer stage y push
    .search-description = Revisa un commit, haz stage de los cambios bloque a bloque y haz commit y push con atajos de teclado en GitComet 0.3.4. Encuentra cualquier atajo en una hoja de referencia con búsqueda.
    .description = Revisa un commit, haz stage de tu trabajo bloque a bloque y haz push sin tocar el ratón en GitComet 0.3.4. Encuentra atajos por acción o por tecla en la hoja de referencia con búsqueda, descarta una línea de depuración que sobró y haz commit y push de una vez.
    .feature = Explorar el flujo de trabajo con el teclado
    .step-1 = Pulsa Ctrl+/ para abrir la hoja de referencia de atajos de teclado. Busca por acción o por tecla y pulsa Esc para cerrarla.
    .step-2 = Selecciona un commit en el grafo y pulsa Enter para abrir sus archivos. Pulsa Enter otra vez para abrir el diff y usa Down para recorrer los cambios.
    .step-3 = Pulsa Esc para volver al grafo. Pulsa Up para seleccionar Uncommitted changes y Enter para abrir los cambios de tu trabajo.
    .step-4 = Pulsa S para hacer stage del bloque de cambios resaltado. Recorre los bloques restantes y haz stage de los cambios que quieras incluir en el commit.
    .step-5 = Pulsa U para descartar la línea de depuración que sobró. El siguiente archivo se abre automáticamente; descarta también su cambio no deseado.
    .step-6 = Escribe un mensaje de commit y pulsa Ctrl+Shift+Enter para hacer commit y push de una vez. Vuelve al grafo para ver el commit sincronizado con origin.

# Video “Review Pull Requests Without a Browser”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-pro-review = Revisa pull requests sin navegador
    .search-title = Revisar y fusionar pull requests desde una GUI de Git
    .search-description = Revisa una pull request en GitComet Pro: marca archivos como revisados, comenta una línea, aprueba y fusiona sin navegador, y después mira tus agentes de programación.
    .description = Toma una pull request en GitComet Pro, léela en el diff de GitComet, comenta una línea, apruébala y fusiónala sin abrir el navegador. Después mira tus agentes de programación en History y escribe un mensaje de commit con tu propia IA.
    .feature = Explorar la revisión en GitComet Pro
    .step-1 = Abre Explore y selecciona Pull requests. La cola muestra las pull requests que esperan tu revisión. Selecciona una para leer su descripción y su conversación, y elige Review.
    .step-2 = Los archivos cambiados de la pull request se abren en el diff de GitComet. Pulsa R para marcar cada archivo como revisado a medida que lo lees; la lista de archivos muestra cuántos llevas.
    .step-3 = Selecciona una línea y pulsa C para comentarla. Elige Save as draft para guardar el comentario en tu dispositivo hasta que termines la revisión, o Comment para publicarlo ya.
    .step-4 = Elige Finish review. Con todos los archivos revisados y un borrador pendiente, selecciona Approve and finish. El veredicto y el borrador van juntos a la plataforma; terminar la revisión nunca fusiona.
    .step-5 = Abre la pestaña Checks de la pull request para confirmar que las comprobaciones pasaron y fusiónala directamente desde GitComet.
    .step-6 = En History, las sesiones de los agentes de programación aparecen junto a los commits en los que trabajan, con su estado. Haz clic derecho en una sesión para traerla al frente, copiar su comando de reanudación o abrir ahí una terminal.
    .step-7 = Haz stage de un cambio y usa la chispa del cuadro del mensaje de commit. Su información emergente indica qué envía y qué proveedor responde; la IA permanece desactivada hasta que la actives.

# How long a video is.
# $seconds: a whole number, such as 44.
# origin: ai
video-length = { $seconds } segundos

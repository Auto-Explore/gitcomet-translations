# Features page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
features-page = Funciones | GitComet, GUI de Git para Linux, macOS y Windows
    .description = Stage por líneas, grafo de commits, rebase interactivo, Git Flow, resolución asistida de conflictos, blame y un editor integrado, en una sola GUI de Git que trabaja en local.
    .og-title = Funciones de GitComet
    .og-description = Stage por líneas, rebase interactivo, resolución asistida de conflictos, blame, enlaces permanentes, una terminal y un editor integrados, en una sola GUI de Git que trabaja en local.
    .breadcrumb = Funciones

# Features page: the page heading.
# origin: ai
features-heading = Todo tu flujo de trabajo de Git, en un solo lugar

# Features page: the introduction under the heading.
# origin: ai
features-intro = GitComet es un cliente de Git de escritorio escrito en Rust. Lee tu repositorio directamente con <a class="feature-inline-link" href="https://github.com/GitoxideLabs/gitoxide" target="_blank" rel="noreferrer noopener">gitoxide</a>, dibuja con la GPU y mantiene en tu propio equipo la exploración y la edición del repositorio. Fetch, pull y push usan los remotos que configures.

# Features page: a note.
# origin: ai
features-note = Trabaja desde el cambio que tienes delante: haz clic derecho en un commit para hacer cherry-pick, en una rama para compararla o en las líneas seleccionadas del diff para hacer stage. Los archivos, los stashes y los worktrees también tienen sus propias acciones.

# Features page: a button shown on phones instead of the download button.
# origin: ai
features-watch-demos = Ver las demos

# Features page, Review section: the small label above the section heading.
# origin: ai
features-review-kicker = Revisión

# Features page, Review section: the section heading.
# origin: ai
features-review-title = Diffs que de verdad se pueden leer

# Features page, Review section: the introduction.
# origin: ai
features-review-lead = La mayor parte del tiempo que pasas en un cliente de Git la dedicas a leer cambios. GitComet trata el diff como la vista principal y no como un panel de vista previa.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-inline-side-by-side = En línea y en paralelo
    .body = Cambia de disposición con <kbd>Alt</kbd>+<kbd>I</kbd> y <kbd>Alt</kbd>+<kbd>S</kbd>, y recorre los archivos modificados con las teclas de flecha. El desplazamiento sincronizado puede ser vertical, horizontal, ambos o ninguno. Contrae la vista a las líneas modificadas cuando un archivo apenas cambia.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-every-file-one-view = Todos los archivos en una vista
    .body = Activa Scroll through all files para leer un commit o una comparación completos en una sola vista, sin abrir los archivos uno a uno. Cada archivo conserva sus propios controles de disposición y contexto.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-diff-beside-history = El diff junto al historial
    .body = Coloca el diff encima, debajo o al lado del grafo de commits, en cualquiera de los bordes de la ventana o en una ventana propia en una segunda pantalla. Cada espacio de trabajo recuerda su disposición.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-syntax-highlighting = Resaltado de sintaxis
    .body = Resaltado de sintaxis para lenguajes de programación, configuración y marcado, en el diff y en el editor, con los comentarios en cursiva si lo prefieres.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-more-than-plain-text = Más que texto plano
    .body = Markdown con formato, con HTML común y diagramas de Mermaid sin conexión. Compara dos versiones de una imagen en paralelo, deslizando o por transparencia. Los archivos cifrados con git-crypt o transcrypt muestran un diff legible, como hace <code>git diff</code>.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-find-place-long-diff = Oriéntate en un diff largo
    .body = Un mapa de marcas junto al diff muestra dónde están los cambios en todo el archivo y salta hasta ellos con un clic. Busca en un diff distinguiendo mayúsculas, por palabras completas o con expresiones regulares, o ignora los cambios que solo afectan a mayúsculas y minúsculas.

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-own-diff-tool = Tu propia herramienta de diff
    .body = Haz clic derecho en un archivo para abrir su diff, o un conflicto, en la herramienta externa de tu configuración de Git, como Meld o KDiff3. GitComet compara copias temporales, así que tu árbol de trabajo queda como está.

# Features page, Review section: the caption of a screenshot.
# origin: ai
features-review-side-by-side-caption = Diff en paralelo con resaltado de sintaxis y de palabras.

# Features page, Staging section: the small label above the section heading.
# origin: ai
features-staging-kicker = Stage

# Features page, Staging section: the section heading.
# origin: ai
features-staging-title = Incluye en el commit justo lo que querías

# Features page, Staging section: the introduction.
# origin: ai
features-staging-lead = Un commit es más fácil de revisar cuando contiene una sola idea. GitComet te permite separar el trabajo sin reescribir el archivo.

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-file-hunk-single-line = Archivo, fragmento o una sola línea
    .body = Mantén una corrección separada del resto de tus ediciones. Haz clic derecho en una línea modificada o en una selección para añadir al stage o quitar solo esas líneas, o elige un fragmento entero. El margen del diff también sirve; <kbd>Space</kbd> hace stage del archivo actual y salta al siguiente.

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-discard-care = Descarta con cuidado
    .body = Descarta un solo fragmento en lugar de todo el archivo, enmienda el commit anterior y recibe un aviso antes de hacer stage de un archivo que aún contiene marcas de conflicto.

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-commit-message-fits = Un mensaje de commit que encaja
    .body = Escribe el resumen y la descripción en campos separados. Un contador de columnas y un tono de color indican cuándo una línea es demasiado larga, y la descripción se ajusta a 72 columnas mientras escribes. La línea Author muestra a quién registrará Git en el commit.

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-ignore-without-leaving = Ignora sin salir de la ventana
    .body = Deja los archivos generados fuera de tus commits. Haz clic derecho en un archivo sin seguimiento para añadir su nombre exacto, su carpeta o su extensión a <code>.gitignore</code>.

# Features page, History section: the small label above the section heading.
# origin: ai
features-history-kicker = Historial

# Features page, History section: the section heading.
# origin: ai
features-history-title = Un historial rápido incluso cuando el repositorio no es pequeño

# Features page, History section: the introduction.
# origin: ai
features-history-lead = GitComet dibuja la primera página del historial mientras sigue leyendo el grafo. Consulta <a class="feature-inline-link" href="/git-gui-for-large-repositories/">cómo trabajar con repositorios grandes</a> y <a class="feature-inline-link" href="/compare/#benchmark">repite la prueba de rendimiento con Chromium</a>.

# Features page, History section: a card, its title and its text.
# origin: ai
features-history-rendered-commit-graph = Grafo de commits
    .body = Un grafo de líneas dibujado en un lienzo propio, ajustado para repositorios con decenas de miles de commits. Los commits a los que aún no has hecho push tienen líneas discontinuas y puntos huecos. Elige qué columnas quieres ver y resalta la cadena del commit seleccionado.

# Features page, History section: a card, its title and its text.
# origin: ai
features-history-filter-down-change-want = Filtra hasta el cambio que buscas
    .body = Busca en todo el historial por título, autor o prefijo de SHA, con opciones de mayúsculas, palabra completa y expresión regular. Céntrate en las ramas o los remotos seleccionados, oculta remotos del grafo y filtra por autor o archivo. Las referencias internas y de herramientas están ocultas de forma predeterminada y se controlan en Settings. Consulta cómo <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history" target="_blank" rel="noreferrer noopener">filtrar el historial</a>.

# Features page, History section: a card, its title and its text.
# origin: ai
features-history-compare-anything = Compara lo que quieras
    .body = Haz clic derecho en un commit, una rama o una etiqueta para compararlos con tu árbol de trabajo, o márcalos para compararlos con otra revisión. La comparación con el árbol de trabajo se actualiza mientras editas. Explora el repositorio completo tal como era en cualquier commit.

# Features page, Rewriting section: the small label above the section heading.
# origin: ai
features-rewriting-kicker = Reescritura

# Features page, Rewriting section: the section heading.
# origin: ai
features-rewriting-title = Ordena una rama sin escribir a mano la lista de un rebase

# Features page, Rewriting section: the introduction.
# origin: ai
features-rewriting-lead = Reescribir el historial es donde una GUI se gana su lugar: las operaciones son fáciles de describir y fáciles de hacer mal en una terminal.

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-interactive-rebase = Rebase interactivo
    .body = Inicia un rebase interactivo desde el menú contextual de un commit. Arrastra los commits para reordenarlos y elige pick, reword, squash, fixup o drop. Autosquash agrupa los commits <code>fixup!</code> y <code>squash!</code> igual que lo hace Git.

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-edit-commit-message = Edita un mensaje de commit
    .body = Haz clic en el lápiz de los detalles del commit para editar su mensaje y elige Update commit. GitComet pide confirmación cuando el commit ya está en el upstream. Aprende a <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/reviewing-changes/#edit-a-commit-message" target="_blank" rel="noreferrer noopener">editar un mensaje de commit</a> y cuándo se puede reescribir.

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-cherry-pick-squash = Cherry-pick y squash
    .body = Lleva un solo cambio a tu rama actual sin fusionar la rama entera: haz clic derecho en su commit y elige Cherry-pick. Selecciona varios commits para un cherry-pick interactivo, o combina con squash un rango contiguo con vista previa del mensaje en vivo.

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-get-back-out-again = Vuelve atrás cuando quieras
    .body = Haz un reset soft, mixed o hard y cancela una fusión, un rebase o un cherry-pick en curso. GitComet muestra en qué estado se encuentra el repositorio.

# Features page, Repository section: the small label above the section heading.
# origin: ai
features-repository-kicker = Repositorio

# Features page, Repository section: the section heading.
# origin: ai
features-repository-title = El resto de Git, no solo lo que es fácil de dibujar

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-branches-remotes-tags = Ramas, remotos y etiquetas
    .body = Compara una rama antes de incorporarla a tu trabajo. Haz clic derecho en ella en la barra lateral para comparar, fusionar, hacer squash o rebase. Haz fast-forward o push de una rama sin cambiar a ella. Gestiona los upstreams y las URL de los remotos, limpia las ramas ya fusionadas y crea etiquetas ligeras o anotadas.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-git-flow = Git Flow
    .body = Inicia, finaliza y actualiza ramas de feature, release y hotfix sin instalar nada. GitComet funciona con repositorios configurados con git-flow AVH, git-flow-next o Sourcetree, muestra los conflictos antes de ejecutar un comando y ofrece Undo después de finalizar. Consulta la <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/branch/#git-flow" target="_blank" rel="noreferrer noopener">guía de Git Flow</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-worktrees = Worktrees
    .body = Abre una rama directamente en un worktree nuevo desde su menú contextual. Los worktrees abiertos de un repositorio comparten un grupo de pestañas, y la barra lateral los ordena por actividad, rama o carpeta. Al quitar un worktree se conserva su rama, salvo que elijas eliminarla. Consulta la <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees" target="_blank" rel="noreferrer noopener">guía de worktrees vinculados</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-submodules = Submódulos
    .body = Los submódulos muestran un resumen del diff y diffs en línea, y cualquier comando de submódulos pide confianza antes de ejecutarse. Después de un checkout, un pull o una fusión, cada submódulo pasa al commit que registra su repositorio principal. Un push se detiene si publicaría un commit de submódulo que falta en el remoto del submódulo. Lee cómo GitComet <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/submodules/#keep-submodules-in-step-with-the-parent" target="_blank" rel="noreferrer noopener">mantiene al día los submódulos</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-stashes-patches = Stashes y parches
    .body = Aparta el trabajo sin terminar: todo, o solo los archivos, fragmentos y líneas que marques. Haz clic derecho en un stash guardado para aplicarlo, extraerlo o eliminarlo. Exporta un commit o una serie como archivo de parche, o aplica un parche al índice o al árbol de trabajo.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-push-pull-way-want = Push y pull a tu manera
    .body = Haz pull con fusión, con rebase, solo fast-forward o fast-forward si es posible, desde el upstream o desde otra rama remota. Haz push de solo una parte de la rama con Push up to here, fuerza el push con lease y mira cuántos commits te separan del upstream.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-commit-amend-skip-hooks = Commit, enmiendas y hooks omitidos
    .body = Usa Commit o Commit &amp; Push desde el cuadro del mensaje, marca Amend para reemplazar el último commit o marca Skip hooks para omitir <code>pre-commit</code>, <code>commit-msg</code> y <code>pre-push</code> en una ventana. El contenido de Git LFS se sube igualmente antes del push. Lee sobre <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/#amend-and-skip-hooks" target="_blank" rel="noreferrer noopener">enmendar commits y omitir hooks</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-automatic-fetch = Fetch automático
    .body = Activa el fetch en segundo plano en Global Settings → Remotes para mantener al día los repositorios abiertos. Cada pestaña muestra cuántos commits esperan pull o push; el menú Pull muestra el estado del fetch. Tú decides cuándo integrar los cambios. Consulta <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/fetch-pull-and-push/#automatic-fetch" target="_blank" rel="noreferrer noopener">los ajustes y el estado del fetch automático</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-bare-repositories = Repositorios bare
    .body = Explora los archivos confirmados y el historial, haz fetch y push, y gestiona los worktrees vinculados en un repositorio bare. La insignia Git Bare explica qué acciones necesitan un árbol de trabajo. Lee sobre <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/repository/#bare-repositories" target="_blank" rel="noreferrer noopener">la compatibilidad con repositorios bare y su conversión</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-clone-progress-can-cancel = Clona viendo el progreso y cancela cuando quieras
    .body = La clonación muestra el progreso en vivo y se puede cancelar. Las solicitudes de credenciales, de frase de contraseña SSH y de verificación del host aparecen en la aplicación y no en una terminal oculta.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-git-lfs-git-annex = Git LFS y git-annex
    .body = Consulta en los diffs el estado y el contenido de los archivos grandes. Descarga, sigue y bloquea archivos de LFS, u obtén, copia y mueve contenido de git-annex entre repositorios y remotos especiales. Instala <code>git-lfs</code> o <code>git-annex</code> para usar sus comandos. Consulta la <a class="feature-inline-link" href="https://github.com/Auto-Explore/GitComet/blob/main/docs/git-lfs.md" target="_blank" rel="noreferrer noopener">guía de LFS</a> y la <a class="feature-inline-link" href="https://github.com/Auto-Explore/GitComet/blob/main/docs/git-annex.md" target="_blank" rel="noreferrer noopener">guía de git-annex</a>.

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-blame-reads-like-history = Un blame que se lee como un historial
    .body = Anota cualquier archivo en cualquier revisión. Las líneas se sombrean según lo recientes que son, las que no tienen commit se marcan como en stage o sin stage, y desde cualquier línea se salta al commit que la introdujo.

# Features page, Repository section: the caption of a screenshot.
# origin: ai
features-repository-blame-shaded-by-caption = Blame, sombreado según lo reciente que es el cambio de cada línea.

# Features page, Workflow section: the small label above the section heading.
# origin: ai
features-workflow-kicker = Flujo de trabajo

# Features page, Workflow section: the section heading.
# origin: ai
features-workflow-title = Menos motivos para salir de la ventana

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-edit-files-place = Edita archivos sin salir
    .body = Un editor integrado con resaltado de sintaxis y guardado automático opcional. Pulsa <kbd>Alt</kbd>+<kbd>E</kbd>, corrige el error que acabas de ver en el diff, guarda y haz stage.

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-embedded-terminal = Terminal integrada
    .body = Un shell de verdad dentro del panel para los comandos que ninguna GUI debería intentar sustituir. Tu terminal externa y tu editor de código están a un atajo de distancia si los prefieres.

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-command-palette = Paleta de comandos
    .body = <kbd>Ctrl</kbd>+<kbd>P</kbd> da acceso por nombre a más de 100 comandos. Atrás y Adelante siguen una sola línea de tiempo por ventana, entre pestañas de repositorios y vistas. Repositorios fijados y recientes, y restauración de la sesión al iniciar.

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-keyboard-first = El teclado primero
    .body = Haz fetch, push, pull, stage de todo, cambia de rama o muestra y oculta la barra lateral y la terminal solo con el teclado, y muévete entre el grafo, la lista de archivos y el diff con <kbd>F6</kbd>. Pulsa <kbd>Ctrl</kbd>+<kbd>/</kbd> para ver una hoja con todos los atajos. Consulta la <a class="feature-inline-link" href="https://docs.gitcomet.dev/keyboard-shortcuts/" target="_blank" rel="noreferrer noopener">referencia de atajos de teclado</a>.

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-workspaces-windows = Espacios de trabajo y ventanas
    .body = Agrupa repositorios en espacios de trabajo guardados, mueve pestañas de repositorios entre ventanas y da a cada espacio su propio tema. Pon a un repositorio un nombre visible sin cambiar el de su carpeta. Las preferencias del repositorio se mantienen sincronizadas entre los worktrees vinculados.

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-files-documents = Archivos y documentos
    .body = Haz clic derecho en un archivo o una carpeta de la barra lateral Files para cambiarle el nombre, copiarlo o moverlo, con portapapeles y con deshacer y rehacer. Crea archivos ahí mismo, abre documentos recientes y edita archivos de fuera del repositorio con el botón Documents.

# Features page, Workflow section: the caption of a screenshot.
# origin: ai
features-workflow-two-saved-workspaces-caption = Dos espacios de trabajo guardados, cada uno con su ventana y su tema.

# Features page, Customization section: the small label above the section heading.
# origin: ai
features-customization-kicker = Personalización

# Features page, Customization section: the section heading.
# origin: ai
features-customization-title = Haz que se vea y funcione como quieras

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-themes-including-own = Temas, incluidos los tuyos
    .body = Temas oscuros y claros integrados, y un modo automático que sigue a tu sistema operativo y cambia al instante. Elige un tema en Global Settings → Appearance o define otro para cada espacio de trabajo. Añade temas propios como paquetes JSON. Consulta la <a class="feature-inline-link" href="https://docs.gitcomet.dev/themes/" target="_blank" rel="noreferrer noopener">guía de temas</a>.

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-typography-scale = Tipografía y escala
    .body = Elige por separado la fuente de la interfaz y la del editor entre las instaladas en tu sistema, activa o desactiva las ligaduras y escala toda la interfaz sin tocar los ajustes de pantalla.

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-sidebar-order = Una barra lateral en tu orden
    .body = Muestra, oculta y reordena las secciones de la barra lateral en Global Settings → Sidebar. Haz clic en una fila para ver sus detalles y acciones, y contrae las secciones que no uses.

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-links-back-forge = Enlaces a tu plataforma de Git
    .body = Copia un enlace permanente a un commit o a un archivo de GitHub, GitLab, Bitbucket, Azure DevOps, Gitea, Codeberg, Forgejo y AWS CodeCommit. En los mensajes de commit se puede hacer clic en los hashes de commits y en las URL.

# Features page, Customization section: the name of an image carousel for screen readers and its caption.
# origin: ai
features-customization-gitcomet-theme-examples = Ejemplos de temas de GitComet
    .caption = La misma vista en cuatro temas integrados: GitComet Dark, GitComet Light, Tokyo Night y Sunset Veil. Todas se pueden ampliar a tamaño completo.

# Features page, Platform section: the small label above the section heading.
# origin: ai
features-platform-kicker = Plataformas

# Features page, Platform section: the section heading.
# origin: ai
features-platform-title = Nativo en los tres sistemas, también en ARM

# Features page, Platform section: a card, its title and its text.
# origin: ai
features-platform-windows = Windows
    .body = Un instalador MSI firmado y una versión portátil, para x86-64 y ARM64. También en Microsoft Store.

# Features page, Platform section: a card, its title and its text.
# origin: ai
features-platform-macos = macOS
    .body = Una imagen de disco notarizada para Apple silicon e Intel, o <code>brew install --cask gitcomet</code>.

# Features page, Platform section: a card, its title and its text.
# origin: ai
features-platform-linux = Linux
    .body = Paquetes de apt, AUR, Gentoo GURU, Nixpkgs, Homebrew, AppImage, .deb y Fedora RPM, para x86-64 y ARM64. Wayland, con paso automático a X11 si hace falta, y WSLg.

# Features page, Platform section: a note.
# origin: ai
features-platform-note = GitComet necesita una instalación local de Git 2.53 o posterior. Se distribuye con la licencia AGPL-3.0 y en todo su código está prohibido el código <code>unsafe</code> de Rust.

# Features page: the section heading.
# origin: ai
features-try-title = Pruébalo en tu repositorio más grande.

# Features page: text.
# origin: ai
features-try-one-tells-whether-git = Ese es el que te dice si vale la pena quedarse con un cliente de Git.

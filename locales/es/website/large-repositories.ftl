# Large repositories page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
large-repositories-page = GUI de Git para repositorios grandes y monorepos | GitComet
    .description = Mira cómo GitComet carga el historial de Chromium, filtra commits y revisa diffs grandes. Compara el arranque, el estado y la memoria en tu propio monorepo.
    .breadcrumb = Repositorios grandes

# Large repositories page: the page heading.
# origin: ai
large-repositories-heading = Una GUI de Git para repositorios grandes y monorepos

# Large repositories page: the introduction under the heading.
# origin: ai
large-repositories-intro = GitComet carga el historial por páginas, así que puedes empezar a explorar los últimos commits mientras el trabajo en segundo plano continúa. Filtra el grafo por rama, autor o archivo y revisa solo los cambios que necesitas.

# Large repositories page: a button.
# origin: ai
large-repositories-watch-history-search = Ver la búsqueda en el historial

# Large repositories page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
large-repositories-chromium-kicker = Chromium · { $date }

# Large repositories page: the section heading.
# $seconds: a measured time in seconds, such as 1.05.
# origin: ai
large-repositories-chromium-title = { $seconds } s hasta ver el historial y el estado en Linux

# Large repositories page: the introduction.
# $version: a version, such as v0.3.4.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# $count: how many runs were measured.
# $seconds: a measured time in seconds, such as 1.05.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
large-repositories-chromium-lead = GitComet { $version } abrió una copia local de Chromium con { $commits } commits y { $files } entradas con seguimiento. La mediana de { $count } arranques con la caché caliente fue de { $seconds } s, con una mediana de memoria residente de { $residentGiB } GiB al estar listo. <a class="feature-inline-link" href="/compare/#benchmark">Consulta el hardware, las muestras sin procesar y el script de medición</a>.

# Large repositories page: the caption of a screenshot.
# origin: ai
large-repositories-chromium-filtering-commit-graph-caption = Filtrado del grafo de commits por autor en un repositorio de ejemplo.

# Large repositories page, On your machine section: the small label above the section heading.
# origin: ai
large-repositories-evaluate-kicker = En tu equipo

# Large repositories page, On your machine section: the section heading.
# origin: ai
large-repositories-evaluate-title = Prueba las partes de tu flujo de trabajo que llevan tiempo

# Large repositories page, On your machine section: the introduction.
# origin: ai
large-repositories-evaluate-lead = Usa la misma copia local y la misma rama en cada cliente de Git. Empieza con un árbol de trabajo limpio y repite después con tus cambios locales habituales. Anota el primer arranque por separado de los siguientes.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-find-older-commit = Encuentra un commit antiguo
    .body = Elige un cambio que recuerdes. Busca por título o por prefijo de SHA. Después <a href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history">filtra el historial por archivo</a> para seguir el cambio hasta su autor.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-refresh-working-tree = Actualiza el árbol de trabajo
    .body = Edita un archivo con seguimiento y vuelve al cliente. Comprueba cuándo aparece como modificado. Repítelo tras una compilación normal para que los archivos generados y las rutas sin seguimiento formen parte de la prueba.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-review-large-diff = Revisa un diff grande
    .body = Elige el mismo commit con varios archivos en cada cliente. Abre su archivo de texto más grande, cambia de un archivo a otro y compara las <a href="/features/#review">vistas de diff</a>. Que la primera página del historial sea rápida dice poco sobre este paso.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-separate-work-progress = Separa el trabajo en curso
    .body = Abre una segunda rama en un <a href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees">worktree vinculado</a> para una revisión. Tus ediciones sin terminar se quedan en el primer árbol de trabajo.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-check-memory-over-time = Comprueba la memoria a lo largo del tiempo
    .body = Anota la memoria del proceso cuando aparece el historial, cuando termina el trabajo en segundo plano y después de abrir varios diffs grandes. Usa la misma medida de memoria en los dos clientes.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-include-large-assets = Incluye los archivos grandes
    .body = Si tu repositorio usa <a href="/features/#repository">Git LFS o git-annex</a>, comprueba qué archivos ya están en local. Mide la primera transferencia remota por separado de la visualización de una copia local.

# Large repositories page, Questions section: the heading above the questions.
# origin: ai
large-repositories-questions-title = Preguntas sobre repositorios grandes de Git

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-gitcomet-need-entire = ¿GitComet necesita todo el historial antes de que pueda empezar a explorar?
    .answer = No. GitComet carga el historial por páginas. La primera página puede estar lista mientras el trabajo en segundo plano continúa. Buscar un commit antiguo o abrir un diff grande es una operación aparte.

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-can-i-narrow-monorepo = ¿Puedo limitar un monorepo a los cambios de mi equipo?
    .answer = Filtra el historial por rama, autor o archivo, o busca por título o por prefijo de SHA. Los filtros cambian la vista y dejan intactos tu copia local y el historial de las ramas.

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-free-client-support = ¿El cliente gratuito es compatible con Git LFS y git-annex?
    .answer = Sí. Instala la herramienta de línea de comandos correspondiente para usar las descargas, los bloqueos y el seguimiento de Git LFS o las transferencias y los remotos especiales de git-annex en el cliente gratuito.

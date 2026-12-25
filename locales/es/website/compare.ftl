# Comparison page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-page = GitComet comparado con otros clientes GUI de Git
    .description = Compara GitComet con GitHub Desktop, GitKraken, Sourcetree y KDiff3. Consulta las pruebas de rendimiento en Linux y repite la prueba con Chromium en tu propio equipo.
    .og-title = GitComet frente a otros clientes de Git
    .og-description = Compara los flujos de trabajo compatibles, las herramientas de revisión y el rendimiento medido en un repositorio de Git grande.
    .breadcrumb = Comparativa

# Comparison page: the page heading.
# origin: ai
compare-heading = GitComet junto a los demás clientes de Git

# Comparison page: the introduction under the heading.
# origin: ai
compare-intro = Compara plataformas de escritorio, flujos de trabajo de Git y herramientas para pull requests. Descubre cómo medimos GitComet con Chromium y cómo repetir la prueba.

# Comparison page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-kicker = Prueba de rendimiento con Chromium · { $date }

# Comparison page: the section heading.
# origin: ai
compare-benchmark-title = ¿Cuánto tarda GitComet en abrir Chromium?

# Comparison page: the introduction.
# $version: a version, such as v0.3.4.
# $seconds: a measured time in seconds, such as 1.05.
# $count: how many runs were measured.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# origin: ai
compare-benchmark-lead = GitComet { $version } cargó el historial y el estado del árbol de trabajo en una mediana de <strong>{ $seconds } s</strong> en { $count } arranques en Linux. La copia local contenía { $commits } commits y { $files } entradas con seguimiento.

# Comparison page: a card, its title and its text.
# origin: ai
compare-benchmark-what-we-timed = Qué cronometramos
    .body = Desde el inicio del proceso de GitComet hasta su señal active_repo_ready. El repositorio está abierto, el estado y la primera página del historial están listos y las operaciones en primer plano han terminado. La indexación en segundo plano puede seguir en marcha.

# Comparison page: a card, its title and its text.
# $range: the shortest and longest time with its unit.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
compare-benchmark-what-we-measured = Qué medimos
    .body = Los tiempos de arranque fueron de { $range }. La mediana de memoria residente al estar listo fue de { $residentGiB } GiB. Esta lectura de RSS en Linux incluye los archivos mapeados residentes y las páginas compartidas. La memoria máxima y la privada pueden ser distintas.

# Comparison page: a card, its title and its text.
# $cpu: the name of a processor.
# $memoryGiB: a number, such as 125.7.
# $kernel: a version number.
# $git: a version number.
# origin: ai
compare-benchmark-test-machine = Equipo de prueba
    .body = { $cpu }, { $memoryGiB } GiB de RAM visible, Linux { $kernel }, Git { $git }. Usamos una pantalla Xvfb de 1600 × 1000 y un perfil nuevo de GitComet en cada arranque.

# Comparison page: a note.
# origin: ai
compare-benchmark-note = Hicimos dos tandas de cinco arranques, cada una después de un calentamiento que no se cuenta. Mantuvimos caliente la caché de archivos del sistema operativo. Un primer arranque tras reiniciar, otra GPU o un árbol de trabajo con mucha actividad pueden cambiar el resultado. Consulta <a class="feature-inline-link" href="/git-gui-for-large-repositories/">cómo evaluar tu propio repositorio</a>.

# Comparison page: text.
# $count: how many runs were measured.
# origin: ai
compare-benchmark-repeat-benchmark-inspect-all = Repite la prueba y consulta las { $count } ejecuciones

# Comparison page: text.
# $commit: the full id of a commit, in an address.
# $short: the first characters of that id.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-start-full-local-clone = Empieza con un clon local completo de <a href="https://chromium.googlesource.com/chromium/src/+/{ $commit }">Chromium en { $short }</a>. Instala GitComet { $version }, Git, Node.js y Xvfb en Linux. Descarga <a href="/benchmarks/benchmark-chromium.mjs" download>benchmark-chromium.mjs</a> en un directorio de trabajo vacío. Sustituye la ruta de tu clon local en el primer comando. Mantén ese clon intacto mientras el checkout de prueba comparta sus objetos de Git.

# Comparison page: text.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-run-last-command-twice = Ejecuta el último comando dos veces. El script inicia el cliente de escritorio publicado con la comprobación de actualizaciones desactivada y lee su <a href="https://github.com/Auto-Explore/GitComet/blob/{ $version }/crates/gitcomet-ui-gpui/src/startup_probe.rs">sonda de arranque</a>. Cada ejecución termina cuando el repositorio activo está listo. Tomamos la mediana de los diez tiempos transcurridos y, por separado, la de las diez lecturas de RSS.

# Comparison page: a name for screen readers.
# origin: ai
compare-benchmark-chromium-launch-measurements-label = Mediciones de arranque con Chromium

# Comparison page: the caption of a table of measurements.
# $version: a version, such as v0.3.4.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-caption = GitComet { $version }, { $date }

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-batch = Tanda

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-run = Ejecución

# Comparison page: a column heading.
# origin: ai
compare-benchmark-ready-ms = Listo (ms)

# Comparison page: a column heading. RSS is resident set size, a measure of memory.
# origin: ai
compare-benchmark-rss-kib = RSS (KiB)

# Comparison page: the small label above the section heading.
# $date: a year and month, such as 2026-04.
# origin: ai
compare-archive-kicker = Archivo · { $date }

# Comparison page: the section heading.
# origin: ai
compare-archive-title = Una prueba anterior de diez clientes de Git para Linux

# Comparison page: the introduction.
# origin: ai
compare-archive-lead = En abril de 2026 cronometramos cuándo se podía explorar el historial en el mismo clon de Chromium con cada cliente. GitComet y GitFiend empataron en torno a un segundo. Tres clientes se cerraron por un fallo. Estas mediciones usaron otras versiones, otro punto final y otra medida de memoria que la prueba de arriba.

# Comparison page, Side by side section: the small label above the section heading.
# origin: ai
compare-per-client-kicker = Lado a lado

# Comparison page, Side by side section: the section heading.
# origin: ai
compare-per-client-title = Comparado con un cliente concreto

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-github-desktop = GitComet y GitHub Desktop
    .body = Qué aplicación usar para Linux, commits parciales, checkout de pull requests y revisión en varias plataformas.

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-gitkraken = GitComet y GitKraken
    .body = La interfaz gráfica de Git multiplataforma más conocida. En qué se diferencian en velocidad, licencias y lo que cubre el plan gratuito.

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-sourcetree = GitComet y Sourcetree
    .body = El veterano cliente gratuito de Atlassian, y el que nunca ha tenido una versión para Linux.

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-kdiff3 = GitComet y KDiff3
    .body = Solo sobre la herramienta de fusión. GitComet acepta los mismos argumentos que KDiff3, así que puede sustituirlo sin cambiar tus scripts.

# Comparison page: the section heading.
# origin: ai
compare-try-title = Haz la prueba por tu cuenta.

# Comparison page: text.
# origin: ai
compare-try-point-at-largest-repository = Pruébalo con el repositorio más grande que tengas. Es la única prueba de rendimiento que te importa.

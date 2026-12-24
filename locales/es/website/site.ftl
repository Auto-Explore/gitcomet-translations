# The browser title and the description for search engines of a page that has none of its own.
# origin: ai
site-page = GitComet | GUI de Git rápida y de código abierto para Linux, macOS y Windows
    .description = GitComet es una GUI de Git rápida y de código abierto, escrita en Rust, con potentes herramientas de diff y fusión para Linux, macOS y Windows.

# The description of the picture shown when a page is shared, and of the one for GitComet Pro. The words in the picture are English.
# origin: ai
site-social-image =
    .free = Historial de commits de GitComet 0.3.0 junto a las palabras en inglés «Every change. In clear view.»
    .pro = Revisión de una pull request en GitComet Pro junto a las palabras en inglés «Review every pull request from your desktop», con una insignia PRO dorada.

# For search engines: what GitComet needs.
# origin: ai
site-requirements = Git 2.53 o posterior

# A note at the top of every translated page. English pages do not show it.
# origin: ai
site-translated = Esta página se ha traducido del inglés con IA y puede contener errores.

# In that note: a link to the same page in English.
# origin: ai
site-translated-original = Original en inglés

# In that note: a link to a form for reporting a mistake.
# origin: ai
site-translated-report = Informar de un problema de traducción

# In that note: a link to the text of this page on GitHub, where anyone can suggest a better translation.
# origin: ai
site-translated-edit = Editar en GitHub

# In that note: its name for screen readers.
# origin: ai
site-translated-label = Acerca de esta traducción

# After a link to a page that exists only in English.
# origin: ai
site-in-english = en inglés

# The name of the language menu for screen readers.
# origin: ai
site-languages = Idiomas

# A link for keyboard users, before everything else on the page.
# origin: ai
site-skip = Saltar al contenido

# The name of the logo link for screen readers.
# origin: ai
site-brand = Página de inicio de GitComet
    .logo = Logotipo de GitComet

# The name of the main menu for screen readers.
# origin: ai
site-menu = Menú principal

# Main menu and footer.
# origin: ai
site-features = Funciones

# Main menu and footer.
# origin: ai
site-videos = Vídeos

# Main menu and footer: the page about resolving merge conflicts.
# origin: ai
site-merge-tool = Fusión

# Main menu and footer: the page that compares GitComet with other Git clients.
# origin: ai
site-compare = Comparativa

# Main menu on phones: the installers for computers.
# origin: ai
site-desktop-downloads = Descargas para ordenador

# Main menu and footer.
# origin: ai
site-changelog = Novedades

# Main menu: the documentation.
# origin: ai
site-docs = Docs

# Main menu: the account pages for GitComet Pro.
# origin: ai
site-pro-portal = Portal Pro

# A small label before the headline.
# origin: ai
banner-badge = Nuevo

# The headline.
# origin: ai
banner-headline = GitComet Pro ya está disponible

# The link after the headline, and its short form on phones.
# origin: ai
banner-link = Descubrir GitComet Pro
    .short = Descubrir

# The breadcrumb's name for screen readers.
# origin: ai
site-breadcrumb = Ruta de navegación

# The first step of a breadcrumb: the home page.
# origin: ai
site-home = Inicio

# The small label above a list of questions.
# origin: ai
site-faq = Preguntas frecuentes

# A button: get the installer.
# origin: ai
site-download = Descargar

# A button and a page heading: get the installer.
# origin: ai
site-download-gitcomet = Descargar GitComet

# The same button once the site knows the reader's operating system.
# origin: ai
site-download-for =
    .windows = Descargar para Windows
    .linux = Descargar para Linux
    .macos = Descargar para macOS

# A button.
# origin: ai
site-view-on-github = Ver en GitHub

# A button.
# origin: ai
site-see-all-features = Ver todas las funciones

# A button to the page that compares GitComet with other Git clients.
# origin: ai
site-all-comparisons = Todas las comparativas

# A button to the prices.
# origin: ai
site-get-pro = Obtener GitComet Pro

# A button.
# origin: ai
site-see-merge-tool = Ver la herramienta de fusión

# A button to the page about Git clients on Linux.
# origin: ai
site-linux-clients = Clientes gráficos de Git en Linux

# A link to a video.
# origin: ai
site-watch-on-youtube = Ver en YouTube ↗

# In place of a video, in a browser that cannot play it.
# $url: the address of the video file.
# origin: ai
player-unsupported = Tu navegador no admite vídeos incrustados. <a href="{ $url }">Descarga este vídeo de GitComet</a>.

# The button that starts a video.
# origin: ai
player-watch = Ver vídeo

# The same button for screen readers.
# $name: the name of the video.
# origin: ai
player-watch-label = Ver vídeo: { $name }

# A link under a video, to its own page.
# origin: ai
player-walkthrough = Ver con la guía escrita

# The title of the written steps under a video.
# origin: ai
player-steps = Pasos que muestra el vídeo

# The name of a row of pictures for screen readers.
# $label: what the pictures show.
# $count: how many pictures there are.
# origin: ai
pictures-label = { $label }, { $count } imágenes

# The block's name for screen readers.
# $what: what the block is, such as “Homebrew install command”.
# origin: ai
commands-label = GitComet: { $what }

# What the block is, when it has only a title.
# $title: the block's title, such as “Fedora RPM · x64”.
# origin: ai
commands-default = Comandos de { $title }

# The button.
# origin: ai
commands-copy = Copiar

# The button's name for screen readers.
# $what: what it copies, such as “Homebrew install command”.
# origin: ai
commands-copy-label = Copiar { $what }

# The table's name for screen readers.
# origin: ai
benchmark-label = Resultados de las pruebas de rendimiento, con desplazamiento

# The table's caption.
# $repository: the name of a repository, such as Chromium.
# $platform: an operating system and its version.
# $hardware: a processor and an amount of memory.
# $date: a year and month, such as 2026-04.
# origin: ai
benchmark-caption = Tiempo y memoria máxima al abrir el repositorio { $repository } en { $platform }, { $hardware }. Medido en { $date } con las versiones indicadas.

# A column heading: the name of a Git client.
# origin: ai
benchmark-client = Cliente

# A column heading.
# origin: ai
benchmark-version = Versión

# A column heading.
# origin: ai
benchmark-time = Tiempo de apertura

# A column heading.
# origin: ai
benchmark-memory = Memoria

# In the table, in place of a time or an amount of memory: the program crashed.
# origin: ai
benchmark-crashed = se cerró por un error

# In the table: a program that needs a second program, which builds an index.
# $memory: an amount of memory, such as 2.5GB.
# $indexer: an amount of memory, such as 1.5GB.
# origin: ai
benchmark-with-indexer = { $memory } + { $indexer } del indexador

# The small label above the section heading.
# origin: ai
newsletter-kicker = Boletín

# The section heading.
# origin: ai
newsletter-title = Sigue de cerca GitComet

# The introduction.
# origin: ai
newsletter-lead = Recibe en tu correo los boletines de GitComet, las novedades del producto y alguna campaña ocasional.

# The form's name for screen readers.
# origin: ai
newsletter-gitcomet-newsletter-label = Boletín de GitComet

# The label of a field.
# origin: ai
newsletter-email-address = Correo electrónico

# An example inside that field while it is empty.
# origin: ai
newsletter-example-com = you@example.com

# The button.
# origin: ai
newsletter-subscribe = Suscribirse

# The label of a second field, shown after someone subscribed.
# origin: ai
newsletter-comments-feedback-questions-optional = Comentarios, opiniones o preguntas (opcional)

# The button beside that second field.
# origin: ai
newsletter-send-feedback = Enviar comentarios

# Under the form. AutoExplore Oy is the company's name.
# origin: ai
newsletter-by-subscribing-agree-receive = Al suscribirte, aceptas recibir estos correos de AutoExplore Oy. Puedes darte de baja en cualquier momento <a class="feature-inline-link" href="mailto:gitcomet@gitcomet.dev?subject=Unsubscribe%20from%20GitComet%20emails">escribiéndonos</a>. <a class="feature-inline-link" href="/privacy/#email-updates-and-support">Política de privacidad</a>.

# In place of the form's answer when the browser runs no scripts.
# origin: ai
newsletter-enable-javascript-subscribe-using = Activa JavaScript para suscribirte con este formulario.

# The prompt's name for screen readers.
# origin: ai
cookies-label = Preferencias de cookies

# The question.
# origin: ai
cookies-question = ¿Permitir cookies de análisis?

# A link after the question, to the part of the privacy policy about cookies.
# origin: ai
cookies-policy = Política de cookies

# A button.
# origin: ai
cookies-reject = Rechazar

# A button.
# origin: ai
cookies-accept = Aceptar

# A button that closes the prompt without an answer.
# origin: ai
cookies-close = Cerrar

# The name of the footer's links for screen readers.
# origin: ai
footer-links = Enlaces del pie de página

# Who makes GitComet.
# origin: ai
footer-about = GitComet está desarrollado por AutoExplore, una empresa dedicada a crear herramientas que ayudan a los equipos de software a entregar software de calidad más rápido.

# Beside a Finnish flag.
# origin: ai
footer-made-in = Hecho en Finlandia

# Under the company's name.
# origin: ai
footer-copyright = Copyright &copy; 2026 AutoExplore Oy.<br />Todos los derechos reservados.

# The Microsoft Store badge, and its link for screen readers. The badge itself is English.
# origin: ai
footer-store = Obtener GitComet en Microsoft Store
    .badge = Obtener en Microsoft Store

# A column of links.
# origin: ai
footer-product = Producto

# A column of links.
# origin: ai
footer-community = Comunidad

# A column of links.
# origin: ai
footer-legal = Legal

# A link to the page about Git clients on Linux.
# origin: ai
footer-linux = GUI de Git en Linux

# A link to the changelog of GitComet Pro.
# origin: ai
footer-pro-changelog = Novedades de Pro

# A link to the account pages for GitComet Pro.
# origin: ai
footer-pro-portal = Portal de GitComet Pro

# A link to the performance measurements.
# origin: ai
footer-benchmarks = Pruebas de rendimiento

# A link to the newsletter form.
# origin: ai
footer-newsletter = Boletín

# A link to the video channel.
# origin: ai
footer-youtube = Vídeos de YouTube

# A link to the discussions on GitHub.
# origin: ai
footer-discussions = Debates

# A link to the page where people support the open source edition with money.
# origin: ai
footer-sponsor = Patrocinar la edición libre

# A link to the page about the launch of GitComet Pro.
# origin: ai
footer-pro-launch = Lanzamiento de GitComet Pro

# A link to a discount page.
# origin: ai
footer-pro-holidays = Oferta navideña de Pro

# A link to pictures and texts for journalists.
# origin: ai
footer-press = Kit de prensa

# A link to a legal document.
# origin: ai
footer-terms = Condiciones del servicio

# A link to a legal document.
# origin: ai
footer-privacy = Política de privacidad

# A link to a legal document.
# origin: ai
footer-security = Seguridad

# A link to a legal document: the companies that process data for us.
# origin: ai
footer-subprocessors = Subencargados

# A link to a legal document.
# origin: ai
footer-accessibility = Accesibilidad

# A link to the licence of the open source edition.
# origin: ai
footer-licence = Licencia

# The bottom row.
# origin: ai
footer-cookies = Usamos cookies para analizar el tráfico del sitio. <a href="/privacy/" class="site-footer-link">Lee nuestra política de privacidad</a>

# A button in the bottom row.
# origin: ai
footer-cookie-settings = Configurar cookies

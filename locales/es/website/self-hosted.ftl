# Self-hosted review page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
self-hosted-page = Revisión de pull requests autoalojada | GitComet Pro
    .description = Revisa pull requests desde tu escritorio en GitHub Enterprise Server, GitLab Self-Managed, Azure DevOps Server, Bitbucket Data Center, Gitea y Forgejo.
    .breadcrumb = Revisión autoalojada

# Self-hosted review page: the page heading.
# origin: ai
self-hosted-heading = Revisa pull requests en tu propio servidor de Git

# Self-hosted review page: the introduction under the heading.
# origin: ai
self-hosted-intro = GitComet Pro conecta tu equipo directamente con seis plataformas de Git autoalojadas. Lee el diff, comenta una línea y envía una revisión. En GitLab, abre una merge request en el mismo espacio de trabajo.

# Self-hosted review page: a button.
# origin: ai
self-hosted-watch-review = Ver una revisión

# Self-hosted review page: a button.
# origin: ai
self-hosted-compare-pro-licences = Comparar licencias de Pro

# Self-hosted review page, Compatibility section: the small label above the section heading.
# origin: ai
self-hosted-hosts-kicker = Compatibilidad

# Self-hosted review page, Compatibility section: the section heading.
# origin: ai
self-hosted-hosts-title = ¿Qué servicios autoalojados puedo conectar?

# Self-hosted review page, Compatibility section: the introduction.
# origin: ai
self-hosted-hosts-lead = Consulta la versión de tu servidor, los ajustes del proyecto y los permisos en la <a class="feature-inline-link" href="https://docs.gitcomet.dev/gitcomet-pro/forge-support-matrix/">tabla de compatibilidad de plataformas</a>. Los veredictos disponibles, el manejo de borradores y los controles de fusión varían según la plataforma.

# Self-hosted review page, Setup section: the small label above the section heading.
# origin: ai
self-hosted-connect-kicker = Configuración

# Self-hosted review page, Setup section: the section heading.
# origin: ai
self-hosted-connect-title = De un clon existente a tu primera revisión

# Self-hosted review page, Setup section: the introduction.
# origin: ai
self-hosted-connect-lead = <a class="feature-inline-link" href="/pro/#get-started">Instala y activa el cliente Pro, que va por separado</a>. Abre tu copia local habitual en un equipo que pueda acceder al servidor.

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-connect-host = 1. Conecta la plataforma
    .body = En Global Settings, abre Forge connections y elige Create connection. Selecciona el tipo de plataforma, elige Use a token y sigue la <a href="https://docs.gitcomet.dev/gitcomet-pro/forge-connections/">guía de tokens y URL del servidor</a> de tu servicio.

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-approve-one-repository = 2. Aprueba un repositorio
    .body = Abre Repository access en la conexión y selecciona el proyecto. En <a href="https://docs.gitcomet.dev/gitcomet-pro/explore/">Explore</a>, abre sus pull requests. Si la lista está vacía, comprueba la aprobación del proyecto y los filtros.

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-submit-review = 3. Envía la revisión
    .body = Abre una pull request y elige Review. Marca los archivos a medida que los lees, añade comentarios y elige Finish review. <a href="https://docs.gitcomet.dev/gitcomet-pro/review/">Envía el veredicto disponible</a>. Comprueba el pipeline y las reglas de la rama antes de fusionar, que es un paso aparte.

# Self-hosted review page, Setup section: a note.
# origin: ai
self-hosted-connect-note = Si falta una acción, comprueba <a class="feature-inline-link" href="/pro/changelog/">la versión de tu cliente</a>, los permisos del token y la compatibilidad del servidor. Lee <a class="feature-inline-link" href="/pro/#privacy">cómo trata Pro los datos de revisión</a>.

# Self-hosted review page, Questions section: the heading above the questions.
# origin: ai
self-hosted-questions-title = Preguntas sobre las revisiones autoalojadas

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-my-self-hosted = ¿Mi servicio de Git autoalojado tiene que ser accesible públicamente?
    .answer = No. GitComet Pro hace las solicitudes a la plataforma directamente desde tu equipo. Tu equipo necesita acceso al servidor, por ejemplo a través de una VPN. El servicio de cuentas de GitComet, que es independiente, se encarga de la activación de la licencia y de sus comprobaciones periódicas.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-connecting-forge-give = ¿Conectar una plataforma le da a GitComet Pro acceso a todos los repositorios?
    .answer = No. Apruebas cada repositorio en cada dispositivo. La plataforma sigue aplicando los permisos de la cuenta, los alcances del token y las reglas del proyecto. El fetch y el push de Git siguen usando tu autenticación de Git de siempre.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-where-do-forge-tokens = ¿Adónde van los tokens de la plataforma y los comentarios de revisión?
    .answer = Las credenciales de la plataforma se guardan en el llavero del sistema operativo. Los comentarios publicados, las aprobaciones y las fusiones van directamente a la plataforma. Si activas las funciones opcionales de IA, sus solicitudes van al proveedor que elijas.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-gitcomet-pro-licence-required = ¿Hace falta una licencia de GitComet Pro para revisar?
    .answer = Sí, para revisar y enviar pull requests desde GitComet. La edición de escritorio gratuita permite explorar ramas locales, comparar cambios y resolver conflictos de fusión.

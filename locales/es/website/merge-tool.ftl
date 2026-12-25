# Merge tool page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
merge-tool-page = Herramienta de fusión y difftool para Git | GitComet
    .description = Una herramienta de fusión de tres vías que resuelve por ti los conflictos evidentes y sustituye directamente a KDiff3 y Meld como tu git mergetool y git difftool.
    .og-title = La herramienta de fusión de GitComet
    .og-description = Resolución asistida de conflictos de tres vías, alineación manual de líneas y un git mergetool y difftool que sustituye directamente al tuyo y también funciona sin interfaz gráfica en CI.
    .breadcrumb = Herramienta de fusión

# Merge tool page: the page heading.
# origin: ai
merge-tool-heading = Una herramienta de fusión para Git, para los conflictos que te necesitan

# Merge tool page: the introduction under the heading.
# origin: ai
merge-tool-intro = Se movió un espacio en blanco. Un lado cambió y el otro no. La misma edición llegó dos veces. GitComet resuelve esos conflictos en cuanto se abre el archivo y te deja los que de verdad necesitan una decisión.

# Merge tool page: text.
# origin: ai
merge-tool-use-as-mergetool = Úsala como tu mergetool

# Merge tool page: text.
# origin: ai
merge-tool-how-resolution-works = Cómo funciona la resolución

# Merge tool page: a name for screen readers.
# origin: ai
merge-tool-shot-merge-conflict-demonstration-label = Demostración de un conflicto de fusión

# Merge tool page, Resolution section: the small label above the section heading.
# origin: ai
merge-tool-resolver-kicker = Resolución

# Merge tool page, Resolution section: the section heading.
# origin: ai
merge-tool-resolver-title = Asistida, no automática

# Merge tool page, Resolution section: the introduction.
# origin: ai
merge-tool-resolver-lead = Cuando se abre un archivo con conflictos, GitComet le aplica un pequeño conjunto de reglas. Cada una actúa solo cuando el resultado no deja dudas, así que las resoluciones que hace son las que habrías hecho tú.

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-identical-sides = Lados idénticos
    .body = Las dos ramas hicieron el mismo cambio. No hay nada que elegir.

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-only-one-side-changed = Solo cambió un lado
    .body = Una rama sigue igual que el antepasado común y la otra cambió. El cambio es la respuesta, venga del lado que venga.

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-split-into-smaller-chunks = Dividir en partes más pequeñas
    .body = Un conflicto grande se divide en partes a nivel de línea, y las que ya no están en conflicto se fusionan.

# Merge tool page, Resolution section: a note.
# origin: ai
merge-tool-resolver-note = Todo lo demás queda abierto, a la espera de tu decisión.

# Merge tool page, Controls section: the small label above the section heading.
# origin: ai
merge-tool-controls-kicker = Controles

# Merge tool page, Controls section: the section heading.
# origin: ai
merge-tool-controls-title = El resto lo decides tú

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-three-columns-output = Tres columnas y un resultado
    .body = Base, local y remota lado a lado, con el resultado resuelto en un panel editable debajo. Las filas están alineadas, así que comparas la misma línea en las tres. Puedes pasar a una vista de dos vías con un solo botón.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-pick-side-both = Elige un lado, o los dos
    .body = <kbd>A</kbd>, <kbd>B</kbd>, <kbd>C</kbd> y <kbd>D</kbd> toman la base, la nuestra (ours), la suya (theirs) o ambas. Aplica una misma elección a todos los conflictos restantes a la vez, o deshaz una sola decisión con el historial propio de la sesión.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-jump-what-unresolved = Salta a lo que falta por resolver
    .body = <kbd>Shift</kbd>+<kbd>F2</kbd> y <kbd>Shift</kbd>+<kbd>F3</kbd> saltan todo lo que ya está resuelto. Una columna de vista general en el lateral muestra dónde está el trabajo que queda.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-align-lines-by-hand = Alinea líneas a mano
    .body = Cuando la alineación automática interpreta mal un movimiento grande, selecciona las líneas que van juntas y pulsa <kbd>Ctrl</kbd>+<kbd>Y</kbd>: la misma ayuda manual que ofrece KDiff3. Quita todas las alineaciones con <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd>.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-split-join-conflicts = Divide y une conflictos
    .body = Divide un conflicto en dos cuando la herramienta agrupó ediciones sin relación, o une un conflicto con el de al lado cuando deben decidirse como uno solo.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-not-just-text = No solo texto
    .body = Los conflictos binarios, los de conservar o eliminar y los conflictos add/add sin antepasado común tienen cada uno una vista pensada para esa decisión, en lugar de una pared de marcadores.

# Merge tool page, Setup section: the small label above the section heading.
# origin: ai
merge-tool-setup-kicker = Configuración

# Merge tool page, Setup section: the section heading.
# origin: ai
merge-tool-setup-title = Sustituto directo de KDiff3 y Meld

# Merge tool page, Setup section: the introduction.
# origin: ai
merge-tool-setup-lead = Un solo comando registra GitComet como tu <code>git mergetool</code> y tu <code>git difftool</code>. Escribe una entrada sin interfaz y otra gráfica, y pone <code>guiDefault</code> en <code>auto</code>, de modo que Git elige la ventana cuando hay pantalla y el algoritmo cuando no la hay.

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-configure-git = Configurar Git
    .copy = el comando de configuración de mergetool

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note = Añade <code>--local</code> para configurar solo el repositorio actual, o <code>--dry-run</code> para mostrar los comandos sin aplicarlos. La configuración es idempotente y guarda una copia de los valores que reemplaza.

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-undo = Deshacer
    .copy = el comando de desinstalación de mergetool

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note-2 = La desinstalación restaura tu configuración anterior y no toca los ajustes que hayas cambiado por tu cuenta.

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-existing-scripts-keep-working = Los scripts existentes siguen funcionando
    .body = GitComet acepta las formas de argumentos de KDiff3 y Meld: las opciones de etiqueta <code>--L1</code>, <code>--L2</code> y <code>--L3</code>, <code>-o</code> y <code>--output</code>, y las rutas posicionales.

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-works-without-display = Funciona sin pantalla
    .body = <code>gitcomet mergetool --auto</code> resuelve lo que puede de forma segura y termina con 0 cuando el archivo queda limpio, o con 1 cuando quedan marcadores. Se puede usar desde un script o un trabajo de CI.

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-configurable-match-team = Se adapta a tu equipo
    .body = Marcadores de conflicto con el estilo <code>merge</code>, <code>diff3</code> o <code>zdiff3</code>, diff con Myers o histogram, y el tamaño de marcador que elijas.

# Merge tool page, Correctness section: the small label above the section heading.
# origin: ai
merge-tool-correctness-kicker = Corrección

# Merge tool page, Correctness section: the section heading.
# origin: ai
merge-tool-correctness-title = Una herramienta de fusión tiene que acertar

# Merge tool page, Correctness section: the introduction.
# origin: ai
merge-tool-correctness-lead = La resolución asistida solo vale la pena si puedes confiar en ella. El motor de fusión de GitComet se prueba con 212 casos de fusión distintos, en su mayoría adaptados del propio conjunto de pruebas de fusión de <a class="feature-inline-link" href="https://github.com/libgit2/libgit2" target="_blank" rel="noreferrer noopener">libgit2</a>.

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-parity-git = Mismos resultados que Git
    .body = En cada cambio, la integración continua compara el resultado de fusión de GitComet con las propias pruebas de fusión de Git.

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-end-end-tool-tests = Pruebas de extremo a extremo
    .body = Un trabajo aparte ejecuta GitComet mediante invocaciones reales de <code>git mergetool</code> y <code>git difftool</code>.

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-regression-corpus = Conjunto de regresión
    .body = El conjunto de casos de prueba se ejecuta en cada pull request, así que una resolución que ayer era correcta lo sigue siendo.

# Merge tool page, FAQ section: the section heading.
# origin: ai
merge-tool-faq-title = Preguntas sobre su uso como herramienta de fusión

# Merge tool page: the section heading.
# origin: ai
merge-tool-try-title = Ponla como tu mergetool.

# Merge tool page: text.
# origin: ai
merge-tool-try-then-find-out-next = Y descubre en el próximo conflicto cuántos no necesitabas mirar.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-i-use-gitcomet = ¿Puedo usar GitComet como mi git mergetool?
    .answer = Sí. Al ejecutar gitcomet setup, GitComet se registra como mergetool y difftool, tanto sin interfaz como con interfaz gráfica, y guiDefault queda en auto para que Git elija la versión gráfica cuando hay una pantalla disponible y la versión sin interfaz cuando no la hay. El comando es idempotente, y gitcomet uninstall restaura tu configuración anterior.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-gitcomet-drop-replacement-kdiff3 = ¿GitComet sustituye directamente a KDiff3 o Meld?
    .answer = Sí. GitComet acepta las formas de invocación de KDiff3 y Meld, incluidas las opciones de etiqueta L1, L2 y L3, las opciones de salida y los argumentos posicionales, así que los scripts y las configuraciones de Git que ya tienes siguen funcionando.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-does-merge-tool-resolve = ¿La herramienta de fusión resuelve los conflictos automáticamente?
    .answer = Cuando se abre un archivo con conflictos, GitComet aplica un pequeño conjunto de reglas prudentes: ambos lados idénticos, un cambio en un solo lado con respecto al antepasado común y diferencias que son solo espacios en blanco. También puede dividir un conflicto grande en partes más pequeñas a nivel de línea que después se fusionan sin conflictos. Todo aquello de lo que no está seguro queda abierto para que decidas tú.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-gitcomet-merge-without = ¿Puede GitComet fusionar sin una sesión gráfica?
    .answer = Sí. El comando mergetool tiene un modo --auto que resuelve lo que puede y termina con estado 0 cuando el archivo queda resuelto por completo y con 1 cuando quedan marcadores de conflicto, por lo que se puede usar en scripts y en CI.

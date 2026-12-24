# KDiff3 comparison: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-kdiff3-page = Alternativa a KDiff3 para git mergetool | GitComet
    .description = GitComet acepta los mismos argumentos de línea de comandos que KDiff3, así que puede sustituirlo como tu git mergetool y difftool sin cambiar scripts ni la configuración de Git.
    .og-title = GitComet frente a KDiff3
    .og-description = Alineación manual de líneas, fusión de tres vías y resolución asistida, con argumentos compatibles con KDiff3 para que las configuraciones existentes sigan funcionando.
    .breadcrumb = GitComet y KDiff3

# KDiff3 comparison: the small label above the heading.
# origin: ai
compare-kdiff3-kicker = Comparativa

# KDiff3 comparison: the page heading.
# origin: ai
compare-kdiff3-heading = GitComet frente a KDiff3

# KDiff3 comparison: the introduction under the heading.
# origin: ai
compare-kdiff3-intro = KDiff3 ha sido durante veinte años la herramienta fiable de fusión de tres vías, y su alineación manual de líneas sigue siendo la función que otras herramientas no tienen. GitComet la conserva, acepta los mismos argumentos que KDiff3 y resuelve los conflictos evidentes antes de que llegues.

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-swap = Haz el cambio

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-how-resolution-works = Cómo funciona la resolución

# KDiff3 comparison, Swap section: the small label above the section heading.
# origin: ai
compare-kdiff3-swap-kicker = Cambio

# KDiff3 comparison, Swap section: the section heading.
# origin: ai
compare-kdiff3-swap-title = No hay que cambiar nada más

# KDiff3 comparison, Swap section: the introduction.
# origin: ai
compare-kdiff3-swap-lead = GitComet acepta las formas de invocación de KDiff3 y Meld: las opciones de etiqueta <code>--L1</code>, <code>--L2</code> y <code>--L3</code>, <code>-o</code> y <code>--output</code>, y las rutas posicionales. Los scripts y la configuración de Git que llaman a KDiff3 siguen funcionando cuando el programa que hay detrás es GitComet.

# KDiff3 comparison, Swap section: the title above a block of commands, and what its Copy button copies.
# origin: ai
compare-kdiff3-swap-register-git = Registrar en Git
    .copy = el comando de configuración de mergetool

# KDiff3 comparison, Swap section: a note.
# origin: ai
compare-kdiff3-swap-note = Esto escribe una entrada sin interfaz y otra gráfica, con <code>guiDefault</code> en <code>auto</code>, de modo que Git abre la ventana cuando hay pantalla y recurre al algoritmo cuando no la hay. Es idempotente, guarda una copia de cada valor que reemplaza, y <code>gitcomet uninstall</code> devuelve tu configuración anterior.

# KDiff3 comparison, Kept section: the small label above the section heading.
# origin: ai
compare-kdiff3-kept-kicker = Se conserva

# KDiff3 comparison, Kept section: the section heading.
# origin: ai
compare-kdiff3-kept-title = Lo que se mantiene de KDiff3

# KDiff3 comparison, Kept section: a link.
# origin: ai
compare-kdiff3-kept-watch-gitcomet-resolve-merge = Mira cómo GitComet resuelve una fusión, con explicación escrita.

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-manual-line-alignment = Alineación manual de líneas
    .body = <kbd>Ctrl</kbd>+<kbd>Y</kbd> alinea las líneas que selecciones, para cuando la alineación automática interpreta mal un movimiento grande. <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd> las quita. Es la ayuda manual de diff de KDiff3 y la razón por la que todavía se recurre a KDiff3.

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-three-columns-overview = Tres columnas y una vista general
    .body = Base, local y remota lado a lado, con una columna de vista general en el borde que muestra dónde está el trabajo sin resolver: la disposición que estableció KDiff3.

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-split-join-conflicts = Dividir y unir conflictos
    .body = Divide un conflicto en dos cuando se agruparon ediciones sin relación, o une conflictos vecinos que deben decidirse juntos.

# KDiff3 comparison, Added section: the small label above the section heading.
# origin: ai
compare-kdiff3-added-kicker = Se añade

# KDiff3 comparison, Added section: the section heading.
# origin: ai
compare-kdiff3-added-title = Qué es diferente

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-starts-partly-done = Empieza medio hecho
    .body = Los lados idénticos, los cambios en un solo lado y las diferencias que son solo espacios en blanco se resuelven al abrir el archivo. Un conflicto grande también se puede dividir en partes a nivel de línea que después se fusionan sin conflictos. Todo lo demás queda para ti.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-syntax-highlighting = Resaltado de sintaxis
    .body = Lenguajes de programación, de configuración y de marcado, en las tres columnas de origen y en el resultado editable.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-undo-across-session = Deshacer en toda la sesión
    .body = Toda la resolución tiene un historial para deshacer y rehacer, no solo el campo de texto en el que estás.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-not-just-text-conflicts = No solo conflictos de texto
    .body = Los conflictos binarios, los de conservar o eliminar y los conflictos add/add sin antepasado común tienen cada uno una vista pensada para esa decisión.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-full-git-client-behind = Con un cliente de Git completo detrás
    .body = También es una GUI de Git completa, con historial, stage, rebase y blame, si te hace falta. <a href="/features/">Qué más hace</a>.

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-tested-against-libgit2 = Probado con los casos de libgit2
    .body = El motor de fusión se prueba con 212 casos de fusión distintos, en su mayoría adaptados del propio conjunto de libgit2, además de comprobar en cada cambio que coincide con las pruebas de fusión de Git.

# KDiff3 comparison, Added section: a note.
# origin: ai
compare-kdiff3-added-note = KDiff3 sigue siendo software libre, está empaquetado en todas partes y lleva dos décadas de comportamiento probado. Si te funciona, no hay ninguna razón urgente para cambiar.

# KDiff3 comparison, FAQ section: the section heading.
# origin: ai
compare-kdiff3-faq-title = Preguntas sobre sustituir KDiff3

# KDiff3 comparison: the section heading.
# origin: ai
compare-kdiff3-try-title = Configúralo en Git y compruébalo.

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-try-gitcomet-uninstall-puts-everything = <code>gitcomet uninstall</code> lo deja todo exactamente como estaba.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-can-gitcomet-replace-kdiff3 = ¿Puede GitComet sustituir a KDiff3 como mi git mergetool?
    .answer = Sí. Al ejecutar gitcomet setup, se registra como tu mergetool y tu difftool, en variantes gráfica y sin interfaz, y elige entre ellas según haya o no una pantalla disponible. También acepta las formas de invocación de KDiff3, incluidas las opciones de etiqueta L1, L2 y L3 y las opciones de salida, así que los scripts y la configuración de Git que ya tienes siguen funcionando sin cambios.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-does-gitcomet-have-kdiff3 = ¿Tiene GitComet la alineación manual de KDiff3?
    .answer = Sí. Selecciona las líneas que van juntas y pulsa Ctrl-Y para alinearlas a mano, la misma ayuda manual de diff que ofrece KDiff3. Ctrl-Shift-Y quita todas las alineaciones manuales.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-what-does-gitcomet-add = ¿Qué añade GitComet con respecto a KDiff3?
    .answer = Resuelve los conflictos que no dejan dudas al abrir el archivo, en lugar de mostrarlos todos; tiene resaltado de sintaxis para lenguajes de programación, de configuración y de marcado, un panel editable con el resultado, y permite deshacer y rehacer en toda la sesión de resolución.

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-can-gitcomet-merge-without = ¿Puede GitComet fusionar sin una sesión gráfica?
    .answer = Sí. gitcomet mergetool con la opción --auto resuelve lo que puede de forma segura y termina con 0 cuando el archivo queda limpio y con 1 cuando quedan marcadores de conflicto, por lo que se puede usar desde scripts y en CI.

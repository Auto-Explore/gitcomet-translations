# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = Abrir el menú de navegación
    .close = Cerrar el menú de navegación

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = Cambiar al modo claro
    .dark = Cambiar al modo oscuro

# The search window while it loads, before anything is typed, and when it does not work.
# origin: ai
script-search =
    .loading = Cargando el índice de la documentación...
    .browse = Explorar la documentación
    .nothing-yet = Todavía no hay páginas de documentación.
    .failed = La búsqueda no está disponible en este momento.
    .section = Docs

# How many pages the search found. `.one` is for a single result and `.many` for more; when the word changes with the number in other ways, write it so that it does not, for example "Results: 3".
# $count: a number, such as 3.
# $query: what the reader typed.
# origin: ai
script-search-results =
    .none = No hay resultados para «{ $query }».
    .one = { $count } resultado para «{ $query }».
    .many = { $count } resultados para «{ $query }».

# The link beside a heading, for screen readers.
# $heading: the heading.
# origin: ai
script-heading-link = Enlace a { $heading }

# The button that copies a code example, and what it says afterwards.
# origin: ai
script-copy = Copiar
    .label = Copiar código
    .copied = Copiado
    .failed = No se pudo copiar. Selecciona el código para copiarlo.

# A code example, for screen readers.
# $language: the name of its language, such as bash.
# origin: ai
script-code = Código { $language }

# A wide table, for screen readers.
# $number: its place among the tables of the page, such as 2.
# origin: ai
script-table = Tabla { $number }, desplázate en horizontal para ver más columnas

# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = Abrir el menú
    .close = Cerrar el menú

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = Cambiar al tema claro
    .dark = Cambiar al tema oscuro

# Home page, Community goal section: the heading while the goal is open and once it is reached, and a badge close to the goal and once it is reached.
# $goal: how many GitHub stars we hope for, such as 1,000.
# origin: ai
script-stars =
    .open = Ayúdanos a llegar a { $goal } estrellas en GitHub
    .reached = { $goal } estrellas y subiendo. ¡Gracias!
    .almost = ¡Ya casi!
    .complete = ¡Lo logramos!

# Newsletter form: what the form answers.
# origin: ai
script-newsletter =
    .invalid = Escribe una dirección de correo válida para suscribirte.
    .failed = No se ha podido enviar ahora mismo. Inténtalo de nuevo.
    .subscribed = Suscripción completada. ¡Gracias por seguir a GitComet!

# Newsletter form: what it answers to a comment.
# origin: ai
script-comment =
    .empty = Escribe un comentario o una pregunta antes de enviar.
    .sending = Enviando…
    .sent = Gracias por compartir tu opinión.
    .failed = No se han podido enviar tus comentarios ahora mismo. Inténtalo de nuevo.

# Installation section on phones: the button that shows and hides the installers.
# origin: ai
script-installers =
    .show = Mostrar los instaladores para ordenador
    .hide = Ocultar los instaladores para ordenador

# Installation section on phones: the button that copies the link to the download page, and what it says afterwards.
# origin: ai
script-link =
    .copy = Copiar el enlace de descarga
    .copied = Enlace copiado
    .failed = Copia gitcomet.dev/download/ a mano

# The button that closes a large video, for screen readers.
# origin: ai
script-video-close = Cerrar vídeo

# A screenshot: the button that shows it larger, the large view and the button that closes it. Mostly for screen readers.
# $image: what the screenshot shows.
# origin: ai
script-image =
    .expand = Ampliar a tamaño completo: { $image }
    .hint = Haz clic para ampliar
    .expanded = Captura ampliada
    .expanded-image = Captura ampliada: { $image }
    .close = Cerrar imagen

# A row of pictures: its buttons and what screen readers say when the picture changes.
# $number: the number of a picture, such as 2.
# $count: how many pictures there are.
# $label: the name of a picture.
# origin: ai
script-pictures =
    .label = Imagen { $number }
    .previous = Imagen anterior
    .next = Imagen siguiente
    .show = Mostrar { $label }
    .position = { $number } de { $count }: { $label }

# The Copy button beside a block of commands, after it was used.
# $what: what it copies, such as “Homebrew install command”.
# origin: ai
script-copy =
    .copied = Copiado
    .copied-what = Copiado: { $what }
    .retry = Reintentar
    .failed-what = No se ha podido copiar: { $what }

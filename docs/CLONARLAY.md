RESUMEN DE LA RUTINA LISP: CLONARLAY
=======================================

¿QUÉ HACE ESTA RUTINA?
Este programa, creado por Erick Holger Perez Mescco, permite clonar (copiar) una pestaña (Layout) actual masivamente basados en un archivo de texto plano (.txt). El programa genera las pestañas nuevas y las ordena perfectamente de izquierda a derecha.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

INSTRUCCIONES DE USO
=======================================

Paso 1: Preparación
-----------------------------------
1. Debes tener un archivo .txt con la lista de nombres donde cada nombre está en una línea separada.

Paso 2: Cargar la rutina en AutoCAD
-----------------------------------
1. Escribe el comando APPLOAD en AutoCAD y presiona Enter.
2. Selecciona CLONARLAY.fas (o .lsp) y dale a "Cargar".

Paso 3: Ejecutar el comando
-----------------------------------
1. Ubícate en la pestaña de Layout (Lámina) que deseas clonar (NO puedes estar en Model).
2. Tipea CLONARLAY y presiona Enter.
3. Se abrirá una ventana de selección; busca y elige tu archivo .txt preparado.

Paso 4: ¡Programa completado!
-----------------------------------
El programa clonará tu lámina actual cuantas veces diga tu lista y las ordenará rigurosamente a la derecha de la original siguiendo el mismo orden del archivo de texto.

Características y Validaciones:
- Ordenamiento Estricto: Aprovecha el índice interno geométrico para ubicar todas tus pestañas creadas siempre a la derecha y nunca mezcladas entre planos viejos o preexistentes.
- Prevención de Errores: Ignorará automáticamente los nombres que ya existan para evitar bloqueos silenciosos del programa.

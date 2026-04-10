RESUMEN DE LA RUTINA LISP: ENCAJARIMG (ENCAJAR IMÁGENES MASIVAMENTE)
=======================================

¿QUÉ HACE ESTA RUTINA?
Esta súper rutina permite automatizar el encaje perfecto de imágenes ubicándolas en el centro geométrico de marcos o cuadros (polilíneas cerradas). Opera bajo análisis topológico sin modificar la relación original de ancho y alto de tu fotografía, calculando qué factor encajará sin sobrepasar los bordes.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

INSTRUCCIONES DE USO
=======================================

*** PREMISA TOPOLÓGICA DE FUNCIONAMIENTO ***
-----------------------------------
La rutina asume esta única condición: Todas y cada una de tus imágenes deben estar previamente ubicadas por encima, dentro o cerca del área limitativa de sus respectivos recuadros. Es decir, que el "centro" de cada foto pertenezca geográficamente al cuadrado donde irá posicionada.

Paso 1: Cargar la rutina en AutoCAD
-----------------------------------
1. Escribe el comando APPLOAD en AutoCAD y presiona Enter.
2. Selecciona ENCAJAR_IMAGEN.LSP y dale a "Cargar".

Paso 2: Ejecutar la rutina
-----------------------------------
Comando a utilizar: ENCAJARIMG

Paso 3: Realizar la Selección Masiva
-----------------------------------
El programa te pedirá seleccionar imágenes y polígonos.
No te compliques y simplemente abre una ventana de arrastre verde o azul seleccionando TODO al mismo tiempo. El programa tiene un potente filtro interno para quedarse solo con imágenes y polígonos ignorando otros objetos.

Paso 4: ¡Magia de Escalamiento Automático!
-----------------------------------
1. Buscará inteligentemente cada cuadro de tu selección.
2. Escaneará todas tus imágenes e identificará cual radica interiormente a las fronteras del cuadro evaluado.
3. Unirá la foto correcta, calculará escalamiento exacto minimizado para que nada asome fuera de los límites, y recalibrará la geometría usando el nuevo factor para emparejar los centros en X y Y.
4. El programa te mostrará un mensaje reportándote cuántos de esos conjuntos Imagen+Polígono fueron procesados automáticamente en ese solo clic.

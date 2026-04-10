RESUMEN DE LA RUTINA LISP: GRILLAS
=======================================

¿QUÉ HACE ESTA RUTINA?
Este programa, creado por Erick Holger Perez Mescco, está diseñado para generar automáticamente grillas de coordenadas (cuadrículas) dentro de polígonos cerrados o formas geométricas en AutoCAD (como polilíneas, rectángulos o círculos).
Calcula y dibuja líneas de cuadrícula junto con textos de coordenadas ("N" para Norte y "E" para Este) con medidas y ubicaciones perfectas según la escala elegida, situándolas en sus propias capas (Layers) bien organizadas.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

INSTRUCCIONES DE USO
=======================================

Paso 1: Cargar la rutina en AutoCAD
-----------------------------------
1. Escribe el comando APPLOAD en AutoCAD y presiona Enter.
2. Busca y selecciona el archivo GRILLAS.fas (o GRILLAS.vlx / GRILLAS.lsp) y dale a "Cargar" (Load).
   *Alternativa rápida: Arrastra el archivo GRILLAS.fas desde tu carpeta directamente hacia la ventana principal de dibujo de AutoCAD.*

Paso 2: Ejecutar el comando
-----------------------------------
Comando a utilizar: GRILLAS

Paso 3: Seguir los pasos en pantalla
-----------------------------------
1. Una vez ejecutado el comando "GRILLAS", AutoCAD te pedirá: "Seleccione los límites de las láminas (Polilíneas/Círculos):" 
   - Haz clic para seleccionar el contorno o marco de tu lámina y presiona Enter.
   
2. Luego te pedirá: "Ingrese la Escala (ej. 500, 1000):"
   - Escribe el número correspondiente a la escala con la que estás trabajando (por ejemplo, 500) y presiona Enter.

Paso 4: ¡Programa completado!
-----------------------------------
El programa generará automáticamente las líneas de la grilla y los textos de coordenadas usando un estilo propio llamado "GRILLA_ROMANS". Todo se almacenará en nuevas capas diferenciadas (GR_LINEAS_# y GR_TEXTOS_#).

Características Especiales y Estética:
- Formato de Miles: Las coordenadas se escriben automáticamente espaciadas cada 3 dígitos (ej. 8 675 600 N).
- Diseño Elegante: Utiliza un Factor de Ancho (Width factor) de 0.8 para textos más esbeltos dibujados en Color 7 (Blanco/Negro dinámico).
- Alineación Inteligente: Las coordenadas se ubican del lado correcto de la grilla principal con un margen de separación matemáticamente calibrado.

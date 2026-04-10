RESUMEN DE LA RUTINA LISP: ENUMERAR
=======================================

¿QUÉ HACE ESTA RUTINA?
Este programa, desarrollado por Erick Holger Perez Mescco, enumera automáticamente polígonos o cuadros analizándolos y ordenándolos desde arriba hacia abajo (ordenamiento matemático Top-Down) en el espacio de trabajo. 

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

INSTRUCCIONES DE USO
=======================================

Paso 1: Cargar la rutina en AutoCAD
-----------------------------------
1. Escribe el comando APPLOAD en AutoCAD y presiona Enter.
2. Selecciona ENUMERAR.LSP (o .fas) y dale a "Cargar".

Paso 2: Ejecutar el comando
-----------------------------------
Comando a utilizar: ENUMERAR

Paso 3: Parámetros del Comando
-----------------------------------
1. La consola te pedirá: "Paso 1: Especifique numéricamente la Altura que tendrá el Texto".
   - Introduce un valor (ej. 2.5, 5, 10). Si presionas Enter sin escribir, tomará 5.0 por defecto.
2. Luego indicará: "Paso 2: Especifique el número de inicio (Ej: 1, 10):"
   - Escribe desde qué número quieres empezar la numeración. Si presionas Enter en blanco, siempre iniciará por defecto desde el número 1.
3. Finalmente dirá: "Paso 3: Seleccione arrastrando el ratón todos los polígonos que desea enumerar:"
   - Dibuja un cuadro de selección grande cubriendo todos tus cuadros.

Paso 4: ¡Programa completado!
-----------------------------------
El programa detectará la capa original de cada recuadro, calculará el centro geométrico perfecto libre de errores de escala, ordenará tu selección priorizando desde el más alto (arriba) hacia el más bajo (abajo) en tu pantalla, y estampará los números centrados, respetando heredar la misma capa del polígono padre.

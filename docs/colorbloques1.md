RESUMEN DE LA RUTINA LISP: colorbloques1 (ColorBloquesTodo)
=======================================

¿QUÉ HACE ESTA RUTINA?
Es la versión avanzada o "recursiva" de la rutina de pintar bloques. Modifica el color interno de TODOS los elementos que conforman un bloque seleccionado. Su característica principal es que TAMBIÉN PINTA LOS BLOQUES ANIDADOS (bloques dentro de bloques), sin importar el nivel de profundidad. Además, aplica una regeneración automática (`regen`) de todas las ventanas para mostrar los cambios inmediatamente.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

INSTRUCCIONES DE USO
=======================================

Paso 1: Cargar la rutina
-----------------------------------
1. Carga el archivo colorbloques1.lsp utilizando el comando APPLOAD (o arrastrando el archivo a la pantalla).

Paso 2: Ejecutar el comando
-----------------------------------
Comando a utilizar: ColorBloquesTodo

Paso 3: Procedimiento
-----------------------------------
1. Tras ejecutar "ColorBloquesTodo", se te pedirá: "Selecciona bloques para cambiar color a TODO su contenido (incluyendo anidados)".
2. Selecciona y confirma los bloques.
3. Se te pedirá ingresar el color: "Color (1=Rojo, 2=Amarillo, 0=ByBlock, 256=ByLayer)".
   - Escribe el número de color deseado. Puedes poner "0" para usar "Por Bloque", o "256" para usar "Por Capa", u otro código numérico para colores concretos.
4. Toda la estructura interna y multinivel de los bloques cambiará y la pantalla se refrescará para reflejar el color nuevo.

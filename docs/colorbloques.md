RESUMEN DE LA RUTINA LISP: colorbloques
=======================================

¿QUÉ HACE ESTA RUTINA?
Esta rutina permite cambiar de manera masiva el color interno de todos los elementos que componen un bloque o selección de bloques, sin descomponerlos (explotarlos). Modifica la definición original en la base de datos para que los objetos pasen a tener el índice de color que tú decidas.

Nota: A diferencia de "colorbloques1", esta versión solo colorea el primer nivel, es decir, si el bloque contiene OTRO bloque anidado adentro, ese bloque anidado no se modificará.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

INSTRUCCIONES DE USO
=======================================

Paso 1: Cargar la rutina
-----------------------------------
1. Escribe el comando APPLOAD en AutoCAD y presiona Enter.
2. Carga el archivo colorbloques.lsp.

Paso 2: Ejecutar el comando
-----------------------------------
Comando a utilizar: ColorBloques

Paso 3: Procedimiento
-----------------------------------
1. Ejecuta el comando y AutoCAD te pedirá: "Selecciona los bloques cuya definición interna deseas cambiar".
2. Selecciona uno o varios bloques que desees colorear y presiona Enter.
3. A continuación te pedirá: "Ingresa el número de color...".
   - Escribe el número correspondiente (Ejemplo: 1=Rojo, 2=Amarillo, 3=Verde, etc) y presiona Enter.
4. Los bloques cambiarán su color interno exitosamente.

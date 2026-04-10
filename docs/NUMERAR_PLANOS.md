RESUMEN DE LA RUTINA LISP: NUMERAR_PLANOS
=======================================

¿QUÉ HACE ESTA RUTINA?
Este programa localiza rigurosamente en cada Layout una entidad de Bloque llamada "MEMBRETE", busca sus atributos "NUMERO" y "CODIGO", y escribe automáticamente el número correlativo (01, 02, 03...) evaluando el orden espacial de la pestaña donde te encuentres, además de formar un código final insertándole un prefijo personalizado. ¡Automatiza el rotulado paramétrico de tus entregables en segundos!

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

INSTRUCCIONES DE USO
=======================================

* PRE-REQUISITO ESTRICTO:
El código fuente fue diseñado con los valores duros dentro de la sección "DATA" para que tu archivo DWG cumpla que:
1. El bloque insertado en tu plano se llame EXACTAMENTE: "MEMBRETE"
2. Tenga un atributo (Tag) llamado "NUMERO" (donde irá el correlativo 01, 02...).
3. Tenga un atributo (Tag) llamado "CODIGO" (donde irá el prefijo + número, ej: IIE-01).

Nota: Puedes modificar libremente el prefijo "IIE-" u otros tags editando las variables 'prefijo', 'tagCod' o 'tagNum' al abrir el LISP en el bloc de notas.

Paso 1: Cargar la Rutina en AutoCAD
-----------------------------------
1. Escribe APPLOAD en tu teclado.
2. Selecciona NUMERAR_PLANOS.LSP.

Paso 2: Ejecutar
-----------------------------------
Comando a utilizar: NUMERAR_PLANOS

Paso 3: Magia Final
-----------------------------------
El programa buscará sin que hagas nada de layout en layout tu membrete y llenará el número de plano y el código identificador de proyecto hasta cubrir el 100% de las hojas sin importar cuántas tengas.

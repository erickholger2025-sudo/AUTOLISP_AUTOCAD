RESUMEN DE LA RUTINA LISP: AUTOLAMINAS
=======================================

¿QUÉ HACE ESTA RUTINA?
Este programa de ultra precisión, creado por Erick Holger Perez Mescco, está diseñado para emparentar múltiples polígonos dibujados en el espacio Modelo (marcos topográficos, cajas de engrillado) hacia las ventanas gráficas (Viewports) de tus Layouts de forma automática y secuencial.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

INSTRUCCIONES DE USO
=======================================

*** REQUISITO INDISPENSABLE DE CAPAS (¡MUY IMPORTANTE!) ***
--------------------------------------------------
Es absolutamente FUNDAMENTAL que el número o texto identificador que colocas adentro de tus polígonos esté dibujado EXACTAMENTE en la misma Capa (Layer) que las láminas (marcos/recuadros) que lo rodean. 
Es decir, si las líneas amarillas de tu cuadro fueron trazadas en la capa "Laminado_A1", entonces el texto numeral grande interior TIENE QUE estar en la misma capa "Laminado_A1". La rutina aplica un filtro exigente revisando capa a capa para amarrarlos, lo que permite excluir otros miles de textos y cotas del proyecto que obstaculizarían el proceso.

Paso 1: Cargar la rutina en AutoCAD
-----------------------------------
1. Escribe el comando APPLOAD en AutoCAD y presiona Enter.
2. Selecciona AUTOLAMINAS.fas (o .lsp) y presiona "Cargar".

Paso 2: Ejecutar el comando
-----------------------------------
Comando a utilizar: AUTOLAMINAS

Paso 3: Seguir los pasos de la terminal
-----------------------------------
1. Te pedirá: "Especifique qué Viewport desea laminar (1 = Principal, 2 = Secundario, etc):"
   Aquí puedes indicarle a cuál de las ventanas de tu Layout se enviará tu plano. Si solo tienes una ventana gráfica grande, presiona 1 o da Enter en blanco.
2. Luego indicará: "Seleccione un polígono (su capa) que servirá como marco de laminado:"
3. ¡Toca el polígono patrón de la lámina en el espacio Modelo!. La rutina atrapará las propiedades de la Layer, por lo que automáticamente escaneará ese perímetro en base a la capa elegida, buscando sus respectivos textos correlativos respetando la advertencia antes descrita.

Paso 4: ¡Programa completado!
-----------------------------------
En fracciones de segundo la IA leerá los textos, organizará lógicamente según su número los cuadros seleccionados, saltando al Layout adecuado y efectuando un paneo exacto adaptándose incluso si tu lámina está rotada o con giros irregulares, rotando todo maravillosamente y centrando milimétricamente.

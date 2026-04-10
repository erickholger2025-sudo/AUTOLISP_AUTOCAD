RESUMEN DE LA RUTINA LISP: LIMPIARVP (PURGADOR DE VIEWPORTS)
=======================================

¿QUÉ HACE ESTA RUTINA?
Herramienta purificadora que destruye Viewports (ventanas gráficas) basura. Elimina masivamente todos los Viewports extras en tu lámina activa preservando únicamente el principal que utilices, previniendo lag y sobreesfuerzos gráficos.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

INSTRUCCIONES DE USO
=======================================

1. Cargar la rutina en AutoCAD con APPLOAD.
2. Ingresa al Layout que desees limpiar.
3. Escribe el comando LIMPIARVP. 

El comando es inteligente en base a cómo lo ejecutes:
- Si estás en "Las Afueras" (Paper Space): Te pedirá hacer clic en el margen/marco amarillo del Viewport que quieres CONSERVAR. Luego borrará el resto del dibujo.
- Si estás "Dentro" (Model Space habilitado, con el recuadro grueso visualizado): Al lanzarlo protegerá automáticamente ese propio entorno en el que tienes el cursor y erradicará todas las otras ventanillas ajenas del Layout.

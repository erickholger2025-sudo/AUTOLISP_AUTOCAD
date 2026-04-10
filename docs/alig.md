RESUMEN DE LA RUTINA LISP: alig (POLY2RAS)
=======================================

¿QUÉ HACE ESTA RUTINA?
Esta pequeña herramienta es una utilidad que funciona como puente para crear un Perfil de Rasante en Civil 3D a partir de una polilínea dibujada manualmente sobre una vista de perfil. Facilita la entrada de la polilínea y la vista base antes de llamar al comando nativo "CreateProfileFromObjects" de Civil 3D.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

INSTRUCCIONES DE USO
=======================================

Paso 1: Cargar la rutina
-----------------------------------
1. Usa el comando APPLOAD en Civil 3D.
2. Selecciona el archivo alig.lsp y cárgalo.

Paso 2: Ejecutar el comando
-----------------------------------
Comando a utilizar: POLY2RAS

Paso 3: Procedimiento
-----------------------------------
1. Al ejecutar el comando, se te solicitará: "Seleccione la POLILÍNEA dibujada en el PERFIL".
   - Haz clic sobre la polilínea que quieres convertir en rasante.
2. Luego te solicitará: "Seleccione el PROFILE VIEW (grilla del perfil)".
   - Haz clic sobre la cuadrícula/grilla de la vista de perfil correspondiente.
3. El programa llamará al comando nativo de Civil 3D para creación de perfiles. Inmediatamente deberás "Seleccionar la ALINEACIÓN" o seguir los pasos estándar del cuadro de diálogo de Civil 3D para completar el paso.

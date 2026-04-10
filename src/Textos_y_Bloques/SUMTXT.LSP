(defun c:SUMTXT ( / origOsmode cmd_orig txtSel ent entData baseText numVal basePt pt newText newEnt newData ssAcc)
  (vl-load-com)
  (setq cmd_orig (getvar "cmdecho"))
  (setvar "cmdecho" 0)

  (alert (strcat "Programa de Copiado Autoincremental\n"
                 "Desarrollado por: ERICK HOLGER PEREZ MESCCO\n"
                 "Whatsapp :+51 922256007\n"
                 "Correo: erickholger2021\n"
                 "Versión 2026 - SUMTXT"))
  
  (princ "\n--- COPIADO AUTOINCREMENTAL - ERICK HOLGER PEREZ MESCCO 2026 ---")

  (setq txtSel (entsel "\nSeleccione el Texto numérico base a clonar: "))
  (if (not txtSel)
    (progn (princ "\nError: No se seleccionó ningún objeto.") (exit))
  )
  
  (setq ent (car txtSel))
  (setq entData (entget ent))
  
  ;; Validamos estrictamente que hayan seleccionado un texto
  (if (not (wcmatch (cdr (assoc 0 entData)) "*TEXT"))
    (progn (alert "El objeto seleccionado no es un TEXTO. Abortando.") (exit))
  )
  
  (setq baseText (cdr (assoc 1 entData)))
  (setq numVal (atoi baseText))

  ;; Paso 2: Opción para seleccionar más objetos que acompañen al texto (Círculos, líneas, marcos, etc)
  (princ "\nPaso 2: Seleccione otros objetos para acompañar al texto (Enter solo si no hay): ")
  (setq ssAcc (ssget))
  
  ;; Evitar clonación doble: purga el texto principal del grupo secundario si lo re-seleccionó
  (if ssAcc
    (if (ssmemb ent ssAcc) (ssdel ent ssAcc))
  )

  ;; Paso 3: Punto base de arrastre
  (setq basePt (getpoint "\nPaso 3: Haga clic en un Punto Base para agarrar todo el bloque: "))
  (if (not basePt)
    (setq basePt (cdr (assoc 10 entData))) ; Fallback al origen del texto
  )

  (princ "\n=============================================")
  (princ "\n[Modo Disparo Activado] - Haz clics para pegar los grupos. Presiona Enter/Espacio para salir.")
  (princ "\n=============================================")

  ;; El bucle while se repite anclado al punto base fijo
  (while (setq pt (getpoint basePt (strcat "\nSiguiente copia será [" (itoa (1+ numVal)) "] - Haga clic para pegar grupo: ")))
    (setq numVal (1+ numVal))
    (setq newText (itoa numVal))
    
    ;; 1. Disparar el grupo (si eligió polígonos, círculos, rayas)
    (if (and ssAcc (> (sslength ssAcc) 0))
      (command "._copy" ssAcc "" basePt pt)
    )
    
    ;; 2. Disparar individualmente el texto maestro 
    (command "._copy" ent "" basePt pt)
    
    ;; 3. Atrapamos al fantasma del texto recién clonado y lo hackeamos
    (setq newEnt (entlast))
    (setq newData (entget newEnt))
    (setq newData (subst (cons 1 newText) (assoc 1 newData) newData))
    (entmod newData)
    (entupd newEnt)
  )
  
  (setvar "cmdecho" cmd_orig)
  (princ "\nComando SUMTXT finalizado inteligentemente.")
  (princ)
)

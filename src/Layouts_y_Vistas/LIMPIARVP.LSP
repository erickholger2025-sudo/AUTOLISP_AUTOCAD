(defun c:LIMPIARVP ( / origCmd ctab cvport vpSel keepEnt ss i ent entData vpID count)
  (vl-load-com)
  (setq origCmd (getvar "cmdecho"))
  (setvar "cmdecho" 0)

  (princ "\n--- PURGADOR DE VIEWPORTS - ERICK HOLGER PEREZ MESCCO ---")

  ;; Validación estricta: No podemos ejecutar esto en la pestaña Model general
  (if (= (getvar "TILEMODE") 1)
    (progn (alert "Este comando sólo tiene sentido dentro de un Layout (Lámina), no en la pestaña Model.") (exit))
  )

  (setq ctab (getvar "CTAB"))
  (setq cvport (getvar "CVPORT"))
  (setq keepEnt nil)

  ;; Lógica Neuronal de Decisión
  (if (= cvport 1)
    ;; 1. El usuario está en "Las afueras" (Paper Space). Le pedimos tocar el margen del salvado.
    (progn
      (setq vpSel (entsel "\nEstás en PaperSpace. Haz CLIC en el Marco del Viewport que deseas CONSERVAR (el resto morirá): "))
      (if (not vpSel) (progn (princ "\nNo se seleccionó nada. Operación Cancelada.") (exit)))
      
      (setq keepEnt (car vpSel))
      (if (/= (cdr (assoc 0 (entget keepEnt))) "VIEWPORT")
        (progn (alert "El objeto que tocaste NO es un Viewport. Abortando destrucción.") (exit))
      )
    )
    ;; 2. El usuario está de facto sumergido "Adentro" del Viewport (Model Space del Layout)
    (progn
      (princ (strcat "\nEstás interactuando DENTRO de un Viewport Activo (ID Interno: " (itoa cvport) ")! Identificado y blindado..."))
    )
  )

  ;; Recolección masiva de todos los Viewports existentes en este Layout
  (setq ss (ssget "_X" (list '(0 . "VIEWPORT") (cons 410 ctab))))
  
  (setq count 0)
  (if ss
    (progn
      (setq i 0)
      (repeat (sslength ss)
        (setq ent (ssname ss i))
        (setq entData (entget ent))
        (setq vpID (cdr (assoc 69 entData)))  ;; Extraemos el Código Numérico de Identidad (DXF 69)
        
        ;; CRÍTICO: El Viewport con DXF 69 = 1 es el lienzo madre invisible del PaperSpace. NUNCA DEBE TOCARSE.
        (if (> vpID 1)
          (progn
            (if keepEnt
              ;; Si el usuario lo preseleccionó tocándolo en el Paper Space
              (if (not (equal ent keepEnt))
                (progn 
                  (entdel ent) ; Boom!
                  (setq count (1+ count))
                )
              )
              ;; Si el usuario simplemente ejecutó el LISP estando adentro del VP activo
              (if (/= vpID cvport)
                (progn 
                  (entdel ent) ; Boom!
                  (setq count (1+ count))
                )
              )
            )
          )
        )
        (setq i (1+ i))
      )
    )
  )

  (setvar "cmdecho" origCmd)
  (princ "\n=============================================")
  (princ (strcat "\n¡LIMPIEZA EXITOSA! Se exterminaron " (itoa count) " viewports no deseados."))
  (princ "\n=============================================")
  (princ)
)

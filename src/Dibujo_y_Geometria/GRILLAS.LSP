(defun c:grillas ( / ss i polygon scale interval textHeight distOffset 
                 layerLines layerText origOsmode origUcs
                 hLast conjuntoLineas j entLinea p1 p2 temp ang
                 coordStr ptTxt marginInner suffix
                 MakeText FormatSpace) ; Nuevas funciones locales

  ;; --- FUNCIÓN LOCAL: Formato de miles con espacios ---
  (defun FormatSpace (num / s len res pos)
    (setq s (rtos num 2 0))
    (setq len (strlen s))
    (setq res "")
    (setq pos len)
    (while (> pos 0)
      (if (and (> (strlen res) 0) (= (rem (- len pos) 3) 0))
        (setq res (strcat " " res))
      )
      (setq res (strcat (substr s pos 1) res))
      (setq pos (1- pos))
    )
    res
  )

  ;; --- FUNCIÓN LOCAL: Creador de Texto Ultra Rápido (Vía Base de Datos) ---
  (defun MakeText (pt txt hgt rot lay align / dx72 dx73)
    (if (= align "ML") (setq dx72 0 dx73 2))
    (if (= align "MR") (setq dx72 2 dx73 2))
    (entmakex (list '(0 . "TEXT")
                    (cons 8 lay)
                    (cons 7 "GRILLA_ROMANS")
                    (cons 1 txt)
                    (cons 10 pt)
                    (cons 11 pt)
                    (cons 40 hgt)
                    (cons 41 0.8)  ; <--- Width factor ajustado a 0.8
                    (cons 50 rot)  ; Rotación en Radianes
                    (cons 72 dx72) ; Alineación Horizontal
                    (cons 73 dx73) ; Alineación Vertical
              )
    )
  )

  ;; 1. Configuración Inicial y Créditos
  (setq origOsmode (getvar "osmode"))
  (setq origUcs (getvar "ucsname"))
  (setvar "cmdecho" 0)
  (setvar "osmode" 0)
  (command "_ucs" "_w")

  (alert (strcat "Programa de Grillas Automatizado\n"
                 "Desarrollado por: ERICK HOLGER PEREZ MESCCO\n"
                 "Whatsapp :+51 922256007\n"
                 "Correo: erickholger2021\n"
                 "Versión 2026 - Ultra Fast"))

  (princ "\n--- GENERADOR DE GRILLAS - ERICK HOLGER PEREZ MESCCO 2026 ---")
  
  ;; 2. Selección de Objetos
  (princ "\nSeleccione los límites de las láminas (Polilíneas/Círculos): ")
  (setq ss (ssget '((0 . "LWPOLYLINE,POLYLINE,RECTANG,CIRCLE"))))

  (if (not ss)
    (progn 
      (princ "\nError: No se seleccionó ningún objeto.")
      (setvar "osmode" origOsmode)
      (exit)
    )
  )

  ;; 3. Parámetros Técnicos
  (setq scale (getreal "\nIngrese la Escala (ej. 500, 1000): "))
  (if (not scale) (setq scale 500.0))

  (setq interval (/ scale 10.0))
  (setq textHeight (* scale 0.002))
  (setq distOffset (* textHeight 2.0)) ; <--- Mayor separación de la esquina
  (setq marginInner (* textHeight 0.8)) ; <--- Distancia calibrada a  0.8 sugerida

  (command "_style" "GRILLA_ROMANS" "romans" "" "" "0" "" "" "")

  ;; 4. Bucle de Procesamiento por Lámina
  (setq i 0)
  (repeat (sslength ss)
    (setq polygon (ssname ss i))
    
    (setq suffix (itoa (1+ i)))
    (setq layerLines (strcat "GR_LINEAS_" suffix))
    (setq layerText  (strcat "GR_TEXTOS_" suffix))
    
    (command "_layer" "_m" layerLines "_c" "8" "" "")
    (command "_layer" "_m" layerText  "_c" "7" "" "") ; <--- Color 7 (White)
    
    (setvar "clayer" layerLines)
    (command "_hatch" "_u" 0 interval "_y" polygon "")
    (setq hLast (entlast))
    (command "_explode" hLast)
    (setq conjuntoLineas (ssget "_P"))

    (if conjuntoLineas
      (progn
        (command "_change" conjuntoLineas "" "_p" "_c" "ByLayer" "")
        (setq j 0)
        (repeat (sslength conjuntoLineas)
          (setq entLinea (entget (ssname conjuntoLineas j)))
          (setq p1 (cdr (assoc 10 entLinea)))
          (setq p2 (cdr (assoc 11 entLinea)))
          
          (if (or (> (car p1) (car p2)) (> (cadr p1) (cadr p2)))
            (setq temp p1 p1 p2 p2 temp)
          )
          
          (setq ang (angle p1 p2))

          ;; --- Lógica de Textos (SIN COMMANDS) ---
          (if (or (equal ang 0 0.01) (equal ang pi 0.01))
            (progn ;; NORTE
              (setq coordStr (strcat (FormatSpace (cadr p1)) " N"))
              
              (setq ptTxt (polar (polar p1 0 distOffset) (/ pi 2) marginInner))
              (MakeText ptTxt coordStr textHeight 0.0 layerText "ML")
              
              (setq ptTxt (polar (polar p2 pi distOffset) (/ pi 2) marginInner))
              (MakeText ptTxt coordStr textHeight 0.0 layerText "MR")
            )
            (progn ;; ESTE
              (setq coordStr (strcat (FormatSpace (car p1)) " E"))
              
              (setq ptTxt (polar (polar p1 (/ pi 2) distOffset) pi marginInner))
              (MakeText ptTxt coordStr textHeight (/ pi 2) layerText "ML") ;; (/ pi 2) = 90 grados
              
              (setq ptTxt (polar (polar p2 (* pi 1.5) distOffset) pi marginInner))
              (MakeText ptTxt coordStr textHeight (/ pi 2) layerText "MR")
            )
          )
          (setq j (1+ j))
        )
      )
    )
    (setq i (1+ i))
  )

  ;; 5. Restauración y Mensaje Final
  (setvar "osmode" origOsmode)
  (command "_ucs" "_p")
  (princ (strcat "\nPROCESO COMPLETADO EXITOSAMENTE POR ERICK HOLGER PEREZ MESCCO."))
  (princ (strcat "\nSe generaron " (itoa i) " láminas a máxima velocidad."))
  (princ)
)
(defun c:ENUMERAR ( / ss userHeight i ent entData vlaObj minPt maxPt pMin pMax 
                        minY maxY minX maxX cX cY layName lst sortedLst n pt origCmd)
  (vl-load-com)
  
  (setq origCmd (getvar "cmdecho"))
  (setvar "cmdecho" 0)

  (alert (strcat "Programa Enumerador Matemático Top-Down\n"
                 "Desarrollado por: ERICK HOLGER PEREZ MESCCO\n"
                 "Whatsapp :+51 922256007\n"
                 "Correo: erickholger2021\n"
                 "Versión 2026 - Trazado Dinámico"))

  (princ "\n--- ENUMERADOR AUTOMÁTICO DE POLÍGONOS - ERICK HOLGER PEREZ MESCCO ---")

  ;; Parametrización Visual
  (setq userHeight (getreal "\nPaso 1: Especifique numéricamente la Altura que tendrá el Texto (Ej: 2.5, 10.0): "))
  (if (not userHeight) (setq userHeight 5.0)) ; Defensa si da enter vacío

  (setq startNum (getint "\nPaso 2: Especifique el numero de inicio (Ej: 1, 10): "))
  (if (not startNum) (setq startNum 1)) ; Defensa si da enter vacio

  (princ "\nPaso 3: Seleccione arrastrando el raton todos los poligonos que desea enumerar:")
  (setq ss (ssget (list '(0 . "LWPOLYLINE,POLYLINE"))))
  
  (if (not ss)
    (progn (alert "No se seleccionó ningún polígono. Abortando misión.") (exit))
  )

  (setq lst nil)
  (setq i 0)
  (repeat (sslength ss)
    (setq ent (ssname ss i))
    (setq entData (entget ent))
    (setq layName (cdr (assoc 8 entData))) ;; Robamos la Capa biológica del polígono
    
    ;; Cálculo de Centros Exactos
    (setq vlaObj (vlax-ename->vla-object ent))
    (if (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-getboundingbox (list vlaObj 'minPt 'maxPt))))
      (progn
        (setq pMin (vlax-safearray->list minPt))
        (setq pMax (vlax-safearray->list maxPt))
        (setq cX (/ (+ (car pMin) (car pMax)) 2.0))
        (setq cY (/ (+ (cadr pMin) (cadr pMax)) 2.0))
        
        ;; Guardamos la memoria: (Y, X, Capa)
        (setq lst (cons (list cY cX layName) lst))
      )
    )
    (setq i (1+ i))
  )

  ;; ALGORITMO TOP-DOWN: Ordenamos la lista evaluando la coordenada Y de mayor a menor
  ;; El que esté más físicamente arriba en la pantalla tendrá mayor Y y será el #1
  (setq sortedLst (vl-sort lst '(lambda (a b) (> (car a) (car b)))))

  (setq n startNum)
  (foreach item sortedLst
    (setq cY (car item))
    (setq cX (cadr item))
    (setq layName (caddr item))
    
    (setq pt (list cX cY 0.0))
    
    ;; Inyección Pura COM: Creamos el texto de la nada exactamente en el centro
    (entmakex (list '(0 . "TEXT")
                    '(100 . "AcDbEntity")
                    (cons 8 layName)       ;; Obligar a clonar la Capa del polígono padre
                    '(100 . "AcDbText")
                    (cons 10 pt)           ;; Punto de Inserción
                    (cons 40 userHeight)   ;; Altura definida
                    (cons 1 (itoa n))      ;; El número de conteo (1, 2, 3...)
                    '(50 . 0.0)            ;; Cero rotación
                    '(72 . 1)              ;; Justificación H: Center
                    (cons 11 pt)           ;; Punto secundario crítico para justificación Center
                    '(73 . 2)              ;; Justificación V: Middle (Middle-Center puro)
              ))
    (setq n (1+ n))
  )

  (setvar "cmdecho" origCmd)
  (princ "\n=========================================================")
  (princ (strcat "\n¡EXITO TOTAL! Se han estampado " (itoa (length sortedLst)) " numeros, empezando desde el " (itoa startNum) "."))
  (princ "\n=========================================================")
  (princ)
)

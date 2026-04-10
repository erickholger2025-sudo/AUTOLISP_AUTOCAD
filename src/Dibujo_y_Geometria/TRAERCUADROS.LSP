(defun c:TRAERCUADROS ( / origOsmode origCmd acadObj doc mSpace layouts layList basePt 
                          layName layObj ss i ent vlaObj objList objArray newVars newObjs
                          minX minY maxX maxY pMin pMax obj cX cY p1 p2 p3 p4 dx dy curPt gap totalH ssNew copyCount)
  (vl-load-com)
  
  (setq origCmd (getvar "cmdecho"))
  (setvar "cmdecho" 0)
  (setq origOsmode (getvar "osmode"))

  (alert (strcat "Programa Extractor Dimensional (Layout -> Model)\n"
                 "Desarrollado por: ERICK HOLGER PEREZ MESCCO\n"
                 "Whatsapp :+51 922256007\n"
                 "Correo: erickholger2021\n"
                 "Versión 2026 - Ultra Avanzado"))

  (princ "\n--- TRANSPORTADOR DE CUADROS - ERICK HOLGER PEREZ MESCCO 2026 ---")

  ;; Validación forzada: Expulsamos al Modelo, porque un Layout no puede meter layouts dentro de si mismo
  (if (= (getvar "TILEMODE") 0)
    (setvar "TILEMODE" 1)
  )

  (setq acadObj (vlax-get-acad-object)
        doc (vla-get-activedocument acadObj)
        mSpace (vla-get-ModelSpace doc)
        layouts (vla-get-layouts doc))
        
  (setq basePt (getpoint "\nSelecciona en el área vacía del Modelo el PUNTO CENTRAL donde nacerá la Torre Importada: "))
  (if (not basePt) (progn (alert "Punto numérico inválido. Abortando.") (exit)))

  ;; 1. Extraer y Ordenar Pestañas cronológicamente en función a tu orden visual
  (setq layList nil)
  (vlax-for lay layouts
    (if (/= (vla-get-name lay) "Model")
      (setq layList (cons lay layList))
    )
  )
  
  ;; Función Neuronal: El que esté más a la izquierda (menor TabOrder) se apilará primero en la cima de la Torre
  (setq layList (vl-sort layList '(lambda (a b) (< (vla-get-TabOrder a) (vla-get-TabOrder b)))))

  ;; Parametrización Milimétrica dictada:
  (setq curPt (list (car basePt) (cadr basePt) 0.0))
  (setq gap 2.0)       ; 2m entre rectángulos
  (setq totalH 40.0)   ; Altura Y total dictada por el usuario
  (setq dY (+ totalH gap)) ; 42.0

  (setq copyCount 0)

  ;; Bucle Cuántico iterando de Lámina Oculta en Lámina Oculta
  (foreach layObj layList
    (setq layName (vla-get-name layObj))
    
    ;; Atrapamos todo el residuo invisible que resida en la Capa y pertenezca al PaperSpace respectivo
    (setq ss (ssget "_X" (list '(8 . "CUADRO_TEXTO") (cons 410 layName))))
    
    (if ss
      (progn
        (setq objList nil)
        (setq i 0)
        (repeat (sslength ss)
          (setq ent (ssname ss i))
          (setq vlaObj (vlax-ename->vla-object ent))
          (setq objList (cons vlaObj objList))
          (setq i (1+ i))
        )
        
        ;; Compilación requerida por Microsoft ActiveX
        (setq objArray (vlax-make-safearray vlax-vbObject (cons 0 (1- (length objList)))))
        (setq i 0)
        (foreach obj objList
          (vlax-safearray-put-element objArray i obj)
          (setq i (1+ i))
        )
        
        ;; EL PORTAL TRANSFRONTERIZO: Extraemos la geometría al Espacio Modelo matemáticamente en crudo
        (setq newVars (vl-catch-all-apply 'vla-CopyObjects (list doc objArray mSpace)))
        
        (if (not (vl-catch-all-error-p newVars))
          (progn
            (setq newObjs (vlax-safearray->list (vlax-variant-value newVars)))
            
            ;; Fabrica de Moldes (LWPOLYLINE Indestructible a fallas de ZOOM/Pantalla)
            (setq p1 (list (- (car curPt) 185.0) (- (cadr curPt) 20.0) 0.0))
            (setq p2 (list (+ (car curPt) 185.0) (- (cadr curPt) 20.0) 0.0))
            (setq p3 (list (+ (car curPt) 185.0) (+ (cadr curPt) 20.0) 0.0))
            (setq p4 (list (- (car curPt) 185.0) (+ (cadr curPt) 20.0) 0.0))
            
            (entmakex (list '(0 . "LWPOLYLINE")
                            '(100 . "AcDbEntity")
                            '(100 . "AcDbPolyline")
                            '(8 . "CUADRO_TEXTO") ; Hereda la misma capa elegida
                            '(90 . 4)
                            '(70 . 1)
                            (cons 10 p1)
                            (cons 10 p2)
                            (cons 10 p3)
                            (cons 10 p4)
                      ))
            
            ;; Análisis Geométrico Exhaustivo para encontrar el Corazón Céntrico de los Objetos Copiados
            ;; (Porque pueden venir aventados a coordenadas salvajes donde los hayas pegado originalmente tú)
            (setq minX 1e99 minY 1e99 maxX -1e99 maxY -1e99)
            (foreach obj newObjs
              (if (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-getboundingbox (list obj 'pMin 'pMax))))
                (progn
                  (setq pMin (vlax-safearray->list pMin))
                  (setq pMax (vlax-safearray->list pMax))
                  (if (< (car pMin) minX) (setq minX (car pMin)))
                  (if (< (cadr pMin) minY) (setq minY (cadr pMin)))
                  (if (> (car pMax) maxX) (setq maxX (car pMax)))
                  (if (> (cadr pMax) maxY) (setq maxY (cadr pMax)))
                )
              )
            )
            
            ;; Atrapa las entidades desde la dimensión original y las somete hacia AutoCAD localmente:
            (if (and (/= minX 1e99) (/= maxX -1e99))
              (progn
                (setq cX (/ (+ minX maxX) 2.0))
                (setq cY (/ (+ minY maxY) 2.0))
                
                (setq ssNew (ssadd))
                (foreach obj newObjs
                  (ssadd (vlax-vla-object->ename obj) ssNew)
                )
                
                (setvar "osmode" 0)
                (command "._MOVE" ssNew "" (list cX cY 0.0) curPt)
              )
            )
            
            ;; Decrementamos la coordenada Y para el siguiente Layout a ser apilado inferior
            (setq curPt (list (car curPt) (- (cadr curPt) dY) 0.0))
            (setq copyCount (1+ copyCount))
          )
        )
      )
    )
  )

  (command "._ZOOM" "_E")
  (setvar "osmode" origOsmode)
  (setvar "cmdecho" origCmd)
  
  (princ "\n==========================================================================")
  (princ (strcat "\n¡PORTAL CERRADO! Se extrajeron " (itoa copyCount) " imágenes/bloques desde los layouts ordenados impecablemente."))
  (princ "\n==========================================================================")
  (princ)
)

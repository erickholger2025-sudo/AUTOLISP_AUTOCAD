(defun c:ENCAJARIMG (/ ss i ent typ lstImg lstPoly 
                       polyVla pMin pMax ptMin ptMax polyCenter rWidth rHeight
                       matchedImg imgCenter cx cy
                       imgVla iMin iMax imPtMin imPtMax iWidth iHeight 
                       scaleX scaleY scale newImgCenter count)
  (vl-load-com)
  
  (princ "\n--- ENCAJAR MÚLTIPLES IMÁGENES EN MARCOS ---")
  (princ "\nSeleccione todas las imágenes y sus cuadros (arrastre el ratón sobre todo): ")
  
  ;; Se pide seleccionar múltiples objetos
  (setq ss (ssget '((0 . "IMAGE,LWPOLYLINE,POLYLINE"))))
  (if (not ss)
    (progn (princ "\nNo se seleccionó nada. Saliendo...") (exit))
  )
  
  ;; Separar todos los objetos en 2 listas: Imágenes y Polígonos
  (setq lstImg nil lstPoly nil)
  (setq i 0)
  (repeat (sslength ss)
    (setq ent (ssname ss i))
    (setq typ (cdr (assoc 0 (entget ent))))
    (if (= typ "IMAGE")
      (setq lstImg (cons ent lstImg))
      (setq lstPoly (cons ent lstPoly))
    )
    (setq i (1+ i))
  )
  
  (if (or (null lstImg) (null lstPoly))
    (progn (alert "Debe seleccionar al menos una IMAGEN y un CUADRO en su selección.") (exit))
  )
  
  (setq count 0)
  
  ;; Analizamos cada Cuadro/Polígono
  (foreach poly lstPoly
    (setq polyVla (vlax-ename->vla-object poly))
    (vla-getboundingbox polyVla 'pMin 'pMax)
    (setq ptMin (vlax-safearray->list pMin))
    (setq ptMax (vlax-safearray->list pMax))
    
    (setq rWidth (- (car ptMax) (car ptMin)))
    (setq rHeight (- (cadr ptMax) (cadr ptMin)))
    
    (setq polyCenter (list (+ (car ptMin) (/ rWidth 2.0))
                           (+ (cadr ptMin) (/ rHeight 2.0))
                           0.0))
                           
    ;; Búsqueda Topológica: ¿Qué imagen tiene su centro dentro de este cuadro?
    (setq matchedImg nil)
    (foreach imgEnt lstImg
      (setq imgVla (vlax-ename->vla-object imgEnt))
      
      ;; Obtenemos Bounding Box temporal para sacar el centro de la imagen
      (vla-getboundingbox imgVla 'iMin 'iMax)
      (setq imPtMin (vlax-safearray->list iMin))
      (setq imPtMax (vlax-safearray->list iMax))
      
      (setq cx (+ (car imPtMin) (/ (- (car imPtMax) (car imPtMin)) 2.0)))
      (setq cy (+ (cadr imPtMin) (/ (- (cadr imPtMax) (cadr imPtMin)) 2.0)))
      
      ;; Verificamos si (cx, cy) está dentro de [ptMin, ptMax] del polígono
      (if (and (>= cx (car ptMin)) (<= cx (car ptMax))
               (>= cy (cadr ptMin)) (<= cy (cadr ptMax)))
        (setq matchedImg imgEnt)
      )
    )
    
    ;; Si encontramos que una imagen le pertenece a este cuadro:
    (if matchedImg
      (progn
        (setq imgVla (vlax-ename->vla-object matchedImg))
        (vla-getboundingbox imgVla 'iMin 'iMax)
        (setq imPtMin (vlax-safearray->list iMin))
        (setq imPtMax (vlax-safearray->list iMax))
        
        (setq iWidth (- (car imPtMax) (car imPtMin)))
        (setq iHeight (- (cadr imPtMax) (cadr imPtMin)))
        
        ;; 1. Calcular FACTOR para Escalar (manteniendo proporción)
        (setq scaleX (/ rWidth iWidth))
        (setq scaleY (/ rHeight iHeight))
        (setq scale (min scaleX scaleY))
        
        ;; 2. Escalar desde su esquina inferior izquierda original
        (vla-scaleentity imgVla (vlax-3d-point imPtMin) scale)
        
        ;; 3. Recalcular las coordenadas de la imagen YA ESCALADA
        (vla-getboundingbox imgVla 'iMin 'iMax)
        (setq imPtMin (vlax-safearray->list iMin))
        (setq imPtMax (vlax-safearray->list iMax))
        
        (setq newImgCenter (list (+ (car imPtMin) (/ (- (car imPtMax) (car imPtMin)) 2.0))
                                 (+ (cadr imPtMin) (/ (- (cadr imPtMax) (cadr imPtMin)) 2.0))
                                 0.0))
                                 
        ;; 4. Mover la imagen hasta empatar el centro milimétrico con el polígono
        (vla-move imgVla (vlax-3d-point newImgCenter) (vlax-3d-point polyCenter))
        
        ;; 5. Quitarla de la lista de búsqueda para agilizar los siguientes cuadros
        (setq lstImg (vl-remove matchedImg lstImg))
        (setq count (1+ count))
      )
    )
  )
  
  (princ "\n=================================================")
  (princ (strcat "\n¡PROCESO MASIVO COMPLETADO! Se encajaron " (itoa count) " imagenes."))
  (princ "\n=================================================")
  (princ)
)

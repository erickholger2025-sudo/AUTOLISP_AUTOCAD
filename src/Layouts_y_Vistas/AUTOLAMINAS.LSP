(defun c:AUTOLAMINAS ( / acadObj doc layouts layList ss i ent lst pt minPt maxPt
                       polyData layName layObj origCmd entData ptsUcs minX minY maxX maxY pWin1 pWin2 obj
                       polySel targetLayer vlist txtSS txtStr numVal
                       vpDataList vEname vpID pMin pMax nwPt targetVp vpTargetNum listLen reqIndex selectedVPData)
  (vl-load-com)
  
  (alert (strcat "Programa de Laminados y Viewports Inteligentes\n"
                 "Desarrollado por: ERICK HOLGER PEREZ MESCCO\n"
                 "Whatsapp :+51 922256007\n"
                 "Correo: erickholger2021\n"
                 "Versión 2026 - Precisión Milimétrica"))
  (princ "\n--- AUTOLAMINADOS INTELIGENTE - ERICK HOLGER PEREZ MESCCO 2026 ---")

  (setq acadObj (vlax-get-acad-object)
        doc     (vla-get-activedocument acadObj)
        layouts (vla-get-layouts doc))

  (setq origCmd (getvar "cmdecho"))
  (setvar "cmdecho" 0)

  ;; 1. PREGUNTA DINÁMICA DE VIEWPORT
  (setq vpTargetNum (getint "\nEspecifique qué Viewport desea laminar (1 = Principal, 2 = Secundario, etc): "))
  (if (or (not vpTargetNum) (< vpTargetNum 1))
    (setq vpTargetNum 1) ;; Por defecto al primero si el usuario da enter
  )

  ;; 2. Selección Dinámica de Capa
  (setq polySel (entsel "\nSeleccione un polígono (su capa) que servirá como marco de laminado: "))
  (if (not polySel)
    (progn (alert "No se seleccionó ningún polígono. El programa terminará.") (exit))
  )
  (setq targetLayer (cdr (assoc 8 (entget (car polySel)))))
  (princ (strcat "\nBuscando todos los polígonos en la capa: " targetLayer "..."))

  (setq ss (ssget "_X" (list '(0 . "LWPOLYLINE") (cons 8 targetLayer) '(410 . "Model"))))
  
  (if (not ss)
    (progn 
      (alert (strcat "No se encontraron polilíneas en la capa " targetLayer " en el espacio Modelo.")) 
      (exit)
    )
  )

  ;; 2. Zoom Extents y Ordenamiento basado en texto interior (Ascendente)
  (command "._ZOOM" "_E")
  
  (setq i 0 lst nil)
  (repeat (sslength ss)
    (setq ent (ssname ss i))
    
    ;; Extraer vértices físicos de la polilínea para la ventana
    (setq entData (entget ent))
    (setq vlist nil)
    (foreach item entData
      (if (= (car item) 10) 
        (setq vlist (cons (cdr item) vlist))
      )
    )
    
    ;; Aislar la búsqueda de textos usando el perímetro del polígono y la CAPA SELECCIONADA
    (setq txtSS (ssget "_WP" vlist (list '(0 . "*TEXT") (cons 8 targetLayer))))
    (setq numVal 999999.0) ;; Valor alto como contingencia
    
    (if txtSS
      (progn
        ;; Tomamos solamente el primer texto capturado
        (setq txtStr (cdr (assoc 1 (entget (ssname txtSS 0)))))
        (setq numVal (atof txtStr)) ; Transforma inteligentemente a numero
      )
      (princ "\nAdvertencia: Un marco no contenía identificador de texto, será puesto al final.")
    )
    
    (setq lst (cons (list numVal ent) lst))
    (setq i (1+ i))
  )
  ;; Ordenar de menor a mayor basado en numVal
  (setq lst (vl-sort lst '(lambda (a b) (< (car a) (car b)))))

  ;; 3. Obtener lista de layouts ordenados por posición (TabOrder)
  (setq layList nil)
  (vlax-for lay layouts
    (if (/= (strcase (vla-get-name lay)) "MODEL")
      (setq layList (cons lay layList))
    )
  )
  (setq layList (vl-sort layList '(lambda (a b) (< (vla-get-TabOrder a) (vla-get-TabOrder b)))))

  (if (> (length lst) (length layList))
    (princ (strcat "\nAdvertencia: Tienes " (itoa (length lst)) " polígonos pero solo " (itoa (length layList)) " layouts listos."))
  )

  ;; 4. Bucle Principal
  (setq i 0)
  (foreach polyData lst
    (if (< i (length layList))
      (progn
        (setq ent (cadr polyData))
        (setq layObj (nth i layList))
        (setq layName (vla-get-name layObj))

        (setvar "CTAB" layName)
        (command "._PSPACE")

        ;; Recopilar viewports del layout para identificar el situado al Noroeste (ignorar la hoja 1)
        (setq vpDataList nil)
        (vlax-for obj (vla-get-block layObj)
          (if (= (vla-get-ObjectName obj) "AcDbViewport")
            (progn
              (setq vEname (vlax-vla-object->ename obj))
              (setq vpID (cdr (assoc 69 (entget vEname))))
              (if (> vpID 1)
                (progn
                  (vla-put-DisplayLocked obj :vlax-false) ;; Desbloquear temporalmente
                  (vla-getboundingbox obj 'minPt 'maxPt)
                  (setq pMin (vlax-safearray->list minPt))
                  (setq pMax (vlax-safearray->list maxPt))
                  (setq nwPt (list (car pMin) (cadr pMax))) ;; (MinX, MaxY) es el punto Noroeste
                  (setq vpDataList (cons (list nwPt vpID obj) vpDataList))
                )
              )
            )
          )
        )
        
        ;; Ordenar Viewports de Noroeste a Sureste (Y descendente, X ascendente)
        (if vpDataList
          (setq vpDataList (vl-sort vpDataList '(lambda (a b)
                                      (if (equal (cadar a) (cadar b) 10.0) ;; Tolerancia visual Y
                                        (< (caar a) (caar b))
                                        (> (cadar a) (cadar b))
                                      )
                                    )))
        )

        (command "._MSPACE")
        
        ;; 5. ACTIVACIÓN DINÁMICA POR ÍNDICE SOLICITADO
        (if vpDataList
          (progn
            (setq listLen (length vpDataList))
            (setq reqIndex (1- vpTargetNum))
            
            ;; Sistema antibugs: Si pide el 3er viewport pero solo hay 2 dibujados, selecciona el último disponible
            (if (>= reqIndex listLen)
              (setq reqIndex (1- listLen))
            )
            (if (< reqIndex 0) (setq reqIndex 0)) ; Escudo matemático
            
            (setq selectedVPData (nth reqIndex vpDataList))
            (setvar "CVPORT" (cadr selectedVPData)) ;; El CVPORT demanda el ID interno purito
          )
        )

        ;; --- LA MAGIA DEL ALIGNSPACE CON ESCALA ESTRICTA ---
        (command "._UCS" "_W")             
        (command "._UCS" "_OB" ent)        

        ;; Extraer los vértices del polígono y traducirlos al UCS actual
        (setq entData (entget ent))
        (setq ptsUcs nil)
        (foreach item entData
          (if (= (car item) 10)
            ;; Traducir coordenadas de OCS (Object Coordinate System) a UCS actual (1)
            (setq ptsUcs (cons (trans (list (cadr item) (caddr item) 0.0) ent 1) ptsUcs))
          )
        )
        
        ;; Calcular la caja delimitadora geométrica exacta en el nuevo UCS
        (setq minX (apply 'min (mapcar 'car ptsUcs)))
        (setq minY (apply 'min (mapcar 'cadr ptsUcs)))
        (setq maxX (apply 'max (mapcar 'car ptsUcs)))
        (setq maxY (apply 'max (mapcar 'cadr ptsUcs)))
        
        ;; Verificar orientación: Si está vertical, rotar el UCS 90 grados para que coincida con la lámina horizontal
        (if (> (- maxY minY) (- maxX minX))
          (progn
            (command "._UCS" "_Z" "90")
            (setq ptsUcs nil)
            (foreach item entData
              (if (= (car item) 10)
                (setq ptsUcs (cons (trans (list (cadr item) (caddr item) 0.0) ent 1) ptsUcs))
              )
            )
            (setq minX (apply 'min (mapcar 'car ptsUcs)))
            (setq minY (apply 'min (mapcar 'cadr ptsUcs)))
            (setq maxX (apply 'max (mapcar 'car ptsUcs)))
            (setq maxY (apply 'max (mapcar 'cadr ptsUcs)))
          )
        )

        (command "._PLAN" "")              

        (setq pWin1 (list minX minY))
        (setq pWin2 (list maxX maxY))

        ;; Aplicar Zoom Window exacto a las coordenadas
        (command "._ZOOM" "_W" pWin1 pWin2) 
        
        (command "._UCS" "_W")             

        (command "._PSPACE")
        
        ;; Bloquear Viewport
        (vlax-for obj (vla-get-block layObj)
          (if (= (vla-get-ObjectName obj) "AcDbViewport")
            (vla-put-DisplayLocked obj :vlax-true)
          )
        )

        (setq i (1+ i))
      )
    )
  )

  (setvar "CTAB" "Model")
  (setvar "cmdecho" origCmd)
  (alert (strcat "Laminado Automático Completado.\nSe alinearon y escalaron de forma exacta " (itoa i) " Layouts."))
  (princ)
)
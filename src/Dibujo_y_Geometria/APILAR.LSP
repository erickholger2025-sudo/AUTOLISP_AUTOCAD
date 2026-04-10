(defun c:APILAR ( / polySel targetLayer ss userPt userDist i ent entData vlist 
                    ssIn j obj objData txtStr numVal pkt lst sortedLst ySize
                    curPt nwPt minX maxY pMin pMax origCmd ssPacket oldNW hght)
  (vl-load-com)
  
  (setq origCmd (getvar "cmdecho"))
  (setvar "cmdecho" 0)

  (alert (strcat "Programa Estructurador Espacial (Apilador Inteligente)\n"
                 "Desarrollado por: ERICK HOLGER PEREZ MESCCO\n"
                 "Whatsapp :+51 922256007\n"
                 "Correo: erickholger2021\n"
                 "Versión 2026 - Torres Matemáticas"))

  (princ "\n--- APILADOR DE POLÍGONOS - ERICK HOLGER PEREZ MESCCO 2026 ---")

  ;; 1. Selección de Muestra (Capa)
  (setq polySel (entsel "\nPaso 1: Toque un polígono guía (determinante de la capa maestra y recuadros): "))
  (if (not polySel)
    (progn (alert "No se seleccionó polígono. Abortando.") (exit))
  )
  (setq targetLayer (cdr (assoc 8 (entget (car polySel)))))
  
  ;; 2. Clic Espacial Dinámico
  (setq userPt (getpoint "\nPaso 2: Haz CLIC en la pantalla para indicar dónde quieres sembrar la Torre (Punto Noroeste Ancla): "))
  (if (not userPt) (progn (alert "Punto en el espacio inválido.") (exit)))

  ;; 3. Distancia Digitalizada por el Usuario
  (setq userDist (getreal "\nPaso 3: Digita la distancia métrica (Ej: 2.0) entre un cuadro y el siguiente hacia abajo: "))
  (if (not userDist) (setq userDist 2.0)) ; Distancia segura por defecto

  (princ (strcat "\n\nAnalizando y barriendo cuadros sueltos en la capa: " targetLayer " ..."))

  ;; Recopilación global destructiva
  (setq ss (ssget "_X" (list '(0 . "LWPOLYLINE,POLYLINE") (cons 8 targetLayer) '(410 . "Model"))))
  (if (not ss)
    (progn (alert "No se encontraron polígonos cerrados en la visual de esa capa.") (exit))
  )

  ;; Truco Anti-Fallo de visualización Window Polygon
  (command "._ZOOM" "_E")
  
  (setq lst nil)
  (setq i 0)
  (repeat (sslength ss)
    (setq ent (ssname ss i))
    
    ;; Evaluación del Bounding Box Geométrico (Cálculo Físico de Alto y Ancho)
    (vla-getboundingbox (vlax-ename->vla-object ent) 'pMin 'pMax)
    (setq pMin (vlax-safearray->list pMin))
    (setq pMax (vlax-safearray->list pMax))
    
    ;; Ancla en la esquina superior izquierda (Noroeste Falso)
    (setq nwPt (list (car pMin) (cadr pMax) 0.0)) 
    (setq ySize (- (cadr pMax) (cadr pMin)))     ; Alto total geométrico de la Lámina
    
    ;; Extraer Esqueleto para tirar red eléctrica interna WP
    (setq entData (entget ent))
    (setq vlist nil)
    (foreach item entData
      (if (= (car item) 10) 
        (setq vlist (cons (cdr item) vlist))
      )
    )
    
    ;; Cazar todos los habitantes interiores (líneas, textos, cotas)
    (setq ssIn (ssget "_WP" vlist))
    
    ;; Buscar Aguja en Pajar Matemáticamente: Detectar texto de la capa original que contenga el número ordenante
    (setq numVal 0)
    (if ssIn
      (progn
        (setq j 0)
        (repeat (sslength ssIn)
          (setq obj (ssname ssIn j))
          (setq objData (entget obj))
          (if (and (wcmatch (cdr (assoc 0 objData)) "*TEXT") 
                   (= (cdr (assoc 8 objData)) targetLayer))
            (progn
              (setq txtStr (cdr (assoc 1 objData)))
              (setq numVal (atoi txtStr))
            )
          )
          (setq j (1+ j))
        )
      )
    )
    
    ;; Sellar el paquete maestro: Inyectar el polígono de marco al mismo carro de transporte
    (if (not ssIn) (setq ssIn (ssadd)))
    (ssadd ent ssIn)

    ;; Si efectivamente cazó un número válido (1, 5, 20...) guardarlo en la Base de Datos Temporal a enviar
    (if (> numVal 0)
      (setq lst (cons (list numVal ssIn nwPt ySize) lst))
    )
    
    (setq i (1+ i))
  )

  ;; ALGORITMO NEURONAL: Ordenar todo el diccionario mediante valor numeral (1, 2, 3...)
  (setq sortedLst (vl-sort lst '(lambda (a b) (< (car a) (car b)))))

  (princ "\nIniciando secuencia de teletransporte cuántico hacia la Nueva Torre...\n")
  
  (setq curPt userPt)
  (foreach pkt sortedLst
    (setq ssPacket (cadr pkt))   ; Carrito Completo (Marco + Interiores)
    (setq oldNW (caddr pkt))     ; Punto Noroeste de donde estaba botado
    (setq hght  (cadddr pkt))    ; Lo que mide de alto esa lámina en particular
    
    ;; Comando Mover seguro anulando snappoints (_non)
    (command "._MOVE" ssPacket "" "_non" oldNW "_non" curPt)
    
    ;; Cálculadora Vertical: Restamos en el Eje Y el alto y la digitación del usuario para apilar hacia abajo
    (setq curPt (list (car curPt) (- (cadr curPt) hght userDist) 0.0))
  )

  ;; Mostrar la obra de arte final completa visualizada 100%
  (command "._ZOOM" "_E")
  
  (setvar "cmdecho" origCmd)
  (princ "\n=============================================")
  (princ "\n¡MUNDO ARREGLADO! Se ha estructurado una Torre Inamovible alineada geométricamente al milímetro.")
  (princ "\n=============================================")
  (princ)
)

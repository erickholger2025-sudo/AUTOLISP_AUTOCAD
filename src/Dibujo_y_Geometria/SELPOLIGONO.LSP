(defun c:SELPOLIGONO ( / polySel targetLayer ss granSS i ent entData vlist ssIn j obj origCmd)
  (vl-load-com)
  
  (setq origCmd (getvar "cmdecho"))
  (setvar "cmdecho" 0)

  (alert (strcat "Programa Selector Aislado (Para Copy-Paste)\n"
                 "Desarrollado por: ERICK HOLGER PEREZ MESCCO\n"
                 "Whatsapp :+51 922256007\n"
                 "Correo: erickholger2021\n"
                 "Versión 2026 - Selección en Masa"))

  (princ "\n--- SELECTOR MÚLTIPLE DE CONTENIDOS - ERICK HOLGER PEREZ MESCCO 2026 ---")

  (setq polySel (entsel "\nPaso 1: Seleccione un polígono (su capa definirá como marco base): "))
  (if (not polySel)
    (progn (alert "No se seleccionó ningún polígono. El programa cerrará.") (exit))
  )
  
  (setq targetLayer (cdr (assoc 8 (entget (car polySel)))))
  (princ (strcat "\nEscaneando masivamente todos los polígonos cerrados de la capa: " targetLayer "..."))

  ;; Recopilador de Polígonos de esa capa exacta en Model
  (setq ss (ssget "_X" (list '(0 . "LWPOLYLINE") (cons 8 targetLayer) '(410 . "Model"))))
  
  (if (not ss)
    (progn (alert (strcat "No se encontraron polilíneas en la capa " targetLayer ".")) (exit))
  )

  ;; Truco: Zoom Extents dinámico obligatorio para que el render detecte y caze por coordenadas precisas
  (command "._ZOOM" "_E")
  
  ;; Contenedor Madre global de selecciones en la base de datos
  (setq granSS (ssadd))
  
  (setq i 0)
  (repeat (sslength ss)
    (setq ent (ssname ss i))
    
    ;; Inserción Matemática 1: Incluir el propio muro/marco poligonal en la selección final
    (ssadd ent granSS)
    
    ;; Construir matriz vectorial de vértices del polígono analizado
    (setq entData (entget ent))
    (setq vlist nil)
    (foreach item entData
      (if (= (car item) 10) 
        (setq vlist (cons (cdr item) vlist))
      )
    )
    
    ;; Inserción Matemática 2: Tiro la malla '_WP' y capturo a todo habitante encerrado por los vértices al 100%
    (setq ssIn (ssget "_WP" vlist))
    
    (if ssIn
      (progn
        (setq j 0)
        (repeat (sslength ssIn)
          (setq obj (ssname ssIn j))
          (ssadd obj granSS)
          (setq j (1+ j))
        )
      )
    )
    (setq i (1+ i))
  )

  ;; Magia Activa: Iluminar (Grip Selection Pura) todo el set fusionado y soltar cámara
  (setvar "cmdecho" origCmd)
  (sssetfirst nil granSS)
  
  (princ "\n=======================================================")
  (princ (strcat "\n¡ÉXITO TOTAL! Se aglomeraron entidades dentro de " (itoa i) " polígonos perfectos."))
  (princ "\n>>> AHORA PRESIONA LA COMBINACIÓN [CTRL + C] PARA COPIAR Todo <<<")
  (princ "\n=======================================================")
  (princ)
)

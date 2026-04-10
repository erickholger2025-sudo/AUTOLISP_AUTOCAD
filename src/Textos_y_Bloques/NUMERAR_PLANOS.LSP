(defun c:NUMERAR_PLANOS (/ doc layouts layoutList blockName tagNum tagCod prefijo i total ss ent sub num codFinal)
  (vl-load-com)
  
  ;; =================================================DATA
  (setq blockName "MEMBRETE") ; Nombre del bloque
  (setq tagNum    "NUMERO")   ; Tag del que solo es el número (01, 02...)
  (setq tagCod    "CODIGO")   ; <--- VERIFICA ESTE NOMBRE EN TU BLOQUE
  (setq prefijo   "IIE-")     ; Lo que va antes del número
  ;; =====================================================

  (setq doc (vla-get-activedocument (vlax-get-acad-object)))
  (setq layouts (vla-get-layouts doc))
  
  (princ "\nCalculando orden de layouts...")

  ; 1. Lista de layouts ordenados por posición de pestaña
  (setq layoutList '())
  (vlax-for lay layouts
    (if (/= (vla-get-name lay) "Model")
      (setq layoutList (cons (list (vla-get-taborder lay) (vla-get-name lay)) layoutList))
    )
  )
  (setq layoutList (vl-sort layoutList '(lambda (a b) (< (car a) (car b)))))
  
  (setq i 1)
  (setq total (length layoutList))

  ; 2. Procesar cada layout
  (foreach layItem layoutList
    (setq currentLay (cadr layItem))
    
    ; Busca el bloque en el layout actual
    (setq ss (ssget "X" (list '(0 . "INSERT") (cons 2 blockName) (cons 410 currentLay))))
    
    (if ss
      (progn
        (setq ent (ssname ss 0))
        (setq sub (entnext ent))
        
        ; Formatear números (01, 02...)
        (setq num (if (< i 10) (strcat "0" (itoa i)) (itoa i)))
        (setq codFinal (strcat prefijo num))
        
        ; Recorrer atributos del bloque
        (while (and sub (= (cdr (assoc 0 (entget sub))) "ATTRIB"))
          (setq currentTag (strcase (cdr (assoc 2 (entget sub)))))
          
          ; Actualizar NUMERO (ej: 02)
          (if (= currentTag (strcase tagNum))
            (entmod (subst (cons 1 num) (assoc 1 (entget sub)) (entget sub)))
          )
          
          ; Actualizar CODIGO (ej: IIE-02)
          (if (= currentTag (strcase tagCod))
            (entmod (subst (cons 1 codFinal) (assoc 1 (entget sub)) (entget sub)))
          )
          
          (setq sub (entnext sub))
        )
        (entupd ent)
      )
    )
    (setq i (1+ i))
  )
  
  (command "REGENALL")
  (princ (strcat "\nÉxito: " (itoa total) " planos actualizados."))
  (princ)
)
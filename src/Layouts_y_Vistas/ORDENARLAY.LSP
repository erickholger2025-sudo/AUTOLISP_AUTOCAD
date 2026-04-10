(defun c:ORDENARLAY ( / acadObj doc layouts layList layName i layoutObj)
  (vl-load-com)
  (setq acadObj (vlax-get-acad-object)
        doc     (vla-get-activedocument acadObj)
        layouts (vla-get-layouts doc)
        layList nil
  )

  (princ "\nOrdenando layouts, por favor espere...")

  ;; 1. Recopilar nombres de los layouts (excluyendo 'Model')
  (vlax-for lay layouts
    (setq layName (vla-get-name lay))
    (if (/= (strcase layName) "MODEL")
      (setq layList (cons layName layList))
    )
  )

  ;; 2. Ordenar la lista alfabéticamente de forma ascendente
  (setq layList (vl-sort layList '<))

  ;; 3. Asignar el nuevo orden de pestañas (TabOrder empieza en 1)
  (setq i 1)
  (foreach layName layList
    (setq layoutObj (vla-item layouts layName))
    (vla-put-TabOrder layoutObj i)
    (setq i (1+ i))
  )

  ;; 4. Refrescar la vista
  (princ (strcat "\n¡Listo! Se ordenaron exitosamente " (itoa (length layList)) " layouts."))
  (princ)
)
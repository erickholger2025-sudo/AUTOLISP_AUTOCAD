(defun c:LIMPIARLAY ( / acadObj doc layouts actLay layName toDelete count)
  (vl-load-com)

  (princ "\n--- PURGADOR DE LAYOUTS - ERICK HOLGER PEREZ MESCCO ---")

  (setq acadObj (vlax-get-acad-object))
  (setq doc (vla-get-activedocument acadObj))
  (setq layouts (vla-get-layouts doc))
  (setq actLay (getvar "CTAB"))

  (setq toDelete nil)
  (setq count 0)

  ;; 1. Primero recopilamos sanamente cuáles vamos a aniquilar (para no romper la base de datos COM iterando)
  (vlax-for lay layouts
    (setq layName (vla-get-name lay))
    ;; Filtramos: Nunca se puede borrar la pestaña "Model" y salvamos la pestaña Actual donde estamos parados
    (if (and (/= layName "Model") (/= layName actLay))
      (setq toDelete (cons lay toDelete))
    )
  )

  ;; 2. Procedemos con la ejecución y purga
  (if toDelete
    (progn
      (foreach lay toDelete
        (vla-delete lay)
        (setq count (1+ count))
      )
    )
  )

  (princ "\n=============================================")
  (if (> count 0)
    (princ (strcat "\n¡DESTRUCCIÓN CONCLUIDA! Se aniquilaron " (itoa count) " Layouts no deseados."))
    (princ "\nNo había ningún Layout extra que eliminar. Estás solo en esta lámina.")
  )
  (princ "\n=============================================")
  (princ)
)

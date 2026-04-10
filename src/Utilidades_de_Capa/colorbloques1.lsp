(defun c:ColorBloquesTodo (/ ss color)
  (vl-load-com)
  
  ;; Función interna recursiva para procesar definiciones de bloques
  (defun procesar-definicion (nombre-bloque n-color / ent-name edata)
    (setq ent-name (tblobjname "BLOCK" nombre-bloque))
    (while (setq ent-name (entnext ent-name))
      (setq edata (entget ent-name))
      
      ;; 1. Cambiar el color de la entidad actual
      (if (assoc 62 edata)
        (setq edata (subst (cons 62 n-color) (assoc 62 edata) edata))
        (setq edata (append edata (list (cons 62 n-color))))
      )
      (entmod edata)
      
      ;; 2. Si la entidad es OTRO bloque, entrar en su definición (Recursividad)
      (if (= (cdr (assoc 0 edata)) "INSERT")
        (procesar-definicion (cdr (assoc 2 edata)) n-color)
      )
    )
  )

  ;; --- Cuerpo principal del comando ---
  (prompt "\nSelecciona bloques para cambiar color a TODO su contenido (incluyendo anidados):")
  (setq ss (ssget '((0 . "INSERT"))))
  
  (if ss
    (progn
      (initget 4)
      (setq color (getint "\nColor (1=Rojo, 2=Amarillo, 0=ByBlock, 256=ByLayer): "))
      
      (repeat (setq i (sslength ss))
        (setq ent (ssname ss (setq i (1- i))))
        (setq blkname (cdr (assoc 2 (entget ent))))
        (procesar-definicion blkname color)
      )
      
      (vla-regen (vla-get-activedocument (vlax-get-acad-object)) acAllViewports)
      (princ "\nProceso terminado. Se han modificado todos los niveles de anidación.")
    )
    (princ "\nNo se seleccionó nada.")
  )
  (princ)
)
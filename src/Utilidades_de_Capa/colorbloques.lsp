(defun c:ColorBloques (/ ss color blk blkname ent)
  (prompt "\nSelecciona los bloques cuya definición interna deseas cambiar:")
  (setq ss (ssget '((0 . "INSERT")))) ; Solo selecciona bloques
  (if ss
    (progn
      (setq color (getint "\nIngresa el número de color (por ejemplo 1=rojo, 2=amarillo, 3=verde, etc): "))
      (repeat (setq i (sslength ss))
        (setq ent (ssname ss (setq i (1- i))))
        (setq blkname (cdr (assoc 2 (entget ent)))) ; nombre del bloque
        (setq blk (tblobjname "BLOCK" blkname))
        (if blk
          (progn
            (setq e (entnext blk))
            (while e
              (setq ed (entget e))
              (if (assoc 62 ed)
                (setq ed (subst (cons 62 color) (assoc 62 ed) ed))
                (setq ed (append ed (list (cons 62 color))))
              )
              (entmod ed)
              (setq e (entnext e))
            )
            (entupd ent)
          )
        )
      )
      (princ "\nColor interno de los bloques modificado correctamente.")
    )
    (prompt "\nNo se seleccionaron bloques.")
  )
  (princ)
)

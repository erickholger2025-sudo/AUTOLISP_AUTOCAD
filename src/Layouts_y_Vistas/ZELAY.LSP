(defun c:ZELAY ( / currTab origCmd i)
  (vl-load-com)
  (setq currTab (getvar "CTAB"))
  (setq origCmd (getvar "cmdecho"))
  
  (setvar "cmdecho" 0)
  (setq i 0)
  
  (princ "\nAplicando Zoom Extents a los layouts...")
  
  ;; Recorre solo las pestañas de Layout (ignora el Model)
  (foreach lay (layoutlist) 
    (setvar "CTAB" lay)
    
    ;; Asegura estar en el espacio papel (fuera de cualquier viewport)
    (command "._PSPACE") 
    
    ;; Aplica Zoom Extents
    (command "._ZOOM" "_E")
    
    (setq i (1+ i))
  )
  
  ;; Restaura la pestaña en la que estabas originalmente
  (setvar "CTAB" currTab)
  (setvar "cmdecho" origCmd)
  
  (princ (strcat "\nListo. Zoom Extents aplicado a " (itoa i) " layouts."))
  (princ)
)
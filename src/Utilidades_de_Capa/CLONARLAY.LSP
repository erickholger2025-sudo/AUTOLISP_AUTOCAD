(defun c:CLONARLAY ( / fn f nom actual cmd_orig i layouts layout_exist actLayObj baseTabOrder newLayObj)
  (vl-load-com)
  
  (alert (strcat "Programa Clonador de Láminas en Bloque\n"
                 "Desarrollado por: ERICK HOLGER PEREZ MESCCO\n"
                 "Whatsapp :+51 922256007\n"
                 "Correo: erickholger2021\n"
                 "Versión 2026 - Ordenamiento Estricto"))
  (princ "\n--- CLONAR LAYOUTS MASIVO - ERICK HOLGER PEREZ MESCCO 2026 ---")

  (setq actual (getvar "CTAB"))
  
  ;; Validación: Asegurar que no estamos en el Model
  (if (= actual "Model")
    (progn 
      (alert "Por favor, ubícate en el Layout que deseas copiar (no en la pestaña Model).") 
      (exit)
    )
  )

  ;; Cuadro de diálogo para buscar el archivo TXT
  (setq fn (getfiled "Selecciona el archivo TXT con los nombres" "" "txt" 0))
  
  (if fn
    (progn
      (setq cmd_orig (getvar "cmdecho"))
      (setvar "cmdecho" 0)
      
      (setq f (open fn "r"))
      (setq i 0)
      (setq layouts (vla-get-layouts (vla-get-activedocument (vlax-get-acad-object))))
      
      ;; Obtener el TabOrder del layout actual que estamos clonando (índice base)
      (setq actLayObj (vla-item layouts actual))
      (setq baseTabOrder (vla-get-TabOrder actLayObj))

      (princ "\nProcesando copias, por favor espere...")

      ;; Bucle de lectura y copiado secuencial
      (while (setq nom (read-line f))
        (setq nom (vl-string-trim " \t\r\n" nom)) ; Limpiar espacios en blanco extra
        (if (/= nom "")
          (progn
            ;; Verificar si el nombre ya existe para evitar crasheos
            (setq layout_exist (vl-catch-all-apply 'vla-item (list layouts nom)))
            (if (vl-catch-all-error-p layout_exist)
              (progn
                ;; AutoCAD lo copia por defecto al final
                (command "._layout" "_copy" actual nom)
                
                ;; Reposicionar visualmente usando COM ActiveX (A la derecha estricta)
                (setq newLayObj (vla-item layouts nom))
                (vla-put-TabOrder newLayObj (+ baseTabOrder i 1))
                
                (setq i (1+ i))
              )
              (princ (strcat "\nOmitido: Ya existe un layout llamado -> " nom))
            )
          )
        )
      )
      
      (close f)
      (setvar "cmdecho" cmd_orig)
      (alert (strcat "Proceso Completado.\nSe crearon " (itoa i) " copias del layout [" actual "]."))
    )
    (princ "\nOperación cancelada. No se seleccionó ningún archivo.")
  )
  (princ)
)
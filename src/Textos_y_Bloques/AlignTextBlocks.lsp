;;--------------------=={ Align Text }==----------------------;;
;;  MODIFICADO: Agrupación Espacial Automática (Clustering)   ;;
;;------------------------------------------------------------;;

(defun c:at ( / *error* bpt enx inc ins master_lst sel vec rot hgt typ ent subent subenx local_spf spf radio_solape distancia_max parents-list clusters pt)

    (setq spf 1.5)             ;; Factor de espaciado (1.5 veces el alto del texto)
    (setq radio_solape 3.0)    ;; Radio de los círculos invisibles en metros
    (setq distancia_max (* radio_solape 2.0)) ;; Si están a menos de 6m, sus círculos se solapan / tocan

    (defun *error* ( msg )
        (LM:endundo (LM:acdoc))
        (if (not (wcmatch (strcase msg t) "*break,*cancel*,*exit*"))
            (princ (strcat "\nError: " msg))
        )
        (princ)
    )

    ;; Fase 1: Selección inicial compatible con bloques
    (if (setq sel (ssget "_:L" '((0 . "TEXT,MTEXT,ATTDEF,INSERT"))))
        (progn
            (setq inc (sslength sel)
                  parents-list nil)
            
            ;; Fase 2: Extracción de puntos base de elementos seleccionados (Padres)
            (repeat inc
                (setq ent (ssname sel (setq inc (1- inc)))
                      enx (entget ent)
                      typ (cdr (assoc 0 enx))
                )
                (if (= typ "INSERT")
                    (setq pt (cdr (assoc 10 enx)))
                    (setq pt (aligntext:gettextinsertion enx))
                )
                ;; Armamos una lista de padres: ( (entget . punto) ... )
                (setq parents-list (cons (cons enx pt) parents-list))
            )

            ;; Fase 3: Agrupación Espacial por Clústers (Radio de Intersección)
            (setq clusters (cluster-items parents-list distancia_max))
            
            ;; Empaquetado en 1 Undo general para toda la operación masiva
            (LM:startundo (LM:acdoc))

            ;; Fase 4: Extraer sub-entidades y alinear INDIVIDUALMENTE cada grupo
            (foreach cluster clusters
                (setq master_lst nil)
                
                (foreach parent cluster
                    (setq enx (car parent)
                          ent (cdr (assoc -1 enx))
                          typ (cdr (assoc 0 enx))
                    )
                    (if (= typ "INSERT")
                        (if (= 1 (cdr (assoc 66 enx))) ;; Bloque atributado
                            (progn
                                (setq subent (entnext ent))
                                ;; Extraer todos sus atributos
                                (while (and subent 
                                            (setq subenx (entget subent))
                                            (= "ATTRIB" (cdr (assoc 0 subenx)))
                                       )
                                    (if (zerop (logand 1 (cdr (assoc 70 subenx))))
                                        (setq master_lst (cons subenx master_lst))
                                    )
                                    (setq subent (entnext subent))
                                )
                            )
                        )
                        ;; Textos sueltos
                        (setq master_lst (cons enx master_lst)) 
                    )
                )

                ;; Fase 5: Aplicar espaciado si la sub-selección del grupo tiene + de 1 elemento
                (if (> (length master_lst) 1)
                    (progn
                        ;; Propiedades desde el elemento top
                        (setq enx (car master_lst))
                        (setq rot (if (setq r (cdr (assoc 50 enx))) r 0.0))
                        (setq hgt (if (setq h (cdr (assoc 40 enx))) h 1.0))
                        
                        (setq local_spf (polar '(0.0 0.0) (+ rot (/ pi 2.0)) (* hgt spf))
                              vec (trans local_spf (trans '(0.0 0.0 1.0) 1 0 t) 0)
                        )
                        
                        (setq ins nil)
                        (foreach itm master_lst
                            (setq ins (cons (caddr (trans (aligntext:gettextinsertion itm) (cdr (assoc -1 itm)) vec)) ins))
                        )
                        (setq ins (reverse ins))

                        ;; Ordenamiento desde mayor elevacion
                        (setq master_lst (mapcar '(lambda ( n ) (nth n master_lst)) (vl-sort-i ins '>))
                              bpt (aligntext:gettextinsertion (car master_lst))
                        )

                        (foreach itm (cdr master_lst)
                            (aligntext:puttextinsertion (setq bpt (mapcar '- bpt local_spf)) itm)
                        )
                    )
                )
            )

            (LM:endundo (LM:acdoc))
            (princ (strcat "\nCompletado! Se ordenaron y agruparon elementos en " (itoa (length clusters)) " columnas distintas."))
        )
    )
    (princ)
)

;; === FUNCIONES MATEMÁTICAS CLUSTERING EXCLUSIVAS MÚLTIPLES ===
(defun cluster-items ( items limit / clusters merged new-clusters cl1 found temp-clusters )
    (setq clusters (mapcar 'list items))
    (setq merged T)
    (while merged
        (setq merged nil)
        (setq new-clusters nil)
        (while clusters
            (setq cl1 (car clusters))
            (setq clusters (cdr clusters))
            (setq temp-clusters nil)
            (setq found nil)
            (foreach cl2 clusters
                (if (and (not found) (clusters-intersect-p cl1 cl2 limit))
                    (progn
                        (setq cl1 (append cl1 cl2))
                        (setq found T)
                        (setq merged T)
                    )
                    (setq temp-clusters (cons cl2 temp-clusters))
                )
            )
            (setq clusters temp-clusters)
            (setq new-clusters (cons cl1 new-clusters))
        )
        (setq clusters new-clusters)
    )
    clusters
)

(defun clusters-intersect-p ( cl1 cl2 limit / is-int pt1 )
    (setq is-int nil)
    (foreach itm1 cl1
        (if (not is-int)
            (progn
                (setq pt1 (cdr itm1))
                (foreach itm2 cl2
                    (if (and (not is-int) (<= (dist2d pt1 (cdr itm2)) limit))
                        (setq is-int T)
                    )
                )
            )
        )
    )
    is-int
)

(defun dist2d ( p1 p2 )
    (if (and p1 p2)
        (distance (list (car p1) (cadr p1) 0.0) (list (car p2) (cadr p2) 0.0))
        999999.0
    )
)

;; === FUNCIONES SOPORTE DXF LEE MAC ===
(defun aligntext:getdxfkey ( enx / typ alignV v1 v2 )
    (setq typ (cdr (assoc 0 enx)))
    (if (= typ "MTEXT")
        10
        (progn
            (setq alignV (if (or (= typ "ATTDEF") (= typ "ATTRIB")) 74 73))
            (setq v1 (cdr (assoc 72 enx))
                  v2 (cdr (assoc alignV enx))
            )
            (if (and (or (null v1) (zerop v1))
                     (or (null v2) (zerop v2)))
                10 11
            )
        )
    )
)

(defun aligntext:gettextinsertion ( enx )
    (cdr (assoc (aligntext:getdxfkey enx) enx))
)

(defun aligntext:puttextinsertion ( ins enx )
    (   (lambda ( key )
            (if (entmod (subst (cons key ins) (assoc key enx) enx))
                (entupd (cdr (assoc -1 enx)))
            )
        )
        (aligntext:getdxfkey enx)
    )
)

(defun LM:startundo ( doc )
    (LM:endundo doc)
    (vla-startundomark doc)
)

(defun LM:endundo ( doc )
    (while (= 8 (logand 8 (getvar 'undoctl)))
        (vla-endundomark doc)
    )
)

(defun LM:acdoc nil
    (eval (list 'defun 'LM:acdoc 'nil (vla-get-activedocument (vlax-get-acad-object))))
    (LM:acdoc)
)

(vl-load-com) (princ)

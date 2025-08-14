;; Data structure and type def for task
;; Custom list data type defined using custom data structures

(: List (-> $a Type))
(: Nil (List $a))
(: Cons (-> $a (List $a) (List $a)))

;; a data table defined as list of rows 
(: ITable (-> $a Type))
(: mkITable (-> (List (List $a)) (List Symbol) (ITable $a)))

;; an example table bind to the name ttable is below the first part if the lis of rows containing the actual data
;; the second is list of symbols representing the column labels
;; interns are highly encourage to explore the possibility of using a table defined as list of columns for the task
! (bind! ttable (mkITable  

            (Cons (Cons True (Cons False (Cons False (Cons True (Cons True Nil)))))
            (Cons (Cons True (Cons False (Cons False (Cons True (Cons True Nil)))))
            (Cons (Cons False (Cons True (Cons False (Cons True (Cons False Nil)))))
            (Cons (Cons False (Cons False (Cons False (Cons True (Cons False Nil))))) Nil))))

            (Cons A (Cons B (Cons C (Cons D (Cons Output Nil)))))))


; (= (length Nil) 0)
; (= (length (Cons $x $xs))
;     (+ 1 (length $xs)))

(= (length $list)
    (unify $list Nil 0 
        (unify $list (Cons $x $xs)
            (+ 1 (length $xs)) (Error $list UnrecognizedFormat))))    
; ; !(get-tye Nil)

;; a possible way to deconstruct the above sample table
! (let (mkITable $dataRowa $labels) ttable $labels) ;; results (Cons A (Cons B (Cons C (Cons D (Cons Output Nil))))) the labels

;; Feature selection by mutual information

;; sample functions to work with list type defined as above
(: getLabel (-> (List $a) (List $a)))
(= (getLabel (Cons $x $xs))
    (unify $xs (Cons $y Nil)
        (Cons $x Nil)
        (chain (getLabel $xs) $rest
        (Cons $x $rest))))

(: getIndex (-> $a (List $a) Number))
(= (getIndex $item Nil) (Error Nil EmptyList))        
(= (getIndex $item (Cons $x $xs))
    (if (== $item $x)
        0
        (+ 1 (getIndex $item $xs))))
        
! (getIndex A (Cons A (Cons B (Cons C (Cons D (Cons Output Nil))))))     ;; 0   
! (getIndex B (Cons A (Cons B (Cons C (Cons D (Cons Output Nil))))))     ;; 1   
! (getIndex C (Cons A (Cons B (Cons C (Cons D (Cons Output Nil))))))     ;; 2  
! (getLabel (Cons A (Cons B (Cons C (Cons D (Cons Output Nil))))))       ;; (Cons A (Cons B (Cons C (Cons D Nil))))
! (getLabel (Cons A (Cons B (Cons C (Cons Output Nil)))))                ;; (Cons A (Cons B (Cons C Nil)))
! (getLabel (Cons A (Cons B (Cons Output Nil))))                         ;; (Cons A (Cons B Nil))

;; taks description -- to implement computation of mutual information between input and target features
;; bonuses -- implement the table as list of colums
;;         -- full implementation of feature selection based on mutual information values, based on table implemented as list of columns, i.e. an implementation of a full feature selection algo resulting in set of relevant features

;; Question?????         contact me at 
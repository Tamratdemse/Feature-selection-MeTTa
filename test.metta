!(import! &self joint_calculator)

;; Data structure and type definitions
(: List (-> $a Type))
(: Nil (List $a))
(: Cons (-> $a (List $a) (List $a)))

;; Table definition
(: ITable (-> $a Type))
(: mkITable (-> (List (List $a)) (List Symbol) (ITable $a)))

;; Example table
! (bind! ttable (mkITable 
    (Cons 
      (Cons True (Cons False (Cons False (Cons True (Cons True Nil)))))
      (Cons 
        (Cons True (Cons False (Cons False (Cons True (Cons True Nil)))))
        (Cons 
          (Cons False (Cons True (Cons False (Cons True (Cons False Nil)))))
          (Cons 
            (Cons False (Cons False (Cons False (Cons True (Cons False Nil)))))
            Nil))))
    (Cons A (Cons B (Cons C (Cons D (Cons Output Nil)))))))

;; Helper functions
(: car (-> (List $a) $a))
(= (car (Cons $x $xs)) $x)

(: cdr (-> (List $a) (List $a)))
(= (cdr (Cons $x $xs)) $xs)

;; Check if all sublists are empty
(: all-nil? (-> (List (List $a)) Bool))
(= (all-nil? Nil) True)
(= (all-nil? (Cons Nil $rest)) (all-nil? $rest))
(= (all-nil? (Cons (Cons $x $xs) $rest)) False)

;; Get heads of sublists
(: get-heads (-> (List (List $a)) (List $a)))
(= (get-heads Nil) Nil)
(= (get-heads (Cons (Cons $x $xs) $rest)) 
   (Cons $x (get-heads $rest)))

;; Get tails of sublists
(: get-tails (-> (List (List $a)) (List (List $a)) ))
(= (get-tails Nil) Nil)
(= (get-tails (Cons (Cons $x $xs) $rest)) 
   (Cons $xs (get-tails $rest)))

;; Transpose function
(: transpose (-> (List (List $a)) (List (List $a))))
(= (transpose $matrix)
   (if (all-nil? $matrix)
       Nil
       (Cons (get-heads $matrix) 
             (transpose (get-tails $matrix)))))

;; Accessor for rows from ITable
(: get-rows (-> (ITable $a) (List (List $a))))
(= (get-rows (mkITable $rows $labels)) $rows)


;; Accessor for labels from ITable
(: get-labels (-> (ITable $a) (List Symbol)))
(= (get-labels (mkITable $rows $labels)) $labels)

;; Count true values
(: count-true (-> (List Bool) Number))
(= (count-true Nil) 0)
(= (count-true (Cons True $rest)) (+ 1 (count-true $rest)))
(= (count-true (Cons False $rest)) (count-true $rest))

;; Get length of list
(: length (-> (List $a) Number))
(= (length Nil) 0)
(= (length (Cons $x $xs)) (+ 1.0 (length $xs)))

;; Combine label with counts
(: label+counts (-> Symbol (List Bool) (List $a)))
(= (label+counts $label $row)
   (let* (($true-count (count-true $row))
          ($false-count (- (length $row) $true-count)))
     (Cons $label (Cons $true-count (Cons $false-count Nil)))))

;; Combine label with ratios
(: label+ratios (-> Symbol (List Bool) (List $a)))
(= (label+ratios $label $row)
   (let* (($len (length $row))
          ($true-count (count-true $row))
          ($false-count (- $len $true-count))
          ;; ensure floating-point division
          ($true-ratio (/ (* 1.0 $true-count) $len))
          ($false-ratio (/ (* 1.0 $false-count) $len)))
     (Cons $label (Cons $true-ratio (Cons $false-ratio Nil)))))


;; Map function
(: map (-> (-> $b $c $d) (List $b) (List $c) (List $d)))
(= (map $f Nil Nil) Nil)
(= (map $f (Cons $x $xs) (Cons $y $ys)) 
   (Cons ($f $x $y) (map $f $xs $ys)))

;; Main processing functions
(: process-table-counts (-> (ITable Bool) (List (List $a))))
(= (process-table-counts $table)
   (let* (($labels (get-labels $table))
          ($data (get-rows $table))
          ($transposed (transpose $data)))
     (map label+counts $labels $transposed)))

(: process-table-ratios (-> (ITable Bool) (List (List $a))))
(= (process-table-ratios $table)
   (let* (($labels (get-labels $table))
          ($data (get-rows $table))
          ($transposed (transpose $data)))
     (map label+ratios $labels $transposed)))

;;;  for transposing only the blow implememntation
(: process-table (-> (ITable $a) (List (List $a))))
(= (process-table $table)
   (let* (($labels (get-labels $table))
          ($data (get-rows $table))
          ($transposed (transpose $data)))
     (map row $labels $transposed)))


;; -------- Get last element using car/cdr --------
(: last-car-cdr (-> (List $a) $a))
(= (last-car-cdr (Cons $x Nil)) $x)             
(= (last-car-cdr (Cons $x $xs)) 
   (if (== (cdr $xs) Nil) 
       (car $xs)                                 
       (last-car-cdr $xs)))                     



;; Example run: get the last row

;; Example runs
(process-table-counts ttable)
(process-table-ratios ttable)
(process-table ttable)
(last-car-cdr  (process-table ttable))


!(feature-joint-counts (Cons (row A (Cons True (Cons True (Cons False (Cons False Nil))))) (Cons (row B (Cons False (Cons False (Cons True (Cons False Nil))))) (Cons (row C (Cons False (Cons False (Cons False (Cons False Nil))))) (Cons (row D (Cons True (Cons True (Cons True (Cons True Nil))))) (Cons (row Output (Cons True (Cons True (Cons False (Cons False Nil))))) Nil))))) (row Output (Cons True (Cons True (Cons False (Cons False Nil))))))


;; -------- List basics --------
(: List (-> $a Type))
(: Nil (List $a))
(: Cons (-> $a (List $a) (List $a)))

;; -------- Repeat helper --------
(: repeat (-> $x Number (List $a)))
(= (repeat $x 0) Nil)
(= (repeat $x $n)
   (if (> $n 0)
       (Cons $x (repeat $x (- $n 1)))
       Nil))

;; -------- List accessors --------
(: car (-> (List $a) $a))
(= (car (Cons $x $xs)) $x)

(: cdr (-> (List $a) (List $a)))
(= (cdr (Cons $x $xs)) $xs)

(: length (-> (List $a) Number))
(= (length Nil) 0.0)
(= (length (Cons $x $xs)) (+ 1.0 (length $xs)))

(: init (-> (List $a) (List $a)))  ;; drop last element
(= (init Nil) Nil)
(= (init (Cons $x Nil)) Nil)
(= (init (Cons $x (Cons $y $ys))) (Cons $x (init (Cons $y $ys))))

;; -------- Normalize a list of numbers by total --------
(: normalize (-> (List Number) Number (List Number)))
(= (normalize Nil $total) Nil)
(= (normalize (Cons $x $xs) $total)
   (Cons (/ $x $total) (normalize $xs $total)))

;; -------- Example Data --------
!(bind! rows-with-output
  (Cons (row A (Cons True (Cons True (Cons False (Cons False Nil)))))
    (Cons (row B (Cons False (Cons False (Cons True (Cons False Nil)))))
      (Cons (row C (Cons False (Cons False (Cons False (Cons False Nil)))))
        (Cons (row D (Cons True (Cons True (Cons True (Cons True Nil)))))
          (Cons (row Output (Cons True (Cons True (Cons False (Cons False Nil))))) Nil))))))

!(bind! output-only
  (row Output (Cons True (Cons True (Cons False (Cons False Nil))))))

;; -------- Row Accessors --------
(: row-label (-> $r Symbol))
(= (row-label (row $label $vals)) $label)

(: row-values (-> $r (List Bool)))
(= (row-values (row $label $vals)) $vals )

;; -------- Count joint: returns [TT TF FT FF] --------
(: count-joint (-> (List Bool) (List Bool) (List Number)))
(= (count-joint Nil Nil) (Cons 0.0 (Cons 0.0 (Cons 0.0 (Cons 0.0 Nil)))))
(= (count-joint (Cons $f $fs) (Cons $o $os))
   (let* (($rest (count-joint $fs $os))
          ($tt (car $rest))
          ($tf (car (cdr $rest)))
          ($ft (car (cdr (cdr $rest))))
          ($ff (car (cdr (cdr (cdr $rest))))))
     (if $f
         (if $o
             (Cons (+ 1.0 $tt) (Cons $tf (Cons $ft (Cons $ff Nil))))
             (Cons $tt (Cons (+ 1.0 $tf) (Cons $ft (Cons $ff Nil)))))
         (if $o
             (Cons $tt (Cons $tf (Cons (+ 1.0 $ft) (Cons $ff Nil))))
             (Cons $tt (Cons $tf (Cons $ft (Cons (+ 1.0 $ff) Nil))))))))

;; -------- Map over two lists --------
(: map2 (-> (-> $a $b $c) (List $a) (List $b) (List $c)))
(= (map2 $f Nil Nil) Nil)
(= (map2 $f (Cons $x $xs) (Cons $y $ys))
   (Cons ($f $x $y) (map2 $f $xs $ys)))

;; -------- Make one result item (normalized counts) --------
(: make-joint (-> $row (List Bool) (List $row)))
(= (make-joint $row $outvals)
   (row (row-label $row)
        (normalize (count-joint (row-values $row) $outvals)
                   (length (row-values $row)))))

;; -------- Main function --------
(: feature-joint-counts (-> (List $row) $row (List $row)))
(= (feature-joint-counts $rows $output)
   (let* (($features (init $rows))
          ($outvals (row-values $output)))
     (map2 make-joint $features (repeat $outvals (length $features)))))


;; -------- Run --------


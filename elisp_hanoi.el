(defun hanoi (source target mid layers)
  (if (= layers 1)
      (princ (format "move %s to %s.\n" source target))
    (progn
      (hanoi source mid target (- layers 1))
      (princ (format "move %s to %s.\n" source target))
      (hanoi mid target source (- layers 1))))
  nil)
(hanoi "A" "C" "B" 5)

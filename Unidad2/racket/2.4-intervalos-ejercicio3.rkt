#lang racket
;; 2.4-intervalos, ejercicio 3
(provide primeros-n-pares)

(define (primeros-n-pares n) (for/list ([i (in-naturals)] [j (in-range n)]) (* 2 i)))

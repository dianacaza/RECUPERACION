#lang racket
;; 2.1-introduccion, ejercicio 3
(provide aplicar-n-veces)

(define (aplicar-n-veces n f x)
  (if (<= n 0) x (aplicar-n-veces (- n 1) f (f x))))

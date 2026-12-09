#lang racket
;; 2.3-funciones, ejercicio 3
(provide aplicar-si-cumple)

(define (aplicar-si-cumple pred f x) (if (pred x) (f x) x))

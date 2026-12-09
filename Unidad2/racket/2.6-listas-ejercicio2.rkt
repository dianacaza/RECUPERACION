#lang racket
;; 2.6-listas, ejercicio 2
(provide solo-pares)

(define (solo-pares lst) (filter even? lst))

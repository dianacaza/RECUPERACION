#lang racket
;; 2.3-funciones, ejercicio 2
(provide componer)

(define (componer f g) (lambda (x) (f (g x))))

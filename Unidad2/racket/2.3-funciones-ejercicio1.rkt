#lang racket
;; 2.3-funciones, ejercicio 1
(provide sumar-n)

(define (sumar-n n) (lambda (x) (+ n x)))

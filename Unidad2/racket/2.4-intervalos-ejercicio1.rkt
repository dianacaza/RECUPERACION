#lang racket
;; 2.4-intervalos, ejercicio 1
(provide suma-rango)

(define (suma-rango a b) (foldl + 0 (range a (+ b 1))))

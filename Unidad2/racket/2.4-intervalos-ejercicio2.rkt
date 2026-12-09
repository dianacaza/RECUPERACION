#lang racket
;; 2.4-intervalos, ejercicio 2
(provide multiplos-de)

(define (multiplos-de n limite) (if (<= n 0) '() (range n (+ limite 1) n)))

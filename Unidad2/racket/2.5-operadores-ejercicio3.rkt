#lang racket
;; 2.5-operadores, ejercicio 3
(provide entre)

(define (entre x lo hi) (and (>= x lo) (<= x hi)))

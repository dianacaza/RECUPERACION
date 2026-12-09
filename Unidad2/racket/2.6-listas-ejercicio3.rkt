#lang racket
;; 2.6-listas, ejercicio 3
(provide suma-con-foldr)

(define (suma-con-foldr lst) (foldr + 0 lst))

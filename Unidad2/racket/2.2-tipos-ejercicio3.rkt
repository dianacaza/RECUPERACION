#lang racket
;; 2.2-tipos, ejercicio 3
(provide mayor-area)

(require "2.2-tipos-ejercicio2.rkt")
(define (mayor-area a b) (if (>= (area a) (area b)) a b))

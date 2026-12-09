#lang racket
;; 2.2-tipos, ejercicio 1
(provide (struct-out punto) distancia-origen)

(struct punto (x y) #:transparent)
(define (distancia-origen p) (sqrt (+ (sqr (punto-x p)) (sqr (punto-y p)))))

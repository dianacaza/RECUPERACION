#lang racket
;; 2.6-listas, ejercicio 1
(provide duplicar-todos)

(define (duplicar-todos lst) (map (lambda (x) (* 2 x)) lst))

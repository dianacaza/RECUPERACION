#lang racket
;; 2.5-operadores, ejercicio 2
(provide ^^)

(define (^^ base exponente)
  (cond [(< exponente 0) (error "Exponente negativo")] [(zero? exponente) 1] [else (* base (^^ base (- exponente 1)))]))

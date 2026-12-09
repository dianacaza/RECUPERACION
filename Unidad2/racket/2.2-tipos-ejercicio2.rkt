#lang racket
;; 2.2-tipos, ejercicio 2
(provide (struct-out circulo) (struct-out rectangulo) area)

(struct circulo (radio) #:transparent)
(struct rectangulo (base altura) #:transparent)
(define (area forma)
  (match forma [(circulo r) (* pi r r)] [(rectangulo b h) (* b h)]))

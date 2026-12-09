#lang racket
;; 2.8-perezosa, ejercicio 3
(provide primer-mayor-que naturales-desde)

(require racket/stream)
(define (naturales-desde n) (stream-cons n (naturales-desde (+ n 1))))
(define (primer-mayor-que umbral s)
  (cond [(stream-empty? s) (error "No hay elemento mayor")]
        [(> (stream-first s) umbral) (stream-first s)]
        [else (primer-mayor-que umbral (stream-rest s))]))

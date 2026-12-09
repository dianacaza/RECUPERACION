#lang racket
;; 2.8-perezosa, ejercicio 2
(provide primeros-n-primos)

(require racket/stream)
(define (naturales n) (stream-cons n (naturales (+ n 1))))
(define (criba s)
  (define p (stream-first s))
  (stream-cons p (criba (stream-filter (lambda (x) (not (zero? (modulo x p)))) (stream-rest s)))))
(define (primeros-n-primos n) (stream->list (stream-take (criba (naturales 2)) n)))

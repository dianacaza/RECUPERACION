#lang racket
;; 2.8-perezosa, ejercicio 1
(provide primeros-n-fibonacci)

(require racket/stream)
(define (fibs a b) (stream-cons a (fibs b (+ a b))))
(define (primeros-n-fibonacci n) (stream->list (stream-take (fibs 0 1) n)))

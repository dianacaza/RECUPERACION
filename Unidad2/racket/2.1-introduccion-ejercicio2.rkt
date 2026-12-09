#lang racket
;; 2.1-introduccion, ejercicio 2
(provide agregar-al-final)

(define (agregar-al-final lst elemento)
  (if (null? lst) (list elemento) (cons (car lst) (agregar-al-final (cdr lst) elemento))))

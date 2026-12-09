#lang racket
;; 2.7-arboles, ejercicio 1
(provide (struct-out nodo) insertar altura)

(struct nodo (valor izq der) #:transparent)
(define (insertar arbol valor)
  (cond [(null? arbol) (nodo valor '() '())]
        [(< valor (nodo-valor arbol)) (nodo (nodo-valor arbol) (insertar (nodo-izq arbol) valor) (nodo-der arbol))]
        [else (nodo (nodo-valor arbol) (nodo-izq arbol) (insertar (nodo-der arbol) valor))]))
(define (altura arbol) (if (null? arbol) 0 (+ 1 (max (altura (nodo-izq arbol)) (altura (nodo-der arbol))))))

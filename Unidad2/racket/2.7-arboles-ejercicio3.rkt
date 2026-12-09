#lang racket
;; 2.7-arboles, ejercicio 3
(provide (struct-out nodo) insertar nivel-de)

(struct nodo (valor izq der) #:transparent)
(define (insertar arbol valor)
  (cond [(null? arbol) (nodo valor '() '())]
        [(< valor (nodo-valor arbol)) (nodo (nodo-valor arbol) (insertar (nodo-izq arbol) valor) (nodo-der arbol))]
        [else (nodo (nodo-valor arbol) (nodo-izq arbol) (insertar (nodo-der arbol) valor))]))
(define (nivel-de arbol valor)
  (let buscar ([a arbol] [nivel 0])
    (cond [(null? a) -1] [(= valor (nodo-valor a)) nivel]
          [(< valor (nodo-valor a)) (buscar (nodo-izq a) (+ nivel 1))]
          [else (buscar (nodo-der a) (+ nivel 1))])))

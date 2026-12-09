#lang racket
;; 2.7-arboles, ejercicio 2
(provide (struct-out nodo) insertar contar-nodos)

(struct nodo (valor izq der) #:transparent)
(define (insertar arbol valor)
  (cond [(null? arbol) (nodo valor '() '())]
        [(< valor (nodo-valor arbol)) (nodo (nodo-valor arbol) (insertar (nodo-izq arbol) valor) (nodo-der arbol))]
        [else (nodo (nodo-valor arbol) (nodo-izq arbol) (insertar (nodo-der arbol) valor))]))
(define (contar-nodos arbol) (if (null? arbol) 0 (+ 1 (contar-nodos (nodo-izq arbol)) (contar-nodos (nodo-der arbol)))))

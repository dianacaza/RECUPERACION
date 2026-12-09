-- 2.7-arboles, ejercicio 3
module Ejercicio3 (Arbol (..), insertar, nivelDe) where

data Arbol a = Hoja | Nodo (Arbol a) a (Arbol a) deriving (Show)
insertar :: Ord a => Arbol a -> a -> Arbol a
insertar Hoja valor = Nodo Hoja valor Hoja
insertar (Nodo izq v der) valor
  | valor < v = Nodo (insertar izq valor) v der
  | otherwise = Nodo izq v (insertar der valor)
nivelDe :: Ord a => Arbol a -> a -> Int
nivelDe arbol valor = buscar arbol 0
  where
    buscar Hoja _ = -1
    buscar (Nodo izq v der) nivel
      | valor == v = nivel
      | valor < v = buscar izq (nivel+1)
      | otherwise = buscar der (nivel+1)

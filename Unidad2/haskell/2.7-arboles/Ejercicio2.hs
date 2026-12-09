-- 2.7-arboles, ejercicio 2
module Ejercicio2 (Arbol (..), insertar, contarNodos) where

data Arbol a = Hoja | Nodo (Arbol a) a (Arbol a) deriving (Show)
insertar :: Ord a => Arbol a -> a -> Arbol a
insertar Hoja valor = Nodo Hoja valor Hoja
insertar (Nodo izq v der) valor
  | valor < v = Nodo (insertar izq valor) v der
  | otherwise = Nodo izq v (insertar der valor)
contarNodos :: Arbol a -> Int
contarNodos Hoja = 0
contarNodos (Nodo izq _ der) = 1 + contarNodos izq + contarNodos der

-- 2.7-arboles, ejercicio 1
module Ejercicio1 (Arbol (..), insertar, altura) where

data Arbol a = Hoja | Nodo (Arbol a) a (Arbol a) deriving (Show)
insertar :: Ord a => Arbol a -> a -> Arbol a
insertar Hoja valor = Nodo Hoja valor Hoja
insertar (Nodo izq v der) valor
  | valor < v = Nodo (insertar izq valor) v der
  | otherwise = Nodo izq v (insertar der valor)
altura :: Arbol a -> Int
altura Hoja = 0
altura (Nodo izq _ der) = 1 + max (altura izq) (altura der)

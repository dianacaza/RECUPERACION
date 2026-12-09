-- 2.8-perezosa, ejercicio 3
module Ejercicio3 (primerMayorQue) where

primerMayorQue :: Int -> [Int] -> Int
primerMayorQue umbral (x:xs)
  | x > umbral = x
  | otherwise = primerMayorQue umbral xs
primerMayorQue _ [] = error "No hay elemento mayor"

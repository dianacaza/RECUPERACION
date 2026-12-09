-- 2.4-intervalos, ejercicio 2
module Ejercicio2 (multiplosDe) where

multiplosDe :: Int -> Int -> [Int]
multiplosDe n limite
  | n <= 0 = []
  | otherwise = [n,2*n..limite]

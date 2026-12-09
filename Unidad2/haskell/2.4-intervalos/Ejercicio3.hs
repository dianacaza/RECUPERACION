-- 2.4-intervalos, ejercicio 3
module Ejercicio3 (primerosNPares) where

primerosNPares :: Int -> [Int]
primerosNPares n = take n [0,2..]

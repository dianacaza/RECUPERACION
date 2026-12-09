-- 2.8-perezosa, ejercicio 1
module Ejercicio1 (primerosNFibonacci) where

primerosNFibonacci :: Int -> [Integer]
primerosNFibonacci n = take n fibs
  where fibs = 0 : 1 : zipWith (+) fibs (tail fibs)

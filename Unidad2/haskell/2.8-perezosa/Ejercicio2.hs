-- 2.8-perezosa, ejercicio 2
module Ejercicio2 (primerosNPrimos) where

primerosNPrimos :: Int -> [Int]
primerosNPrimos n = take n (criba [2..])
  where
    criba (p:xs) = p : criba (filter (\x -> x `mod` p /= 0) xs)
    criba [] = []

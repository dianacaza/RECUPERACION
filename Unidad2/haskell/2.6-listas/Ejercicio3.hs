-- 2.6-listas, ejercicio 3
module Ejercicio3 (sumaConFoldr) where

sumaConFoldr :: [Int] -> Int
sumaConFoldr = foldr (+) 0

-- 2.5-operadores, ejercicio 3
module Ejercicio3 (entre) where

entre :: Int -> Int -> Int -> Bool
entre x lo hi = x >= lo && x <= hi

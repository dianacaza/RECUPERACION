-- 2.1-introduccion, ejercicio 2
module Ejercicio2 (agregarAlFinal) where

agregarAlFinal :: [Int] -> Int -> [Int]
agregarAlFinal [] e = [e]
agregarAlFinal (x:xs) e = x : agregarAlFinal xs e

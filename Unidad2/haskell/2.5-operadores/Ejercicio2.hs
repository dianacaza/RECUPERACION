-- 2.5-operadores, ejercicio 2
module Ejercicio2 ((^^^)) where

infixr 8 ^^^
(^^^) :: Int -> Int -> Int
base ^^^ exponente
  | exponente < 0 = error "Exponente negativo"
  | exponente == 0 = 1
  | otherwise = base * (base ^^^ (exponente-1))

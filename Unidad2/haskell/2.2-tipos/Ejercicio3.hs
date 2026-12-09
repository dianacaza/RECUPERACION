-- 2.2-tipos, ejercicio 3
module Ejercicio3 (mayorArea) where

import Ejercicio2 (Forma (..), area)
mayorArea :: Forma -> Forma -> Forma
mayorArea a b
  | area a >= area b = a
  | otherwise = b

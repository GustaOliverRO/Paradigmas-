module Ex where

compLista :: [a] -> Int
compLista [] = 0
compLista (_:t) = 1 + compLista t

cuboLista :: [Int] -> [Int]
cuboLista [] = []
cuboLista (h:t) = [(h*h*h)] ++ cuboLista t

verString :: [Char] -> Char -> Bool
verString [] _ = False
verString (h:t) x
 | h == x = True
 | otherwise = verString t x

divLista :: Int -> [Int]
divLista n = [x | x <- [2 .. n-1], mod n x == 0]

verPrimo :: Int -> Bool
verPrimo n
 | lista == [] = True
 | otherwise = False
 where
  lista = divLista n

analParidade :: [Int] -> (Int,Int)
analParidade [] = (0,0)
analParidade (h:t)
 | mod h 2 == 0 = (pares + 1, impares)
 | otherwise = (pares, impares + 1)
 where
  (pares,impares) = analParidade t

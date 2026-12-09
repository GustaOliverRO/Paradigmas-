module Ex where

mediaNota :: Float -> Float -> Float -> String
mediaNota n1 n2 n3 
 | (media >= 7) = "Aprovado"
 | otherwise = "Reprovado"
 where
  soma = n1 + n2 + n3
  media = soma/3


fatN :: Int -> Int
fatN 0 = 1
fatN n = n * fatN (n-1)

potN :: Float -> Int -> Float
potN x 0 = 1.0
potN x n = x * potN x (n-1)

potNG :: Float -> Int -> Float
potNG x n
 | n == 0 = 1
 | otherwise = x * potNG x (n-1)


somaT :: Int -> Int
somaT 0 = 0
somaT n = n + somaT (n-1)

somaTG :: Int -> Int
somaTG n
 | n == 0 = 0
 | otherwise = n + somaTG (n-1)


fibN :: Int -> Int
fibN 0 = 0
fibN 1 = 1
fibN n = fibN (n-1) + fibN (n-2)

fibNG :: Int -> Int 
fibNG n
 | n == 0 = 0
 | n == 1 = 1
 | otherwise = fibNG (n-1) + fibNG (n-2)

multN :: Int -> Int -> Int
multN a 1 = a
multN a b = a + multN a (b-1)

multNG :: Int -> Int -> Int
multNG a b
 | b == 1 = a
 | otherwise = a + multNG a (b-1)



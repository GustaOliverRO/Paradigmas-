module Resolucao where

{- Lista 1 (Original) -}

-- Questão 1
classificaNotas :: [Float] -> [String]
classificaNotas [] = []
classificaNotas (h:t)
 | h >= 7.0 = "Aprovado" : classificaNotas t
 | (h >= 4.0 && h < 7.0) = "Final" : classificaNotas t
 | otherwise = "Reprovado" : classificaNotas t

-- Questão 2
-- Sem ideia de Resolução
somaParesPosicoes :: [Int] -> Int
soma

-- Questão 3
divisoresComuns :: Int -> Int -> [Int]
divisoresComuns a b = [x|x<-[1..maior], (mod x a == 0) && (mod x b == 0)]
 where
  maior = if (a>=b)
           then a 
           else b

-- Questão 4
-- (nome, precoUnitario, quantidadeEstoque)
type Produto = (String, Double, Int)
ret1 :: Produto -> String
ret1 (x,_,_) = x

ret2 :: Produto -> Double
ret2 (_,y,_) = y

ret3 :: Produto -> Int
ret3 (_,_,z) = z

valorTotalDisponivel :: [Produto] -> Double
valorTotalDisponivel [] = 0.0
valorTotalDisponivel (h:t)
 | ret3 h > 5 = acumuladoAtual + valorTotalDisponivel t
 | otherwise = valorTotalDisponivel t
 where
  parcela1 = ret2 h
  parcela2 = ret3 h
  acumuladoAtual = parcela1 * parcela2

-- Questão 5
-- Sem ideia de Resolução, não sei manipular está estrutura de dados em linguaguem funcional

-- Questão 6
-- Sem ideia de Resolução, não entendi como seria o estilo 'point-free'


module ResolucaoNovo where

-- Questao 1
conceito :: Float -> String
conceito nota 
 | testeInv = "Invalida"
 | testeA = "A"
 | testeB = "B"
 | testeC = "C"
 | testeD = "D"
 where
  testeInv = (nota > 10 || nota < 0.0)
  testeA = (10.0 >= nota && nota >= 9.0)
  testeB = (9.0 > nota && nota >= 7.0)
  testeC = (7.0 > nota && nota >= 5.0)
  testeD = (5.0 > nota)

-- Questao 2
multiplicar :: Int -> Int -> Int
multiplicar _ 0 = 0
multiplicar a b = a + multiplicar a (b-1)

-- Questao 3
contarMaiores :: [Int] -> Int ->Int
contarMaiores [] _ = 0
contarMaiores (h:t) k
 |h > k = 1 + contarMaiores t k
 |otherwise = contarMaiores t k

-- Questao 4
type Produto = (String, Double)
type Catalogo = [Produto]
produtosBaratos :: Catalogo -> Double -> [String]
produtosBaratos cat limite = [x|(x,y)<-cat, y <= limite]

-- Questao 5
status :: (String,Int) -> String
status (nome,nota)
 | nota>=60 = nome ++ " - Aprovado"
 | otherwise = nome ++ " - Reprovado"

-- Questao 6
(a) 
quadrado :: Int -> Int
quadrado x = x * x

quadradosPares :: [Int] -> [Int]
quadradoPares [] = []
quadradoPares (h:t)
 | even h = quadrado h : quadradoPares t
 | otherwise = quadradoPares t

(b)
nomesCurtos :: [String] -> [String]
nomesCurtos [] = []
nomesCurtos (h:t)
 | length h < 5 = h : nomesCurtos t
 | otherwise = nomesCurtos t







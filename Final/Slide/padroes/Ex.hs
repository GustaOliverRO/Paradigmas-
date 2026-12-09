module Ex where

type Tupla2 = (Int,Int)

func :: (Int,Tupla2) -> Int
func (1,(x,y)) = x + y
func (2,(x,y)) = x - y
func (_,_) = 0

1.
a) f a + b, é uma chamada de função e o soma-se a este o valor de b e f (a + b), atribui ao argumento da função f o resultado da soma.
b) Char, String/[Char], Int, Bool, (Char,Int), [a] -> a;
c) 

2

module CalculosBasicos where
a)
salarioFinal :: Float -> Float
salarioFinal base = final
 where
  desconto = base * 0.07
  grati = base 0.05
  final = base + grati + desconto
b)
mediaPond :: Float -> Float -> Float -> Float -> Float -> Float -> Float
mediaPond n1 n2 n3 p1 p2 p3 = media
 where
  soma1 = n1 * p1
  soma2 = n2 * p2
  soma3 = n3 * p3
  soma = soma1 + soma2 + soma3
  peso = p1 + p2 + p3
  media = soma/peso
c) Não precisa
d)
ehImparMod :: Int -> Bool
ehImparMod n
 | mod n 2 == 0 = True
 | otherwise = False

ehImparEven :: Int -> Bool
ehImparEven n
 | even n == True = True
 | otherwise = False
 
4
a)ja fiz
b)ja fiz
c)ja fiz
d)ja fiz
e)
quantDigitos :: Int -> Int
quantDigitos 0 = 0
quantDigitos n = 1 + quantDigitos(div n 10)

somaDigitos :: Int -> Int
somaDigitos 0 = 0
somaDigitos n = mod n 10 + somaDigitos(div n 10) 


5)
num 1 = 1.0
num 2 = 2.0
num 3 = 3.0
num 4 = 4.0
num 5 = 5.0
num _ = 0.0

somaBase :: Int -> Float
somaBase 0 = 0
somaBase n = num n + somaBase (n-1)
 
 -> a do formIntegral não sei
 
6)
a) já fiz
b)
remPar :: [Int] -> [Int]
remPar [] = []
remPar (h:t)
 | mod h 2 == 0 = remPar t
 | otherwise = h : remPar t

c)
invList :: Float -> Float
invList [] = []
invList (h:t) = invList t ++ [h]

d)
manipStrings [String] -> [String]
manipStrings [] = []
manipStrings (h:t)
 | head h == 'A' = h : manipStrings t
 | otherwise = manipStrings t

e) já fiz, tratar a String como lista de Char e ir verificando cada Char com o caracter pedido

7)
a)
[x*3|x<-[0..5]]
[[x]|x<-[1..5]]
[x*n|x<-[1..10]]
b)
[x|x<-[1..n],mod n x == 0]
c)muito complicado pulei

8)
a)
func :: Int -> (Int,Int,Int,Int)
func x = (2*x,3*x,4*x,5*x)

b)
func :: Int -> (Int,String)
func x
 | mod x 2 == 0 = (div x 2, "Par")
 | otherwise = (div x 2, "Impar")


c)
func :: [Int] -> (Int,Int)
func [] = (0,0)
func (h:t) = (positivos,negativos)
 | h < 0 = (positivos+1,negativos)
 | h > 0 = (positivos,negativos+1)
 where
  (positivos,negativos) = func t

d) não entendi

9) pois, você generaliza tudo para aquela chamada de função, nunca chegando a utilizar os padrões que foram planejados;
b)
func :: (Int,(Int,Int)) -> Int
func (1,(x,y)) = x + y
func (2,(x,y)) = x - y
func (_,_) = 0
c)


10)
base :: Int -> (String, String, Char)
base 1 = ("joao", "mestre", 'm')
base 2 = ("jonas", "doutor", 'm')
base 3 = ("joice", "mestre", 'f')
base 4 = ("janete", "doutor", 'f')
base 5 = ("jocileide", "doutor", 'f')
base _ = ("ninguem", " ", 'x')

a)
ext1 :: (String,String,Char) -> String
ext1 (x,_,_) = x

ext2 :: (String,String,Char) -> String
ext2 (_,x,_) = x

ext3 :: (String,String,Char) -> Char
ext3 (_,_,x) = x







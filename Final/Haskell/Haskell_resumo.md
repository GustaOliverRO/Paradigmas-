*Paradigma Funcional*, descreve a computação como uma expressão a ser avaliada. A principal forma de estruturar o programa é pela definição e aplicação de funções.
**Haskell**, uma das linguagem de programação **mais puras**.
Ex: Scala, F#

*Funções Puras*, a serem executadas com a mesma entrada, **sempre** se obtém **a mesma resposta**.

- Códigos Curtos e Declarativos, códigos em haskell são muito menores do que outras linguagens, aleḿ de, o programador declara *o que* o programa faz e não *como deve ser* feito.

Ex: take 100[x | x<- nat, primo x]

- Dados imutáveis, não existe o conceito de varável, apenas nomes  e delcarações. (Uma vez que o nome é delarado como um valor, ele não pode sofrer alterações.)

- Funções Recursivas, com a imutabilidade, o conceito de laços de repetição também não existe em linguagens funcionais. São implementados por meio de funções recursiva.

- Avaliação Preguiçosa, lazy evaluation, somente executa uma ação caso for necessário para a lógica do programa, neste caso trata o thunk como verdadeiro.
--> A lazy evaluation permite a criação de listas infinitas.
[2 * i | i <- [ 0..]]

- Possibilidade da **Cálculo Lambda**
	- Funções anônimas;
	- Funções de alta ORdem;
	- Currying

Ex:
	(\x -> \y -> x + y)
	(\x -> 2 * x)
	...
Slide 2
-> Um programa em Haskell são organizados em módulos. Um **módulo** é formado por um conjunto de definições (tipos, funções, etc);
- > O módulo Main carrega outros módulos para fazer algo de útil.

**Comentários**
linha: demarcado pela sequência -- dados
linhas: demarcados por {- dados -}

**Biblioteca Padão** 
Prelude
Pois diversos tipos de funções como length, take, drop...

** Sintaxe para Funções em Haskell**
(f a) + b -> (função f com o argumento a e depois de processada somada com b)

f a b + c * d(função f com o argumento a e b e depois de processada somada com a multiplicação de c por d)













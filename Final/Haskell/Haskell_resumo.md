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
Pois diversos tipos de funções como 
*length*, calcula o tamanho da lista;
-> **length "lista"**
*take*, seleciona os primeiros n elementos de uma lista;
-> **take "n" "lista"**
*drop*, remove os primeiros n elementos de uma lista;
-> **drop "n" "lista"**
*!!*, seleciona/retorna o n-ésimo elemento de uma lista;
-> **"lista" !! "n"**
...

** Sintaxe para Funções em Haskell**
(f a) + b -> (função f com o argumento a e depois de processada somada com b)

f a b + c * d(função f com o argumento a e b e depois de processada somada com a multiplicação de c por d)
**- Funções -**
<nome> <lista_de_parâmetros> = <expressão>
**NomearFunção**, deve iniciar com letra minúscula, pode ter letra, dígito, sublinhado e apostrofo.
**NomearParâmetro**, todas as letras em minúsculo

**Tipos:**, Int, Integer, Bool, Float, Double, Char;
**Tipo Lista**, String (lista de char, usa-se aspas dupla) = [Char];

**Assinatura do Tipo**, usada para representar a característica da função;

**Variáveis de tipo**, quando uma função tem um argumento que pode assumir qualquer tipo, ela é declarada como variavel de tipo sendo uma letra minuscula **a**, **b**,...

**Funções Polimórficas**, se a sua assinatura de tipo contém uma ou mais **variáveis de tipo**.
Ex: 'head :: [a] -> a'
-> Para qualquer tipo a, head recebe uma lista de valores do tipo a e retorna um valor do tipo a
- 'length :: [a] -> Int'
- fst :: (a,b) -> a

OBS: grandeparte das funções definidas no Prelude são polimórficas.


## Condicionais e Recursão
**Condicionais**, usados para dar desvio lógico nas funções, pode ser atribuido por meio de if-then-else (else é obrigado ser escrito) ou guardas( '|' e otherwise). Além disso pode ser usado o 'where' para consumir uma lógica para não dar volume dentro do condicional.

**Recursão**, base das funções na linguagem funcional, pois não há laço de repetição. Portanto, precisa-se de **caso base** e **passo recursivo**.

## Listas e Tuplas
**Lista**, coleção de elementos do mesmo tipo.
**tipoLista**, declarado entre colchetes [], exemplo [Int].
**Listas de listas**, matriz. 
-> Pode ser preenchida automaticamente, por meio de reconhecimento de padrões.
**Operadores**
<elemento: : <lista>, adiciona o elemento na primeira posição da <lista> à direita.
<lista> ++ <lista>, concatena as duas listas.

Usar a declaração no argumento (h:t) -> head e tail.

**Lista por compressão**, gera uma lista, usando um padrão genérico;

##Casamento de Padrões
**Uso do UderScore**, em funções quando um certo argumento não será usado, o mesmo pode ser omitido por meio de '_', para diminuir a poluição do código e torná-lo mais legível










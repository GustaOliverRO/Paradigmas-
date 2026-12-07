1.
A ideia de usar o *private* nos atributos e manipulá-los por meio de getters e setters, em vés de deixar públicos, tem como principal ponto o cuidado dos dados, tornando o acesso indireto e, possibilitando assim, um controle do que será atribuido ao mesmo, tornando menor as chances de corrupção dos dados.
Pode acontecer duas coisas, caso o contrututor padrão default estiver sido declarado na classe, nada acontecerá de errado, o objeto será instaciado com os valores default, entretanto, caso não tenha instanciado o programa irá quebrar e não compilará, pois está usando um construtor que não foi desenvolvido em código.


2.
Eu escolheria a classe abstrata. Uma diferença é que o a inerface não permitirá eu instanciar atributos e cosntrutores para os mesmo, deixando a implementação por responsabilidade de uma classe concreta por meio de um contrato, além disso, é que a classe abstrata permitirá eu desenvolver métodos concretos a exemplo como *saldo* mostrando o valor atual que possuo para realizaro pagamento.

3.
Na linha1, há o polimorfismo universal paramétrico, usado na instanciação da coleção List. Além de um Polimorfismo Universal de Inclusão ao atribuir ao objeto de tipo List um arraylist, subclasse de lista com especialização. Também há um polimorfismo ad hoc de coersão upcast, acontencendo nessa instanciação.
na Linha3, há um polimorfismo ad hoc de coersão downcast, evidenciado, por meio da atribuição de um tipo intero a um tipo double.

4.
Uma possibilidade é o uso do código hashe de cada obejto, mas como cada objeto possui um próprio, sempre daria como difenrente, não funcionando. Poderia ser usado a ideia de Map e manipular a ideia de chave e objeto, sendo usado a chave para ordenar a tree.

5.
Criacional, Facthory Method, usada para casos onde há a manipulação de diversos tipo de objetos especializados advindo de uma superclasse em comum e ainda há a possibilidade de mais subclasse futuras, a ideia geral é criar uma classe abstrata intermediaria que será responsável por concentrar a instanciação de todos esses objetos distintos e trabalhará com o conceito de polimorfismo universal de inclusão.
Estrutural, é o Adpater, usado para o gerenciamento de uma API dentro de uma classe de uso concreto, onde não deseja-se estar dependente direto dos metodos da API. Usa-se o adapter, para facilitar o gerenciamento de trocar futuras de um API ara outra e de facilitar a correção em caso de quebra do serviço. Portanto vai realizar a "ligação"/"adptação" de duas classes distintas para serem manipuladas juntas.
Comporamental, é o Observer, usado quando precisa-se gerenciar uma ação espcifica a partir de um gatilho. A exemplo do uso de mensagens automaticas para e-mails quando um determinado estado foi atingido (uma ação da bolsa tem mudança drastica).


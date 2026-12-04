1. Estrutural, suportar o volume de dados que serão trasmitidos, sendo uma suspeita de 10 milhões por dia, possuindo picos de tramissão. Um cuidado é o tratamento desses picos com uma bufferização, para minimizar as possíves perdas por falta de processamento pelo excesso de dados no momento de pico.

2. Estrututal, relacionado com o *tópico 1.*, o gargalo em momentos de picos são de 2-4 horas de processamento, deve ser solucionado, pois caso se mantenha, pode ser utilizado os horários de pico como um ponto fraco de atuação do sistema (momento para trafegar com veículos irregualares).

3. Dados, os objetos que são recebidos não possuem um padrão, o que pode interferir no estilo de armazenamento. Além de serem degradados no envio, por causa da compactação ou da rede, acarretanto na perca de qualidade das imagens.

4. Dados, por não possuirem padrão, o sistema precisa gerir o tratamentos desses dados, por meio de descartes ou ações semelhantes, assim diminuindo as possibilidades de **falso positivos**.

5. Estrutural, há um conjunto de mais de 20000 câmeras. Entretanto, por ser resultado de requisitações, são gerenciadas por empresas distintas, logo as imagens são disponibilizadas por modelos diferentes, precisando suportar diversos tipos de metadados (atrelado a cada modelo de câmera).

6. Segurança, o sistema atual possui falhas de segurança, sendo possível envio de pacotes de dados de terceiros, a exemplo dado durante a reunião de uma imagem de "pica-pau". Portanto, é um ponto de análise e trabalho para que o sistema que será desenvolvido não sofra tal ataque.

7. Recursos, o sistema atual é quase todo gerido manualmente, a exemplo de alertas que já foram solucionados (Boletim de Ocorrência resolvidos) podem acarretar em abordagens desnecessárias por falta da retirada do alerta. É um ponto de projeto, desenvolver uma forma mais fácil tanto dos cadastros de alertas, quanto de suas retiradas do banco de alertas.

8. Recursos, o sistema atual conta somente com filtos estéticos, ou seja, não funcionam. Uma necessidade de recurso a ser implementado são esses filtros de maneira funcional, para gerenciamento das informações dentro do sistema, diminuindo a poluição de informações desnecessárias aos usuários (dados da cidade de Foz do Iguaçu aos policias em Curitiba).

9. Dados, um desenvolvimento para criação de relatórios, necessitando de gerenciamento de dados do sistema, aboradando desde o volume de imagens armazenadas, alertas em aberto e fechados, veículos recuperados, entre outros.

10. Portabilidade, o sistema será projetado para ser um site, de uso principal em computadores, entretanto, é de importância ter portabilidade mobile para os policias em atividades ostensivas conseguirem usá-lo para o trabalho diário.






## Lista de Requisitos: Sistema IPASP-PR
### **Autor: Gustavo Henrique Oliveira Silva**

## Documentação

> *RNF001: Suportar alto volume de dados com tratamento de picos.*
- **Identificador:** RNF001.
- **Nome:** Suportar o volume de dados e picos de transmissão.
- **Descrição:** O sistema deve suportar o recebimento e o processamento de aproximadamente 10 milhões de registros (imagens) por dia, incluindo períodos de pico de transmissão. Deve utilizar algum mecanismo de bufferização (fila de mensagens) para absorver os picos e evitar a perda de dados por saturação do processamento.
- **Atores:** Câmeras, Sistemas externos de captura, Equipe de infraestrutura.
- **Regras de Negócio** Não se aplica.
- **Prioridade:** Alta.
- **Status:** Não implementado.
- **Critérios de Avaliação:**
    1. O sistema processa 10 milhões de registros em 24 horas sem perda de dados.
    2. Em situação de pico simulada (carga de teste), nenhum dado é descartado por falta de capacidade. 
    3. Os dados excedentes ficam armazenados em fila e são processados assim que houver capacidade.
    4. A taxa de perda de dados em pico é inferior a uma margem segura (5%).

> *RNF002: Eliminar gargalo de processamento em horários de pico.*
- **Identificador:** RNF002.
- **Nome:** Reduzir atraso de processamento em horários de pico.
- **Descrição:** O sistema deve eliminar os atrasos hoje existente no processamento durante os picos de 2 a 4 horas, evitando que esses horários sejam explorados para a circulação de veículos irregulares sem detecção.
- **Atores:** Equipe de infraestrutura, Policiais (usuários dos alertas).
- **Regras de Negócio** Não se aplica.
- **Prioridade:** Alta.
- **Status:** Não implementado.
- **Critérios de Avaliação:**
    1. Em horário de pico, o tempo entre o recebimento da imagem e a geração do alerta é de no máximo um valor baixo de latência em minutos (suporta até 10 minutos).
    2. O tempo de processamento em pico não difere significativamente do tempo em horário normal.
    3. Teste de carga comprova o cumprimento do limite definido.
    - *Observação:* o RNF002 depende do RNF001, pois a solução da bufferização influencia diretamente o tempo de processamento.

> *RNF003: Tratar a falta de padrão e a degradação das imagens.*
- **Identificador:** RNF003.
- **Nome:** Suportar objetos de dados sem padrão e com perda de qualidade.
- **Descrição:** O sistema deve receber e armazenar objetos (imagens) sem formato padronizado, considerando que podem chegar degradados por compactação ou instabilidade de rede. Deve definir uma estratégia de armazenamento compatível com essa variedade de formatos.
- **Atores:** Câmeras, Empresas gestoras das câmeras
- **Regras de Negócio** Não se aplica.
- **Prioridade:** Alta
- **Status:** Não implementado.
- **Critérios de Avaliação:**
    1. O sistema aceita e armazena os formatos de imagem listados na especificação.
    2. Imagens de formatos distintos ficam acessíveis de forma uniforme para consulta.
    3. O sistema registra o nível de qualidade/degradação de cada imagem recebida, para controle e possível relatório de qualidade dos dados.

> *RF001: Tratar e descartar dados inconsistentes.*
- **Identificador:** RF001.
- **Nome:** Tratar e descartar dados fora do padrão.
- **Descrição:** O sistema deve avaliar os dados recebidos e tratar ou descartar aqueles que não atendam a critérios mínimos de qualidade, reduzindo a ocorrência de falsos positivos nos alertas.
- **Atores:** Sistema (processamento automático), Administrador
- **Regras de Negócio** Imagens abaixo do critério mínimo de qualidade, escolhido em discussão com a equipe, não devem gerar alertas automáticos.
- **Prioridade:** Alta.
- **Status:** Não implementado
- **Critérios de Avaliação:**
    1. Imagens que não atendem ao critério mínimo são descartadas ou marcadas como inválidas.
    2. Dados descartados ficam registrados em log para auditoria.
    3. A taxa de falsos positivos fica abaixo de uma porcentagem de controle.
    4. O administrador consegue ajustar os critérios de descarte.

> *RNF004: Suportar múltiplos modelos de câmera e metadados.*
- **Identificador:** RNF004.
- **Nome:** Suportar diversidade de câmeras e metadados.
- **Descrição:** O sistema deve integrar mais de 20.000 câmeras, gerenciadas por empresas distintas e de modelos diferentes, suportando os diversos tipos de metadados associados a cada modelo.
- **Atores:** Câmeras, Empresas gestoras das câmeras, Administrador
- **Regras de Negócio** Não se aplica.
- **Prioridade:** Alta
- **Status:** Não implementado
- **Critérios de Avaliação:**
    1. O sistema recebe dados de todos os modelos de câmera listados.
    2. Os metadados de cada modelo são interpretados e armazenados corretamente.
    3. É possível incluir um novo modelo de câmera sem alterar o núcleo do sistema.
    4. Mais de 20.000 câmeras operam simultaneamente.

> *RNF005: Garantir a segurança e a autenticidade dos dados recebidos.*
- **Identificador:** RNF005.
- **Nome:** Impedir o envio de dados por fontes não autorizadas.
- **Descrição:** O sistema deve impedir o recebimento de pacotes de dados de terceiros não autorizados, como ocorreu na demonstração em que uma imagem de "pica-pau" foi inserida no sistema atual. Apenas fontes autenticadas devem poder enviar dados.
- **Atores:** Câmeras, Empresas gestoras das câmeras, Equipe de segurança
- **Regras de Negócio** Somente câmeras previamente cadastradas e autenticadas podem enviar dados.
- **Prioridade:** Alta
- **Status:** Não implementado
- **Critérios de Avaliação:**
    1. Envio de dados por fonte não cadastrada é rejeitado.
    2. Toda tentativa rejeitada é registrada em log.
    3. Teste de intrusão (como reenvio da imagem de pica-pau) não consegue inserir dados no sistema.
    4. A comunicação entre câmera e sistema é protegida (ex.: criptografia, autenticação por credencial ou certificado).

> *RF002: Gerenciar alertas (cadastro e retirada).*
- **Identificador:** RF002.
- **Nome:** Cadastrar e retirar alertas.
- **Descrição:** O sistema deve oferecer meios simples de cadastrar alertas e de retirá-los da base quando resolvidos (ex.: Boletim de Ocorrência (BO) solucionado), evitando abordagens desnecessárias por alertas desatualizados.
- **Atores:** Policial, Administrador, Sistema de Boletins de Ocorrência.
- **Regras de Negócio** Alerta de ocorrência resolvida deve ser removido da base ativa.
- **Prioridade:** Alta.
- **Status:** Parcialmente implementado
- **Critérios de Avaliação:**
    1. O usuário autorizado cadastra um alerta por formulário simples.
    2. O usuário autorizado retira um alerta resolvido com poucas ações.
    3. Alerta retirado deixa de ser gerado e exibido imediatamente.
    4. Toda inclusão e retirada fica registrada em histórico (quem, quando, motivo).
    5. Retirada automática por integração com o sistema de BOs (Ideia de automatização).

> *RF003: Filtrar informações por critérios funcionais.*
- **Identificador:** RF003.
- **Nome:** Filtrar informações exibidas ao usuário.
- **Descrição:** O sistema deve disponibilizar filtros funcionais (ex.: por região, cidade, período, tipo de alerta) para que o usuário visualize apenas as informações relevantes, evitando poluição de dados desnecessários, como alertas de Foz do Iguaçu exibidos a policiais de Curitiba.
- **Atores:** Policial, Administrador.
- **Regras de Negócio** O usuário visualiza apenas dados da sua área de atuação, salvo permissão específica.
- **Prioridade:** Alta
- **Status:** Parcialmente implementado (existem apenas filtros visuais, sem funcionamento)
- **Critérios de Avaliação:**
    1. Ao selecionar um filtro, a lista exibe somente os resultados correspondentes.
    2. É possível combinar mais de um filtro.
    3. Policial de Curitiba não visualiza alertas de Foz do Iguaçu por padrão.
    4. O filtro retorna resultados em um tempo limite (10 segundos).

> *RF004: Gerar relatórios gerenciais.*
- **Identificador:** RF004.
- **Nome:** Gerar relatórios.
- **Descrição:** O sistema deve gerar relatórios a partir dos dados armazenados, a exemplo do volume de imagens armazenadas, alertas abertos, fechados e veículos recuperados, entre outras informações.
- **Atores:** Gestor, Administrador, Analista.
- **Regras de Negócio** O acesso aos relatórios depende do perfil do usuário.
- **Prioridade:** Média
- **Status:** Não implementado
- **Critérios de Avaliação:**
    1. O usuário gera relatório de imagens armazenadas, alertas (abertos/fechados) e veículos recuperados.
    2. É possível selecionar período e filtros antes da geração.
    3. Os dados do relatório coincidem com os registros do sistema.
    4. O relatório pode ser exportado em diversos formatos (ex.: PDF, CSV).

> *RNF006: Portabilidade e uso em dispositivos móveis.*
- **Identificador:** RNF006.
- **Nome:** Acesso web com suporte a dispositivos móveis.
- **Descrição:** O sistema será desenvolvido como site, com uso principal em computadores, mas deve funcionar em dispositivos móveis para que policiais em atividades ostensivas possam utilizá-lo no trabalho diário.
- **Atores:** Policial, Gestor, Administrador.
- **Regras de Negócio** Não se aplica.
- **Prioridade:** Alta
- **Status:** Não implementado
- **Critérios de Avaliação:**
    1. O site funciona nos principais navegadores de desktop e mobile.
    2. O layout se adapta a telas pequenas (design responsivo).
    3. Funções essenciais (consultar alertas, visualizar veículos) estão disponíveis no celular.
    4. O desempenho é otimizado para rede móvel.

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


- **Requisitos**, descrevem o que um sistema deve fazer e como deve se comportar. Divididos em dois grupos:
-> *Funcionais:* **O que o sistema deve fazer**, as funcionalidades, serviços e comportamentos que ele oferece aos usuários ou outros sistemas. (Quais ações o sistema precisa executar ?)
-> *Não funcionais:*, **Como o sistema deve fazer**, as qualidades, restrições e critérios de desempenho que ele precisa atender. (Com que qualidade e sob quais restrições o sistema opera ?)

**Requisitos não Funcionais**
*Categorias*
- Desempenho: as páginas devem carregar em até 2 segundos.
- Segurança: as senhas devem ser armazenadas com criptografia (hash).
- Disponibilidade: o sistema deve ficar no ar 99,9% do tempo.
- Usabilidade: um novo usuário deve conseguir concluir uma compra em até 5 cliques.
- Escalabilidade: o sistema deve suportar 10 mil acessos simultâneos.
- Compatibilidade: deve funcionar nos principais navegadores e em dispositivos móveis.
- Manutenibilidade: o código deve seguir padrões que facilitem a manutenção.
- Legais/normativos: deve estar em conformidade com a LGPD.


**Regras de Negócio (RN)** são as políticas, normas e restrições que definem **como a organização opera**, independentemente de existir um sistema. Ela vêm do negócio, da lesgislação ou de decisões da empresa, e o software precisa respeita-lás.
-> Elas (RNs) não são requisitos por si só, mas originam e restringem os requisitos funcionais. Portanto, o requisito descreve a funcionalidade do sistema, e a regra de negócio define as condições dessa funcionalidade.

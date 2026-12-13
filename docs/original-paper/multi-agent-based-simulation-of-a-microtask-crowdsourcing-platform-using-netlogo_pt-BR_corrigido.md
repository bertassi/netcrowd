# Simulação Baseada em Multiagentes de uma Plataforma de Crowdsourcing de Microtarefas Usando NetLogo

16th International Conference on Information Systems and Technology Management – CONTECSI 2019  
DOI: 10.5748/16CONTECSI/SOC-6329

**Marcel Simonette** – Universidade de São Paulo – marceljs@usp.br  
**Edison Spina** – Universidade de São Paulo – spina@usp.br  
**Eduardo Bertassi** – Universidade de São Paulo – eduardo.bertassi@usp.br

## Resumo

Plataformas de crowdsourcing de microtarefas dão suporte a um modelo de negócios online no qual trabalhadores distribuídos pela internet interagem com o sistema para resolver problemas ou tarefas simples. O uso de simulações baseadas em agentes é particularmente útil para investigar a dinâmica complexa entre trabalhadores e execução de tarefas em um ambiente de crowdsourcing de microtarefas, permitindo identificar como diferentes níveis de dificuldade e recompensa das tarefas podem ser modificados para maximizar sua execução considerando a diversidade de habilidades e motivações dos trabalhadores. Contudo, muitas ferramentas de simulação baseada em agentes exigem conhecimento específico de determinadas linguagens de programação, o que pode tornar o estudo da dinâmica entre trabalhadores e tarefas mais demorado e desafiador, especialmente se o objetivo for apenas compreender os princípios básicos que regem a dinâmica de execução das tarefas. O objetivo deste artigo é demonstrar que o estudo dos princípios básicos que governam a dinâmica de execução de tarefas em uma plataforma de crowdsourcing de microtarefas pode ser iniciado com uma ferramenta mais direta, que não exige conhecimento avançado de programação. Assim, apresentamos um modelo baseado em agentes reativos de um ambiente de crowdsourcing de microtarefas, uma implementação do modelo na ferramenta NetLogo e os resultados de dois experimentos baseados em questões sobre a dinâmica de execução de tarefas nesses ambientes. Os resultados experimentais mostram que, embora o modelo seja simples, alterações nos valores de dificuldade e recompensa das tarefas modificam a dinâmica de execução e que as tarefas (mesmo sem recompensa) acabam sendo executadas eventualmente, confirmando os princípios básicos que regem a dinâmica de execução de tarefas em um ambiente de crowdsourcing de microtarefas. Concluímos apresentando uma discussão entre os prós e os contras da abordagem apresentada e sugerindo novos estudos com outros tipos de agentes e ferramentas.

**Palavras-chave** – crowdsourcing, microtarefas, simulação baseada em multiagentes, netlogo.

## 1 Introdução

Durante décadas, empresas terceirizaram suas atividades de trabalho para países estrangeiros, como Índia ou China, para reduzir custos de contratação e produção. No entanto, devido aos avanços nas tecnologias de comunicação e informação, diversas barreiras geográficas praticamente deixaram de existir; assim, qualquer pessoa no mundo pode ser contratada a qualquer momento, e os custos de contratação que normalmente diferenciavam profissionais de amadores também diminuíram (Martins, Zambalde, & Bermejo, 2019; Woodcock et al., 2017). Trabalhadores em tempo parcial ou freelancers dispersos na Internet passaram a oferecer seus serviços por meio de um modelo de negócios conhecido como *crowdsourcing*.

Desde 2006, quando o termo *crowdsourcing* foi cunhado pela primeira vez (Howe, 2006, p. 2), diversas questões de pesquisa foram propostas para lidar com os principais desafios do *crowdsourcing* (Chittilappilly, Chen, & Amer-Yahia, 2016; Doan, Ramakrishnan, & Halevy, 2011). Duas perguntas motivaram a elaboração deste trabalho:

- Como recrutar e reter trabalhadores em uma plataforma de crowdsourcing?
- Como motivar os trabalhadores para que continuem executando tarefas na plataforma?

Quando uma empresa pretende utilizar *crowdsourcing* em seu modelo de negócios, ou em parte dele, essas perguntas são difíceis de responder, pois durante a fase de concepção de um projeto é difícil prever como o ambiente de produção de um sistema será impactado pelo comportamento dinâmico resultante da interação de milhares de trabalhadores desconhecidos com diferentes níveis de conhecimento, habilidades e motivações.

Portanto, o uso de técnicas que simulam a dinâmica do comportamento dos trabalhadores e da execução de tarefas em plataformas de *crowdsourcing* pode se tornar um recurso valioso se empregado durante a fase de concepção de um projeto. O objetivo dessas simulações é avaliar antecipadamente a divisão das tarefas do projeto, os esquemas de incentivo aos trabalhadores, os mecanismos de recrutamento e retenção, os algoritmos de atribuição de tarefas, os processos de controle de qualidade da execução e os mecanismos de agregação de microtarefas que auxiliam o solicitante (*crowdsourcer*) a consolidar os resultados e obter o que espera da multidão (*crowd*).

É essencial notar que simulações baseadas em modelos matemáticos, como equações diferenciais parciais (EDPs), apresentam desvantagens quando usadas para simular grandes grupos de entidades autônomas, pois as características de uma população (ou seja, as variáveis populacionais) são tratadas pela média e, conforme o número de variáveis aumenta, as EDPs tornam-se mais difíceis de resolver (Buecheler, Lonigro, Füchslin, & Pfeifer, 2011, p. 111). Por outro lado, o uso da modelagem baseada em agentes (ABM) combinada com sistemas multiagentes (MAS) tem se mostrado uma abordagem adequada para simular sociedades e estudar fatores envolvidos na emergência da complexidade social (Wooldridge, 2009, pp. 11–12).

Segundo Zou, Gil e Tharayil (2014, p. 408), a ABM possibilita estudar padrões comportamentais complexos de entidades autônomas (agentes) modelando seus comportamentos de acordo com estágios específicos de vida (por exemplo, nascimento, movimentação, atribuição de tarefas, execução de tarefas e morte), ajudando pesquisadores a coletar informações valiosas sobre padrões emergentes da dinâmica entre agentes, tarefas e o ambiente modelado. Sistemas multiagentes (MAS) são sistemas computacionais nos quais agentes são associados a um programa para simular um mundo artificial povoado por processos interativos e agentes capazes de tomar decisões independentes para satisfazer seus objetivos de projeto (Wooldridge, 2009, pp. 11–12). Simulações baseadas em multiagentes (MABS) resultam da combinação de ABM, MAS e técnicas de simulação (Avegliano, 2008, p. 5) para explorar a capacidade de tomada de decisão autônoma do agente durante a execução de uma ou mais tarefas visando objetivos específicos em um ambiente determinado.

MABS são particularmente úteis em simulações de *crowdsourcing* porque, nesse modelo de negócios, tanto solicitantes quanto trabalhadores tomam decisões autônomas continuamente, os trabalhadores e as cargas de trabalho mudam o tempo todo (J. Jiang et al., 2018, p. 2) e os trabalhadores se comportam de maneira distinta devido à sua heterogeneidade (Davidsson, 2000, p. 101); por essas razões, os resultados de um ambiente de *crowdsourcing* são difíceis de prever com modelos matemáticos.

Contudo, antes de adotar uma abordagem MABS para estudar as interações e o comportamento dinâmico geral existentes em plataformas de *crowdsourcing*, é necessário escolher uma ferramenta de modelagem e simulação baseada em agentes entre aproximadamente 85 ferramentas disponíveis já mapeadas (Abar, Theodoropoulos, Lemarinier, & O'Hare, 2017, pp. 15–29). A maioria dessas ferramentas exige conhecimento avançado de programação (como Java, .NET, C, C++, Lisp, entre outras). Assim, se o objetivo for apenas compreender os princípios básicos que regem a dinâmica entre trabalhadores e execução de tarefas, o estudo pode se tornar mais demorado e trabalhoso caso uma ferramenta menos direta seja escolhida.

O objetivo principal deste trabalho é mostrar que é possível usar uma simulação baseada em multiagentes para compreender a dinâmica básica de um ambiente de *crowdsourcing* utilizando o NetLogo — uma ferramenta que não requer conhecimento avançado de programação e é amplamente usada em estudos de ciências sociais, ciências naturais e fins educacionais.

Dessa forma, este artigo apresenta uma MABS de uma plataforma de *crowdsourcing* de microtarefas implementada com agentes reativos no ambiente de modelagem NetLogo para investigar como o nível de retenção dos trabalhadores e a execução de tarefas podem ser influenciados por mudanças nos níveis de dificuldade e recompensa das tarefas, bem como investigar se os trabalhadores ainda executariam tarefas não remuneradas em uma situação simulada. Este artigo está organizado da seguinte forma: na Seção 2, apresentamos os trabalhos relacionados sobre *crowdsourcing* de microtarefas, MABS e simulações de *crowdsourcing* que serviram de base teórica; a Seção 3 descreve a metodologia usada para construir o modelo MABS com base nas questões de pesquisa; a Seção 4 apresenta os resultados de dois experimentos com o modelo proposto e sua implementação; na Seção 5 discutimos os resultados dos experimentos; e na Seção 6 concluímos resumindo os achados e sugerindo novos estudos com outros tipos de agentes e ferramentas.

## 2 Trabalhos Relacionados

### 2.1 Crowdsourcing e Crowdsourcing de Microtarefas

Embora a palavra *crowdsourcing* signifique "a terceirização de uma atividade para a multidão", os pesquisadores Estellés-Arolas e González-Ladrón-De-Guevara (2012, p. 197) propuseram uma definição mais ampla que contempla as seguintes características:

- É uma atividade online viabilizada por um software que fornece as funcionalidades para gerenciar a multidão e os trabalhadores (plataforma de *crowdsourcing*).
- Indivíduos ou instituições (*crowdsourcers*) criam chamadas abertas para execução de tarefas.
- Indivíduos ou grupos de indivíduos (*crowdworkers*) com distintos níveis de conhecimento e habilidades executam as tarefas conforme as especificações dos proponentes.
- As atividades (tarefas) possuem modularidades e complexidades variáveis, e suas recompensas (incentivos) podem ocorrer na forma de dinheiro, aquisição de conhecimento ou experiência, ou outros tipos de reconhecimento pessoal.
- Tanto *crowdsourcers* quanto trabalhadores se beneficiam mutuamente do resultado da execução das tarefas (solução).

Diferentes autores propuseram taxonomias na tentativa de classificar os tipos de iniciativas de *crowdsourcing* e seus princípios de suporte a partir de perspectivas como arquitetura de software ou sistema, formas de participação, tipos, requisitos da plataforma ou componentes constituintes (Aris & Din, 2016, p. 1). Uma perspectiva das iniciativas de *crowdsourcing* parte dos tipos de problemas que elas abordam (Hosseini, Shahri, Phalp, & Ali, 2015, pp. 424–425):

- **Problemas Baseados em Opinião:** a multidão participa respondendo a perguntas sem respostas certas ou erradas.
- **Problemas Básicos:** a multidão participa executando tarefas simples que, em geral, não exigem conhecimento ou especialização prévia.
- **Problemas Complexos:** a multidão participa executando tarefas que exigem conhecimento ou especialização específica.
- **Problemas de Competição:** as tarefas podem ou não exigir conhecimento prévio, mas apenas alguns participantes, não todos, recebem a recompensa.
- **Financiamento Colaborativo (*Collaborative Fundraising*):** a multidão participa doando dinheiro; não exige conhecimento ou especialização específica.

O *crowdsourcing* de microtarefas enquadra-se na categoria de problemas básicos, pois tarefas grandes podem ser divididas em tarefas menores e simples, executáveis em curto período por trabalhadores com poucos ou nenhum requisito de conhecimento prévio ou especialização, mediante compensações monetárias baixas ou nulas (L. Jiang, Wagner, & Nardi, 2015, pp. 774–775). Plataformas conhecidas de *crowdsourcing* de microtarefas incluem Amazon Mechanical Turk[^1] (plataforma de propósito geral para diversos tipos de tarefas simples), Figure Eight (anteriormente CrowdFlower, que combina esforços de trabalhadores com aprendizado de máquina para treinar e testar modelos de IA)[^2] e Crowd4U[^3] (plataforma sem fins lucrativos de propósito geral que apoia e incentiva o microvoluntariado).

Em geral, os processos de *crowdsourcing* de microtarefas são simples de descrever (Difallah, Catasta, Demartini, Ipeirotis, & Cudré-Mauroux, 2015, p. 238). Primeiro, o *crowdsourcer* (uma pessoa, empresa ou organização) projeta e divide as tarefas com base em seus requisitos. Em seguida, publica as tarefas na plataforma destacando os requisitos de execução e os incentivos monetários pagos aos trabalhadores pela conclusão de cada tarefa. Então, os trabalhadores disponíveis executam as tarefas e submetem o trabalho de volta ao *crowdsourcer*, que verifica e avalia os resultados e paga os trabalhadores caso os requisitos tenham sido atendidos (Figura 1).

```mermaid
sequenceDiagram
    participant CS as CROWDSOURCER<br/>(pessoa, organizações, empresas)
    participant PF as PLATAFORMA
    participant CR as MULTIDÃO<br/>(trabalhadores)

    Note over CS: 1. Projetar tarefas (T1 ... Tn)
    CS->>PF: 2. Publicar tarefas (T1 ... Tn)
    Note over PF: Ambiente de Microtarefas<br/>(tarefas publicadas T1 ... Tn)
    PF->>CR: Disponibilizar tarefas
    Note over CR: 3. Executar tarefas
    CR->>PF: 4. Submeter resultados (T1 ... Tn)
    Note over PF: Resultados submetidos (T1 ... Tn)
    PF->>CS: Entregar resultados
    Note over CS: 5. Avaliar resultados
    Note over CS: 6. Autorizar recompensa
    CS->>CR: Recompensa recebida
```

*Figura 1 – Processo geral de crowdsourcing de microtarefas*

Neste trabalho, optou-se por modelar um processo genérico de *crowdsourcing* de microtarefas em uma MABS devido à sua simplicidade, pois, em geral, microtarefas são projetadas para serem pequenas, autocontidas (sem relação de dependência), rápidas de executar e com poucos requisitos de conhecimento de domínio ou habilidades especializadas (L. Jiang et al., 2015, pp. 773–774). Plataformas de macrotarefas são mais difíceis de modelar porque características como complexidade, decomponibilidade e verificabilidade apresentam diversas variáveis que complicam o controle de MABS maiores (Cheng, Teevan, Iqbal, & Bernstein, 2015).

[^1]: https://www.mturk.com/
[^2]: https://www.figure-eight.com/
[^3]: https://crowd4u.org/

### 2.2 Simulação Baseada em Multiagentes

Agentes (ou agentes inteligentes) são entidades de software artificiais e autônomas capazes de cooperar, negociar e competir efetivamente entre si ao conduzir operações em ambientes dinâmicos e abertos (Marik & McFarlane, 2005, p. 27). Sistemas multiagentes (MAS) são aqueles que possuem grupos de agentes organizados de maneira específica, seguindo princípios de organização e operação (arquitetura, mensagens, protocolos de negociação etc.) suportados por uma plataforma ou infraestrutura de software adequada (Marik & McFarlane, 2005, p. 27). Simulações baseadas em multiagentes (MABS) combinam modelagem baseada em agentes com sistemas multiagentes (Avegliano, 2008, p. 5) para explorar as capacidades de decisão autônoma do agente durante a execução de tarefas visando objetivos específicos.

Segundo Abar et al. (2017, p. 19), um sistema complexo pode ser entendido como um conjunto de agentes ou entidades interagindo entre si (humanos, empresas ou instituições) em busca de um objetivo particular. Assim, a MABS é empregada principalmente em situações em que se deseja investigar como o comportamento macroscópico de um sistema depende das propriedades, limitações e regras encontradas em seus microníveis.

Na MABS é possível modelar um sistema complexo a partir de uma abordagem *bottom-up*, isto é, partindo da modelagem dos agentes individuais. Os agentes podem ser criados para exibir comportamentos mais simples (agentes reativos) ou mais complexos (agentes cognitivos); agentes cognitivos podem possuir estados internos, crenças, estabelecer relações de confiança com outros agentes, tomar decisões e realizar ações, o que torna infinitas as possibilidades de resposta em uma simulação (Abar et al., 2017, p. 14).

Neste trabalho, como o objetivo era modelar um ambiente de microtarefas de *crowdsourcing* no qual os trabalhadores não precisavam de habilidades cognitivas específicas para executar uma tarefa, decidiu-se implementar uma MABS usando agentes reativos. Agentes reativos são agentes que apresentam inteligência como resultado das interações com o ambiente, pois apenas respondem às percepções do ambiente, interpretam os dados de seus sensores, consultam sua base de regras e tomam a ação apropriada conforme o objetivo a ser alcançado (Wooldridge, 2009, pp. 85–86).

### 2.3 Simulação de Crowdsourcing

A interação dos trabalhadores com plataformas de *crowdsourcing* é difícil de prever porque não está claro quantos trabalhadores estarão disponíveis, quando irão interagir com a plataforma, quanto conhecimento e habilidade possuem, como as tarefas serão divididas pelos *crowdsourcers*, como as recompensas podem influenciar a motivação dos trabalhadores, entre outros aspectos.

Um ambiente de *crowdsourcing* pode ser considerado um sistema complexo composto por diversos agentes autônomos no qual um ou mais padrões de comportamento podem emergir. A modelagem e simulação de um ambiente de *crowdsourcing*, mesmo que simples, pode auxiliar na compreensão dos mecanismos de operação da plataforma, apresentar *insights* sobre padrões comportamentais complexos e fornecer indicações valiosas sobre a dinâmica do sistema no mundo real (Zou et al., 2014, p. 408).

É possível encontrar na literatura diversos trabalhos nos quais a simulação de ambientes de *crowdsourcing* foi utilizada para compreender a dinâmica desse modelo de negócios sob distintos aspectos. Buecheler, Lonigro, Füchslin e Pfeifer (2011) apresentaram uma modelagem e simulação de um ambiente de resolução coletiva de problemas com um sistema biológico complexo; Scekic, Dorn e Dustdar (2013) usaram simulação para investigar como projetar e calibrar esquemas de incentivo; Machado, Prikladnicki, Meneguzzi, de Souza e Carmel (2016) propuseram uma simulação de alocação de tarefas em um ambiente de *crowdsourcing* como um problema de planejamento em inteligência artificial; e Tunio et al. (2018) criaram uma simulação para testar diferentes algoritmos de alocação de tarefas a fim de evitar que trabalhadores gastassem tempo procurando e atribuindo tarefas a si mesmos.

Neste artigo, apresentamos uma simulação baseada em multiagentes de uma plataforma de microtarefas usando a plataforma NetLogo. Essa plataforma é ao mesmo tempo uma linguagem de programação baseada em agentes e um ambiente integrado de modelagem com interface gráfica visual que permite a públicos não especializados na área de computação programar agentes e desenvolver uma aplicação (Avegliano, 2008, p. 11; Tisue & Wilensky, 2004, p. 1). A plataforma também possui APIs que permitem a usuários mais experientes em computação criar objetos de software em Java acessíveis pelo NetLogo, possibilitando a interação com sistemas externos, bancos de dados, entre outras possibilidades. Portanto, uma das contribuições deste trabalho é mostrar que entusiastas de *crowdsourcing*, interessados em explorar a dinâmica desse modelo de negócios, podem iniciar estudos na área de simulação baseada em multiagentes usando uma ferramenta fácil de acessar e aprender.

## 3 Metodologia

### 3.1 Questões de Pesquisa

O desenvolvimento deste trabalho foi motivado por três perguntas relacionadas ao uso de *crowdsourcing* como modelo de negócios e à possibilidade de simulá-lo com MABS: "como recrutar e reter trabalhadores?", "como motivar trabalhadores?" e "como simular a retenção e a motivação de trabalhadores usando MABS com uma ferramenta de simulação mais simples?". A partir dessas três inquietações iniciais, foram formalizadas duas questões de pesquisa experimentais (**QP1** e **QP2**).

No que diz respeito ao recrutamento e à retenção de trabalhadores, Difallah, Catasta, Demartini e Cudré-Mauroux (2014, p. 52) propuseram um esquema de precificação voltado a trabalhadores que pretendem permanecer mais tempo na plataforma trabalhando por períodos maiores em grandes lotes de tarefas semelhantes (como classificação de imagens), e Gadiraju e Dietze (2017) propuseram um método para engajar e reter trabalhadores explorando sua motivação intrínseca para mantê-los trabalhando na plataforma também em grandes lotes de tarefas semelhantes. Em ambos os trabalhos, menciona-se que a maioria dos trabalhadores em plataformas de *crowdsourcing* executa poucas tarefas e depois abandona a execução das demais tarefas de um lote, enquanto apenas poucos trabalhadores persistem até o final. Nesse sentido, a primeira pergunta que motivou a elaboração do primeiro experimento deste trabalho foi:

> **QP1 (RQ1):** É possível simular no NetLogo como o nível de retenção dos trabalhadores e a execução de tarefas podem ser influenciados por mudanças nos níveis de dificuldade e recompensa das tarefas?

Em relação a como aumentar a motivação dos trabalhadores, Kavaliova et al. (2016, pp. 7–13) conduziram uma análise de estudo de caso mostrando que motivações extrínsecas (como pagamentos) são importantes em um ambiente de *crowdsourcing*, mas motivações intrínsecas (como diversão) também são relevantes para reter trabalhadores (razão pela qual várias plataformas adotam gamificação como elemento motivacional significativo), e Pilourdault et al. (2017, pp. 247–248) propuseram um modelo motivacional para equilibrar a diversidade de tarefas (isto é, tarefas que exigem diferentes níveis de habilidade) com o pagamento pela sua execução, visando melhorar o desempenho na execução das tarefas. Com base nesses trabalhos, a pergunta que motivou a elaboração do segundo experimento foi:

> **QP2 (RQ2):** É possível identificar, por meio de simulações com NetLogo, se tarefas não remuneradas ainda seriam executadas pelos agentes (trabalhadores)?

Com base nessas questões, foi criado um modelo baseado em agentes reativos no NetLogo para verificar se a implementação de um ambiente simples de execução de microtarefas poderia gerar *insights* a partir do comportamento dos trabalhadores durante a simulação.

### 3.2 Modelo de Simulação

#### 3.2.1 Premissas e Objetivo

Este trabalho não teve a intenção de modelar fielmente uma plataforma de *crowdsourcing* como o Amazon Mechanical Turk, mas sim os recursos mais relevantes que permitem o estudo inicial dos princípios que regem a dinâmica entre trabalhadores e tarefas a serem executadas nesse tipo de plataforma. O objetivo foi modelar propositalmente trabalhadores sem habilidades cognitivas para observar se um comportamento puramente reativo poderia fornecer *insights* sobre os princípios básicos relacionados à retenção de trabalhadores, atribuição de tarefas e motivação.

#### 3.2.2 Definições e Premissas

**A. Sistema**

A plataforma simulada de *crowdsourcing* de microtarefas é o ambiente virtual que contém um conjunto $T$ de tarefas ($t_1, t_2, \dots, t_n$) a serem executadas por um conjunto $W$ de trabalhadores ($w_1, w_2, \dots, w_n$).

```text
T = {t1, t2, … tn}
W = {w1, w2, … wn}
```

**B. Trabalhadores**

Trabalhadores são os agentes reativos implementados com codificação comportamental simples em micronível para executar microtarefas no sistema. Eles vagam pelo sistema, um passo de simulação por vez (chamado *tick*), procurando tarefas a concluir dentro de seu raio de execução. Quando estão ao alcance, a tarefa é executada e a recompensa é transferida para o trabalhador. Cada trabalhador é criado com as seguintes variáveis internas:

- **Motivação (M):** Valor inteiro aleatório entre 0 e 100 unidades que representa a motivação do trabalhador para realizar tarefas. A motivação final ($M_f$) aumenta após receber uma recompensa ($R$) pela execução de uma tarefa, somando o valor da recompensa ao valor inicial de motivação ($M_i$) (Equação 1). A motivação do trabalhador diminui uma unidade por passo de simulação (*tick*) caso ele continue vagando pelo sistema sem executar nenhuma tarefa (Equação 2). Quando a motivação chega a zero, o trabalhador deixa a simulação; assim, níveis mais altos de motivação permitem que os trabalhadores permaneçam na simulação por períodos mais longos.

  ```text
  Mf(Mi, R) = Mi + R    (Equação 1)
  Mf(Mi)    = Mi − 1    (Equação 2)
  ```

- **Habilidades (S):** Valor inteiro aleatório entre 0 e 100 unidades que representa a capacidade do trabalhador de executar uma tarefa. A habilidade final ($S_f$) aumenta após a conclusão de uma tarefa (Equação 3) e simula o ganho de conhecimento do trabalhador de acordo com o valor de dificuldade da tarefa ($D$). Trabalhadores com altos valores de habilidade podem executar tarefas com maiores níveis de dificuldade.

  ```text
  Sf(Si, D) = Si + D    (Equação 3)
  ```

**C. Tarefas**

As tarefas são criadas no início de cada simulação, representando microtarefas que não exigem raciocínio complexo para serem executadas (por exemplo, responder a perguntas, traduzir frases, coletar imagens). Por simplicidade, tarefas mais próximas dos trabalhadores podem ser consideradas tarefas "semelhantes", isto é, tarefas sem ordem de precedência de execução, e são criadas com os seguintes atributos internos:

- **Recompensa (R):** Valor inteiro aleatório entre 0 e 100 unidades que representa a recompensa paga a um trabalhador após executar uma tarefa. Quando a tarefa é executada, o valor da recompensa é somado à motivação do trabalhador (Equação 1).
- **Dificuldade (D):** Valor inteiro aleatório entre 0 e 100 unidades que representa a habilidade que um trabalhador precisa ter para executar a tarefa. Quando a tarefa é executada, o valor da dificuldade é somado à habilidade do trabalhador (Equação 3) para simular o ganho de conhecimento.

**D. Posicionamento de Trabalhadores e Tarefas**

Cada vez que trabalhadores e tarefas são criados, eles são posicionados aleatoriamente no sistema para simular a aleatoriedade com que um trabalhador escolhe uma tarefa assim que entra em uma plataforma de *crowdsourcing*. Os trabalhadores podem continuar executando tarefas semelhantes (ou seja, que estejam apenas dentro de seu raio de execução) ou procurar aleatoriamente por outras tarefas.

**E. Condição de Parada**

A simulação é encerrada quando não há mais trabalhadores no sistema ou quando não há mais tarefas no sistema porque todas foram executadas. Trabalhadores deixam o sistema e nunca retornam se seu valor de motivação chegar a zero (indicando que não pretendem mais usar o sistema). Se não houver trabalhadores motivados no sistema, a simulação para, mesmo que ainda existam diversas tarefas a serem executadas.

> **Nota sobre a implementação:** Na versão final do modelo ([src/Netcrowd_CONTECSI_2019.nlogo](../../src/Netcrowd_CONTECSI_2019.nlogo)), a implementação evoluiu em relação à descrição simplificada acima: motivação inicial, habilidade inicial, dificuldade e recompensa das tarefas iniciam a partir de `1` (e não `0`; a exceção é `TaskMaxReward = 0`, que cria tarefas não remuneradas, como no Experimento 2), o ganho de habilidade suporta as curvas `Linear` (valor salvo na interface), `Ln` e `Sigmoid`, e foi incorporado o mecanismo de reputação (`workerReputation` / `CalculateReputation`).

### 3.3 Plataforma de Simulação

#### 3.3.1 Ambiente NetLogo

O ambiente de simulação de *crowdsourcing* de microtarefas modelado e criado no NetLogo para este trabalho possui os seguintes elementos (Figura 2):

- **Trabalhadores:** agentes reativos que se movem em um mundo bidimensional representado por uma grade de *patches* pretos. Na simulação proposta, os trabalhadores são representados como agentes amarelos com um rótulo branco mostrando seu valor instantâneo de motivação.
- **Tarefas:** representadas como alvos pintados em vermelho com um rótulo branco mostrando seu valor de recompensa.
- **Patches:** cada *patch* é uma célula da grade bidimensional, na cor preta, onde trabalhadores e tarefas podem ser posicionados. Na simulação proposta, escolheu-se uma grade de 33 × 33 *patches*. Essa grade é o sistema onde ocorre a simulação.

A simulação pode ser controlada por meio dos componentes do NetLogo: botões (para inicializar e executar a simulação), chaves (*switches*) e controles deslizantes (*sliders*) (para definir valores das variáveis da simulação), caixas de seleção, monitores e gráficos (para exibir dados e gráficos durante a simulação).

*Figura 2 – Plataforma NetLogo representando o ambiente de crowdsourcing com trabalhadores (pessoa amarela) e tarefas (alvos vermelhos) sobre patches pretos* *(figura não incluída nesta conversão)*

#### 3.3.2 Modelagem dos Trabalhadores

Os trabalhadores foram modelados com as seguintes instruções de comportamento em micronível:

- A motivação do trabalhador diminui uma unidade por *tick* cada vez que ele se move pelo sistema.
- Quando um trabalhador encontra uma tarefa cujo nível de dificuldade é menor ou igual à sua habilidade, ele executa a tarefa. Quando o nível de dificuldade é maior que a habilidade do trabalhador, ele ignora a tarefa e tenta procurar outra que possa executar.
- Quando um trabalhador executa uma tarefa, soma os pontos de recompensa da tarefa ao seu contador interno de motivação, que não pode ultrapassar 100.
- Quando um trabalhador executa uma tarefa, para simular ganho de conhecimento, soma os pontos de dificuldade da tarefa ao seu contador de habilidade, que não pode ultrapassar 100.

#### 3.3.3 Modelagem das Tarefas

As tarefas foram modeladas da seguinte forma: cada tarefa possui valores atribuídos de recompensa e dificuldade (em pontos unitários), sendo eliminada do sistema após ser executada.

#### 3.3.4 Configuração Inicial (*Setup*)

Sempre que o sistema reinicia, ele executa os seguintes procedimentos:

1. `clear-all`: limpa todos os registros internos do NetLogo.
2. `setup-globals`: define todas as variáveis globais da simulação.
3. `setup-environment`: limpa e inicializa os *patches*.
4. `setup-tasks`: cria uma quantidade `n` de tarefas definida pelo usuário.
5. `setup-workers`: cria uma quantidade `n` de trabalhadores iniciais definida pelo usuário.
6. `reset-ticks`: zera o contador de *ticks* da simulação.

#### 3.3.5 Fluxograma Principal da Simulação

Uma vez iniciada a simulação, os principais passos executados a cada *tick* são (Figura 3):

1. **Atribuir Tarefas (*Assign Tasks*):**
   - a. Se um trabalhador livre estiver configurado para buscar a tarefa mais próxima disponível, verifica se há alguma tarefa em seu raio de percepção e atribui a mais apropriada conforme os parâmetros da simulação e o critério de maximização escolhido pelo usuário. Se o trabalhador puder executar a tarefa, torna-se um trabalhador ocupado e cria um link amarelo (`task_link`) com a tarefa atribuída (e a tarefa passa de vermelha para amarela).
   - b. Se um trabalhador livre estiver configurado para executar tarefas aleatoriamente (situação implementada, embora não explorada nos experimentos deste artigo), ele pula esta etapa, a menos que já esteja exatamente nas coordenadas de uma tarefa, caso em que a executará no passo seguinte.
   - c. Trabalhadores ocupados não podem atribuir mais de uma tarefa a si mesmos por *tick*.
2. **Executar Tarefas (*Execute Tasks*):**
   - a. Se um trabalhador ocupado estiver configurado para buscar a tarefa mais próxima, primeiro ajusta sua trajetória em direção à tarefa atribuída; se já estiver nas mesmas coordenadas da tarefa atribuída, ele a executa e atualiza seus atributos internos de motivação e habilidade.
   - b. Se um trabalhador livre estiver configurado para execução aleatória, verifica se está nas mesmas coordenadas de uma tarefa e, caso esteja, executa-a e atualiza seus atributos internos de motivação e habilidade (sem critério de maximização aplicável).
   - c. Se o trabalhador em modo aleatório não estiver nas mesmas coordenadas de uma tarefa, ele pula esta etapa.
3. **Mover Trabalhadores (*Move Workers*):**
   - a. Se o trabalhador ocupado tiver uma tarefa atribuída, move-se um passo em direção a ela.
   - b. Trabalhadores livres vagam aleatoriamente pelo ambiente um passo por *tick*.
4. **Adicionar Tarefas (*Add Tasks*):**
   - a. Se os controles da simulação estiverem configurados para adicionar novas tarefas durante a execução, novas tarefas são criadas.
5. **Adicionar Trabalhadores (*Add Workers*):**
   - a. Se os controles da simulação estiverem configurados para adicionar novos trabalhadores durante a execução, novos trabalhadores são criados.
6. **Condições de Parada (*Halt Conditions*):**
   - a. Se o número de trabalhadores ou o número de tarefas chegar a zero, a simulação para.
   - b. Se o controle de limite máximo de *ticks* estiver ativo e for atingido, a simulação para.

```mermaid
flowchart TD
    S["Início: setup<br/>(clear-all, setup-globals, setup-environment,<br/>setup-tasks, setup-workers, reset-ticks)"]
    S --> A["1. Atribuir Tarefas<br/>(cada trabalhador livre)"]
    A --> M{"Modo?"}
    M -- "Tarefa mais próxima" --> N{"Tarefa no raio de<br/>percepção que o<br/>trabalhador consiga executar?"}
    N -- "Sim" --> B["Trabalhador fica ocupado<br/>e cria link com a tarefa<br/>(tarefa passa de vermelha para amarela)"]
    N -- "Não" --> E
    M -- "Tarefa aleatória" --> R{"Está sobre<br/>uma tarefa?"}
    R -- "Sim" --> R1["Atribui a tarefa a si mesmo<br/>(executa no próximo passo)"]
    R -- "Não" --> R2["Pula esta etapa"]
    B --> E["2. Executar Tarefas"]
    R1 --> E
    R2 --> E
    E --> E1{"Trabalhador ocupado nas<br/>mesmas coordenadas<br/>da sua tarefa?"}
    E1 -- "Sim" --> E2["Executa a tarefa:<br/>atualiza motivação e habilidade"]
    E1 -- "Não" --> V
    E2 --> V["3. Mover Trabalhadores<br/>(ocupado: um passo rumo à tarefa;<br/>livre: movimento aleatório, um passo/tick)"]
    V --> T["4. Adicionar Tarefas<br/>(se habilitado)"]
    T --> W["5. Adicionar Trabalhadores<br/>(se habilitado)"]
    W --> H{"6. Parar?<br/>Sem trabalhadores, sem tarefas,<br/>ou máximo de ticks atingido"}
    H -- "Não (próximo tick)" --> A
    H -- "Sim" --> F["Fim"]
```

*Figura 3 – Principais etapas da simulação*

## 4 Experimentos e Resultados

Para investigar como o comportamento dinâmico dos agentes reativos varia no ambiente simulado de microtarefas, foram propostos dois experimentos; em ambos, os parâmetros da simulação que permaneceram fixos foram (Tabela 1):

| Parâmetro | Valor | Descrição |
|---|---|---|
| Degrees | 30 | Ângulo máximo em graus que um trabalhador pode girar ao procurar tarefas. |
| Worker Perception Radius | 4 | Número de *patches* que um trabalhador consegue perceber ao procurar tarefas. |
| Search Nearest Task | On | Se "On", os trabalhadores buscam tarefas dentro do raio de percepção em vez de procurar aleatoriamente. |
| Avoid Execution Concurrence | On | Se "On", os trabalhadores executam uma tarefa por vez evitando concorrência na execução. |
| Adjust Worker Step | On | Se "On", melhora a precisão das coordenadas dos trabalhadores ao vagarem pelo ambiente. |
| Worker Maximum Motivation | 100 | Define o valor máximo de motivação que um trabalhador pode ter para permanecer no ambiente. |
| Worker Maximum Skill | 100 | Define o valor máximo de habilidade que um trabalhador pode ter para executar tarefas. |
| Force Endless Motivation | Off | Se "Off", a motivação dos trabalhadores diminui cada vez que o agente vaga sem executar uma tarefa. |
| Max Simulation Ticks | 1000 | Tempo máximo de simulação medido em *ticks*. |

*Tabela 1 – Parâmetros invariáveis*

Os parâmetros variáveis, ajustados conforme cada experimento, foram: recompensa máxima das tarefas, dificuldade máxima das tarefas, número inicial de trabalhadores, número inicial de tarefas, taxa de adição de novas tarefas, quantidade de novas tarefas, taxa de adição de novos trabalhadores e quantidade de novos trabalhadores.

### 4.1 Experimento 1 – Número de Trabalhadores × Número de Tarefas

O objetivo foi identificar se havia alterações significativas na quantidade de tarefas executadas ou no número de trabalhadores executando tarefas quando os parâmetros de recompensa e dificuldade eram modificados. Os parâmetros configurados para o experimento foram (Tabela 2):

| Parâmetro | Simulação 1 | Simulação 2 | Simulação 3 | Simulação 4 |
|---|---|---|---|---|
| Recompensa Máxima da Tarefa | 5 | 5 | 100 | 100 |
| Dificuldade Máxima da Tarefa | 5 | 100 | 5 | 100 |
| Número Inicial de Trabalhadores | 50 | 50 | 50 | 50 |
| Número Inicial de Tarefas | 50 | 50 | 50 | 50 |
| Taxa de Adição de Novas Tarefas | 50% | 50% | 50% | 50% |
| Quantidade de Novas Tarefas | 2 | 2 | 2 | 2 |
| Taxa de Adição de Novos Trabalhadores | 50% | 50% | 50% | 50% |
| Quantidade de Novos Trabalhadores | 1 | 1 | 1 | 1 |

*Tabela 2 – Parâmetros de simulação do Experimento 1*

O experimento apresentou os seguintes resultados:

1. Na **Simulação 1**, quando o valor de dificuldade das tarefas era baixo, os trabalhadores tenderam a executar as tarefas mais rapidamente (Figura 4a), pois possuíam habilidades superiores ao nível de dificuldade das tarefas. Além disso, como o valor de recompensa também era baixo, a motivação dos trabalhadores tendeu a diminuir (Figura 4b) e o número resultante de trabalhadores no ambiente também caiu (Figura 4a). A combinação de tarefas com baixa dificuldade e baixa recompensa contribuiu para um tempo curto de simulação (cerca de 300 *ticks*).
2. Na **Simulação 2**, quando o valor de dificuldade das tarefas era alto, trabalhadores com habilidades mais baixas não encontravam muitas tarefas para executar. Além disso, como a recompensa era baixa, a motivação caiu mais rapidamente (Figura 5b), fazendo trabalhadores menos habilidosos deixarem o ambiente de execução mais cedo. Embora novas tarefas e novos trabalhadores continuassem sendo adicionados às mesmas taxas de antes, como trabalhadores menos habilidosos saíam mais rápido, tarefas mais difíceis levaram mais tempo para ser executadas, pois precisavam aguardar a entrada de trabalhadores mais habilidosos no ambiente (Figura 5a) — porém as baixas recompensas também os faziam sair; por isso, a simulação durou bem mais tempo (cerca de 1000 *ticks*).
3. Na **Simulação 3**, quando a dificuldade das tarefas era baixa, os trabalhadores executaram as tarefas muito rápido (Figura 6a), como na Simulação 1. Contudo, como a recompensa era alta, a motivação dos trabalhadores cresceu mais rapidamente (Figura 6b). Essa combinação fez trabalhadores motivados permanecerem no ambiente enquanto novos trabalhadores eram adicionados, explicando por que o número de trabalhadores continuou crescendo (Figura 6a) e o tempo de simulação foi menor (cerca de 70 *ticks*).
4. Na **Simulação 4**, embora a dificuldade das tarefas fosse alta, a recompensa também era alta, levando mais trabalhadores habilidosos a permanecer no ambiente enquanto novos trabalhadores entravam (Figura 7a). A presença de mais trabalhadores habilidosos no sistema fez as tarefas serem executadas em menos tempo (cerca de 350 *ticks*).

*Figura 4 – Gráficos do Experimento 1, Simulação 1*  
*Figura 5 – Gráficos do Experimento 1, Simulação 2*  
*Figura 6 – Gráficos do Experimento 1, Simulação 3*  
*Figura 7 – Gráficos do Experimento 1, Simulação 4*  

*(Figuras 4 a 7 não incluídas nesta conversão; consultar o PDF original)*

### 4.2 Experimento 2 – Execução de Tarefas Não Remuneradas

O objetivo foi identificar se havia alterações significativas na quantidade de tarefas executadas ou no número de trabalhadores executando tarefas quando a recompensa das tarefas era sempre zero, variando-se apenas a dificuldade das tarefas. Os parâmetros configurados para o experimento foram (Tabela 3):

| Parâmetro | Simulação 1 | Simulação 2 |
|---|---|---|
| Recompensa Máxima da Tarefa | 0 | 0 |
| Dificuldade Máxima da Tarefa | 5 | 100 |
| Número Inicial de Trabalhadores | 50 | 50 |
| Número Inicial de Tarefas | 50 | 50 |
| Taxa de Adição de Novas Tarefas[^4] | 100% | 100% |
| Quantidade de Novas Tarefas | 2 | 2 |
| Taxa de Adição de Novos Trabalhadores[^4] | 50% | 50% |
| Quantidade de Novos Trabalhadores | 1 | 1 |
| Máximo de Ticks da Simulação | 0 a 8000 | 8001 a 16000 |

*Tabela 3 – Parâmetros de simulação do Experimento 2*

[^4]: A taxa de adição indica a chance percentual de uma nova tarefa ou novo trabalhador ser criado a cada *tick*.

O experimento apresentou os seguintes resultados:

1. Primeiramente, na Simulação 1 do Experimento 1, quando recompensa e dificuldade eram baixas, os trabalhadores executavam as tarefas relativamente rápido por serem fáceis (Figura 4a). Contudo, como praticamente não eram recompensados, seu nível de motivação caía e eles começavam a deixar o ambiente. Vale destacar que, durante a simulação, tanto trabalhadores quanto tarefas tinham taxas constantes de adição (a cada 1 *tick*, 2 tarefas eram criadas com 100% de chance), garantindo que todas as novas tarefas com diferentes dificuldades acabassem sendo executadas por novos trabalhadores com diferentes níveis de habilidade (por isso, na Simulação 1 do Experimento 1, observou-se um aumento de trabalhadores e uma redução de tarefas por volta de 150 *ticks*, como mostra a Figura 4). Porém, foi necessário aumentar o tempo da Simulação 1 do Experimento 2 para observar o comportamento em períodos mais longos — razão pela qual 2 tarefas eram criadas por *tick* (garantindo tarefas sempre disponíveis) e o limite máximo foi estendido para 8000 e depois 16000 *ticks*.
2. Na **Simulação 1 do Experimento 2**, com recompensa zero e dificuldade baixa, executou-se a simulação de 0 a 8000 *ticks* (Figura 8a). O gráfico mostra uma curva de trabalhadores bastante irregular, indicando que muitos trabalhadores entravam e saíam do sistema, embora todas as tarefas fossem executadas (inclusive sem recompensa). A condição de recompensa nula causou a alta rotatividade (*turnover*) de trabalhadores (visível na irregularidade da curva), pois não eram recompensados e, consequentemente, não tinham motivação suficiente para permanecer no ambiente.

   *Figura 8 – Gráficos do Experimento 2, Simulações 1 e 2* *(figura não incluída nesta conversão)*

3. Por fim, na **Simulação 2 do Experimento 2**, com recompensa zero e dificuldade alta, executou-se a simulação de 8001 a 16000 *ticks* (Figura 8a). O gráfico mostra uma curva de trabalhadores ainda mais irregular, indicando maior entrada e saída de trabalhadores no sistema, embora todas as tarefas continuassem sendo executadas. A maior dificuldade das tarefas aumentou a rotatividade dos trabalhadores e ampliou o tempo de espera até que trabalhadores com habilidades mais altas executassem as tarefas.

## 5 Discussão sobre os Resultados Experimentais

Ao executar o Experimento 1 e revisitar a **QP1 (RQ1)**, o Netcrowd forneceu os seguintes *insights* sobre retenção de trabalhadores e tempo de execução das tarefas:

- Tarefas com baixa dificuldade e baixas recompensas tenderam a ser executadas relativamente rápido por trabalhadores com menor habilidade, mas levaram a médias mais baixas de motivação.
- Tarefas com alta dificuldade e baixas recompensas demoraram mais para ser executadas, pois foi necessário esperar mais tempo até que trabalhadores habilidosos entrassem no ambiente e executassem as tarefas difíceis restantes. Devido à alta dificuldade e baixa recompensa, pode ocorrer alta rotatividade (*turnover*) de trabalhadores, isto é, a taxa com que trabalhadores entram e saem do ambiente (por isso a curva do gráfico é menos suave).
- Tarefas com baixa dificuldade e altas recompensas tenderam a ser executadas mais rápido, porque mais trabalhadores (com alta ou baixa habilidade) permaneceram por mais tempo no ambiente, já que as tarefas eram fáceis e a alta recompensa mantinha sua motivação.
- Tarefas com alta dificuldade e altas recompensas também tenderam a ser executadas relativamente rápido, pois mais trabalhadores permaneceram motivados por mais tempo no ambiente.

Ao executar o Experimento 2 e revisitar a **QP2 (RQ2)**, o Netcrowd forneceu os seguintes *insights* sobre a execução de tarefas não remuneradas:

- Tarefas sem recompensa serão executadas eventualmente, independentemente de seu nível de dificuldade, desde que novos trabalhadores continuem sendo adicionados continuamente ao ambiente de *crowdsourcing*.
- Tarefas sem recompensa serão executadas eventualmente; contudo, a rotatividade (*turnover*) dos trabalhadores será maior, pois eles não estarão motivados a permanecer no ambiente.

Os resultados comportamentais dos trabalhadores para retenção e motivação mostraram-se consistentes com dados apresentados por outros pesquisadores, isto é, alterações nos valores de recompensa e dificuldade das tarefas resultaram em mudança imediata na motivação e na retenção dos trabalhadores no ambiente de execução; entretanto, a simplicidade da ABM utilizada neste trabalho não permitiu conclusões satisfatórias sobre o ganho de conhecimento dos trabalhadores, pois todos os gráficos apresentaram valores semelhantes para a habilidade dos trabalhadores. Assim, investigações futuras sobre habilidades utilizando outros algoritmos devem ser consideradas para avaliar melhor essa variável.

Quanto à repetibilidade dos experimentos, a atribuição de valores aleatórios aos atributos de trabalhadores e tarefas (incluindo coordenadas dos *patches*) pode ser controlada no NetLogo definindo uma semente aleatória (*random seed*) no início de cada simulação; contudo, encontrar um bom valor de semente mostrou-se difícil, pois a ferramenta não oferece funcionalidades nativas para avaliar a adequação da semente usada nos experimentos. Portanto, recomendam-se estudos sobre como melhorar a repetibilidade dos experimentos para evitar resultados enviesados.

## 6 Conclusão e Trabalhos Futuros

O estudo do comportamento dos trabalhadores ao usar plataformas de *crowdsourcing* é importante porque esse modelo de negócios tem o poder de canalizar os esforços criativos (ou ociosos) de milhares de usuários dispersos na Internet para a realização de trabalhos coletivos ou resolução de problemas que trazem resultados concretos à sociedade, seja por seus desfechos, seja por seu retorno econômico.

O objetivo deste artigo foi demonstrar que estudos dos princípios básicos que regem a dinâmica de execução de tarefas em plataformas de *crowdsourcing* de microtarefas podem ser iniciados usando uma ferramenta de simulação baseada em agentes que não exige conhecimento avançado de programação. De fato, a modelagem e implementação da simulação utilizada neste trabalho levaram aproximadamente 40 horas (tempo necessário para aprender a linguagem NetLogo, implementar o modelo e realizar testes).

Os experimentos e simulações conduzidos ajudaram a obter *insights* sobre os princípios básicos que regem a dinâmica de execução de tarefas pelos trabalhadores. Verificou-se que alterações nos valores de recompensa e dificuldade das tarefas resultaram em mudança imediata na motivação e retenção dos trabalhadores no ambiente. Recomenda-se que trabalhos futuros com o mesmo modelo aprimorem os experimentos relativos às habilidades dos trabalhadores, já que não foi possível inferir informações conclusivas sobre esse atributo específico.

Também se verificou que o uso de MABS para simular um ambiente de *crowdsourcing* de microtarefas foi útil para confirmar que a implementação de regras comportamentais simples para os trabalhadores (de acordo com seus estágios específicos de vida no ambiente) possibilitou investigar suas capacidades autônomas de tomada de decisão durante a execução das tarefas, apesar da heterogeneidade de trabalhadores e tarefas.

Embora o NetLogo seja uma excelente ferramenta para fins educacionais e para iniciar estudos em MABS com agentes reativos, recomendamos a pesquisadores experientes a modelagem e implementação de ambientes de *crowdsourcing* usando agentes cognitivos em conjunto com ferramentas como o **JaCaMo** (um framework de código aberto para programação multiagente que combina tecnologias para programação de agentes, artefatos e organizações multiagentes). Os principais benefícios de avançar nessa direção estão na possibilidade de utilizar recursos que não se limitam a agentes reativos, como comunicação entre agentes, formação de coalizões e aprimoramento dos atributos das tarefas (ou artefatos do ambiente) para analisar o comportamento dos trabalhadores em plataformas de *crowdsourcing*.

## 7 Bibliografia

Abar, S., Theodoropoulos, G. K., Lemarinier, P., & O'Hare, G. M. P. (2017). Agent Based Modelling and Simulation tools: A review of the state-of-art software. *Computer Science Review, 24*, 13–33. http://doi.org/10.1016/j.cosrev.2017.03.001

Aris, H., & Din, M. M. (2016). Crowdsourcing evolution: Towards a taxonomy of crowdsourcing initiatives. In *2016 IEEE International Conference on Pervasive Computing and Communication Workshops, PerCom Workshops 2016* (pp. 1–6). IEEE. http://doi.org/10.1109/PERCOMW.2016.7457122

Avegliano, P. B. (2008). *Simulação da formação de parcerias entre agentes baseadas no conceito de reputação* (Dissertação de Mestrado). Universidade de São Paulo.

Buecheler, T., Lonigro, R., Füchslin, R., & Pfeifer, R. (2011). Modeling and Simulating Crowdsourcing as a Complex Biological System: Human Crowds Manifesting Collective Intelligence on the Internet. *ECAL 2011. The Eleventh European Conference on the Synthesis and Simulation of Living Systems*, 109–116. Retrieved from http://mitp-web2.mit.edu/sites/default/files/titles/alife/0262297140chap20.pdf

Cheng, J., Teevan, J., Iqbal, S. T., & Bernstein, M. S. (2015). Break It Down: A Comparison of Macro- and Microtasks. In *Proceedings of SIGCHI Conference on Human Factors in Computing (CHI'15)* (pp. 4061–4064). Seoul, Korea: ACM New York. http://doi.org/10.1145/2702123.2702146

Chittilappilly, A. I., Chen, L., & Amer-Yahia, S. (2016). A Survey of General-Purpose Crowdsourcing Techniques. *IEEE Transactions on Knowledge and Data Engineering, 28*(9), 2246–2266. http://doi.org/10.1109/TKDE.2016.2555805

Davidsson, P. (2000). Multi agent based simulation: Beyond social simulation. *Lecture Notes in Computer Science*. Boston, MA, USA: Springer. http://doi.org/10.1007/3-540-44561-7

Difallah, D. E., Catasta, M., Demartini, G., & Cudré-Mauroux, P. (2014). Scaling-up the Crowd: Micro-Task Pricing Schemes for Worker Retention and Latency Improvement. In *Proceeding of the 2nd AAAI Conf. on Human Comput. and Crowdsourcing (HCOMP)* (pp. 50–58). Pittsburgh, Pennsylvania, USA: AAAI Press. http://doi.org/10.13140/2.1.3692.8649

Difallah, D. E., Catasta, M., Demartini, G., Ipeirotis, P. G., & Cudré-Mauroux, P. (2015). The Dynamics of Micro-Task Crowdsourcing Categories and Subject Descriptors. *Proceedings of the 24th International Conference on World Wide Web*, 238–247. http://doi.org/10.1145/2736277.2741685

Doan, A., Ramakrishnan, R., & Halevy, A. Y. (2011). Crowdsourcing systems on the World-Wide Web. *Communications of the ACM, 54*(4), 86–96. http://doi.org/10.1145/1924421.1924442

Estellés-Arolas, E., & González-Ladrón-De-Guevara, F. (2012). Towards an integrated crowdsourcing definition. *Journal of Information Science, 38*(2), 189–200. http://doi.org/10.1177/0165551512437638

Gadiraju, U., & Dietze, S. (2017). Improving learning through achievement priming in crowdsourced information finding microtasks. In *Proceedings of the Seventh International Learning Analytics & Knowledge Conference* (pp. 105–114). New York, NY, USA: ACM. http://doi.org/10.1145/3027385.3027402

Hosseini, M., Shahri, A., Phalp, K., & Ali, R. (2015). Recommendations on adapting crowdsourcing to problem types. In *Proceedings - International Conference on Research Challenges in Information Science* (Vol. 2015–June, pp. 423–433). http://doi.org/10.1109/RCIS.2015.7128904

Howe, J. (2006). The Rise of Crowdsourcing. Retrieved March 25, 2019, from https://www.wired.com/2006/06/crowds/

Jiang, J., An, B., Jiang, Y., Lin, D., Bu, Z., Cao, J., & Hao, Z. (2018). Understanding Crowdsourcing Systems from a Multiagent Perspective and Approach. *ACM Transactions on Autonomous and Adaptive Systems, 13*(2), 1–32. http://doi.org/10.1145/3226028

Jiang, L., Wagner, C., & Nardi, B. (2015). Not Just in it for the Money: A Qualitative Investigation of Workers' Perceived Benefits of Micro-task Crowdsourcing. *Proceedings of the Annual Hawaii International Conference on System Sciences, 2015–March*, 773–782. http://doi.org/10.1109/HICSS.2015.98

Kavaliova, M., Virjee, F., Maehle, N., & Kleppe, I. A. (2016). Crowdsourcing innovation and product development: Gamification as a motivational driver. *Cogent Business and Management, 3*(1), 1–18. http://doi.org/10.1080/23311975.2015.1128132

Machado, L., Prikladnicki, R., Meneguzzi, F., de Souza, C. R. B., & Carmel, E. (2016). Task allocation for crowdsourcing using AI planning, 36–40. http://doi.org/10.1145/2897659.2897666

Marik, V., & McFarlane, D. (2005). Industrial Adoption of Agent-Based. *IEEE Intelligent Systems*, (February), 27–35. http://doi.org/10.1109/MIS.2005.11

Martins, T. C. M., Zambalde, A. L., & Bermejo, P. H. de S. (2019). Crowdsourcing aimed at value innovation. In *Proceedings of the 52nd Hawaii International Conference on System Sciences* (Vol. 6, pp. 2089–2098). https://doi.org/10.24251/HICSS.2019.254

Pilourdault, J., Amer-Yahia, S., Lee, D., & Roy, S. B. (2017). Motivation-Aware Task Assignment in Crowdsourcing. In *Proceedings of the 20th International Conference on Extending Database Technology (EDBT)* (pp. 246–257). Venice, Italy: Open Proceedings. http://doi.org/http://dx.doi.org/10.5441/002/edbt.2017.23

Scekic, O., Dorn, C., & Dustdar, S. (2013). Simulation-based modeling and evaluation of incentive schemes in crowdsourcing environments. *Lecture Notes in Computer Science (Including Subseries Lecture Notes in Artificial Intelligence and Lecture Notes in Bioinformatics), 8185 LNCS*, 167–184. http://doi.org/10.1007/978-3-642-41030-7_11

Tisue, S., & Wilensky, U. (2004). NetLogo: A simple environment for modeling complexity. *Proceedings of the International Conference on Complex Systems*, 1–10. Retrieved from http://citeseerx.ist.psu.edu/viewdoc/summary?doi=10.1.1.170.3719

Tunio, M. Z., Luo, H., Wang, C., Zhao, F., Shao, W., & Pathan, Z. H. (2018). Crowdsourcing software development: Task assignment using PDDL artificial intelligence planning. *Journal of Information Processing Systems, 14*(1), 129–139. http://doi.org/10.3745/JIPS.04.0055

Woodcock, J., Greenhill, A., Holmes, K., Graham, G., Cox, J., Oh, E. Y., & Masters, K. (2017). Crowdsourcing Citizen Science: Exploring Tensions Between Paid Professionals and Users. *Journal of Peer Production*, (10), 1–10.

Wooldridge, M. (2009). *An Introduction to MultiAgent Systems* (2nd ed.). Chichester, United Kingdom: John Wiley & Sons Ltd.

Zou, G., Gil, A., & Tharayil, M. (2014). An agent-based model for crowdsourcing systems. *Proceedings of the 2014 Winter Simulation Conference*, January, 407–418. http://doi.org/10.1109/WSC.2014.7019907

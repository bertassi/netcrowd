# Desafios e Melhorias para o Netcrowd

Este documento reúne ideias de melhorias, extensões e experimentos que estudantes, pesquisadores e colaboradores podem implementar a partir do modelo atual ([src/Netcrowd_CONTECSI_2019.nlogo](../../src/Netcrowd_CONTECSI_2019.nlogo)).

Os desafios estão organizados por nível de complexidade e incluem pontos levantados na discussão e nos trabalhos futuros do [artigo original](../original-paper/multi-agent-based-simulation-of-a-microtask-crowdsourcing-platform-using-netlogo_pt-BR_corrigido.md), além de inspirações da comunidade de simulação baseada em agentes em NetLogo.

---

## Nível Iniciante — Reprodutibilidade, Interface e Documentação

1. **Controle de semente aleatória (*Random Seed*) na interface**
   - **Contexto:** A Seção 5 do artigo aponta a dificuldade de repetir experimentos de forma controlada no NetLogo.
   - **Desafio:** Adicionar um *switch* `UseFixedSeed` e um campo numérico `RandomSeed` na interface, chamando `random-seed RandomSeed` no início de `setup` quando ativado.

2. **Preencher a aba *Info* do modelo `.nlogo`**
   - **Contexto:** Atualmente a aba *Info* de `Netcrowd_CONTECSI_2019.nlogo` contém apenas o texto padrão de exemplo do NetLogo.
   - **Desafio:** Documentar *What is it?*, *How it works*, *How to use it* e *Things to try* diretamente dentro do arquivo `.nlogo`.

3. **Experimentos pré-configurados no BehaviorSpace**
   - **Contexto:** Os Experimentos 1 e 2 do artigo (Tabelas 1, 2 e 3) hoje precisam ser configurados manualmente nos *sliders*, seguindo as receitas de [docs/experiments/README.md](../experiments/README.md).
   - **Desafio:** Salvar experimentos no **BehaviorSpace** do NetLogo 6.0.4 reproduzindo os cenários do artigo com múltiplas repetições e exportação de resultados em CSV.

4. **Controle de velocidade e métricas extras na interface**
   - **Desafio:** Adicionar monitores para taxa de rotatividade (*turnover* de trabalhadores), tempo médio de espera das tarefas e proporção de tarefas aceitas vs. rejeitadas em `CalculateReputation`.

---

## Nível Intermediário — Mecânicas do Modelo e Dinâmica de Agentes

5. **Aprimorar o modelo de evolução de habilidades (*Skills*)**
   - **Contexto:** As Seções 5 e 6 do artigo observam que o modelo simples atual não permitiu conclusões satisfatórias sobre o ganho de conhecimento dos trabalhadores.
   - **Desafio:** Introduzir categorias de microtarefas (ex.: classificação de imagem, tradução, revisão de texto) com habilidades específicas por categoria, ou adicionar decaimento de habilidade por inatividade (*forgetting curve*).

6. **Incorporar distância/latência no cálculo de reputação**
   - **Contexto:** O procedimento `CalculateReputation` recebe o parâmetro `distance_from_task`, mas não o utiliza (uma versão anterior tinha o fator de penalização por distância comentado, removido no commit `df1604d`).
   - **Desafio:** Reativar e calibrar o impacto da distância (ou tempo de resposta) sobre a reputação e analisar como isso altera o critério de maximização `"Reputation"`.

7. **Trabalhadores coordenados (*Taskable*) vs. autônomos (*Non-taskable*)**
   - **Contexto:** Inspirado nos estudos de [Denis Havlik](https://publications.ait.ac.at/en/persons/denis.havlik/) em NetLogo sobre voluntários direcionados e espontâneos ([Taskable volunteers 01](https://www.modelingcommons.org/models/NAIjlye5vl_eVNCunJJpC)).
   - **Desafio:** Criar um modo em que parte dos trabalhadores segue atribuições direcionadas por um coordenador central (*taskable*) enquanto outra parte escolhe tarefas de forma autônoma (*non-taskable*), comparando vazão (*throughput*) e tempo total de execução.

8. **Orçamento do *Crowdsourcer* e precificação dinâmica**
   - **Desafio:** Definir um orçamento limitado para o solicitante e criar regras de precificação dinâmica que aumentem `taskReward` para tarefas difíceis que ficarem muito tempo sem execução.

9. **Prazos (*Deadlines*) e lotes de tarefas (*Batches*)**
   - **Desafio:** Atribuir um tempo de vida máximo às tarefas (expiração caso não sejam executadas a tempo) e testar o impacto de chegadas em rajadas (*batches*) em vez de chegada uniforme por tick.

10. **Portabilidade para versões recentes do NetLogo (6.4+ / 7.x) e NetLogo Web**
    - **Desafio:** Validar e documentar eventuais ajustes necessários para rodar o modelo sem avisos tanto nas versões mais novas do NetLogo Desktop quanto no NetLogo Web.

---

## Nível Avançado — Controle de Qualidade, Participação Humana e Agentes Cognitivos

11. **Controle de qualidade por redundância e consenso**
    - **Desafio:** Fazer com que cada microtarefa precise ser executada por $k$ trabalhadores distintos, agregando os resultados por voto majoritário ou média ponderada pela reputação (`workerReputation`) antes de considerar a tarefa concluída.

12. **Simulação participativa com HubNet**
    - **Contexto:** Inspirado na atividade [Managing the Volunteers (NetLogo e HubNet)](https://www.modelingcommons.org/models/managing-the-volunteers-netlogo-and-hubnet-activit/P4z-nMv3jV93YETpTexXm), de Denis Havlik.
    - **Desafio:** Criar uma versão **HubNet** do Netcrowd em que participantes humanos assumam o papel de *crowdsourcers* (ajustando recompensas e prioridades em tempo real) ou de trabalhadores competindo por tarefas.

13. **Migração para agentes cognitivos (ex.: JaCaMo / BDI)**
    - **Contexto:** Sugestão explícita da Seção 6 do artigo original para pesquisas avançadas.
    - **Desafio:** Reimplementar o ambiente de microtarefas utilizando agentes cognitivos (por exemplo, em **JaCaMo**), permitindo comunicação entre trabalhadores, formação de coalizões, estratégias de reputação mútua e modelagem de artefatos de ambiente mais ricos.

---

## Como Contribuir

Se você implementar algum desses desafios ou tiver novas ideias:

1. Faça um *fork* do repositório e crie uma *branch* descritiva (ex.: `feat/random-seed-control`).
2. Mantenha o modelo testado e documente o experimento ou parâmetro adicionado.
3. Abra um *Pull Request* descrevendo a hipótese testada, o que mudou e os resultados observados.

# Status

## A conferir

- Conferir se `busy_workers` e a remoção de links fora do raio em `AssignTask` precisam de revisão: os dois TODOs questionam a necessidade da variável e a execução desse trecho, sem resultado de teste registrado — fonte: [modelo, procedimento AssignTask](../src/Netcrowd_CONTECSI_2019.nlogo), comentários TODO.
- Verificar o comportamento dos monitores de médias e do gráfico `Task Difficulty x Task Reward` quando não há tarefas: as médias dos monitores não têm guarda e as penas do gráfico verificam trabalhadores, embora calculem médias de tarefas; não houve reprodução no NetLogo nesta visita — fonte: [modelo, interface MONITOR e PLOT](../src/Netcrowd_CONTECSI_2019.nlogo).

## Tarefas abertas

| id | título | estado | depende de | indispensável | evidência |
|---|---|---|---|---|---|
| T-001 | Adicionar resumo dos parâmetros de simulação (README anterior, commit 4439415, seção Pendências) | TODO | | | |
| T-002 | Documentar métricas e gráficos gerados pelo modelo (README anterior, commit 4439415, seção Pendências) | TODO | | | |
| T-003 | Incluir exemplo de cenário e resultados esperados (README anterior, commit 4439415, seção Pendências) | TODO | | | |
| T-004 | Confirmar compatibilidade com versões recentes do NetLogo (README anterior, commit 4439415, seções Limitações Conhecidas e Pendências) | TODO | | | |

## Verificações pendentes

- Executar `setup` e `go` no NetLogo Desktop; a visita verificou apenas a estrutura do arquivo, sem execução funcional, pois o NetLogo não está disponível no ambiente — fonte: [README, Como executar no NetLogo Desktop](../README.md#como-executar-no-netlogo-desktop) e [modelo](../src/Netcrowd_CONTECSI_2019.nlogo).
- Confirmar compatibilidade e execução no NetLogo Web — fonte: README anterior, commit `4439415`, seções Como Executar No NetLogo Web e Limitações Conhecidas; [instruções de carregamento](../README.md#carregar-no-netlogo-web).

## Débitos técnicos

- Em `MoveWorker`, ao mudar `SearchNearestTask` de verdadeiro para falso com tarefas atribuídas, `ask out-task_link-neighbors [ die ]` elimina as tarefas vizinhas, embora o comentário descreva remover apenas os links; defeito identificado por leitura do código, sem reprodução em execução nesta visita — fonte: [modelo, procedimento MoveWorker](../src/Netcrowd_CONTECSI_2019.nlogo).

## Decisões em aberto

- O critério `Motivation` deve continuar desempatando tarefas de maior recompensa pela distância? O código faz esse desempate, mas um TODO questiona a importância da proximidade; a intenção precisa ser confirmada — fonte: [modelo, procedimento FindTask, ramo Motivation](../src/Netcrowd_CONTECSI_2019.nlogo), comentário TODO.

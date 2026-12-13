# Experimentos com o Netcrowd

Esta página reúne experimentos que podem ser feitos com o modelo atual ([src/Netcrowd_CONTECSI_2019.nlogo](../../src/Netcrowd_CONTECSI_2019.nlogo)) **sem alterar o código**: basta ajustar os controles da aba **Interface**. Para ideias que exigem mudar o modelo, consulte [docs/challenges/README.md](../challenges/README.md).

A descrição de cada controle está na seção [Parâmetros de Simulação](../../README.md#parâmetros-de-simulação) do README, e a de cada gráfico e monitor, na seção [Métricas e Gráficos](../../README.md#métricas-e-gráficos).

---

## Antes de começar: resultados repetíveis

O modelo sorteia posições, motivação, habilidade, dificuldade e recompensa. Duas execuções com os mesmos controles podem, portanto, dar resultados diferentes. Para repetir um resultado exatamente, fixe a semente aleatória antes do `setup`:

1. No *Command Center* (parte inferior da aba **Interface**), digite `random-seed 42` e pressione Enter.
2. Clique em **Setup** e depois em **Execute**.

Com a mesma semente e os mesmos controles, a simulação se repete passo a passo. Para comparar cenários com mais segurança, rode cada um com várias sementes (por exemplo, 1, 2 e 3) e compare as médias.

Para rodar muitas combinações automaticamente, use o **BehaviorSpace** (menu *Tools*): no campo de *setup commands*, informe `random-seed behaviorspace-run-number` seguido de `setup` em outra linha, e escolha as variáveis a variar e as métricas a registrar (por exemplo, `count workers`, `count tasks` e `globalExecutedTasks`).

---

## Parte 1 – Reproduzir os experimentos do artigo

Os dois experimentos do [artigo original](../original-paper/multi-agent-based-simulation-of-a-microtask-crowdsourcing-platform-using-netlogo_pt-BR_corrigido.md) (Seção 4) usam os mesmos parâmetros fixos (Tabela 1 do artigo, acrescida de `EnableTickCount = On`, sem o qual o limite de *ticks* não é aplicado):

`Degrees = 30`, `WorkerTaskPerceptionRadius = 4`, `SearchNearestTask = On`, `AvoidTaskExecutionConcurrence = On`, `AdjustWorkerStep = On`, `WorkerMaxMotivation = 100`, `WorkerMaxSkill = 100`, `ForceEndlessMotivation = Off`, `EnableTickCount = On` e `MaxSimulationTicks = 1000`.

O artigo não informa as sementes usadas; os tempos abaixo são aproximados e variam de uma execução para outra.

### Experimento 1 – Recompensa e dificuldade

**Pergunta:** como recompensa e dificuldade das tarefas afetam a retenção de trabalhadores e o tempo de execução?

**Controles comuns às quatro simulações:** `InitialWorkersAmount = 50`, `InitialTasksAmount = 50`, `AddNewTasksRate = 50%`, `NewTasksAmount = 2`, `AddNewWorkersRate = 50%` e `NewWorkersAmount = 1`.

| Simulação | `TaskMaxReward` | `TaskMaxDifficulty` | Resultado relatado no artigo |
|---|---|---|---|
| 1 | 5 | 5 | Tarefas executadas rápido, mas a motivação cai e os trabalhadores saem; a simulação termina em cerca de 300 *ticks*. |
| 2 | 5 | 100 | Trabalhadores pouco habilidosos saem cedo e as tarefas difíceis esperam a chegada de trabalhadores mais habilidosos; cerca de 1000 *ticks*. |
| 3 | 100 | 5 | A motivação sobe, os trabalhadores permanecem e novos entram; as tarefas terminam em cerca de 70 *ticks*. |
| 4 | 100 | 100 | A recompensa alta mantém trabalhadores habilidosos no ambiente; cerca de 350 *ticks*. |

**O que observar:** gráficos *Remaining Tasks x Workers Amount* e *Worker Motivation x Skill x Reputation*.

### Experimento 2 – Tarefas não remuneradas

**Pergunta:** tarefas sem pagamento ainda são executadas?

Com `TaskMaxReward = 0`, as tarefas não pagam nada. O trabalhador só as executa movido pela motivação que trouxe ao entrar na plataforma, que cai a cada passo e não é reposta pela execução.

| Simulação | `TaskMaxReward` | `TaskMaxDifficulty` | `MaxSimulationTicks` |
|---|---|---|---|
| 1 | 0 | 5 | 8000 |
| 2 | 0 | 100 | (o artigo registra os *ticks* 8001 a 16000) |

**Controles comuns:** `InitialWorkersAmount = 50`, `InitialTasksAmount = 50`, `AddNewTasksRate = 100%`, `NewTasksAmount = 2`, `AddNewWorkersRate = 50%` e `NewWorkersAmount = 1`.

O controle `MaxSimulationTicks` vai até 10000. Uma forma de cobrir o intervalo da Simulação 2 é rodar com `EnableTickCount = Off` e interromper a execução manualmente (clicando de novo em **Execute**).

**Resultado relatado no artigo:** as tarefas continuam sendo executadas, desde que novos trabalhadores continuem chegando, mas a rotatividade (*turnover*) é alta, o que aparece como uma curva irregular de trabalhadores; com dificuldade alta, a rotatividade e a espera pelas tarefas aumentam.

**O que observar:** gráfico *Remaining Tasks x Workers Amount* e o histograma *motivation histogram*.

---

## Parte 2 – Novas perguntas com os controles atuais

Os experimentos abaixo não foram feitos no artigo; os resultados estão em aberto. Para cada um, mantenha os demais controles como na Parte 1 e varie apenas o que está indicado.

### 1. Qual critério de escolha de tarefa funciona melhor?

- **Variar:** `MaximizationCriterium` entre `"None"`, `"Motivation"`, `"Skill"` e `"Reputation"`.
- **Observar:** monitor *Executed Tasks* ao final, número de trabalhadores ativos e médias de motivação e habilidade.
- **Pista:** `"Motivation"` prioriza tarefas de maior recompensa, `"Skill"` as mais difíceis que o trabalhador consegue fazer, `"Reputation"` as que mais aumentam sua reputação e `"None"` apenas a mais próxima.

### 2. O que muda quando dois trabalhadores podem disputar a mesma tarefa?

- **Variar:** `AvoidTaskExecutionConcurrence` entre `On` e `Off`.
- **Observar:** tempo até acabarem as tarefas e motivação média; com `Off`, vários trabalhadores podem caminhar até a mesma tarefa e só o primeiro a executa.

### 3. Como a forma de aprender afeta a plataforma?

- **Variar:** `SkillLearningCurveType` entre `"Linear"`, `"Ln"` e `"Sigmoid"`, de preferência com `TaskMaxDifficulty` alta (por exemplo, 100).
- **Observar:** curva de habilidade no gráfico *Worker Motivation x Skill x Reputation* e o tempo para as tarefas difíceis serem executadas.

### 4. Enxergar mais longe ajuda?

- **Variar:** `WorkerTaskPerceptionRadius` (por exemplo, 2, 4, 8 e 15).
- **Observar:** tarefas executadas e tempo de simulação. Ative `ShowWorkerSplotch` para ver o raio de cada trabalhador.

### 5. Trabalho voluntário ou trabalho mal pago?

- **Variar:** `TaskMaxReward` entre 0, 1, 5 e 20, com a mesma dificuldade.
- **Observar:** rotatividade de trabalhadores (irregularidade da curva) e tarefas pendentes ao longo do tempo. Uma recompensa pequena já muda o comportamento em relação a nenhuma recompensa?

### 6. A plataforma precisa de gente nova o tempo todo?

- **Variar:** `AddNewWorkersRate` (por exemplo, 0%, 25%, 50% e 100%) com recompensa baixa.
- **Observar:** se a execução de tarefas para quando deixam de chegar trabalhadores.

### 7. Linha de base sem cansaço

- **Variar:** `ForceEndlessMotivation` entre `Off` e `On`.
- **Observar:** com `On`, a motivação nunca cai e ninguém sai; a comparação mostra quanto do resultado se deve à perda de motivação.

---

## Compartilhar resultados

Se você fizer algum desses experimentos, registre os controles usados, as sementes e os gráficos obtidos. Para propor um novo experimento ou relatar resultados, abra uma *issue* ou um *Pull Request* no repositório.

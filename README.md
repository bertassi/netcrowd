# Netcrowd

Simulador multiagente desenvolvido em **NetLogo** para estudar a dinâmica de uma plataforma de **crowdsourcing de microtarefas**. No ambiente simulado, trabalhadores (agentes reativos) procuram tarefas, criam vínculos direcionados (`task_link` do trabalhador para a tarefa) e as executam de acordo com sua habilidade, motivação e reputação.

O projeto foi apresentado na **16th International Conference on Information Systems and Technology Management (CONTECSI)**, em 29 de maio de 2019, em São Paulo, Brasil (DOI: `10.5748/16CONTECSI/SOC-6329`).

---

## Artigo Original

O artigo que fundamenta este simulador está disponível em [docs/original-paper](docs/original-paper):

- [Versão original em inglês (PDF)](docs/original-paper/multi-agent-based-simulation-of-a-microtask-crowdsourcing-platform-using-netlogo_en-US_original.pdf)
- [Versão corrigida em inglês (Markdown)](docs/original-paper/multi-agent-based-simulation-of-a-microtask-crowdsourcing-platform-using-netlogo_en-US_corrected.md)
- [Tradução corrigida em português (pt-BR, Markdown)](docs/original-paper/multi-agent-based-simulation-of-a-microtask-crowdsourcing-platform-using-netlogo_pt-BR_corrigido.md)

---

## Como Executar

### NetLogo Desktop (recomendado: versão 6.0.4)

O modelo foi desenvolvido e validado para o **NetLogo 6.0.4**.

1. Baixe e instale o NetLogo 6.0.4 em <https://ccl.northwestern.edu/netlogo/6.0.4/>.
2. Abra o arquivo [src/Netcrowd_CONTECSI_2019.nlogo](src/Netcrowd_CONTECSI_2019.nlogo).
3. Ajuste os controles desejados na aba **Interface**.
4. Clique em **Setup** (`setup`) para inicializar o ambiente.
5. Clique em **Execute** (`go` contínuo) para rodar a simulação ou **Step** (`go` passo a passo) para avançar 1 tick por vez.

### NetLogo Web

1. Acesse <https://netlogoweb.org/launch>.
2. Selecione **Upload a Model** e carregue [src/Netcrowd_CONTECSI_2019.nlogo](src/Netcrowd_CONTECSI_2019.nlogo).

> **Dica de velocidade:** para acompanhar a simulação mais devagar no NetLogo Desktop, arraste a barra de velocidade (*Speed Slider*) acima da área gráfica para a esquerda (**`slower`**) ou utilize o botão **Step**.

---

## Parâmetros de Simulação

Todos os controles ficam disponíveis diretamente na aba **Interface** do modelo:

### População Inicial e Recriação Dinâmica
| Parâmetro | Tipo | Faixa / Opções | Descrição |
|---|---|---|---|
| `InitialWorkersAmount` | Slider | `1` – `1000` | Quantidade inicial de trabalhadores criados no `setup`. |
| `InitialTasksAmount` | Slider | `1` – `1000` | Quantidade inicial de tarefas criadas no `setup`. |
| `AddNewWorkersRate` | Slider | `0%` – `100%` | Probabilidade (por tick) de entrada de novos trabalhadores. |
| `NewWorkersAmount` | Slider | `0` – `30` | Quantidade de trabalhadores adicionados quando o sorteio ocorre. |
| `AddNewTasksRate` | Slider | `0%` – `100%` | Probabilidade (por tick) de chegada de novas tarefas. |
| `NewTasksAmount` | Slider | `0` – `30` | Quantidade de tarefas adicionadas quando o sorteio ocorre. |

### Trabalhadores, Tarefas e Ambiente
| Parâmetro | Tipo | Faixa / Opções | Descrição |
|---|---|---|---|
| `WorkerTaskPerceptionRadius` | Slider | `1` – `15` | Raio de percepção (em *patches*) para busca de tarefas. |
| `Degrees` | Slider | `15` – `180` | Ângulo máximo de rotação aleatória do trabalhador sem tarefa atribuída. |
| `WorkerMaxMotivation` | Slider | `1` – `100` | Teto de motivação dos trabalhadores. |
| `WorkerMaxSkill` | Slider | `1` – `100` | Teto de habilidade dos trabalhadores. |
| `WorkerMaxReputation` | Slider | `1` – `100` | Teto de reputação dos trabalhadores. |
| `TaskMaxDifficulty` | Slider | `1` – `100` | Dificuldade máxima sorteada para novas tarefas. |
| `TaskMaxReward` | Slider | `0` – `100` | Recompensa máxima sorteada para novas tarefas. A recompensa sorteada é sempre pelo menos `1`; com `0`, toda tarefa paga `1`. |

### Estratégia, Aprendizado e Tempo
| Parâmetro | Tipo | Opções | Descrição |
|---|---|---|---|
| `SearchNearestTask` | Switch | `On` / `Off` | Quando ligado, busca tarefas no raio de percepção; quando desligado, executa tarefas encontradas ao acaso pelo caminho. |
| `MaximizationCriterium` | Chooser | `"None"`, `"Motivation"`, `"Skill"`, `"Reputation"` | Critério de escolha da tarefa dentro do raio (usado quando `SearchNearestTask` está ligado). |
| `SkillLearningCurveType` | Chooser | `"Linear"`, `"Ln"`, `"Sigmoid"` | Curva de ganho de habilidade do trabalhador após concluir uma tarefa. |
| `AvoidTaskExecutionConcurrence` | Switch | `On` / `Off` | Impede que mais de um trabalhador se vincule à mesma tarefa simultaneamente. |
| `AdjustWorkerStep` | Switch | `On` / `Off` | Arredonda as coordenadas do trabalhador após cada passo para facilitar o encontro exato com o *patch* da tarefa. |
| `EnableTickCount` | Switch | `On` / `Off` | Ativa a parada automática ao atingir `MaxSimulationTicks`. |
| `MaxSimulationTicks` | Slider | `100` – `10000` | Limite máximo de *ticks* quando `EnableTickCount` está ligado. |

### Depuração e Visualização
| Parâmetro | Tipo | Descrição |
|---|---|---|
| `ShowWorkersPath` | Switch | Ativa o rastro de movimento dos trabalhadores. |
| `ShowWorkerSplotch` | Switch | Destaca em cinza os *patches* dentro do raio de percepção dos trabalhadores. |
| `ShowTaskSplotch` | Switch | Destaca em laranja os *patches* ocupados por tarefas. |
| `ShowWorkerLinkedTask` | Switch | Exibe ou oculta os links direcionados (`task_link`) entre trabalhadores e tarefas. |
| `ForceEndlessMotivation` | Switch | Mantém a motivação constante (impede decaimento e saída de trabalhadores). |
| `debug` | Switch | Imprime logs detalhados de cada passo no *Command Center*. |

---

## Métricas e Gráficos

### Monitores da Interface
- **Contadores (`Amounts`)**: `Workers` (trabalhadores ativos), `Active Tasks` (tarefas pendentes) e `Executed Tasks` (total acumulado de tarefas concluídas).
- **Médias das Tarefas (`Tasks Averages`)**: `Difficulty` (dificuldade média) e `Reward` (recompensa média).
- **Médias dos Trabalhadores (`Workers Averages`)**: `Motivation`, `Skill` e `Reputation` médios (exibem `0` quando não há agentes ativos).

### Gráficos (`Plots`)
1. **Remaining Tasks x Workers Amount**: evolução temporal do total de tarefas restantes e trabalhadores ativos.
2. **Worker Motivation x Skill x Reputation**: evolução das médias de motivação, habilidade e reputação dos trabalhadores ao longo dos *ticks*.
3. **Task Difficulty x Task Reward**: evolução das médias de dificuldade e recompensa das tarefas restantes.
4. **Remaining Tasks x Motivation**: comparação entre o total de tarefas pendentes e a motivação média dos trabalhadores.
5. **motivation histogram**: distribuição instantânea da motivação entre os trabalhadores ativos.
6. **plot 1**: diagrama de fase relacionando `count workers` (eixo X) e `count tasks` (eixo Y).

---

## Exemplo de Cenário e Resultados Esperados

Baseado no **Experimento 1** do artigo original, você pode comparar o efeito da recompensa na retenção de trabalhadores:

1. Configure os parâmetros fixos: `InitialWorkersAmount = 50`, `InitialTasksAmount = 50`, `AddNewTasksRate = 50%`, `NewTasksAmount = 2`, `AddNewWorkersRate = 50%`, `NewWorkersAmount = 1`, `SearchNearestTask = On`, `AvoidTaskExecutionConcurrence = On`, `AdjustWorkerStep = On`, `ForceEndlessMotivation = Off`, `EnableTickCount = On` e `MaxSimulationTicks = 1000`.
2. **Cenário A (baixa dificuldade e baixa recompensa):** ajuste `TaskMaxDifficulty = 5` e `TaskMaxReward = 5`, clique em **Setup** e **Execute**.
   - **Resultado esperado:** as tarefas são executadas rapidamente, mas a motivação média cai e os trabalhadores deixam o ambiente, encerrando a simulação em cerca de 300 *ticks*.
3. **Cenário B (baixa dificuldade e alta recompensa):** repita alterando apenas `TaskMaxReward = 100`.
   - **Resultado esperado:** a motivação média sobe rapidamente, mantendo os trabalhadores na plataforma enquanto novos trabalhadores entram; as tarefas são concluídas bem mais rápido (cerca de 70 *ticks*).

---

## Estrutura do Projeto

```text
netcrowd-2019/
├── src/
│   └── Netcrowd_CONTECSI_2019.nlogo   # Código-fonte, interface e formas do modelo (NetLogo 6.0.4)
├── docs/
│   ├── challenges/
│   │   └── README.md                  # Desafios e ideias de melhorias para contribuidores
│   └── original-paper/                # Artigo CONTECSI 2019 (PDF, MD en-US e MD pt-BR)
├── control/
│   ├── STATUS.md                      # Estado atual, tarefas e verificações pendentes
│   └── historico.md                   # Registro cronológico das alterações do repositório
├── AGENTS.md                          # Instruções de controle para agentes
├── CLAUDE.md                          # Referência para agentes
├── LICENSE                            # Licença GNU GPLv3
└── README.md
```

---

## Como Citar

**Código-fonte do simulador:**
```text
Bertassi, E. (2019). Netcrowd - A Multiagent-Based Simulator of a Microtask Crowdsourcing Platform (Version 1.0) [Source Code]. Retrieved from https://github.com/bertassi/netcrowd-2019.
```

**Artigo científico (CONTECSI 2019):**
```text
Simonette, M., Spina, E., & Bertassi, E. (2019). Multi-Agent-Based Simulation of a Microtask Crowdsourcing Platform Using NetLogo. 16th International Conference on Information Systems and Technology Management (CONTECSI). DOI: 10.5748/16CONTECSI/SOC-6329.
```

---

## Licença

GNU General Public License v3.0. Consulte [LICENSE](LICENSE).

---

<sub>**Inspiração e referências:** Este simulador foi inspirado nos modelos em NetLogo desenvolvidos por [Denis Havlik](https://publications.ait.ac.at/en/persons/denis.havlik/) (AIT Austrian Institute of Technology; perfil no [ResearchGate](https://www.researchgate.net/profile/Denis-Havlik)), voltados a *crowdsourcing*, *crowd tasking* e gestão de voluntários em cenários de crise e observação de anomalias — em especial os modelos publicados no Modeling Commons: [Taskable volunteers 01](https://www.modelingcommons.org/models/NAIjlye5vl_eVNCunJJpC) e [Managing the Volunteers (NetLogo e HubNet)](https://www.modelingcommons.org/models/managing-the-volunteers-netlogo-and-hubnet-activit/P4z-nMv3jV93YETpTexXm). Para ideias de evolução e novos experimentos com o Netcrowd, consulte [docs/challenges/README.md](docs/challenges/README.md).</sub>

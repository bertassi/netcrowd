; Variáveis globais da simulação.
globals [
  globalExecutedTasks   ; Contador acumulado de tarefas executadas
  globalActiveTasks     ; Contador de tarefas ativas (reservado/não utilizado no fluxo atual)
  workerColor           ; Cor padrão dos trabalhadores
  taskColor             ; Cor padrão das tarefas
  taskLinkColor         ; Cor padrão dos links entre trabalhador e tarefa
  workerSplotchColor    ; Cor de destaque do raio de percepção do trabalhador
  taskSplotchColor patchColor ; Cor de destaque da tarefa e cor padrão do fundo (patches)
  workerSize            ; Tamanho visual dos trabalhadores
  taskSize              ; Tamanho visual das tarefas
  linkSize              ; Espessura visual dos links
  workerShape           ; Forma visual dos trabalhadores
  taskShape             ; Forma visual das tarefas
  labelColor            ; Cor dos rótulos exibidos sobre os agentes
  maximizationCriteria  ; Variável auxiliar global (não utilizada no fluxo atual)
]

;;--------------------------------------------------------------------------------------------------------

; Definição da raça (breed) dos trabalhadores.
breed [workers worker]

; Atributos individuais de cada trabalhador.
workers-own
[
  workerMotivation      ; Nível atual de motivação do trabalhador (decresce a cada passo)
  workerSkill           ; Nível de habilidade do trabalhador (cresce ao executar tarefas)
  workerReputation      ; Reputação acumulada do trabalhador
]

;;--------------------------------------------------------------------------------------------------------

; Definição da raça (breed) das tarefas.
breed [tasks task]

; Atributos individuais de cada tarefa.
tasks-own
[
  taskDifficulty          ; Dificuldade exigida para executar a tarefa
  taskReward              ; Recompensa em motivação oferecida ao trabalhador
  taskReputation          ; Reputação estimada no momento da descoberta da tarefa
  taskDistanceFromWorker  ; Distância calculada entre a tarefa e o trabalhador avaliador
  taskXCord               ; Coordenada X inteira atribuída à tarefa
  taskYCord               ; Coordenada Y inteira atribuída à tarefa
  isAssigned?             ; Flag de atribuição (o controle efetivo usa task_links)
]

;;--------------------------------------------------------------------------------------------------------

; Definição dos links direcionados (do trabalhador para a tarefa atribuída).
directed-link-breed [ task_links task_link ]

;;--------------------------------------------------------------------------------------------------------

; Inicializa as variáveis globais e garante valores padrão para controles da interface.
to SetupGlobals

  ; Zera os contadores globais da simulação.
  set globalExecutedTasks 0
  set globalActiveTasks 0

  ; Define a cor padrão dos patches (fundo do ambiente).
  set patchColor black

  ; Define aparência padrão dos trabalhadores.
  set workerShape "person"
  set workerColor yellow
  set workerSize 1
  set workerSplotchColor grey

  ; Define aparência padrão das tarefas.
  set taskShape "target"
  set taskColor red
  set taskSize 1
  set taskSplotchColor orange

  ; Define aparência padrão dos links.
  set taskLinkColor workerColor
  set linkSize 0.2

  ; Define a cor dos rótulos dos agentes.
  set labelColor white

  ; Inicializa variável auxiliar de critério de maximização.
  set maximizationCriteria 0

  ; Em algumas aberturas do arquivo no NetLogo, controles da interface podem iniciar zerados
  ; ou vazios; os blocos abaixo garantem valores mínimos seguros para evitar erros em execução.

  if (Degrees = 0)
  [ set Degrees 30 ]

  if (WorkerTaskPerceptionRadius = 0)
  [ set WorkerTaskPerceptionRadius 5]

  if(WorkerMaxMotivation = 0)
  [ set WorkerMaxMotivation 100]

  if(WorkerMaxSkill = 0)
  [set WorkerMaxSkill 100 ]

  if(WorkerMaxReputation = 0)
  [ set WorkerMaxReputation 100]

  if(InitialWorkersAmount = 0)
  [ set InitialWorkersAmount 1]

  if(InitialTasksAmount = 0)
  [ set InitialTasksAmount 1]

  if(TaskMaxDifficulty = 0)
  [ set TaskMaxDifficulty 1]

  if(MaxSimulationTicks = 0)
  [ set MaxSimulationTicks 1000]

  if(SkillLearningCurveType = "")
  [ set SkillLearningCurveType "Ln"]

  if (MaximizationCriterium = "")
  [ set MaximizationCriterium "None"]

end

;;--------------------------------------------------------------------------------------------------------

; Pinta todos os patches com a cor de fundo definida para o ambiente.
to SetupEnvironment

  ask patches
  [ set pcolor patchColor ]

end

;;--------------------------------------------------------------------------------------------------------

; Cria a população inicial de trabalhadores conforme o slider InitialWorkersAmount.
to SetupWorkers

  createWorkers InitialWorkersAmount

end

;---------------------------------------------------------------------------------------------------------

; Cria a população inicial de tarefas conforme o slider InitialTasksAmount.
to SetupTasks

  createTasks InitialTasksAmount

end

;;--------------------------------------------------------------------------------------------------------

; Procedimento modular para criar novos trabalhadores a partir de qualquer ponto do código.
; workersAmount : quantidade de trabalhadores a criar.
to CreateWorkers [workersAmount]

  set-default-shape workers workerShape

  ; Garante que o total de trabalhadores no ambiente nunca ultrapasse 1000.
  if (((count workers) + workersAmount) > 1000)
  [
    set workersAmount 1000 - (count workers)
  ]

  ; Cria os trabalhadores com atributos iniciais aleatórios dentro dos limites configurados.
  if (count workers <= 1000)
  [
    create-workers workersAmount
    [
      setxy random-xcor random-ycor
      set label-color labelColor
      set color workerColor
      set size workerSize

      ; Motivação e habilidade iniciais aleatórias entre 1 e os valores máximos definidos.
      set workerMotivation random WorkerMaxMotivation + 1
      set workerSkill random WorkerMaxSkill + 1

      ; A reputação começa sempre no nível mínimo (1) e evolui conforme o desempenho nas tarefas.
      set workerReputation 1

      ; Garante que motivação e habilidade nunca iniciem zeradas.
      while [ (workerMotivation = 0) or (workerSkill = 0) ]
      [
        if workerMotivation = 0
        [ set workerMotivation 1 ]

        if workerSkill = 0
        [ set workerSkill 1 ]
      ]

      ; Quando ForceEndlessMotivation está ativo, não exibe o rótulo numérico de motivação.
      ifelse (ForceEndlessMotivation = true)
      [ set label "" ]
      [ set label workerMotivation ]
    ]
  ]

end

;;--------------------------------------------------------------------------------------------------------

; Procedimento modular para criar novas tarefas a partir de qualquer ponto do código.
; tasksAmount : quantidade de tarefas a criar.
to CreateTasks [tasksAmount]

  set-default-shape tasks taskShape

  ; Garante que o total de tarefas no ambiente nunca ultrapasse 1000.
  if (((count tasks) + tasksAmount) > 1000)
  [
    set tasksAmount 1000 - (count tasks)
  ]

  ; Cria as tarefas em posições inteiras livres (no máximo uma tarefa por patch).
  if (count tasks <= 1000)
  [
    create-tasks tasksAmount
    [
      ; Arredonda as coordenadas para evitar desalinhamento entre trabalhador e tarefa.
      set taskXCord round random-xcor
      set taskYCord round random-ycor

      ; Evita sobreposição: procura outro patch se já houver uma tarefa no local sorteado.
      while [any? tasks-on patch taskXCord taskYCord]
      [
        set taskXCord round random-xcor
        set taskYCord round random-ycor
      ]

      setxy taskXCord taskYCord

      set label-color labelColor
      set color taskColor
      set size taskSize

      ; Dificuldade e recompensa iniciais aleatórias entre 1 e os valores máximos configurados.
      set taskDifficulty random TaskMaxDifficulty + 1
      set taskReward random TaskMaxReward + 1

      set taskReputation 0
      set taskDistanceFromWorker 0

      ; Garante que dificuldade e recompensa sejam pelo menos 1.
      while [ (taskDifficulty = 0) or (taskReward = 0) ]
      [
        if (taskDifficulty = 0)
        [ set taskDifficulty random TaskMaxDifficulty + 1 ]

        if (taskReward = 0)
        [ set taskReward random TaskMaxReward + 1 ]
      ]
      ; Exibe a recompensa da tarefa como rótulo no ambiente.
      set label taskReward
    ]
  ]
end

;;--------------------------------------------------------------------------------------------------------

; Simula a entrada contínua de novos trabalhadores na plataforma com probabilidade AddNewWorkersRate (%).
to AddWorkers

  let valor random 100

  if (random 100) < AddNewWorkersRate
  [ CreateWorkers NewWorkersAmount ]

end

;;--------------------------------------------------------------------------------------------------------

; Simula a chegada contínua de novas tarefas na plataforma com probabilidade AddNewTasksRate (%).
to AddTasks

  let valor random 100

  if (random 100) < AddNewTasksRate
  [ CreateTasks NewTasksAmount ]

end

;;--------------------------------------------------------------------------------------------------------

; Ativa ou desativa a caneta dos trabalhadores para visualizar suas trajetórias no ambiente.
to ShowWorkerPath

  ifelse ShowWorkersPath
  [ ask workers [ pen-down ]]
  [ ask workers [ pen-up ]]

end

;;--------------------------------------------------------------------------------------------------------

; Destaca os patches que contêm tarefas (recurso visual de depuração).
to MakeTaskSplotch

  ifelse ShowTaskSplotch
  [
    ask tasks
    [
      ask patch-here
      [
        set pcolor taskSplotchColor
      ]
    ]
  ]
  [
    ask patches
    [
      if pcolor = taskSplotchColor
      [
        set pcolor patchColor
      ]
    ]
  ]

end

;;--------------------------------------------------------------------------------------------------------

; Destaca os patches dentro do raio de percepção (WorkerTaskPerceptionRadius) de cada trabalhador.
to MakeWorkerSplotch

  ifelse ShowWorkerSplotch
  [
    clear-patches

    ask workers
    [
      ask patches in-radius WorkerTaskPerceptionRadius
      [
        set pcolor workerSplotchColor
      ]
    ]
  ]
  [
    ask patches
    [
      if pcolor = workerSplotchColor
      [
        set pcolor patchColor
      ]
    ]
  ]

end

;;--------------------------------------------------------------------------------------------------------

; Ajusta MaximizationCriterium para "None" quando SearchNearestTask está desligado,
; pois sem busca direcionada os trabalhadores executam tarefas aleatoriamente pelo caminho.
to CheckMaximizationCriteria

  if (SearchNearestTask = false)
  [
    set MaximizationCriterium "None"
  ]

end

;---------------------------------------------------------------------------------------------------------

; Inicializa toda a simulação (botão Setup).
to setup

  ; Limpa globais, ticks, agentes, patches, desenhos, gráficos e saída.
  clear-all

  ; Garante consistência entre SearchNearestTask e MaximizationCriterium.
  CheckMaximizationCriteria

  SetupGlobals
  SetupEnvironment
  SetupWorkers
  SetupTasks

  ; Reinicia o contador de ticks e inicializa os gráficos.
  reset-ticks

end

;;--------------------------------------------------------------------------------------------------------

; Executa um passo (tick) da simulação (botões Execute e Step).
to go

  if (debug)
  [print "" type "##--------------------------- Step " type ticks print " ---------------------------##" print ""]

  ; Mantém consistência do critério de maximização caso SearchNearestTask mude em execução.
  CheckMaximizationCriteria

  ; Atualiza recursos visuais de depuração (rastros e áreas de percepção/tarefa).
  ShowWorkerPath
  MakeWorkerSplotch
  MakeTaskSplotch

  ; Ciclo principal dos agentes: atribuir tarefas, executar tarefas e mover trabalhadores.
  AssignTask
  ExecuteTask
  MoveWorker

  ; Entrada dinâmica de novos trabalhadores e tarefas (simulação em regime contínuo).
  AddWorkers
  AddTasks

  if (debug) [ print "" type "##------------------------- End Step " type ticks print " -------------------------##" print ""]

  ; Verifica condição de parada sem limite de ticks (para quando zerar trabalhadores ou tarefas).
  if (EnableTickCount = false)
  [
    ifelse ((count workers = 0) or (count tasks = 0))
    [
      if (count workers = 0) [ print "" type "#################### End of Simulation -> Reached 0 Workers in " type ticks print " ticks ####################" print ""]
      if (count tasks = 0) [ print "" type "#################### End of Simulation -> Reached 0 Tasks in " type ticks print " ticks ####################" print ""]

      stop
    ]
    [ tick ]
  ]

  ; Verifica condição de parada com limite máximo de ticks (MaxSimulationTicks).
  if (EnableTickCount = true)
  [
    ifelse ((count workers = 0) or (count tasks = 0) or (ticks = MaxSimulationTicks))
    [
      if (count workers = 0) [ print "" type "#################### End of Simulation -> Reached 0 Workers in " type ticks print " ticks ####################" print ""]
      if (count tasks = 0) [ print "" type "#################### End of Simulation -> Reached 0 Tasks in " type ticks print " ticks ####################" print ""]
      if (ticks = MaxSimulationTicks) [ print "" type "#################### End of Simulation -> Reached MaxSimulationTicks in " type ticks print " ticks ####################" print ""]

      stop
    ]
    [ tick ]
  ]

end

;;---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
;;---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
;;---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
;;---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
;;---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

; Calcula a variação de reputação do trabalhador ao executar uma tarefa.
; Valores maiores de motivação, habilidade, reputação atual e dificuldade geram melhor pontuação.
; Retorna valor positivo se o trabalho for aceito ou negativo se for rejeitado.
to-report CalculateReputation [worker_motivation worker_skill worker_current_reputation task_difficulty distance_from_task]

  let skillGrade 0       ; Faixa de habilidade: 1 (Novice), 2 (Associate), 3 (Senior)
  let reputationGrade 0  ; Faixa de reputação: 1 (Novice), 2 (Associate), 3 (Senior)

  ; Pontuação logarítmica ponderada (maior peso para dificuldade da tarefa e reputação atual).
  let reputation round ln (((1 * worker_motivation) +
                    (2 * worker_skill) +
                    (3 * worker_current_reputation) +
                    (4 * task_difficulty) ) / 10)

  ; Classifica a habilidade do trabalhador em Novice (1-33), Associate (34-66) ou Senior (67-100).
  if ((1 <= worker_skill) and (worker_skill <= 33))
  [
    set skillGrade 1
  ]

  if ((34 <= worker_skill) and (worker_skill <= 66))
  [
    set skillGrade 2
  ]

  if ((67 <= worker_skill) and (worker_skill <= 100))
  [
    set skillGrade 3
  ]

  ; // ---------------------- // ---------------------- //

  ; Classifica a reputação atual do trabalhador em Novice (1-33), Associate (34-66) ou Senior (67-100).
  if ((1 <= worker_current_reputation) and (worker_current_reputation <= 33))
  [
    set reputationGrade 1
  ]

  if ((34 <= worker_current_reputation) and (worker_current_reputation <= 66))
  [
    set reputationGrade 2
  ]

  if ((67 <= worker_current_reputation) and (worker_current_reputation <= 100))
  [
    set reputationGrade 3
  ]

  ; // ---------------------- // ---------------------- //

  ; Regra de aceitação/rejeição do trabalho conforme a soma dos níveis de habilidade e reputação:
  ; >= 5: sempre aceito; = 4: 50% de chance; <= 3: sempre rejeitado (reputação negativa).
  if ((skillGrade + reputationGrade) >= 5)
  [
    report reputation ; Trabalho aceito
  ]

  if ((skillGrade + reputationGrade) = 4)
  [
    ifelse (random 100 >= 50)
    [
      report reputation ; Trabalho aceito
    ]
    [
      report reputation * -1 ; Trabalho rejeitado
    ]
  ]

  if ((skillGrade + reputationGrade) <= 3)
  [
    report reputation * -1 ; Trabalho rejeitado
  ]

end

;;--------------------------------------------------------------------------------------------------------

; Seleciona a próxima tarefa para o trabalhador informado, de acordo com o MaximizationCriterium.
; Considera apenas tarefas dentro de WorkerTaskPerceptionRadius com dificuldade <= workerSkill.
to-report FindTask [currentWorker]

  let nearestTask 0

  ask currentWorker
  [
    let tmpWorkerSkill workerSkill
    let tmpWorkerMotivation workerMotivation
    let tmpWorkerReputation workerReputation
    let parameter 0
    let tasksSet nobody

    let tmpTaskDistanceFromWorker 0
    let tmpTaskReputation 0

    if (debug)
    [type "----- Tasks Nearby Worker " type who print " -----"]

; ############################################################################### maximize MOTIVATION ########################################################################################

    ;; To maximizeMOTIVATION the worker should priorize tasks with higher REWARDS (considering his skills)
    if (MaximizationCriterium = "Motivation")
    [
      ifelse (AvoidTaskExecutionConcurrence)
      [
        ; Pego todas as tarefas que podem ser executadas pelo trabalhador, mas que estejam dentro do seu raio de ação e que não estejam sendo executadas por outros.
        set tasksSet tasks with [ (taskDifficulty <= tmpWorkerSkill) and (distance myself <= WorkerTaskPerceptionRadius) and not any? in-task_link-neighbors]
      ]
      [
        ; Pego todas as tarefas que podem ser executadas pelo trabalhador, mas que estejam dentro do seu raio de ação.
        set tasksSet tasks with [ (taskDifficulty <= tmpWorkerSkill) and (distance myself <= WorkerTaskPerceptionRadius)]
      ]

      ; Aproveito para calcular a reputação mo momento da descoberta da tarefa.
      ask tasksSet
      [
        set taskDistanceFromWorker distance myself
        set taskReputation CalculateReputation tmpWorkerMotivation tmpWorkerSkill tmpWorkerReputation taskDifficulty taskDistanceFromWorker

        if (debug)
        [type "MAX-MOTIVATION - Task(" type who type"): Difficulty=" type taskDifficulty type " ; Reward=" type taskReward type " ; Reputation=" type taskReputation type "; Distance from Worker=" print taskDistanceFromWorker]
      ]

      if (debug)
      [print ""]

      ; Do conjunto original de tarefas, pego as tarefas com a maior recompensa.
      let agentsWithMaxReward tasksSet with-max [ taskReward ]

      ; Do conjunto das tarefas com maior recompensa, desempata pelas que estão mais próximas dentro do raio de ação.
      let agentsWithMinDistanceFromWorker agentsWithMaxReward with-min [ taskDistanceFromWorker ]

      let tempNearestTask min-one-of (agentsWithMinDistanceFromWorker)
      [
        taskDistanceFromWorker
      ]

      if (debug)
      [
        if (tempNearestTask != nobody)
        [
          ask tempNearestTask
          [
            type "Best task to assign - Task(" type who type "): Difficulty=" type taskDifficulty type " ; Reward=" type taskReward type " ; Reputation=" type taskReputation type " ; Distance from worker=" print taskDistanceFromWorker print ""
          ]
        ]
      ]

      set nearestTask tempNearestTask
    ]

; ############################################################################### maximize SKILL ########################################################################################

    ;; To maximizeSKILL the worker should priorize tasks with higher DIFFICULTY levels (considering his skills)
    if (MaximizationCriterium = "Skill")
    [
      ifelse (AvoidTaskExecutionConcurrence)
      [
        ; Pego todas as tarefas que podem ser executadas pelo trabalhador, mas que estejam dentro do seu raio de ação e que não estejam sendo executadas por outros.
        set tasksSet tasks with [ (taskDifficulty <= tmpWorkerSkill) and (distance myself <= WorkerTaskPerceptionRadius) and not any? in-task_link-neighbors]
      ]
      [
        ; Pego todas as tarefas que podem ser executadas pelo trabalhador, mas que estejam dentro do seu raio de ação.
        set tasksSet tasks with [ (taskDifficulty <= tmpWorkerSkill) and (distance myself <= WorkerTaskPerceptionRadius)]
      ]

      ; Aproveito para calcular a reputação mo momento da descoberta da tarefa.
      ask tasksSet
      [
        set taskDistanceFromWorker distance myself
        set taskReputation CalculateReputation tmpWorkerMotivation tmpWorkerSkill tmpWorkerReputation taskDifficulty taskDistanceFromWorker

        if (debug)
        [type "MAX-SKILL - Task(" type who type"): Difficulty=" type taskDifficulty type " ; Reward=" type taskReward type " ; Reputation=" type taskReputation type "; Distance from Worker=" print taskDistanceFromWorker]
      ]

      if (debug)
      [print ""]

      ; Do conjunto original de tarefas, pego as tarefas com a maior dificuldade.
      let agentsWithMaxDifficulty tasksSet with-max [ taskDifficulty ]

      ; Do conjunto das tarefas com maior difuculdade, pego aquelas que estão mais próximas.
      let agentsWithMinDistanceFromWorker agentsWithMaxDifficulty with-min [ taskDistanceFromWorker ]

      ;; To maximizeSKILL the worker should priorize tasks with MAX difficulty (considering his skills). Pego a tarefa que possui a maior dificuldade e a menor distância.
      let tempNearestTask min-one-of (agentsWithMinDistanceFromWorker)
      [
        taskDistanceFromWorker
      ]

      if (debug)
      [
        if (tempNearestTask != nobody)
        [
          ask tempNearestTask
          [
            type "Best task to assign - Task(" type who type "): Difficulty=" type taskDifficulty type " ; Reward=" type taskReward type " ; Reputation=" type taskReputation type " ; Distance from worker=" print taskDistanceFromWorker print ""
          ]
        ]
      ]

      set nearestTask tempNearestTask
    ]

; ############################################################################### maximize REPUTATION ########################################################################################

    ;; To maximizeREPUTATION
    if (MaximizationCriterium = "Reputation")
    [
      ifelse (AvoidTaskExecutionConcurrence)
      [
        ; Pego todas as tarefas que podem ser executadas pelo trabalhador, mas que estejam dentro do seu raio de ação e que não estejam sendo executadas por outros.
        set tasksSet tasks with [ (taskDifficulty <= tmpWorkerSkill) and (distance myself <= WorkerTaskPerceptionRadius) and not any? in-task_link-neighbors]
      ]
      [
        ; Pego todas as tarefas que podem ser executadas pelo trabalhador, mas que estejam dentro do seu raio de ação.
        set tasksSet tasks with [ (taskDifficulty <= tmpWorkerSkill) and (distance myself <= WorkerTaskPerceptionRadius)]
      ]

      ; Aproveito para calcular a reputação mo momento da descoberta da tarefa.
      ask tasksSet
      [
        set taskDistanceFromWorker 0
        set taskReputation 0

        set taskDistanceFromWorker distance myself
        set taskReputation CalculateReputation tmpWorkerMotivation tmpWorkerSkill tmpWorkerReputation taskDifficulty taskDistanceFromWorker

        if (debug)
        [type "MAX-REPUTATION - Task(" type who type"): Difficulty=" type taskDifficulty type " ; Reward=" type taskReward type " ; Reputation=" type taskReputation type "; Distance from Worker=" print taskDistanceFromWorker]

      ]

      if (debug)
      [print ""]

      ; Do conjunto original de tarefas, pego as tarefas com a maior reputação.
      let agentsWithMaxReputation tasksSet with-max [ taskReputation ]

      ; Do conjunto das tarefas com maior reputação, pego aquelas que estão mais próximas.
      let agentsWithMinDistanceFromWorker agentsWithMaxReputation with-min [ taskDistanceFromWorker ]

      ;; To maximizeREPUTATION the worker should priorize tasks with MAX EstimateReputation (considering his skills). Pego a tarefa que possui a maior reputação e a menor distância possível.
      let tempNearestTask min-one-of (agentsWithMinDistanceFromWorker)
      [
        taskDistanceFromWorker
      ]

      if (debug)
      [
        if (tempNearestTask != nobody)
        [
          ask tempNearestTask
          [
            type "Best task to assign - Task(" type who type "): Difficulty=" type taskDifficulty type " ; Reward=" type taskReward type " ; Reputation=" type taskReputation type " ; Distance from worker=" print taskDistanceFromWorker print ""
          ]
        ]
      ]

      set nearestTask tempNearestTask
    ]

; ############################################################################### SEM MAXIMIZAÇÃO ########################################################################################

    ; Sem critério de maximização: escolhe apenas a tarefa elegível mais próxima.
    if (MaximizationCriterium = "None")
    [
        ifelse (AvoidTaskExecutionConcurrence)
        [
          ; Pego todas as tarefas que podem ser executadas pelo trabalhador, mas que estejam dentro do seu raio de ação e que não estejam sendo executadas por outros.
          set tasksSet tasks with [ (taskDifficulty <= tmpWorkerSkill) and (distance myself <= WorkerTaskPerceptionRadius) and not any? in-task_link-neighbors]
        ]
        [
          ; Pego todas as tarefas que podem ser executadas pelo trabalhador, mas que estejam dentro do seu raio de ação.
          set tasksSet tasks with [ (taskDifficulty <= tmpWorkerSkill) and (distance myself <= WorkerTaskPerceptionRadius)]
        ]

      ; Aproveito para calcular a reputação mo momento da descoberta da tarefa.
      ask tasksSet
      [
        set taskDistanceFromWorker 0
        set taskReputation 0

        set taskDistanceFromWorker distance myself
        set taskReputation CalculateReputation tmpWorkerMotivation tmpWorkerSkill tmpWorkerReputation taskDifficulty taskDistanceFromWorker

        if (debug)
        [type "NO MAXIMIZATION - Task(" type who type"): Difficulty=" type taskDifficulty type " ; Reward=" type taskReward type " ; Reputation=" type taskReputation type " ; Distance from Worker=" print taskDistanceFromWorker]

      ]

      if (debug)
      [print ""]

      ; Simplesmente executo a tarefa mais próxima.
      let tempNearestTask min-one-of (tasksSet)
      [
        taskDistanceFromWorker
      ]

      if (debug)
      [
        if (tempNearestTask != nobody)
        [
          ask tempNearestTask
          [
            type "Best task to assign - Task(" type who type "): Difficulty=" type taskDifficulty type " ; Reward=" type taskReward type " ; Reputation=" type taskReputation type " ; Distance from worker=" print taskDistanceFromWorker print ""
          ]
        ]
      ]

      set nearestTask tempNearestTask
    ]

; #######################################################################################################################################################################

  ]

  report nearestTask

end

;;--------------------------------------------------------------------------------------------------------

; Atribui tarefas disponíveis aos trabalhadores livres criando links direcionados (task_link).
to AssignTask

  ; Quando SearchNearestTask está desligado, os trabalhadores não recebem atribuição prévia:
  ; executam as tarefas conforme as encontram aleatoriamente pelo caminho.
  if (SearchNearestTask = true)
  [
    ; Trabalhadores livres são aqueles sem nenhum link de saída para tarefa.
    let free_workers workers with [not any? out-task_link-neighbors]

    ; Trabalhadores que já possuíam link antes da rodada de atribuição acima.
    let busy_workers workers with [any? out-task_link-neighbors]

    ask free_workers
    [
      let assigned_task FindTask self

      if (assigned_task != nobody)
      [
        ; O link indica para onde o worker deve rumar para executar uma tarefa.
        create-task_link-to assigned_task
        [
          set color taskLinkColor
          set thickness linkSize

          ; Quando a tarefa é selecionada ela ganha a cor do link até que seja executada.
          ask other-end
          [ set color taskLinkColor ]

          ifelse(ShowWorkerLinkedTask = false)
          [ hide-link ]
          [ show-link ]

        ]
      ]
    ]

    ; Código para assegurar que se o link do trabalhador com a tarefa ficar fora do raio de atuação
    ; (por exemplo, se WorkerTaskPerceptionRadius for reduzido durante a simulação ou houver cruzamento de borda),
    ; o link será desfeito e a cor original da tarefa restaurada.
    ask busy_workers
    [
      ask my-out-task_links
      [
        if (link-length > WorkerTaskPerceptionRadius)
        [
          ask other-end
          [ set color taskColor ]
          die
        ]
      ]
    ]
  ]

end

;;--------------------------------------------------------------------------------------------------------

; Faz os trabalhadores executarem as tarefas atribuídas (SearchNearestTask = true)
; ou quaisquer tarefas encontradas no patch atual (SearchNearestTask = false).
to ExecuteTask

  ; Indica se a tarefa foi efetivamente executada neste passo.
  let taskExecuted? false

  ; Com SearchNearestTask ligado, cada trabalhador ocupado só executa a tarefa ligada a ele.
  if (SearchNearestTask = true)
  [
    ; Seleciona apenas trabalhadores ocupados (que possuem task_link de saída).
    let busy_workers workers with [any? out-task_link-neighbors]

    ask busy_workers
    [
      ; Variáveis temporárias necessárias para compartilhar atributos entre contextos distintos
      ; (trabalhador, tarefa, patch e link).
      let tmpWorkerMotivation workerMotivation
      let tmpWorkerSkill workerSkill
      let tmpWorkerReputation workerReputation
      let tmpWorkerXCor 0
      let tmpWorkerYCor 0
      let workerID 0

      let tmpTaskDifficulty 0
      let tmpTaskReward 0
      let tmpTaskReputation 0
      let tmpTaskXCor 0
      let tmpTaskYCor 0
      let taskID 0

      ; Obtém ID e coordenadas do trabalhador (contexto do trabalhador).
      set tmpWorkerXCor xcor
      set tmpWorkerYCor ycor
      set workerID who

      if (debug)
      [ type "Worker(" type workerID type ")- Coordinates: (" type tmpWorkerXCor type ", " type tmpWorkerYCor print ")" ]

      ; Acessa os atributos da tarefa atribuída através do link de saída.
      ask my-out-task_links
      [
        ask other-end
        [
          ; Obtém ID e coordenadas da tarefa (contexto da tarefa).
          set tmpTaskXCor xcor
          set tmpTaskYCor ycor
          set taskID who

          if (debug)
          [ type "Task(" type taskID type ")- Coordinates: (" type tmpTaskXCor type ", " type tmpTaskYCor print ")" print ""]
        ]
      ]

      ; Arredonda a posição do trabalhador para alinhar exatamente às coordenadas inteiras da tarefa
      ; quando ele já estiver sobre o patch correspondente.
      if ((round tmpWorkerXCor = tmpTaskXCor) and (round tmpWorkerYCor = tmpTaskYCor))
      [
        setxy tmpTaskXCor tmpTaskYCor

        set tmpWorkerXCor xcor
        set tmpWorkerYCor ycor

        if (debug)
        [ type "Worker(" type workerID type ") corrected its coordinates to: (" type xcor type ", " type ycor print ")"]
      ]

      ; Se o trabalhador está exatamente nas coordenadas da tarefa, tenta executá-la.
      if ((tmpWorkerXCor = tmpTaskXCor) and (tmpWorkerYCor = tmpTaskYCor))
      [
        ; Como não há duas tarefas no mesmo patch, existe no máximo uma tarefa neste local.
        ask tasks-on patch xcor ycor
        [
          set tmpTaskDifficulty taskDifficulty
          set tmpTaskReward taskReward
          set tmpTaskReputation taskReputation

          ; O trabalhador só executa a tarefa se sua habilidade for >= dificuldade da tarefa.
          if (tmpWorkerSkill >= tmpTaskDifficulty)
          [
            set taskExecuted? true

            if (debug)
            [
              let distanceFromWorker distance myself
              set tmpTaskReputation CalculateReputation tmpWorkerMotivation tmpWorkerSkill tmpWorkerReputation taskDifficulty distanceFromWorker
              type "Worker(" type workerID type ") executed Task(" type taskID type "): Difficulty=" type taskDifficulty type " ; Reward=" type taskReward type " ; Reputation=" type tmpTaskReputation type " ; Distance from Worker=" print distanceFromWorker print ""
            ]

            ask patch xcor ycor
            [
              if (ShowTaskSplotch)
              [
                ifelse (ShowWorkerSplotch)
                [ set pcolor workerSplotchColor ]
                [ set pcolor patchColor ]
              ]
            ]

            ; Remove a tarefa do ambiente para indicar que foi concluída.
            die
          ]

          ; Caso o trabalhador não tenha habilidade suficiente, desfaz o vínculo e mantém a tarefa.
          if (tmpWorkerSkill < tmpTaskDifficulty)
          [
            set taskExecuted? false
            set color taskColor
            ask my-links
            [ die ]
          ]
        ]

        ; Atualiza contador global e atributos do trabalhador após a execução bem-sucedida.
        if (taskExecuted? = true)
        [
          set globalExecutedTasks globalExecutedTasks + 1

          ; Aumenta a habilidade do trabalhador conforme a curva de aprendizado selecionada (Linear, Ln ou Sigmoid).
          if (SkillLearningCurveType = "Linear")
          [
            set workerSkill ( workerSkill + tmpTaskDifficulty )
          ]
          if (SkillLearningCurveType = "Ln")
          [
            set workerSkill ( workerSkill + (ln tmpTaskDifficulty ) )
          ]
          if (SkillLearningCurveType = "Sigmoid")
          [
            set workerSkill (workerSkill + (1 / ( 1 + (exp ( (-1) * tmpTaskDifficulty ) ) ) ) )
          ]

          ; Limita workerSkill ao teto WorkerMaxSkill.
          if (workerSkill > WorkerMaxSkill)
          [ set workerSkill WorkerMaxSkill]

          ; Atualiza a reputação do trabalhador e garante os limites [1, WorkerMaxReputation].
          set workerReputation workerReputation + tmpTaskReputation

          if (workerReputation > WorkerMaxReputation)
          [ set workerReputation WorkerMaxReputation]

          if (workerReputation < 1)
          [ set workerReputation 1]

          ; Recompensa a motivação do trabalhador (quando ForceEndlessMotivation está desligado).
          if (not ForceEndlessMotivation)
          [
            set workerMotivation workerMotivation + tmpTaskReward

            if (workerMotivation > WorkerMaxMotivation)
            [ set workerMotivation WorkerMaxMotivation ]

            set label workerMotivation
          ]
        ]
      ]
    ]
  ]

  ; Com SearchNearestTask desligado, o trabalhador executa qualquer tarefa compatível
  ; no patch por onde estiver passando (sem critério de maximização).
  if (SearchNearestTask = false)
  [
    ask workers
    [
      let tmpWorkerMotivation workerMotivation
      let tmpWorkerSkill workerSkill
      let tmpWorkerReputation workerReputation
      let workerID who

      let tmpTaskDifficulty 0
      let tmpTaskReward 0
      let tmpTaskReputation 0
      let taskID 0

      let distanceFromWorker 0

      ; Se existir alguma tarefa onde o trabalhador estiver passando ele a executa (se possuir habilidade
      ; para tal).
      ; If theres a task
      if (any? tasks-on patch xcor ycor)
      [
        ; Lembrando que a simulação nunca coloca mais de uma tarefa no mesmo patch. Então não é preciso se preocupar
        ; com superposição de tarefas.
        let currentTask tasks-on patch xcor ycor

        ; Remember that this code avoids the creation of two tasks on the same patch.
        ; Therefore, there will br only one task per patch.
        ask currentTask
        [
          ifelse (tmpWorkerSkill >= taskDifficulty)
          [
            set tmpTaskDifficulty taskDifficulty
            set tmpTaskReward taskReward
            set tmpTaskReputation CalculateReputation tmpWorkerMotivation tmpWorkerSkill tmpWorkerReputation taskDifficulty distanceFromWorker
            set taskID who


            if (debug)
            [
              type "Worker(" type workerID type ") executed Task(" type taskID type "): Difficulty=" type taskDifficulty type " ; Reward=" type taskReward type " ; Reputation=" type tmpTaskReputation type " ; Distance from Worker=" print distanceFromWorker print ""
            ]

            if (ShowTaskSplotch)
            [
              ifelse (ShowWorkerSplotch)
              [ set pcolor workerSplotchColor ]
              [ set pcolor patchColor ]
            ]

            set taskExecuted? true

            ; Kills the task to indicate that it has been executed and, then, update ther worker's attri-
            ; butes.
            die
          ]
          [
            set taskExecuted? false
          ]
        ]

        ; If the task was marked as executed...
        if (taskExecuted? = true)
        [
          ; Update the globalExecutedTasks
          set globalExecutedTasks globalExecutedTasks + 1

          ; In this simulation environment, workerSkill will always increase.  It  is  assumed  that  the
          ; worker will never loose his skills. By default, we choosed to use a averaged  learning  curve
          ; (based  on "ln") to indicate slow skill increases at first followed by larger  skill  increa-
          ; ses, and  then successively smaller ones later, as the learning activity reaches  its  limit.
          ; However, we offer 3 types of learning curves: linear, ln, and sigmoid (i.e. 1 /(1+exp(-x)) ).
          if (SkillLearningCurveType = "Linear")
          [
            set workerSkill ( workerSkill + tmpTaskDifficulty )
          ]
          if (SkillLearningCurveType = "Ln")
          [
            set workerSkill ( workerSkill + (ln tmpTaskDifficulty ) )
          ]
          if (SkillLearningCurveType = "Sigmoid")
          [
            set workerSkill (workerSkill + (1 / ( 1 + (exp ( (-1) * tmpTaskDifficulty ) ) ) ) )
          ]

          ; The workerSkill cannot be higher than WorkerMaxSkill.
          if (workerSkill > WorkerMaxSkill)
          [ set workerSkill WorkerMaxSkill]

          ; Set the workerReputation that has been calculated.
          set workerReputation workerReputation + tmpTaskReputation

          ; The workerReputation cannot be higher than WorkerMaxReputation.
          if (workerReputation > WorkerMaxReputation)
          [ set workerReputation WorkerMaxReputation]

          ; The workerReputation cannot be lower than 1.
          if (workerReputation < 1)
          [ set workerReputation 1]

          ; In the real world, workers need to be motivated with some reward. For debuggig  purposes,  we
          ; can turn off the motivation verification.
          if (not ForceEndlessMotivation)
          [
            ; The reward increases the worker's motivation.
            set workerMotivation workerMotivation + tmpTaskReward

            ; The workerMotivation cannot be higher than WorkerMaxMotivation.
            if (workerMotivation > WorkerMaxMotivation)
            [ set workerMotivation WorkerMaxMotivation ]

            ; Updates the worker's motivation label being shown in the simulation.
            set label workerMotivation
          ]
        ]
      ]
    ]
  ]

end

;;--------------------------------------------------------------------------------------------------------

; Movimenta todos os trabalhadores pelo ambiente e atualiza o decaimento de motivação.
to MoveWorker

  ask workers
  [
    ; Com SearchNearestTask ligado: segue em direção à tarefa atribuída ou vaga aleatoriamente se estiver livre.
    if (SearchNearestTask = true)
    [
      ifelse (any? out-task_link-neighbors)
      [
        face one-of out-task_link-neighbors
      ]
      [
        ifelse (random 100 >= 50)
        [ left random Degrees ]
        [ right random Degrees ]
      ]
    ]

    ; Com SearchNearestTask desligado: remove links residuais (preservando as tarefas) e vaga aleatoriamente.
    if (SearchNearestTask = false)
    [
      if (any? out-task_link-neighbors)
      [
        ask my-out-task_links
        [
          ask other-end
          [ set color taskColor ]
          die
        ]
      ]

      ifelse (random 100 >= 50)
      [ left random Degrees ]
      [ right random Degrees ]
    ]

    forward 1

    ; Opcionalmente arredonda as coordenadas do trabalhador para facilitar o encontro exato com o patch da tarefa.
    if (AdjustWorkerStep)
    [ setxy (round xcor) (round ycor) ]

    ; Se ForceEndlessMotivation estiver ativo, a motivação não decai e o rótulo permanece oculto.
    if (ForceEndlessMotivation = true)
    [ set label "" ]

    ; Caso contrário, cada passo reduz 1 ponto de motivação; ao chegar a 0 ou menos, o trabalhador sai da plataforma.
    if (ForceEndlessMotivation = false)
    [
      set workerMotivation workerMotivation - 1

      if (workerMotivation > 0)
      [
        set label workerMotivation
      ]

      if (workerMotivation <= 0)
      [ die ]
    ]
  ]

end
@#$#@#$#@
GRAPHICS-WINDOW
204
10
764
571
-1
-1
16.73
1
10
1
1
1
0
1
1
1
-16
16
-16
16
0
0
1
ticks
30.0

BUTTON
767
505
880
538
Setup
setup
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

BUTTON
767
538
825
571
Execute
go
T
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

BUTTON
825
538
880
571
Step
go
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

SLIDER
7
428
198
461
InitialWorkersAmount
InitialWorkersAmount
1
1000
1.0
1
1
u
HORIZONTAL

SLIDER
7
462
198
495
InitialTasksAmount
InitialTasksAmount
1
1000
245.0
1
1
u
HORIZONTAL

MONITOR
767
28
881
73
Workers
count workers
2
1
11

MONITOR
767
115
881
160
Executed Tasks
globalExecutedTasks
2
1
11

MONITOR
767
71
881
116
Active Tasks
count tasks
2
1
11

SWITCH
8
30
199
63
ShowWorkersPath
ShowWorkersPath
1
1
-1000

SWITCH
8
69
199
102
SearchNearestTask
SearchNearestTask
1
1
-1000

SLIDER
8
101
199
134
Degrees
Degrees
15
180
30.0
15
1
degree
HORIZONTAL

TEXTBOX
9
10
186
28
Workers Setup Controls
11
0.0
1

TEXTBOX
8
410
183
428
Initial Workers and Tasks Amounts
11
0.0
1

SWITCH
381
601
562
634
ShowWorkerSplotch
ShowWorkerSplotch
1
1
-1000

SLIDER
8
143
199
176
WorkerTaskPerceptionRadius
WorkerTaskPerceptionRadius
1
15
4.0
1
1
u
HORIZONTAL

TEXTBOX
208
583
371
601
Tasks Recriation Controls
11
0.0
1

SWITCH
570
634
751
667
ForceEndlessMotivation
ForceEndlessMotivation
1
1
-1000

SWITCH
381
634
562
667
ShowTaskSplotch
ShowTaskSplotch
1
1
-1000

SWITCH
570
601
751
634
ShowWorkerLinkedTask
ShowWorkerLinkedTask
1
1
-1000

SLIDER
205
700
357
733
AddNewWorkersRate
AddNewWorkersRate
0
100
0.0
5
1
%
HORIZONTAL

SLIDER
205
601
357
634
AddNewTasksRate
AddNewTasksRate
0
100
0.0
5
1
%
HORIZONTAL

TEXTBOX
769
10
846
28
Amounts
11
0.0
1

TEXTBOX
769
308
919
326
Workers Averages
11
0.0
1

TEXTBOX
770
177
920
195
Tasks Averages
11
0.0
1

MONITOR
768
199
880
244
Difficulty
ifelse-value (count tasks != 0) [ mean [taskDifficulty] of tasks ] [ 0 ]
2
1
11

MONITOR
767
245
880
290
Reward
ifelse-value (count tasks != 0) [ mean [taskReward] of tasks ] [ 0 ]
2
1
11

MONITOR
767
421
880
466
Reputation
ifelse-value (count workers != 0) [ mean [workerReputation] of workers ] [ 0 ]
2
1
11

MONITOR
767
331
880
376
Motivation
ifelse-value (count workers != 0) [ mean [workerMotivation] of workers ] [ 0 ]
2
1
11

MONITOR
767
376
880
421
Skill
ifelse-value (count workers != 0) [ mean [workerSkill] of workers ] [ 0 ]
2
1
11

TEXTBOX
205
680
355
698
Workers Recriation Controls
11
0.0
1

TEXTBOX
383
583
533
601
Debug Controls
11
0.0
1

PLOT
921
26
1316
218
Remaining Tasks x Workers Amount
ticks
amount
0.0
10.0
0.0
10.0
true
true
"" ""
PENS
"Tasks" 1.0 0 -13345367 true "" "plot count tasks"
"Workers" 1.0 0 -2674135 true "" "plot count workers"

PLOT
921
419
1316
611
Task Difficulty x Task Reward
ticks
u
0.0
10.0
0.0
10.0
true
true
"" ""
PENS
"Difficulty" 1.0 0 -2674135 true "" "if count tasks != 0\n[plot mean [taskDifficulty] of tasks]\n"
"Reward" 1.0 0 -10899396 true "" "if count tasks != 0\n[plot mean [taskReward] of tasks]\n"

TEXTBOX
10
506
160
524
Amount of Ticks per Simulation
11
0.0
1

PLOT
921
220
1316
417
Worker Motivation x Skill x Reputation
ticks
amount
0.0
10.0
0.0
10.0
true
true
"" ""
PENS
"Motivation" 1.0 0 -2674135 true "" "if count workers != 0\n[plot mean [workerMotivation] of workers]\n"
"Skill" 1.0 0 -10899396 true "" "if count workers != 0\n[plot mean [workerSkill] of workers]\n"
"Reputation" 1.0 0 -13345367 true "" "if count workers != 0\n[plot mean [workerReputation] of workers]\n"

SLIDER
8
257
199
290
WorkerMaxReputation
WorkerMaxReputation
1
100
100.0
1
1
NIL
HORIZONTAL

SLIDER
8
189
199
222
WorkerMaxMotivation
WorkerMaxMotivation
1
100
100.0
1
1
NIL
HORIZONTAL

SLIDER
8
223
199
256
WorkerMaxSkill
WorkerMaxSkill
1
100
100.0
1
1
NIL
HORIZONTAL

TEXTBOX
9
307
190
325
Task Setup Controls
11
0.0
1

SLIDER
7
329
199
362
TaskMaxDifficulty
TaskMaxDifficulty
1
100
1.0
1
1
NIL
HORIZONTAL

SLIDER
7
364
199
397
TaskMaxReward
TaskMaxReward
0
100
100.0
1
1
NIL
HORIZONTAL

SLIDER
8
563
197
596
MaxSimulationTicks
MaxSimulationTicks
100
10000
100.0
100
1
NIL
HORIZONTAL

SLIDER
205
734
357
767
NewWorkersAmount
NewWorkersAmount
0
30
0.0
5
1
NIL
HORIZONTAL

SLIDER
205
635
357
668
NewTasksAmount
NewTasksAmount
0
30
0.0
5
1
NIL
HORIZONTAL

PLOT
1330
21
1725
218
Remaining Tasks x Motivation
ticks
amount
0.0
100.0
0.0
500.0
true
true
"" ""
PENS
"Tasks" 1.0 0 -13345367 true "" "plot count tasks"
"Motivation" 1.0 0 -2674135 true "" "if count workers != 0\n[plot mean [workerMotivation] of workers]"

SWITCH
570
682
806
715
AvoidTaskExecutionConcurrence
AvoidTaskExecutionConcurrence
0
1
-1000

SWITCH
570
716
806
749
AdjustWorkerStep
AdjustWorkerStep
0
1
-1000

SWITCH
767
469
880
502
debug
debug
1
1
-1000

SWITCH
8
528
197
561
EnableTickCount
EnableTickCount
1
1
-1000

CHOOSER
8
600
197
645
SkillLearningCurveType
SkillLearningCurveType
"Linear" "Ln" "Sigmoid"
0

PLOT
1331
420
1726
617
plot 1
Workers
Tasks
0.0
10.0
0.0
10.0
true
false
"" ""
PENS
"default" 1.0 2 -16777216 true "" "plotxy (count workers) (count tasks)"

CHOOSER
379
702
560
747
MaximizationCriterium
MaximizationCriterium
"None" "Motivation" "Skill" "Reputation"
0

PLOT
1331
221
1725
417
motivation histogram
workers
motivation
0.0
5.0
0.0
5.0
true
false
"set-histogram-num-bars 50" "if count workers != 0 [ histogram [ workerMotivation ] of workers ]"
PENS
"default" 1.0 1 -13345367 true "" ""

@#$#@#$#@
## WHAT IS IT?

(a general understanding of what the model is trying to show or explain)

## HOW IT WORKS

(what rules the agents use to create the overall behavior of the model)

## HOW TO USE IT

(how to use the model, including a description of each of the items in the Interface tab)

## THINGS TO NOTICE

(suggested things for the user to notice while running the model)

## THINGS TO TRY

(suggested things for the user to try to do (move sliders, switches, etc.) with the model)

## EXTENDING THE MODEL

(suggested things to add or change in the Code tab to make the model more complicated, detailed, accurate, etc.)

## NETLOGO FEATURES

(interesting or unusual features of NetLogo that the model uses, particularly in the Code tab; or where workarounds were needed for missing features)

## RELATED MODELS

(models in the NetLogo Models Library and elsewhere which are of related interest)

## CREDITS AND REFERENCES

(a reference to the model's URL on the web if it has one, as well as any other necessary credits, citations, and links)
@#$#@#$#@
default
true
0
Polygon -7500403 true true 150 5 40 250 150 205 260 250

airplane
true
0
Polygon -7500403 true true 150 0 135 15 120 60 120 105 15 165 15 195 120 180 135 240 105 270 120 285 150 270 180 285 210 270 165 240 180 180 285 195 285 165 180 105 180 60 165 15

arrow
true
0
Polygon -7500403 true true 150 0 0 150 105 150 105 293 195 293 195 150 300 150

box
false
0
Polygon -7500403 true true 150 285 285 225 285 75 150 135
Polygon -7500403 true true 150 135 15 75 150 15 285 75
Polygon -7500403 true true 15 75 15 225 150 285 150 135
Line -16777216 false 150 285 150 135
Line -16777216 false 150 135 15 75
Line -16777216 false 150 135 285 75

bug
true
0
Circle -7500403 true true 96 182 108
Circle -7500403 true true 110 127 80
Circle -7500403 true true 110 75 80
Line -7500403 true 150 100 80 30
Line -7500403 true 150 100 220 30

butterfly
true
0
Polygon -7500403 true true 150 165 209 199 225 225 225 255 195 270 165 255 150 240
Polygon -7500403 true true 150 165 89 198 75 225 75 255 105 270 135 255 150 240
Polygon -7500403 true true 139 148 100 105 55 90 25 90 10 105 10 135 25 180 40 195 85 194 139 163
Polygon -7500403 true true 162 150 200 105 245 90 275 90 290 105 290 135 275 180 260 195 215 195 162 165
Polygon -16777216 true false 150 255 135 225 120 150 135 120 150 105 165 120 180 150 165 225
Circle -16777216 true false 135 90 30
Line -16777216 false 150 105 195 60
Line -16777216 false 150 105 105 60

car
false
0
Polygon -7500403 true true 300 180 279 164 261 144 240 135 226 132 213 106 203 84 185 63 159 50 135 50 75 60 0 150 0 165 0 225 300 225 300 180
Circle -16777216 true false 180 180 90
Circle -16777216 true false 30 180 90
Polygon -16777216 true false 162 80 132 78 134 135 209 135 194 105 189 96 180 89
Circle -7500403 true true 47 195 58
Circle -7500403 true true 195 195 58

circle
false
0
Circle -7500403 true true 0 0 300

circle 2
false
0
Circle -7500403 true true 0 0 300
Circle -16777216 true false 30 30 240

cow
false
0
Polygon -7500403 true true 200 193 197 249 179 249 177 196 166 187 140 189 93 191 78 179 72 211 49 209 48 181 37 149 25 120 25 89 45 72 103 84 179 75 198 76 252 64 272 81 293 103 285 121 255 121 242 118 224 167
Polygon -7500403 true true 73 210 86 251 62 249 48 208
Polygon -7500403 true true 25 114 16 195 9 204 23 213 25 200 39 123

cylinder
false
0
Circle -7500403 true true 0 0 300

dot
false
0
Circle -7500403 true true 90 90 120

face happy
false
0
Circle -7500403 true true 8 8 285
Circle -16777216 true false 60 75 60
Circle -16777216 true false 180 75 60
Polygon -16777216 true false 150 255 90 239 62 213 47 191 67 179 90 203 109 218 150 225 192 218 210 203 227 181 251 194 236 217 212 240

face neutral
false
0
Circle -7500403 true true 8 7 285
Circle -16777216 true false 60 75 60
Circle -16777216 true false 180 75 60
Rectangle -16777216 true false 60 195 240 225

face sad
false
0
Circle -7500403 true true 8 8 285
Circle -16777216 true false 60 75 60
Circle -16777216 true false 180 75 60
Polygon -16777216 true false 150 168 90 184 62 210 47 232 67 244 90 220 109 205 150 198 192 205 210 220 227 242 251 229 236 206 212 183

fish
false
0
Polygon -1 true false 44 131 21 87 15 86 0 120 15 150 0 180 13 214 20 212 45 166
Polygon -1 true false 135 195 119 235 95 218 76 210 46 204 60 165
Polygon -1 true false 75 45 83 77 71 103 86 114 166 78 135 60
Polygon -7500403 true true 30 136 151 77 226 81 280 119 292 146 292 160 287 170 270 195 195 210 151 212 30 166
Circle -16777216 true false 215 106 30

flag
false
0
Rectangle -7500403 true true 60 15 75 300
Polygon -7500403 true true 90 150 270 90 90 30
Line -7500403 true 75 135 90 135
Line -7500403 true 75 45 90 45

flower
false
0
Polygon -10899396 true false 135 120 165 165 180 210 180 240 150 300 165 300 195 240 195 195 165 135
Circle -7500403 true true 85 132 38
Circle -7500403 true true 130 147 38
Circle -7500403 true true 192 85 38
Circle -7500403 true true 85 40 38
Circle -7500403 true true 177 40 38
Circle -7500403 true true 177 132 38
Circle -7500403 true true 70 85 38
Circle -7500403 true true 130 25 38
Circle -7500403 true true 96 51 108
Circle -16777216 true false 113 68 74
Polygon -10899396 true false 189 233 219 188 249 173 279 188 234 218
Polygon -10899396 true false 180 255 150 210 105 210 75 240 135 240

house
false
0
Rectangle -7500403 true true 45 120 255 285
Rectangle -16777216 true false 120 210 180 285
Polygon -7500403 true true 15 120 150 15 285 120
Line -16777216 false 30 120 270 120

leaf
false
0
Polygon -7500403 true true 150 210 135 195 120 210 60 210 30 195 60 180 60 165 15 135 30 120 15 105 40 104 45 90 60 90 90 105 105 120 120 120 105 60 120 60 135 30 150 15 165 30 180 60 195 60 180 120 195 120 210 105 240 90 255 90 263 104 285 105 270 120 285 135 240 165 240 180 270 195 240 210 180 210 165 195
Polygon -7500403 true true 135 195 135 240 120 255 105 255 105 285 135 285 165 240 165 195

line
true
0
Line -7500403 true 150 0 150 300

line half
true
0
Line -7500403 true 150 0 150 150

pentagon
false
0
Polygon -7500403 true true 150 15 15 120 60 285 240 285 285 120

person
false
0
Circle -7500403 true true 110 5 80
Polygon -7500403 true true 105 90 120 195 90 285 105 300 135 300 150 225 165 300 195 300 210 285 180 195 195 90
Rectangle -7500403 true true 127 79 172 94
Polygon -7500403 true true 195 90 240 150 225 180 165 105
Polygon -7500403 true true 105 90 60 150 75 180 135 105

plant
false
0
Rectangle -7500403 true true 135 90 165 300
Polygon -7500403 true true 135 255 90 210 45 195 75 255 135 285
Polygon -7500403 true true 165 255 210 210 255 195 225 255 165 285
Polygon -7500403 true true 135 180 90 135 45 120 75 180 135 210
Polygon -7500403 true true 165 180 165 210 225 180 255 120 210 135
Polygon -7500403 true true 135 105 90 60 45 45 75 105 135 135
Polygon -7500403 true true 165 105 165 135 225 105 255 45 210 60
Polygon -7500403 true true 135 90 120 45 150 15 180 45 165 90

sheep
false
15
Circle -1 true true 203 65 88
Circle -1 true true 70 65 162
Circle -1 true true 150 105 120
Polygon -7500403 true false 218 120 240 165 255 165 278 120
Circle -7500403 true false 214 72 67
Rectangle -1 true true 164 223 179 298
Polygon -1 true true 45 285 30 285 30 240 15 195 45 210
Circle -1 true true 3 83 150
Rectangle -1 true true 65 221 80 296
Polygon -1 true true 195 285 210 285 210 240 240 210 195 210
Polygon -7500403 true false 276 85 285 105 302 99 294 83
Polygon -7500403 true false 219 85 210 105 193 99 201 83

square
false
0
Rectangle -7500403 true true 30 30 270 270

square 2
false
0
Rectangle -7500403 true true 30 30 270 270
Rectangle -16777216 true false 60 60 240 240

star
false
0
Polygon -7500403 true true 151 1 185 108 298 108 207 175 242 282 151 216 59 282 94 175 3 108 116 108

target
false
0
Circle -7500403 true true 0 0 300
Circle -16777216 true false 30 30 240
Circle -7500403 true true 60 60 180
Circle -16777216 true false 90 90 120
Circle -7500403 true true 120 120 60

tree
false
0
Circle -7500403 true true 118 3 94
Rectangle -6459832 true false 120 195 180 300
Circle -7500403 true true 65 21 108
Circle -7500403 true true 116 41 127
Circle -7500403 true true 45 90 120
Circle -7500403 true true 104 74 152

triangle
false
0
Polygon -7500403 true true 150 30 15 255 285 255

triangle 2
false
0
Polygon -7500403 true true 150 30 15 255 285 255
Polygon -16777216 true false 151 99 225 223 75 224

truck
false
0
Rectangle -7500403 true true 4 45 195 187
Polygon -7500403 true true 296 193 296 150 259 134 244 104 208 104 207 194
Rectangle -1 true false 195 60 195 105
Polygon -16777216 true false 238 112 252 141 219 141 218 112
Circle -16777216 true false 234 174 42
Rectangle -7500403 true true 181 185 214 194
Circle -16777216 true false 144 174 42
Circle -16777216 true false 24 174 42
Circle -7500403 false true 24 174 42
Circle -7500403 false true 144 174 42
Circle -7500403 false true 234 174 42

turtle
true
0
Polygon -10899396 true false 215 204 240 233 246 254 228 266 215 252 193 210
Polygon -10899396 true false 195 90 225 75 245 75 260 89 269 108 261 124 240 105 225 105 210 105
Polygon -10899396 true false 105 90 75 75 55 75 40 89 31 108 39 124 60 105 75 105 90 105
Polygon -10899396 true false 132 85 134 64 107 51 108 17 150 2 192 18 192 52 169 65 172 87
Polygon -10899396 true false 85 204 60 233 54 254 72 266 85 252 107 210
Polygon -7500403 true true 119 75 179 75 209 101 224 135 220 225 175 261 128 261 81 224 74 135 88 99

wheel
false
0
Circle -7500403 true true 3 3 294
Circle -16777216 true false 30 30 240
Line -7500403 true 150 285 150 15
Line -7500403 true 15 150 285 150
Circle -7500403 true true 120 120 60
Line -7500403 true 216 40 79 269
Line -7500403 true 40 84 269 221
Line -7500403 true 40 216 269 79
Line -7500403 true 84 40 221 269

wolf
false
0
Polygon -16777216 true false 253 133 245 131 245 133
Polygon -7500403 true true 2 194 13 197 30 191 38 193 38 205 20 226 20 257 27 265 38 266 40 260 31 253 31 230 60 206 68 198 75 209 66 228 65 243 82 261 84 268 100 267 103 261 77 239 79 231 100 207 98 196 119 201 143 202 160 195 166 210 172 213 173 238 167 251 160 248 154 265 169 264 178 247 186 240 198 260 200 271 217 271 219 262 207 258 195 230 192 198 210 184 227 164 242 144 259 145 284 151 277 141 293 140 299 134 297 127 273 119 270 105
Polygon -7500403 true true -1 195 14 180 36 166 40 153 53 140 82 131 134 133 159 126 188 115 227 108 236 102 238 98 268 86 269 92 281 87 269 103 269 113

x
false
0
Polygon -7500403 true true 270 75 225 30 30 225 75 270
Polygon -7500403 true true 30 75 75 30 270 225 225 270
@#$#@#$#@
NetLogo 6.0.4
@#$#@#$#@
@#$#@#$#@
@#$#@#$#@
@#$#@#$#@
@#$#@#$#@
default
0.0
-0.2 0 0.0 1.0
0.0 1 1.0 0.0
0.2 0 0.0 1.0
link direction
true
0
Line -7500403 true 150 150 90 180
Line -7500403 true 150 150 210 180
@#$#@#$#@
0
@#$#@#$#@

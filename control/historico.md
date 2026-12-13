# Histórico

| Data | Resumo | Conferência |
|---|---|---|
| 2026-12-13 | `STATUS.md` atualizado: tarefas `T-001`–`T-003` concluídas removidas (sem dependentes) e fonte incluída na primeira verificação pendente | Busca por `T-00` e `STATUS` no repositório; `README.md` conferido, sem mudança (`c474604`) |
| 2026-12-13 | Artigo `en-US`: descrição de `ForceEndlessMotivation` na Tabela 1 corrigida ("Off"), notas de figura traduzidas para o inglês e "input boxes" trocado por "choosers" | Leitura frase a frase `en-US`/`pt-BR` e conferência com o código (`1a3aa2e`) |
| 2026-12-13 | Tradução pt-BR da Discussão alinhada ao inglês ("pode ocorrer" rotatividade, com a definição) e nota sobre `EnableTickCount` na página de experimentos | Comparação seção a seção `en-US`/`pt-BR` e links internos sem quebra (`7987b20`) |
| 2026-12-13 | `TaskMaxReward = 0` passa a criar tarefas não remuneradas (Experimento 2 do artigo); criado `docs/experiments/README.md` com receitas dos experimentos do artigo e novas perguntas, e o exemplo de cenário saiu do `README.md` (evidência de `T-003` atualizada) | BehaviorSpace sem interface no NetLogo 6.0.4 com sementes fixas: resultados idênticos com recompensa maior que 0 e recompensa 0 em todas as tarefas com `TaskMaxReward = 0` (`f85abaf`) |
| 2026-12-13 | Verificação de coerência do repositório: `ExecuteTask` deixa de contar execuções falsas com concorrência permitida e o modo debug deixa de alterar a simulação; comentários restantes traduzidos; incremento 1 em `NewWorkersAmount` e `NewTasksAmount`; notas do artigo, tradução pt-BR e cenário do `README.md` corrigidos | BehaviorSpace sem interface no NetLogo 6.0.4 com sementes fixas: resultados idênticos com concorrência evitada e com debug ligado ou desligado (`6207da6`) |
| 2026-12-13 | Issue #1 (tradução para o inglês) encerrada como não planejada: o projeto adotou o português (pt-BR) | `gh issue list` sem issues abertas |
| 2026-12-13 | `FindTask` refatorada em fluxo único para os quatro critérios de maximização, com comentários das etapas; issue #2 encerrada e issue #3 (TODOs) encerrada pelo `df1604d` | BehaviorSpace sem interface no NetLogo 6.0.4 com sementes fixas: saídas idênticas antes e depois (24 execuções curtas e 24 de 1500 ticks); mutação proposital detectada (`02297c5`) |
| 2026-12-13 | Correção de referências do artigo (`en-US` e `pt-BR`): grafia "Tisue" na citação, ano do Zou, Gil e Tharayil (2014) e DOI do Martins, Zambalde e Bermejo | Fontes na web (IEEE Xplore e HICSS-52), histórico Git (`d4cc710`, `4a1b57a`) |
| 2026-12-13 | Correções no `.nlogo` e comentários em pt-BR; tradução/correção e revisão gramatical do artigo (`en-US` e `pt-BR`) e renomeação em `docs/original-paper/`; `README.md` reorganizado (`T-001`–`T-003`) com nota de inspiração (Denis Havlik); criado `docs/challenges/README.md`; repositório atualizado para `netcrowd-2019` | NetLogo 6.0.4 (`netlogo-headless.bat`), `git grep`, `git fetch` e `git status` |
| 2026-12-11 | Referências à skill atualizadas para `check-project-status` | Histórico Git (`b5c747e`) |
| 2026-11-26 | Criação do `.gitignore` mínimo e revisão do `README.md` e `STATUS.md` | Nenhum arquivo rastreado ignorado (`b99d225`, `532b44d`) |
| 2026-11-23 | `T-004` movida para verificação pendente em `control/STATUS.md` | Categorias do modelo (`413535e`) |
| 2026-11-21 | Estado migrado para `control/`, modelo movido para `src/`, criação de `AGENTS.md` e `CLAUDE.md` | Verificação estática do `.nlogo` e links locais (`fbfb44d`) |
| 2026-08-15 | Melhoria da documentação no `README.md` | Histórico Git (`4439415`) |
| 2026-08-02 | Inclusão da licença GNU GPLv3 (`LICENSE`) e revisão de documentação | Histórico Git (`93dcc99`, `bf6b566`, `4ee0c99`) |
| 2019-08-30 | Atualização do `README.md` | Histórico Git (`9a36ab2`) |
| 2019-04-12 | Remoção do controle de versão interno antigo do código-fonte | Histórico Git (`7143dea`) |
| 2019-04-11 | Commit inicial, upload do modelo original e ajustes iniciais no `README.md` | Histórico Git (`2df0e1e`–`68a28c2`) |

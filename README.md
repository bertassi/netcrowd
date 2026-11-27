# Netcrowd

O Netcrowd é um simulador multiagente feito em NetLogo para estudar uma plataforma de microtarefas em crowdsourcing. Nele, trabalhadores procuram tarefas e se ligam a elas por meio de links com direção (do trabalhador para a tarefa). Os parâmetros, os monitores e os gráficos ficam todos na interface do modelo.

Ele serve a quem quer testar como o número de trabalhadores e de tarefas, a motivação e a reputação afetam a execução do trabalho na plataforma. O simulador foi apresentado na **16th International Conference on Information Systems and Technology Management (CONTECSI)**, em 29 de maio de 2019, em São Paulo, Brasil.

Para acompanhar o andamento do trabalho, veja [control/STATUS.md](control/STATUS.md).

## Como executar no NetLogo Desktop

O arquivo foi salvo na versão **NetLogo 6.0.4**.

1. Instale o NetLogo a partir de <https://ccl.northwestern.edu/netlogo/>.
2. Abra [src/Netcrowd_CONTECSI_2019.nlogo](src/Netcrowd_CONTECSI_2019.nlogo).
3. Clique em **Setup** (`setup`) para inicializar.
4. Clique em **Execute** (`go`, contínuo) ou **Step** (`go`, um passo).

## Como executar no NetLogo Web

1. Acesse <https://netlogoweb.org/launch>.
2. Escolha a opção **Upload a Model** e selecione o arquivo `src/Netcrowd_CONTECSI_2019.nlogo`.

## Um primeiro experimento

Antes de clicar em **Setup**, ajuste os controles `InitialWorkersAmount` (quantos trabalhadores começam na simulação) e `InitialTasksAmount` (quantas tarefas começam). Depois clique em **Setup** e em **Execute**, e acompanhe os gráficos e monitores da interface enquanto os trabalhadores se movem em direção às tarefas. Repita com outros valores para ver como a proporção entre trabalhadores e tarefas muda o resultado.

## Estrutura

O único arquivo do modelo é `src/Netcrowd_CONTECSI_2019.nlogo`, que reúne código, interface, formas e a aba Info. Essa aba traz apenas o texto de exemplo do NetLogo. Não há etapa de compilação nem testes automatizados: a execução é feita direto no NetLogo.

## Como citar

```text
Bertassi, E. (2019). Netcrowd - A Multiagent-Based Simulator of a Microtask Crowdsourcing Platform (Version 1.0) [Source Code]. Retrieved from https://github.com/bertassi/netcrowd.
```

## Licença

GNU General Public License v3.0. Consulte [LICENSE](LICENSE).

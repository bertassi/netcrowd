# Netcrowd

Simulador multiagente em NetLogo para uma plataforma de microtarefas em crowdsourcing.

O simulador foi apresentado na 16th International Conference on Information Systems and Technology Management (CONTECSI), em 29 de maio de 2019, em São Paulo, Brasil.

## Sobre o projeto

O repositório contém um único modelo NetLogo:

- `Netcrowd_CONTECSI_2019.nlogo`

O modelo define trabalhadores, tarefas e links direcionados entre tarefas. A simulação possui procedimentos principais `setup` e `go`, além de parâmetros e visualizações configurados na interface do NetLogo.

## Tecnologia

- NetLogo 6.0.4.

## Como executar no NetLogo Desktop

1. Instale o NetLogo: https://ccl.northwestern.edu/netlogo/.
2. Abra o arquivo `Netcrowd_CONTECSI_2019.nlogo`.
3. Execute `setup`.
4. Execute `go` para iniciar ou avançar a simulação.

## Como executar no NetLogo Web

1. Acesse https://netlogoweb.org/.
2. Faça upload do arquivo `Netcrowd_CONTECSI_2019.nlogo`.
3. Execute o modelo pelo navegador.

Compatibilidade no NetLogo Web pode variar conforme recursos usados pelo modelo e pela versão do NetLogo.

## Estrutura do projeto

```text
netcrowd/
|-- Netcrowd_CONTECSI_2019.nlogo
`-- README.md
```

## Como citar

Bertassi, E. (2019). *Netcrowd - A Multiagent-Based Simulator of a Microtask Crowdsourcing Platform* (Version 1.0) [Source Code]. Retrieved from https://github.com/bertassi/netcrowd.

## Estado atual

O README original estava funcional, mas continha typos e pouca estrutura. Esta versão corrige a descrição, informa a versão do NetLogo registrada no modelo e explicita o fluxo básico de execução.

## Próximos passos sugeridos

- Adicionar resumo dos parâmetros de simulação;
- documentar métricas e gráficos gerados pelo modelo;
- incluir um exemplo de cenário e resultados esperados;
- confirmar compatibilidade com versões mais recentes do NetLogo;
- definir licença do projeto.

## Licença

O repositório ainda não possui um arquivo de licença. Até que uma licença seja adicionada, o modelo permanece protegido pelos direitos autorais do autor e não deve ser considerado software de código aberto.

# Netcrowd

Simulador multiagente em NetLogo para uma plataforma de microtarefas em crowdsourcing.

O simulador foi apresentado na **16th International Conference on Information Systems and Technology Management (CONTECSI)**, em 29 de maio de 2019, em São Paulo, Brasil.

## Status

Estado atual: **modelo NetLogo preservado**.

O projeto possui:

- modelo principal `Netcrowd_CONTECSI_2019.nlogo`;
- procedimentos principais `setup` e `go`;
- simulação de trabalhadores, tarefas e links direcionados entre tarefas;
- parâmetros e visualizações configurados na interface do NetLogo;
- licença GPLv3.

Não há código JavaScript, Java, Python, testes automatizados ou pipeline de build neste repositório.

## Tecnologia

- NetLogo 6.0.4.

## Como Executar No NetLogo Desktop

1. Instale o NetLogo:

```text
https://ccl.northwestern.edu/netlogo/
```

2. Abra o arquivo:

```text
Netcrowd_CONTECSI_2019.nlogo
```

3. Execute `setup`.
4. Execute `go` para iniciar ou avançar a simulação.

## Como Executar No NetLogo Web

1. Acesse:

```text
https://netlogoweb.org/
```

2. Faça upload do arquivo:

```text
Netcrowd_CONTECSI_2019.nlogo
```

3. Execute o modelo pelo navegador.

A compatibilidade no NetLogo Web pode variar conforme os recursos usados pelo modelo e pela versão do NetLogo.

## Estrutura

```text
netcrowd/
|-- Netcrowd_CONTECSI_2019.nlogo
|-- LICENSE
`-- README.md
```

## Arquivos Principais

| Arquivo | Função |
| --- | --- |
| `Netcrowd_CONTECSI_2019.nlogo` | Modelo principal da simulação. |
| `LICENSE` | Licença do projeto. |

## Como Citar

```text
Bertassi, E. (2019). Netcrowd - A Multiagent-Based Simulator of a Microtask Crowdsourcing Platform (Version 1.0) [Source Code]. Retrieved from https://github.com/bertassi/netcrowd.
```

## Limitações Conhecidas

- A compatibilidade com versões mais recentes do NetLogo deve ser confirmada.
- A execução no NetLogo Web pode variar conforme recursos usados pelo modelo.
- Não há documentação detalhada sobre todos os parâmetros, métricas e gráficos.
- Não há testes automatizados.

## Pendências

- Adicionar resumo dos parâmetros de simulação.
- Documentar métricas e gráficos gerados pelo modelo.
- Incluir exemplo de cenário e resultados esperados.
- Confirmar compatibilidade com versões recentes do NetLogo.

## Licença

Este projeto está licenciado sob a GNU General Public License v3.0. Consulte `LICENSE`.

# Netcrowd

Simulador multiagente em NetLogo para uma plataforma de microtarefas em crowdsourcing. Modela trabalhadores, tarefas e links direcionados dos trabalhadores às tarefas, com parâmetros, monitores e gráficos configurados na interface.

O simulador foi apresentado na **16th International Conference on Information Systems and Technology Management (CONTECSI)**, em 29 de maio de 2019, em São Paulo, Brasil.

Para acompanhar o trabalho, consulte [control/STATUS.md](control/STATUS.md).

## Como executar no NetLogo Desktop

O arquivo registra a versão **NetLogo 6.0.4**.

1. Instale o NetLogo a partir de <https://ccl.northwestern.edu/netlogo/>.
2. Abra [src/Netcrowd_CONTECSI_2019.nlogo](src/Netcrowd_CONTECSI_2019.nlogo).
3. Clique em **Setup** (`setup`) para inicializar.
4. Clique em **Execute** (`go`, contínuo) ou **Step** (`go`, um passo).

## Carregar no NetLogo Web

1. Acesse <https://netlogoweb.org/>.
2. Faça upload de `src/Netcrowd_CONTECSI_2019.nlogo`.

## Estrutura

```text
netcrowd/
|-- AGENTS.md
|-- CLAUDE.md
|-- LICENSE
|-- README.md
|-- control/
|   `-- STATUS.md
`-- src/
    `-- Netcrowd_CONTECSI_2019.nlogo
```

O modelo reúne código, interface, formas e a aba Info no mesmo arquivo `.nlogo`. Não há pipeline de build nem suíte de testes automatizados; a execução é feita no NetLogo.

## Como citar

```text
Bertassi, E. (2019). Netcrowd - A Multiagent-Based Simulator of a Microtask Crowdsourcing Platform (Version 1.0) [Source Code]. Retrieved from https://github.com/bertassi/netcrowd.
```

## Licença

GNU General Public License v3.0. Consulte [LICENSE](LICENSE).

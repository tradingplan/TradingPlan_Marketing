# TradingPlan Marketing

Infraestrutura de conhecimento, conteúdo e inteligência de marketing do
Trading Plan Club.

## Propósito

Organizar e preservar o conhecimento produzido pelo projeto, estabelecer
uma base institucional confiável e sustentar a produção editorial, o
marketing, a aquisição de usuários e a evolução dos produtos do Trading
Plan Club.

Este repositório não é apenas um arquivo de conteúdos. É uma estrutura
governada para transformar fontes e conhecimento validado em ativos
reutilizáveis, processos e agentes de IA.

## Estado do projeto

**Fase atual:** 01 --- Recuperação e auditoria do acervo.

O trabalho está concentrado em inventariar os materiais históricos,
verificar sua integridade e estabelecer rastreabilidade antes de
promover qualquer conteúdo para a base operacional.

## Documentos principais

-   [Definição do Projeto](docs/PROJECT_DEFINITION.md) --- propósito,
    escopo, arquitetura, governança, fases e critérios de sucesso.
-   [Relatórios de auditoria](reports/) --- inventários, resultados de
    integridade e registros de validação.
-   [Ferramentas](tools/) --- scripts e utilitários do projeto.
-   [Governança](governance/) --- padrões, taxonomias, esquemas e
    procedimentos.

> A Definição do Projeto é o documento de referência. Este README
> funciona como porta de entrada e orientação operacional; não duplica
> as regras completas.

## Arquitetura do repositório

``` text
TradingPlan_Marketing/
├── source/       # Fontes originais preservadas
├── current/      # Conhecimento operacional aprovado
├── archive/      # Histórico de extrações, releases e legado
├── governance/   # Padrões, taxonomias, esquemas e procedimentos
├── agents/       # Especificações dos agentes de IA
├── workflows/    # Processos operacionais
├── tools/        # Scripts e utilitários
├── reports/      # Auditorias e relatórios
├── docs/         # Definições e documentação do projeto
└── README.md
```

A estrutura é uma arquitetura de referência. Diretórios e conteúdos
devem ser incorporados conforme a necessidade e a validação do acervo;
não se deve criar conteúdo fictício apenas para preencher pastas.

## Regras essenciais

1.  **Preservar antes de reorganizar.** Não alterar nem excluir fontes
    históricas durante a recuperação.
2.  **Separar origem, histórico e operação.** `source/` guarda fontes
    originais; `archive/` mantém o histórico; `current/` contém somente
    conhecimento aprovado para uso operacional.
3.  **Não presumir aprovação.** Conteúdo produzido não é automaticamente
    conteúdo validado, oficial ou publicado.
4.  **Manter proveniência.** Todo item incorporado à base deve ter
    origem identificável e metadados suficientes para rastreio.
5.  **Registrar incertezas.** Quando uma informação não estiver
    comprovada, classificá-la como desconhecida ou pendente; não
    preencher lacunas por suposição.
6.  **Evitar ações destrutivas.** Não deduplicar, sobrescrever ou mover
    arquivos históricos sem procedimento explícito, evidência e
    possibilidade de recuperação.

## Ciclo de vida do conhecimento

Os estados documentais adotados são:

`discovered` → `extracted` → `under_review` → `approved`

Também podem ser utilizados `deprecated` e `rejected`, conforme os
critérios definidos na documentação de governança.

Somente materiais em estado `approved` devem ser tratados como
conhecimento operacional em `current/`.

## Auditoria

Os scripts e procedimentos de auditoria devem ser executados a partir da
raiz do repositório e conforme as instruções do próprio script. Antes de
executar uma nova versão, confira seus parâmetros, arquivos de saída e
comportamento diante de erros.

**Atenção:** a auditoria integral V4 ainda precisa ser executada e seus
relatórios revisados. Os testes anteriores de leitura e hash dos
caminhos longos não substituem a auditoria completa dos arquivos.

## Próximos marcos

1.  Concluir a auditoria de integridade do acervo.
2.  Comparar versões e identificar arquivos idênticos, divergentes e
    exclusivos, sem excluir duplicatas automaticamente.
3.  Consolidar manifesto de integridade e proveniência.
4.  Construir o catálogo de conhecimento.
5.  Validar a base institucional de marca, produtos, público e
    posicionamento.
6.  Implantar governança editorial, agentes e workflows.
7.  Operar marketing com planejamento, execução e mensuração.

## Princípio central

**Nenhum conteúdo deve se tornar referência operacional sem origem
rastreável, classificação explícita e validação adequada.**

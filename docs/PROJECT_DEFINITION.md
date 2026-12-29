# TradingPlan Marketing

## Definição do Projeto

**Documento:** Definição do Projeto\
**Versão:** 1.0.0\
**Status:** Documento-base --- direção estratégica definida\
**Data:** 28/12/2026

------------------------------------------------------------------------

## 1. Propósito

O TradingPlan Marketing é uma infraestrutura de conhecimento, conteúdo e
inteligência de marketing para o ecossistema Trading Plan Club.

Seu propósito é preservar o patrimônio intelectual já produzido,
organizar esse conhecimento de forma rastreável e transformá-lo em
recursos operacionais reutilizáveis por pessoas, processos, ferramentas
e agentes de inteligência artificial.

O projeto não se limita à organização de arquivos. Seu resultado
esperado é uma base operacional capaz de apoiar a comunicação dos
produtos, a produção editorial, a aquisição de usuários e a melhoria
contínua das ações de marketing.

## 2. Objetivos

1.  Preservar fontes originais, conversas, documentos, imagens e versões
    históricas.
2.  Inventariar e verificar a integridade dos arquivos.
3.  Registrar a origem, a versão e o histórico de cada conteúdo
    relevante.
4.  Estruturar o conhecimento institucional sobre marca, produtos,
    público e posicionamento.
5.  Estabelecer padrões editoriais, taxonomias e processos de aprovação.
6.  Desenvolver agentes de IA fundamentados em conhecimento validado.
7.  Organizar a operação de marketing por canais, campanhas, funis e
    métricas.
8.  Reduzir retrabalho, perda de contexto e dependência de buscas
    manuais em conversas antigas.

## 3. Escopo

O projeto abrange:

-   Recuperação e preservação do acervo histórico.
-   Auditoria técnica e documental.
-   Catálogo de conhecimento e metadados.
-   Base institucional da marca e dos produtos.
-   Governança editorial e identidade verbal.
-   Estratégia e produção de conteúdo.
-   Planejamento de campanhas e canais.
-   Especificação e validação de agentes de IA.
-   Documentação de workflows e ferramentas.
-   Organização de métricas e aprendizado de marketing.

Não fazem parte do escopo inicial a publicação automática de conteúdo, a
execução irrestrita de campanhas ou a adoção de qualquer conteúdo
histórico como informação oficial sem revisão.

## 4. Princípios de governança

### 4.1 Preservação antes da reorganização

Fontes e extrações históricas devem ser preservadas. Nenhum arquivo deve
ser apagado, sobrescrito, renomeado ou movido durante a auditoria sem
decisão explícita e registro.

### 4.2 Proveniência

Todo conteúdo incorporado à base ativa deve manter, sempre que possível,
referência à sua origem, arquivo, conversa, versão e data de
recuperação.

### 4.3 Separação entre histórico e conhecimento ativo

O arquivo histórico é evidência do que foi produzido. A base ativa
contém apenas materiais selecionados, classificados e aprovados para uso
operacional.

### 4.4 Aprovação explícita

Nenhum conteúdo será considerado oficial apenas por ter sido produzido
pelo ChatGPT ou por outra ferramenta de IA.

Devem ser distinguidos: - Conteúdo proposto. - Conteúdo produzido. -
Conteúdo revisado. - Conteúdo aprovado. - Conteúdo publicado. - Conteúdo
com resultados mensurados.

### 4.5 Rastreabilidade das alterações

Mudanças relevantes em documentos ativos devem preservar histórico,
versão e justificativa quando aplicável.

### 4.6 Não inferir fatos ausentes

Quando uma fonte não comprovar uma informação --- por exemplo,
publicação de uma campanha, desempenho ou aprovação --- essa informação
deve permanecer como desconhecida ou não comprovada.

## 5. Arquitetura do repositório

A estrutura abaixo é a arquitetura de referência. A criação e o
preenchimento das pastas ocorrerão por etapas, após validação do acervo.

``` text
TradingPlan_Marketing/
│
├── source/                     # Fontes originais preservadas
│
├── current/                    # Conhecimento operacional aprovado
│   ├── brand/
│   ├── products/
│   ├── audience/
│   ├── positioning/
│   ├── value-proposition/
│   ├── editorial/
│   ├── social-media/
│   ├── youtube/
│   ├── campaigns/
│   └── assets/
│
├── archive/                    # Histórico preservado
│   ├── extractions/
│   ├── releases/
│   └── legacy/
│
├── governance/                 # Regras, padrões e esquemas
│   ├── standards/
│   ├── taxonomy/
│   ├── schemas/
│   └── procedures/
│
├── agents/                     # Especificações dos agentes
│   ├── content-strategist/
│   ├── content-writer/
│   ├── content-editor/
│   └── marketing-analyst/
│
├── workflows/                  # Processos operacionais
│
├── tools/                      # Scripts e utilitários
│
├── reports/                    # Auditorias e relatórios
│
├── docs/                       # Documentação do projeto
│
├── tpc-marketing.code-workspace
└── README.md
```

### Responsabilidade dos diretórios

  Diretório       Responsabilidade
  --------------- -----------------------------------------------
  `source/`       Fontes originais, preservadas e sem edição
  `current/`      Conteúdo validado e aprovado para uso
  `archive/`      Extrações, releases e materiais históricos
  `governance/`   Padrões, taxonomias, esquemas e procedimentos
  `agents/`       Definições, instruções e testes dos agentes
  `workflows/`    Fluxos de trabalho e processos recorrentes
  `tools/`        Scripts de auditoria, conversão e manutenção
  `reports/`      Relatórios de auditoria e acompanhamento
  `docs/`         Documentação e decisões do projeto

A pasta `source/` não deve ser preenchida com cópias indiscriminadas das
extrações. Cada fonte incorporada deve ter origem identificável.

## 6. Ciclo de vida dos documentos

Os documentos serão classificados por estado editorial:

  Estado           Significado
  ---------------- ----------------------------------
  `discovered`     Documento localizado no acervo
  `extracted`      Conteúdo recuperado de uma fonte
  `under_review`   Em revisão humana ou técnica
  `approved`       Validado para uso operacional
  `deprecated`     Substituído ou descontinuado
  `rejected`       Não aprovado para uso

Esses estados devem ser registrados nos metadados dos documentos. Não
devem ser inferidos apenas pela localização em uma pasta.

## 7. Metadados mínimos

Cada documento incorporado ao catálogo deverá registrar, conforme a
disponibilidade:

-   Identificador único.
-   Título.
-   Produto ou área relacionada.
-   Categoria e tags.
-   Caminho do arquivo.
-   Fonte ou referência de origem.
-   Data de criação, quando conhecida.
-   Data de extração ou registro.
-   Versão.
-   Estado editorial.
-   Responsável pela revisão ou aprovação, quando aplicável.
-   Relações com outros documentos.
-   Hash de integridade, quando aplicável.

A ausência de um dado deve ser representada como desconhecida, e não
preenchida por suposição.

## 8. Fases de execução

  -----------------------------------------------------------------------
  Fase                    Entrega principal       Critério de conclusão
  ----------------------- ----------------------- -----------------------
  01 --- Recuperação e    Inventário e            Arquivos inventariados,
  auditoria               verificação de          legíveis e falhas
                          integridade             identificadas

  02 --- Manifesto e      Relação entre fontes,   Origem e histórico
  proveniência            versões e documentos    rastreáveis

  03 --- Catálogo de      Conteúdos classificados Taxonomia e metadados
  conhecimento            e pesquisáveis          aplicados

  04 --- Base             Marca, produtos,        Informações revisadas e
  institucional           público e               aprovadas
                          posicionamento          

  05 --- Sistema          Padrões, processos e    Governança documentada
  editorial               critérios de aprovação  

  06 --- Agentes de IA    Agentes especificados e Testes de qualidade e
                          testados                aderência às fontes

  07 --- Operação de      Calendário, campanhas e Fluxos operacionais e
  marketing               métricas                indicadores definidos
  -----------------------------------------------------------------------

As fases podem ter atividades sobrepostas, mas suas entregas e critérios
de conclusão devem ser preservados.

## 9. Entregáveis finais

1.  **Acervo histórico preservado:** fontes e extrações organizadas sem
    perda de proveniência.
2.  **Manifesto de integridade:** inventário, hashes, falhas e relações
    entre versões.
3.  **Catálogo de conhecimento:** documentos classificados por produto,
    finalidade, origem e estado.
4.  **Base institucional:** informações aprovadas sobre marca, produtos,
    público e posicionamento.
5.  **Sistema editorial:** padrões, taxonomia, revisão e aprovação.
6.  **Sistema de agentes:** especificações, fontes autorizadas, limites
    e testes.
7.  **Sistema operacional de marketing:** workflows, calendário,
    campanhas e métricas.

## 10. Critérios de sucesso

O projeto será considerado operacional quando:

-   For possível localizar um conteúdo por tema, produto, finalidade ou
    identificador.
-   A origem e o estado editorial de cada conteúdo ativo forem
    verificáveis.
-   O acervo histórico estiver preservado e sua integridade documentada.
-   Agentes de IA utilizarem fontes autorizadas e distinguirem fatos de
    hipóteses.
-   Conteúdos puderem ser atualizados sem perder histórico ou contexto.
-   A produção de marketing seguir processos repetíveis, com revisão e
    aprovação.
-   A operação permitir relacionar conteúdo, canal, campanha e resultado
    mensurado.

## 11. Estado atual e próximo marco

O projeto está na **Fase 01 --- Recuperação e auditoria**.

A enumeração mais recente identificou 941 arquivos em
`archive/extractions/`. Um teste específico encontrou 156 caminhos
absolutos com 260 caracteres ou mais e calculou SHA-256 para os 156
arquivos sem registrar erros no teste do Git Bash.

Esse resultado demonstra que esses arquivos puderam ser lidos por aquele
procedimento. Ainda não representa a conclusão da auditoria integral do
acervo.

O próximo marco é concluir o inventário SHA-256 de todos os arquivos
abrangidos, analisar falhas e registrar o manifesto de integridade.
Nenhum conteúdo deve ser movido para `current/` apenas com base na
existência ou no hash do arquivo.

## 12. Regra central

**A auditoria é um meio, não o produto final.**

O resultado pretendido é uma infraestrutura de conhecimento e
inteligência de marketing que permita ao Trading Plan Club preservar o
que já produziu, aprender com seu histórico e operar a produção e a
aquisição de forma sistemática, rastreável e assistida por IA.

------------------------------------------------------------------------

**Documento de referência:** decisões estruturais e estratégicas
posteriores devem ser registradas e refletidas neste documento quando
alterarem o escopo, a arquitetura ou os princípios do projeto.

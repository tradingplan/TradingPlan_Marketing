---
source_conversation: "TPC  - O que REALMENTE importa para operar Nasdaq / S&P / Dólar"
source_conversation_id: "69b4304e-40e8-832e-8c3c-8d0501aabe4c"
source_message_timestamp_utc: "2026-11-20 16:36:44 UTC"
extraction_status: "source_recovered"
content_type: "referencias"
source_role: "assistant"
---

# Minha recomendação é construir o curso em torno de um processo operacional único:

> **Origem:** conversa `TPC  - O que REALMENTE importa para operar Nasdaq / S&P / Dólar`  
> **Conversation ID:** `69b4304e-40e8-832e-8c3c-8d0501aabe4c`  
> **Data da resposta:** 2026-11-20 16:36:44 UTC  
> **Classificação automática inicial:** `referencias`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

Vamos desenvolver o produto digital com estas definições:
Nome: O que realmente importa para operar Nasdaq
Formato: Videoaulas gravadas + materiais
Público: Intermediário — já opera Price Action
Preço: R$ 197
Identidade: Prático, direto e operacional. Desenvolva a arquitetura definitiva, ementa, roteiro de produção e materiais didáticos.

## Conteúdo recuperado

A partir dessas definições, vamos tratar o projeto como um produto educacional comercial do **Trading Plan**, com metodologia própria, identidade editorial consistente e materiais que tenham utilidade real durante a preparação e execução do pregão.

Minha recomendação é construir o curso em torno de um processo operacional único:

**CONTEXTO → MAPA → CENÁRIO → CONFIRMAÇÃO → EXECUÇÃO → AVALIAÇÃO**

O aluno não deve terminar o curso apenas sabendo explicar Gamma Exposure, Call Wall ou Put Wall. Deve conseguir preparar o Nasdaq antes da abertura, interpretar o ambiente, identificar oportunidades e saber quando não operar.

Há uma decisão importante de posicionamento: não vamos ensinar a prever o mercado. Vamos ensinar a organizar informações e tomar decisões melhores diante de cenários incertos.

# 1. Identidade e posicionamento do produto

<box border radius="lg" gap={3} padding={3}>
  <AsyncImage query="professional dark navy Nasdaq 100 futures trading terminal candlestick chart options gamma exposure heatmap financial market data screen" aspectRatio="16:9" width="100%"/>
  <box gap={1}>
    <badge color="success">Produto digital Trading Plan</badge>
    <title size="2xl">O que realmente importa para operar Nasdaq</title>
    **Leitura Macro, Gamma Exposure e Price Action**
    <text color="secondary" size="sm">Um método prático de preparação, análise e tomada de decisão para traders de NQ e MNQ.</text>
  </box>
  <divider color="subtle"/>
  <grid columns={2} gap={3}>
    <grid-item>
      <text color="secondary" size="xs">Formato</text>
      **Videoaulas gravadas**
    </grid-item>
    <grid-item>
      <text color="secondary" size="xs">Público</text>
      **Intermediário**
    </grid-item>
    <grid-item>
      <text color="secondary" size="xs">Preço de lançamento</text>
      <title color="success" size="xl" tabularNums>R$ 197</title>
    </grid-item>
    <grid-item>
      <text color="secondary" size="xs">Carga horária estimada</text>
      **3h30–4h30**
    </grid-item>
  </grid>
  <divider color="subtle"/>
  **Proposta de valor**

  Aprenda a interpretar o contexto macroeconômico, identificar zonas relevantes por meio do mercado de opções e utilizar o Price Action para construir cenários operacionais no Nasdaq Futures.
</box>

## Público e pré-requisitos

O curso não será destinado a quem ainda está aprendendo a ler candles.

O aluno ideal:
- Já conhece suporte, resistência, tendência e estrutura de mercado.
- Já opera ou estuda NQ/MNQ.
- Conhece conceitos de liquidez e Price Action.
- Tem dificuldade em integrar informações macroeconômicas, opções e comportamento do preço.
- Quer estabelecer uma rotina de preparação pré-market.

**Não faz parte da proposta:** ensinar uma estratégia milagrosa, fornecer sinais de compra e venda ou prometer rentabilidade.

# 2. Arquitetura definitiva do método

Vamos organizar o conteúdo em seis etapas que se conectam.

<box border radius="lg" padding={3} gap={2}>
  {#each [{n:"01",t:"CONTEXTO",d:"Macro, calendário, juros, dólar e volatilidade."},{n:"02",t:"MAPA",d:"NDX, QQQ, GEX, Gamma Flip e paredes de opções."},{n:"03",t:"CENÁRIO",d:"Níveis, liquidez, VWAP e possibilidades do pregão."},{n:"04",t:"CONFIRMAÇÃO",d:"Price Action, aceitação, rejeição e fluxo."},{n:"05",t:"EXECUÇÃO",d:"Setups, entrada, stop, alvo e gerenciamento."},{n:"06",t:"AVALIAÇÃO",d:"Diário operacional, estatísticas e melhoria contínua."}] as item,i}
    <row align="center" gap={3}>
      <box background="surface-tertiary" radius="md" size="44px" align="center" justify="center">
        <title size="lg" color="default" tabularNums>{item.n}</title>
      </box>
      <box flex="1" gap={1}>
        **{item.t}**
        <text size="sm" color="secondary">{item.d}</text>
      </box>
    </row>
    {#if i!==5}
      <box padding={{left:2}}>
        <icon name="arrow-down" color="tertiary"/>
      </box>
    {/if}
  {/each}
</box>

Esse será o padrão visual e conceitual de todo o curso. Cada módulo deverá explicar como sua informação alimenta a próxima etapa.

# 3. Ementa definitiva do curso

O curso terá oito módulos, com aulas curtas, objetivas e demonstrativas.

A regra editorial será: **explicar o conceito, mostrar onde observar, demonstrar no gráfico e apresentar sua aplicação operacional.**

## Módulo 1 — Conhecendo o Nasdaq e seus instrumentos

<badge>Fundamentos operacionais</badge>

| Aula | Conteúdo | Duração |
|---|---|---:|
| 1.1 | Nasdaq 100: composição e características | 8 min |
| 1.2 | Diferenças entre NDX, QQQ, NQ e MNQ | 10 min |
| 1.3 | Mercado à vista, ETF e futuros | 8 min |
| 1.4 | Horários, sessões e características do pregão americano | 10 min |

**Entrega:** o aluno compreende quais instrumentos está observando e qual utiliza para executar suas operações.

## Módulo 2 — Contexto macroeconômico

<badge>Leitura do ambiente</badge>

| Aula | Conteúdo | Duração |
|---|---|---:|
| 2.1 | Calendário econômico e eventos de alto impacto | 10 min |
| 2.2 | CPI, PCE, NFP e decisões do Fed | 12 min |
| 2.3 | Treasury Yields: acompanhamento dos juros americanos | 10 min |
| 2.4 | DXY e sua relação com o Nasdaq | 8 min |
| 2.5 | VIX: volatilidade e percepção de risco | 10 min |

**Entrega:** checklist macroeconômico para classificar o ambiente antes da abertura.

Atenção didática: não vamos ensinar que juros caindo significam necessariamente Nasdaq subindo. O mercado reage às expectativas, às surpresas e ao contexto. Correlações não são gatilhos automáticos.

## Módulo 3 — Gamma Exposure: entendendo o mercado de opções

<badge color="success">Principal diferencial técnico</badge>

| Aula | Conteúdo | Duração |
|---|---|---:|
| 3.1 | O que é Gamma e por que importa | 12 min |
| 3.2 | Gamma Exposure (GEX) e exposição dos dealers | 12 min |
| 3.3 | Gamma positivo e negativo | 12 min |
| 3.4 | Gamma Flip: identificação e interpretação | 10 min |
| 3.5 | Call Wall e Put Wall | 10 min |
| 3.6 | Open Interest, strikes e vencimentos | 10 min |

**Entrega:** guia de interpretação do GEX.

O aluno deverá conseguir responder:

- O regime estimado é positivo ou negativo?
- Onde está o Gamma Flip?
- Quais são as principais concentrações de opções?
- Onde estão as Call Walls e Put Walls?
- O preço está próximo ou distante dessas regiões?
- O cenário sugere contenção, expansão ou indefinição?

Uma ressalva que precisa aparecer no curso: GEX é uma estimativa dependente da metodologia e dos dados utilizados. Não representa uma leitura transparente e completa das posições de cada dealer. O Gamma Flip também não é uma fronteira infalível de comportamento.

## Módulo 4 — QQQ: uma segunda perspectiva sobre o Nasdaq

| Aula | Conteúdo | Duração |
|---|---|---:|
| 4.1 | O que é QQQ e sua relação com o Nasdaq 100 | 8 min |
| 4.2 | Opções do QQQ e concentração de strikes | 10 min |
| 4.3 | Comparação entre GEX do QQQ e NDX | 12 min |
| 4.4 | Como transportar referências para o NQ | 10 min |

**Entrega:** planilha de acompanhamento NDX / QQQ / NQ.

Um cuidado essencial: não podemos transportar diretamente o strike do QQQ para o NQ. São instrumentos com escalas, estruturas e preços distintos. A conversão deverá considerar a relação contemporânea entre os instrumentos e suas bases.

## Módulo 5 — Liquidez e Price Action aplicado ao Nasdaq

| Aula | Conteúdo | Duração |
|---|---|---:|
| 5.1 | Estrutura de mercado e liquidez | 10 min |
| 5.2 | PDH, PDL, PDC, ONH e ONL | 10 min |
| 5.3 | VWAP e Opening Range | 10 min |
| 5.4 | Liquidity Sweep, absorção e rejeição | 12 min |
| 5.5 | Aceitação, rompimento e reteste | 10 min |

**Entrega:** mapa visual dos níveis e checklist de confirmação de Price Action.

## Módulo 6 — Os quatro setups operacionais

<badge color="success">Aplicação prática</badge>

Este módulo será o mais demonstrativo. Cada setup deverá conter exemplos históricos, situações válidas, situações inválidas e exemplos de operações que deveriam ter sido evitadas.

<box gap={3}>
  <row align=start gap={3}>
    <AsyncImage query="Nasdaq futures opening drive breakout candlestick intraday chart" aspectRatio="5:4" maxWidth="116px"/>
    <box flex="1" gap={1}>
      **Setup 1 — Opening Drive**

      - Contexto de expansão.
      - Abertura com deslocamento.
      - Confirmação de estrutura.
      - Entrada e invalidação.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="Nasdaq futures breakout retest resistance candlestick trading chart" aspectRatio="5:4" maxWidth="116px"/>
    <box flex="1" gap={1}>
      **Setup 2 — Breakout + Reteste**

      - Identificação do nível.
      - Rompimento com aceitação.
      - Reteste.
      - Continuação ou falha do movimento.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="Nasdaq futures liquidity sweep reversal candlestick trading chart" aspectRatio="5:4" maxWidth="116px"/>
    <box flex="1" gap={1}>
      **Setup 3 — Sweep + Reversal**

      - Busca de liquidez.
      - Rejeição do extremo.
      - Mudança de estrutura.
      - Confirmação para entrada.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="Nasdaq futures range trading mean reversion resistance support chart" aspectRatio="5:4" maxWidth="116px"/>
    <box flex="1" gap={1}>
      **Setup 4 — Fade de extremos**

      - Ambiente de contenção.
      - Identificação de extremos.
      - Falha de rompimento.
      - Retorno à região de equilíbrio.
    </box>
  </row>
</box>

**Duração estimada:** 55–65 minutos.

**Entrega:** Atlas de Setups Nasdaq, com fichas individuais para cada estratégia.

Importante: os quatro setups são hipóteses de trabalho. O curso deve mostrar evidências e condições de aplicação, não afirmar que um setup funciona necessariamente em determinado regime de gamma.

## Módulo 7 — Matriz de decisão e gerenciamento de risco

| Aula | Conteúdo | Duração |
|---|---|---:|
| 7.1 | Como classificar o pregão | 10 min |
| 7.2 | Construção de cenários principal e alternativo | 10 min |
| 7.3 | Matriz de decisão: operar, aguardar ou ficar de fora | 12 min |
| 7.4 | Dimensionamento, stop, alvo e risco/retorno | 10 min |

**Entrega:** Matriz de Decisão Operacional Nasdaq.

## Módulo 8 — Preparação e execução de um pregão completo

<badge color="success">Estudo de caso integrador</badge>

| Aula | Conteúdo | Duração |
|---|---|---:|
| 8.1 | Preparação pré-market completa | 12 min |
| 8.2 | Construção do mapa operacional | 10 min |
| 8.3 | Leitura da abertura americana | 12 min |
| 8.4 | Identificação e execução de oportunidades | 12 min |
| 8.5 | Revisão do pregão e diário operacional | 10 min |

**Entrega:** um modelo completo de preparação e revisão diária.

---

# 4. O roteiro padrão de produção das aulas

Para não transformar o curso em uma sequência de apresentações teóricas, vamos padronizar a produção.

Cada aula terá quatro momentos:

<box border radius="lg" padding={3} gap={2}>
  **Estrutura padrão de uma videoaula**
  <list connector="solid" marker="number" gap={2}>
    <list-item>
      **O problema — 1 a 2 minutos**

      Apresentar a dúvida operacional que será resolvida.
    </list-item>
    <list-item>
      **O conceito — 3 a 5 minutos**

      Explicar o fundamento com linguagem direta e exemplos visuais.
    </list-item>
    <list-item>
      **A aplicação — 4 a 7 minutos**

      Mostrar gráficos, ferramentas, dados e situações reais.
    </list-item>
    <list-item>
      **A conclusão — 1 minuto**

      Resumir o que observar, como interpretar e o que evitar.
    </list-item>
  </list>
</box>

## Exemplo de roteiro: Aula 3.3 — Gamma positivo e negativo

**Abertura:**

"Uma das informações mais importantes para compreender o comportamento potencial do Nasdaq é o regime de Gamma. Mas existe um erro comum: acreditar que Gamma positivo significa mercado lateral e Gamma negativo significa mercado direcional. Essa interpretação é simplista."

**Desenvolvimento:**

- Explicar a exposição Gamma.
- Mostrar o comportamento potencial de hedging dos dealers.
- Diferenciar condições de Gamma positivo e negativo.
- Apresentar os efeitos possíveis sobre volatilidade e movimentos de preço.
- Explicar as limitações das estimativas.

**Demonstração:**

Abrir um gráfico real do NQ, apresentar o mapa de GEX disponível antes da sessão e observar o comportamento posterior do mercado.

**Conclusão:**

"Gamma não diz para onde o mercado vai. Ele ajuda a construir hipóteses sobre o comportamento potencial do mercado. A decisão de entrada continua dependendo da localização, do contexto e da confirmação do preço."

Esse padrão será repetido em todas as aulas.

# 5. Pacote de materiais didáticos

O valor percebido do produto precisa ir além das horas de vídeo.

Minha proposta é entregar sete materiais complementares.

| Material | Formato | Finalidade |
|---|---|---|
| Manual do método | PDF | Consolidar o conteúdo |
| Checklist pré-market | PDF | Preparar o pregão |
| Matriz de decisão | PDF | Filtrar oportunidades |
| Guia GEX | PDF | Interpretar o mapa de opções |
| Atlas de setups | PDF | Consultar as quatro estratégias |
| Diário operacional | XLSX | Registrar e analisar trades |
| Estudo de caso | PDF + vídeos | Aplicar o método integralmente |

### Organização da biblioteca de materiais

<box border radius="lg" padding={3} gap={3}>
  <row align="center" gap={2}>
    <icon name="folder-open" size="xl" color="secondary"/>
    **TRADING PLAN / NASDAQ**
  </row>
  {#each [{f:"01 — Manual do Método.pdf",d:"Conteúdo principal e referências"},{f:"02 — Checklist Pré-Market.pdf",d:"Rotina de preparação"},{f:"03 — Matriz de Decisão.pdf",d:"Filtro operacional"},{f:"04 — Guia de Gamma Exposure.pdf",d:"Interpretação de GEX"},{f:"05 — Atlas de Setups.pdf",d:"Quatro setups detalhados"},{f:"06 — Diário de Trades.xlsx",d:"Registro e estatísticas"},{f:"07 — Estudo de Caso.pdf",d:"Aplicação prática completa"}] as file}
    <row align="center" gap={2}>
      <icon name={file.f.endsWith("xlsx")?"file-ms-excel":"file-pdf"} color="secondary"/>
      <box flex="1" gap={0}>
        **{file.f}**
        <text color="secondary" size="xs">{file.d}</text>
      </box>
    </row>
  {/each}
</box>

A planilha de acompanhamento que já desenvolvemos será aproveitada como base do sexto material. Antes da comercialização, faremos uma revisão de fórmulas, instruções e compatibilidade com Excel e LibreOffice.

# 6. Roteiro de produção: do planejamento à publicação

Aqui precisamos trabalhar com disciplina editorial. Não recomendo gravar as aulas aleatoriamente.

A sequência correta é desenvolver o material didático primeiro, preparar as demonstrações e só então gravar.

## Etapa 1 — Desenvolvimento do conteúdo

| Prioridade | Entrega | Situação |
|---|---|---|
| 1 | Arquitetura e ementa | <badge color="success">Definida</badge> |
| 2 | Método operacional e matriz | A desenvolver |
| 3 | Roteiros das aulas | A desenvolver |
| 4 | Slides e diagramas | A desenvolver |
| 5 | Exemplos reais de mercado | A selecionar |
| 6 | Materiais complementares | A desenvolver |
| 7 | Gravação e edição | A produzir |
| 8 | Página de vendas | A produzir |

## Etapa 2 — Produção das videoaulas

Sugiro uma produção em quatro semanas:

<list connector="solid" marker="number" gap={3}>
  <list-item>
    **Semana 1 — Fundamentos e contexto**

    Módulos 1 e 2. Produzir aulas, slides e diagramas.
  </list-item>
  <list-item>
    **Semana 2 — GEX e QQQ**

    Módulos 3 e 4. Preparar demonstrações com ferramentas de análise de opções.
  </list-item>
  <list-item>
    **Semana 3 — Price Action e setups**

    Módulos 5 e 6. Gravar exemplos históricos e demonstrações no gráfico.
  </list-item>
  <list-item>
    **Semana 4 — Decisão e estudo completo**

    Módulos 7 e 8. Finalizar ferramentas, materiais, gravação, edição e revisão.
  </list-item>
</list>

Uma observação: somando as durações propostas para as aulas, a versão atual fica próxima de 6h40 de conteúdo bruto, não de quatro horas. Eu manteria essa duração como referência inicial e depois eliminaria redundâncias na edição. Não sacrificaria conteúdo importante apenas para chamar o produto de mini curso.

## Etapa 3 — Padrão visual e audiovisual

Recomendo uma identidade visual própria para esse treinamento, mas consistente com o Trading Plan.

<grid columns={2} gap={2}>
  <grid-item>
    <AsyncImage query="dark navy blue financial education presentation slide professional trading chart minimal design" aspectRatio="16:9" width="100%"/>
    **Slides didáticos**
    <text color="secondary" size="xs">Fundo escuro, gráficos, esquemas e textos curtos.</text>
  </grid-item>
  <grid-item>
    <AsyncImage query="professional trading screen capture Nasdaq futures candlestick chart multiple technical indicators" aspectRatio="16:9" width="100%"/>
    **Demonstrações**
    <text color="secondary" size="xs">Gravação da tela, gráficos e ferramentas reais.</text>
  </grid-item>
  <grid-item>
    <AsyncImage query="professional finance educational workbook printable navy blue white PDF design" aspectRatio="16:9" width="100%"/>
    **Materiais**
    <text color="secondary" size="xs">PDFs organizados para consulta e impressão.</text>
  </grid-item>
  <grid-item>
    <AsyncImage query="minimal modern online course video player dark interface financial education" aspectRatio="16:9" width="100%"/>
    **Área de membros**
    <text color="secondary" size="xs">Módulos, aulas, downloads e progresso.</text>
  </grid-item>
</grid>

Minha recomendação para gravação:
- Sua própria narração, preservando a identidade do Trading Plan.
- Slides para conceitos.
- Gravação de tela para demonstrações.
- Gráficos históricos para estudos de caso.
- Legendas em português.
- Aulas divididas em capítulos curtos.

Não usaria um avatar artificial como apresentador. Nesse mercado, credibilidade técnica e demonstração prática são mais importantes do que aparência de produção sofisticada.

# 7. O que precisamos construir antes de gravar

Existem três materiais que considero essenciais para a qualidade do produto.

## A. Matriz de decisão operacional definitiva

Ela será a ferramenta central do curso.

A primeira versão pode seguir esta lógica:

| Variável | Condição | Interpretação |
|---|---|---|
| GEX | Positivo | Investigar contenção e reversões |
| GEX | Negativo | Investigar expansão e continuidade |
| NDX/QQQ | Alinhados | Referências convergentes |
| NDX/QQQ | Divergentes | Exigir maior cautela |
| VIX | Expandindo | Atenção ao risco de volatilidade |
| Preço | Próximo de Call/Put Wall | Observar reação ou aceitação |
| VWAP | Preço acima/abaixo | Contextualizar posicionamento |
| Liquidez | Sweep confirmado | Investigar possível reversão |

A matriz não deverá somar pontos mecanicamente para produzir uma recomendação de compra ou venda.

Precisamos de condições eliminatórias, condições favoráveis e situações de espera.

## B. Atlas de setups

Cada setup terá uma ficha com o mesmo padrão:

<box border radius="lg" padding={3} gap={2}>
  <title size="lg">Ficha operacional — Sweep + Reversal</title>
  <badge color="info">Modelo de material didático</badge>
  **1. Contexto**
  - Preço próximo de uma região de liquidez relevante.
  - Referência de GEX identificada.
  - Ambiente macro conhecido.

  **2. Condição de ativação**
  - Rompimento ou varredura de uma máxima/mínima.
  - Falha em sustentar o rompimento.
  - Retorno para a região anterior.

  **3. Confirmação**
  - Rejeição de preço.
  - Mudança de estrutura.
  - Gatilho de Price Action definido.

  **4. Invalidação**
  - Continuidade do movimento contra a hipótese.
  - Perda do nível estrutural definido.

  **5. Gerenciamento**
  - Stop definido antes da entrada.
  - Alvo relacionado à estrutura e ao risco.
  - Risco financeiro previamente calculado.

  **6. Quando não operar**
  - Ausência de confirmação.
  - Entrada atrasada.
  - Relação risco/retorno inadequada.
  - Evento macro com risco de execução incompatível.
</box>

## C. Estudos de caso

Aqui está o que pode realmente diferenciar o curso.

Não basta mostrar gráficos perfeitos em que tudo parece óbvio depois que o movimento aconteceu.

Vamos preparar pelo menos três estudos de pregões históricos:

1. Um dia de expansão e movimento direcional.
2. Um dia de contenção e rotação.
3. Um dia de evento macro e volatilidade elevada.

Para cada dia, vamos reconstruir a informação disponível antes da abertura, sem utilizar dados futuros para justificar a decisão.

Essa separação é fundamental para evitar viés retrospectivo.

# 8. Página de vendas e comercialização

O produto deve ser apresentado de maneira direta.

<box border radius="lg" padding={3} gap={3}>
  <AsyncImage query="Nasdaq futures trading candlestick chart dark blue financial market background dramatic professional" aspectRatio="16:9" width="100%"/>
  <box gap={1}>
    <badge color="success">TRADING PLAN</badge>
    <title size="2xl">O que realmente importa para operar Nasdaq</title>
    **Pare de olhar apenas para o gráfico. Aprenda a interpretar o contexto por trás dos movimentos do Nasdaq.**
    Um treinamento prático sobre macroeconomia, Gamma Exposure, QQQ e Price Action aplicado ao NQ/MNQ.
  </box>
  <divider color="subtle"/>
  **O que você vai aprender:**
  - Interpretar o contexto macroeconômico.
  - Entender Gamma Exposure e suas limitações.
  - Identificar Gamma Flip, Call Wall e Put Wall.
  - Utilizar QQQ como referência complementar.
  - Mapear liquidez e níveis importantes.
  - Trabalhar quatro setups operacionais.
  - Construir um plano para cada pregão.

  **Você também recebe:**
  - Manual digital.
  - Checklist pré-market.
  - Matriz de decisão.
  - Atlas de setups.
  - Diário operacional Excel.
  - Estudos de caso.

  <divider color="subtle"/>
  <text color="secondary" size="sm">Preço de lançamento</text>
  <title size="2xl" color="success" tabularNums>R$ 197,00</title>
  <text color="secondary" size="xs">Pagamento único. Condições de acesso e garantia serão definidas na oferta.</text>
</box>

# 9. Indicadores para avaliar o produto

Não vamos medir sucesso apenas pelo número de vendas.

Precisamos avaliar:

| Indicador | O que revela |
|---|---|
| Conversão da página | Eficiência da oferta |
| Taxa de conclusão | Qualidade e didática |
| Download dos materiais | Utilidade percebida |
| Dúvidas recorrentes | Lacunas de conteúdo |
| Reembolsos | Expectativa versus entrega |
| Avaliações dos alunos | Satisfação e clareza |

A primeira turma também será uma oportunidade para identificar quais módulos precisam de atualização.

Como GEX, volatilidade e estruturas de opções mudam continuamente, recomendo incluir uma política de atualização dos materiais e deixar clara a data de referência dos exemplos utilizados.

---

# 10. Estrutura de arquivos do projeto

Sugiro organizar tudo em uma pasta independente, inclusive os arquivos-fonte.

```text
trading-plan-nasdaq/
│
├── 01-planejamento/
│   ├── arquitetura.md
│   ├── ementa.md
│   └── identidade-produto.md
│
├── 02-roteiros/
│   ├── modulo-01/
│   ├── modulo-02/
│   ├── modulo-03/
│   ├── modulo-04/
│   ├── modulo-05/
│   ├── modulo-06/
│   ├── modulo-07/
│   └── modulo-08/
│
├── 03-apresentacoes/
│   ├── slides/
│   └── diagramas/
│
├── 04-materiais/
│   ├── manual/
│   ├── checklist/
│   ├── matriz-decisao/
│   ├── guia-gex/
│   ├── atlas-setups/
│   └── diario-trades/
│
├── 05-estudos-de-caso/
│
├── 06-videoaulas/
│   ├── brutos/
│   └── editados/
│
└── 07-comercial/
    ├── pagina-vendas/
    ├── imagens/
    └── promocional/
```

# 11. Plano de execução priorizado

Agora precisamos transformar essa arquitetura em produção efetiva.

{@body const tasks = [{t:"Fechar a metodologia operacional",d:"Definir regras, filtros, condições de entrada e invalidação."},{t:"Desenvolver a matriz de decisão",d:"Transformar as variáveis macro, GEX e Price Action em critérios objetivos."},{t:"Criar o manual do método",d:"Documento central que servirá de referência para as aulas."},{t:"Escrever os roteiros dos oito módulos",d:"Textos completos, demonstrações e indicações visuais."},{t:"Desenvolver os materiais complementares",d:"PDFs, atlas, checklist e planilha."},{t:"Preparar estudos de caso",d:"Três pregões históricos reconstruídos sem viés retrospectivo."},{t:"Criar slides e identidade audiovisual",d:"Apresentações padronizadas para gravação."},{t:"Gravar, editar e revisar",d:"Produção e controle de qualidade."},{t:"Criar página de vendas e publicar",d:"Oferta, checkout e entrega do curso."}]}
{@body const [done,setDone] = DIL.useState([])}
<box border radius="lg" padding={3} gap={3}>
  <row align="center" justify="between">
    **Checklist de produção**
    <badge color={done.length===tasks.length?"success":"info"}>{done.length}/{tasks.length} concluídas</badge>
  </row>
  <box background="surface-tertiary" height="8px" radius="full" clip>
    <box background="#16856A" height="8px" radius="full" width={`${done.length/tasks.length*100}%`}/>
  </box>
  {#each tasks as task,i}
    <checkbox key={i} checked={done.includes(i)} onChange={v=>setDone(old=>v?[...old,i]:old.filter(x=>x!==i))}>
      <box gap={0}>
        **{task.t}**
        <text color="secondary" size="xs">{task.d}</text>
      </box>
    </checkbox>
  {/each}
</box>

## Minha recomendação: começar pela metodologia, não pelos vídeos

Há um risco importante neste projeto: construir um curso muito bem apresentado, mas cuja matriz operacional não tenha sido testada.

O material educacional precisa separar três coisas:

1. **Fato:** o que os dados e instrumentos efetivamente mostram.
2. **Interpretação:** o que podemos inferir daquele contexto.
3. **Hipótese operacional:** o que esperamos que o preço faça e quais evidências confirmariam ou invalidariam essa expectativa.

Essa distinção será uma marca de qualidade do Trading Plan.

**Nosso próximo entregável deve ser o Manual do Método Operacional Nasdaq.** Ele será a fonte central de todo o curso: a partir dele produziremos os roteiros, slides, checklists, atlas de setups e materiais de apoio. Assim evitamos contradições entre as aulas e os documentos e construímos um produto tecnicamente coerente.

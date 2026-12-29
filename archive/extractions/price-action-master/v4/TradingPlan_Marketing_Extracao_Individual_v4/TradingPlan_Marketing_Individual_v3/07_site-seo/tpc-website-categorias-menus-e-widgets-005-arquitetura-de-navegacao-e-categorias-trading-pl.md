---
source_conversation: "TPC website - Categorias, Menus e Widgets"
source_conversation_id: "6afdee1a-83b0-83e8-8dda-8a798faa9d01"
source_message_timestamp_utc: "2026-11-18 19:48:58 UTC"
extraction_status: "source_recovered"
content_type: "site-seo"
source_role: "assistant"
---

# Arquitetura de navegação e categorias — Trading Plan

> **Origem:** conversa `TPC website - Categorias, Menus e Widgets`  
> **Conversation ID:** `6afdee1a-83b0-83e8-8dda-8a798faa9d01`  
> **Data da resposta:** 2026-11-18 19:48:58 UTC  
> **Classificação automática inicial:** `site-seo`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

Consolide tudo em uma saida apenas:

- Menu do site principal: www\.tradingplan.com.br
- Categorias do blog
- Menu e submenus do Blog: blog.tradingplan.com.br

## Conteúdo recuperado

# Arquitetura de navegação e categorias — Trading Plan

Minha proposta é estabelecer uma arquitetura integrada entre o portal principal e o blog, respeitando a função de cada ambiente.

A ideia central é:

- **TradingPlan.com.br:** portal institucional, produtos, ferramentas e recursos.
- **Blog.TradingPlan.com.br:** conteúdo editorial, educação, análises e conhecimento sobre trading.

Os dois ambientes devem compartilhar a identidade visual, mas não precisam repetir a mesma navegação.

---

# 1. Menu do site principal — www.tradingplan.com.br

Minha recomendação é **manter o menu atual**, sem alterações nesta etapa.

<box border radius="lg" padding={3} gap={3}>
  <row align=center justify="between" wrap="wrap">
    **HOME**
    **MARKET WIZARDS**
    **LIVROS**
  </row>
  <divider color="subtle"/>
  <row align=center justify="between" wrap="wrap">
    **BLOG**
    **PROP FIRMS**
    **CALCULADORAS**
  </row>
  <caption>Menu principal do Trading Plan.</caption>
</box>

| Item | Destino | Finalidade |
|---|---|---|
| Home | tradingplan.com.br | Apresentação do projeto |
| Market Wizards | /category/market-wizards/ | Conteúdo sobre grandes traders |
| Livros | /category/livros/ | Livraria e conteúdo literário |
| Blog | blog.tradingplan.com.br | Portal de conteúdo |
| Prop Firms | /mesas-proprietarias/ | Mesas proprietárias |
| Calculadoras | /pv/pam/#calculadora-live | Ferramentas e calculadoras |

**Decisão:** não acrescentaria novos itens ao menu principal agora. Ele já apresenta os principais pontos de interesse do portal.

---

# 2. Categorias do blog — blog.tradingplan.com.br

Proponho reduzir e reorganizar as categorias atuais em **7 categorias principais**, com subcategorias organizadas por afinidade editorial.

## Árvore definitiva de categorias

<box border radius="lg" padding={3} gap={3}>
  <box gap={2}>
    <row align=center gap={2}>
      <icon name="chart-no-axes-combined" color="#16A34A" size="lg"/>
      **1. ANÁLISE TÉCNICA**
      <spacer/>
      <badge color="success">Principal</badge>
    </row>
    <box padding={{left:4}} gap={2}>
      **Análise Gráfica**
      - Figuras e Padrões Gráficos

      **Candlesticks**
      - Padrões de Continuidade
      - Padrões de Reversão

      **Indicadores Técnicos**
    </box>
  </box>
  <divider color="subtle"/>
  <box gap={2}>
    <row align=center gap={2}>
      <icon name="layers" color="#16A34A" size="lg"/>
      **2. ATIVOS E MERCADOS**
      <spacer/>
      <badge color="success">Principal</badge>
    </row>
    <text color="secondary" size="xs">Sem subcategorias inicialmente. Utilizar tags para identificar os instrumentos financeiros.</text>
  </box>
  <divider color="subtle"/>
  <box gap={2}>
    <row align=center gap={2}>
      <icon name="target" color="#16A34A" size="lg"/>
      **3. ESTRATÉGIAS E TRADING**
      <spacer/>
      <badge color="success">Principal</badge>
    </row>
    <text color="secondary" size="xs">Antiga categoria Planos & Estratégias. Pode receber futuramente subcategorias de gestão de risco, psicologia e estratégias operacionais.</text>
  </box>
  <divider color="subtle"/>
  <box gap={2}>
    <row align=center gap={2}>
      <icon name="monitor" color="#16A34A" size="lg"/>
      **4. FERRAMENTAS E TECNOLOGIA**
      <spacer/>
      <badge color="success">Principal</badge>
    </row>
    <box padding={{left:4}}>
      - Aplicativos e Ferramentas
    </box>
  </box>
  <divider color="subtle"/>
  <box gap={2}>
    <row align=center gap={2}>
      <icon name="graduation-cap" color="#16A34A" size="lg"/>
      **5. EDUCAÇÃO E CONHECIMENTO**
      <spacer/>
      <badge color="success">Principal</badge>
    </row>
    <box padding={{left:4}} gap={2}>
      - Cursos e Treinamentos
      - Livros
      - Market Wizards
    </box>
  </box>
  <divider color="subtle"/>
  <box gap={2}>
    <row align=center gap={2}>
      <icon name="landmark" color="#16A34A" size="lg"/>
      **6. ECONOMIA E MERCADO**
      <spacer/>
      <badge color="success">Principal</badge>
    </row>
    <box padding={{left:4}}>
      - Indicadores Econômicos
    </box>
  </box>
  <divider color="subtle"/>
  <box gap={2}>
    <row align=center gap={2}>
      <icon name="newspaper" color="#16A34A" size="lg"/>
      **7. NOTÍCIAS**
      <spacer/>
      <badge color="success">Principal</badge>
    </row>
    <text color="secondary" size="xs">Categoria destinada a notícias e acontecimentos relevantes para os mercados financeiros.</text>
  </box>
</box>

## O que acontece com as categorias atuais?

| Categoria atual | Nova classificação |
|---|---|
| Análise Técnica | Manter |
| Análise Gráfica | Subcategoria de Análise Técnica |
| Figuras e Padrões Gráficos | Subcategoria de Análise Gráfica |
| Indicadores Técnicos | Subcategoria de Análise Técnica |
| Candlesticks | Subcategoria de Análise Técnica |
| Padrões de Continuidade | Subcategoria de Candlesticks |
| Padrões de Reversão | Subcategoria de Candlesticks |
| Ativos e Mercados | Manter |
| Aplicativos & Ferramentas | Subcategoria de Ferramentas e Tecnologia |
| Cursos e Treinamentos | Subcategoria de Educação e Conhecimento |
| Livros | Subcategoria de Educação e Conhecimento |
| Market Wizards | Subcategoria de Educação e Conhecimento |
| Planos & Estratégias | Renomear para Estratégias e Trading |
| Indicadores Econômicos | Subcategoria de Economia e Mercado |
| Folha | Transformar em tag |
| InfoMoney | Transformar em tag |
| Investing.com | Transformar em tag |
| TradingView Ideias | Transformar em tag |
| Sem categoria | Excluir |

**Importante:** Livros e Market Wizards continuam sendo áreas de destaque no portal principal. No blog, podem existir como classificações editoriais, sem necessariamente aparecerem como itens independentes no menu.

---

# 3. Menu e submenus do blog — blog.tradingplan.com.br

Aqui está a proposta de navegação.

<box border radius="lg" padding={3} gap={3}>
  <title size="lg">Menu principal do Blog</title>
  <box background="surface-secondary" radius="md" padding={3} gap={2}>
    <row align=center justify="between" wrap="wrap">
      **HOME**
      **ANÁLISE TÉCNICA** <icon name="chevron-down" size="xs"/>
      **MERCADOS** <icon name="chevron-down" size="xs"/>
    </row>
    <divider color="subtle"/>
    <row align=center justify="between" wrap="wrap">
      **ESTRATÉGIAS**
      **FERRAMENTAS**
      **EDUCAÇÃO** <icon name="chevron-down" size="xs"/>
    </row>
    <divider color="subtle"/>
    <row align=center justify="between" wrap="wrap">
      **NOTÍCIAS**
      <badge color="success">PROP FIRMS</badge>
    </row>
  </box>
  <caption>Representação da estrutura sugerida, não uma reprodução exata do layout.</caption>
  <divider color="subtle"/>
  **ANÁLISE TÉCNICA**
  - Análise Gráfica
  - Figuras e Padrões Gráficos
  - Candlesticks
  - Indicadores Técnicos
  <divider color="subtle"/>
  **MERCADOS**
  - Ativos e Mercados
  <divider color="subtle"/>
  **ESTRATÉGIAS**
  - Planos e Estratégias
  <divider color="subtle"/>
  **FERRAMENTAS**
  - Aplicativos e Ferramentas
  <divider color="subtle"/>
  **EDUCAÇÃO**
  - Livros
  - Market Wizards
  - Cursos e Treinamentos
  <divider color="subtle"/>
  **NOTÍCIAS**
  - Notícias do Mercado
  - Indicadores Econômicos
  <divider color="subtle"/>
  **PROP FIRMS**
  - Link para a página de Prop Firms do portal principal
</box>

### Por que essa estrutura?

O menu apresenta os principais interesses de quem visita o blog, sem expor todas as subcategorias simultaneamente.

Algumas decisões importantes:

- Livros e Market Wizards ficam agrupados em Educação.
- Análise Gráfica e Candlesticks ficam sob Análise Técnica.
- Notícias e Indicadores Econômicos ganham uma navegação editorial coerente.
- Prop Firms permanece em destaque, mas direciona para a página especializada do portal principal.
- Ferramentas ganha visibilidade, reforçando que o Trading Plan também desenvolve aplicativos e recursos para traders.

---

# 4. Tags: como complementar as categorias

As categorias devem representar grandes áreas de conhecimento. As tags devem identificar assuntos específicos.

Sugestão inicial:

| Grupo | Exemplos de tags |
|---|---|
| Ativos | WIN, WDO, NQ, MNQ, ES, MES, GC, MGC |
| Mercados | B3, CME, Forex |
| Análise | Price Action, Smart Money, SMC |
| Estratégias | Scalping, Day Trade, Swing Trade |
| Ferramentas | TradingView, Profit, Inteligência Artificial |
| Economia | FED, FOMC, Copom, IPCA, Payroll |
| Notícias | Folha, InfoMoney, Investing.com |

Não é necessário criar todas imediatamente. Utilize tags conforme a publicação de novos artigos.

---

# 5. Plano de implementação

Eu executaria as mudanças nesta ordem:

<list connector="solid" marker="number" gap={2}>
  <list-item>
    **Organizar as categorias no WordPress**

    Criar as sete categorias principais e estabelecer a hierarquia das subcategorias.
  </list-item>
  <list-item>
    **Reclassificar os artigos existentes**

    Mover os artigos para as novas categorias, preservando suas classificações pertinentes.
  </list-item>
  <list-item>
    **Revisar as categorias antigas**

    Transformar fontes de notícias em tags e eliminar categorias redundantes ou vazias.
  </list-item>
  <list-item>
    **Configurar redirecionamentos 301**

    Preservar o tráfego orgânico e os endereços antigos que já possam estar indexados.
  </list-item>
  <list-item>
    **Atualizar o menu do blog**

    Implementar os sete grupos editoriais e o link de Prop Firms para o portal principal.
  </list-item>
  <list-item>
    **Revisar a integração entre os domínios**

    Garantir que o visitante consiga transitar naturalmente entre o portal e o blog.
  </list-item>
</list>

# 6. Resultado consolidado

<box border radius="lg" padding={3} gap={3}>
  <title size="2xl">Trading Plan</title>
  <text color="secondary" weight="medium" size="xs">PORTAL PRINCIPAL</text>
  **HOME | MARKET WIZARDS | LIVROS | BLOG | PROP FIRMS | CALCULADORAS**
  <divider color="subtle"/>
  <title size="xl">Trading Plan Blog</title>
  <text color="secondary" weight="medium" size="xs">PORTAL EDITORIAL</text>
  **HOME | ANÁLISE TÉCNICA | MERCADOS | ESTRATÉGIAS | FERRAMENTAS | EDUCAÇÃO | NOTÍCIAS | PROP FIRMS**
  <divider color="subtle"/>
  <title size="2xl" color="success" tabularNums>7</title>
  **Categorias principais do blog**
  <text color="secondary" size="sm">Análise Técnica · Ativos e Mercados · Estratégias e Trading · Ferramentas e Tecnologia · Educação e Conhecimento · Economia e Mercado · Notícias</text>
</box>

**Minha recomendação final:** considere esta arquitetura aprovada como estrutura-alvo e evite continuar acrescentando categorias ou itens ao menu durante a implementação.

O Trading Plan precisa de uma organização editorial consistente, não de uma estrutura cada vez maior. O próximo trabalho deve ser executar, revisar os artigos existentes e preservar o SEO.

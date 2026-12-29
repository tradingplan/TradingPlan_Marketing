---
source_conversation: "TPC website - Categorias, Menus e Widgets"
source_conversation_id: "6afdee1a-83b0-83e8-8dda-8a798faa9d01"
source_message_timestamp_utc: "2026-11-18 18:32:30 UTC"
extraction_status: "source_recovered"
content_type: "site-seo"
source_role: "assistant"
---

# Olhando a estrutura corretamente, vejo três problemas:

> **Origem:** conversa `TPC website - Categorias, Menus e Widgets`  
> **Conversation ID:** `6afdee1a-83b0-83e8-8dda-8a798faa9d01`  
> **Data da resposta:** 2026-11-18 18:32:30 UTC  
> **Classificação automática inicial:** `site-seo`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

Na verdade existe hierarquia. Reavalie

## Conteúdo recuperado

Agora a avaliação muda. Você já tem uma hierarquia no WordPress, e isso é importante porque permite organizar o conteúdo em níveis sem transformar cada assunto em uma categoria principal.

Olhando a estrutura corretamente, vejo três problemas:

1. **Sobreposição:** Análise Técnica, Candlesticks e Figuras e Padrões Gráficos têm conteúdos relacionados, mas estão parcialmente separados.
2. **Fragmentação:** Livros, Cursos e Treinamentos e Market Wizards poderiam pertencer a um agrupamento editorial maior.
3. **Categorias por fonte:** Folha, InfoMoney e Investing.com são classificações por origem da notícia, não por assunto.

Minha proposta é chegar a **7 categorias principais**, com subcategorias somente onde elas realmente agregam valor.

# 1. Estrutura editorial recomendada

<box border radius="lg" padding={3} gap={3}>
  <box gap={1}>
    <row align=center>
      <icon name="chart-no-axes-combined" color="#16A34A" size="lg"/>
      **ANÁLISE TÉCNICA**
      <spacer/>
      <badge color="success">Principal</badge>
    </row>
    <box padding={{left:4}} gap={2}>
      - Análise Gráfica
        <box padding={{left:4}}>
          - Figuras e Padrões Gráficos
        </box>
      - Candlesticks
        <box padding={{left:4}}>
          - Padrões de Continuidade
          - Padrões de Reversão
        </box>
      - Indicadores Técnicos
    </box>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    <row align=center>
      <icon name="layers" color="#16A34A" size="lg"/>
      **ATIVOS E MERCADOS**
      <spacer/>
      <badge color="success">Principal</badge>
    </row>
    <text color="secondary" size="xs">Sem subcategorias inicialmente. Use tags para WIN, WDO, Nasdaq, S&P 500, Ouro, Forex etc.</text>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    <row align=center>
      <icon name="target" color="#16A34A" size="lg"/>
      **ESTRATÉGIAS E TRADING**
      <spacer/>
      <badge color="success">Principal</badge>
    </row>
    <text color="secondary" size="xs">Antiga Planos & Estratégias. Pode futuramente receber Gestão de Risco, Psicologia e Estratégias Operacionais.</text>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    <row align=center>
      <icon name="monitor" color="#16A34A" size="lg"/>
      **FERRAMENTAS E TECNOLOGIA**
      <spacer/>
      <badge color="success">Principal</badge>
    </row>
    <box padding={{left:4}}>
      - Aplicativos e Ferramentas
    </box>
    <text color="secondary" size="xs">TradingView Ideias deve ser uma tag ou série editorial, não necessariamente uma subcategoria.</text>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    <row align=center>
      <icon name="graduation-cap" color="#16A34A" size="lg"/>
      **EDUCAÇÃO E CONHECIMENTO**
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
  <box gap={1}>
    <row align=center>
      <icon name="landmark" color="#16A34A" size="lg"/>
      **ECONOMIA E MERCADO**
      <spacer/>
      <badge color="success">Principal</badge>
    </row>
    <box padding={{left:4}}>
      - Indicadores Econômicos
    </box>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    <row align=center>
      <icon name="newspaper" color="#16A34A" size="lg"/>
      **NOTÍCIAS**
      <spacer/>
      <badge color="success">Principal</badge>
    </row>
    <text color="secondary" size="xs">Não manteria Folha, InfoMoney e Investing.com como subcategorias. Usaria tags para identificar as fontes.</text>
  </box>
</box>

# 2. O que eu mudaria em relação à estrutura atual

| Atual | Minha decisão |
|---|---|
| Análise Técnica | Manter |
| Análise Gráfica | Manter como subcategoria |
| Figuras e Padrões Gráficos | Subcategoria de Análise Gráfica |
| Indicadores Técnicos | Manter como subcategoria |
| Candlesticks | Colocar dentro de Análise Técnica |
| Padrões de Continuidade | Manter dentro de Candlesticks |
| Padrões de Reversão | Manter dentro de Candlesticks |
| Aplicativos & Ferramentas | Renomear e manter como subcategoria |
| Ativos e Mercados | Manter |
| Cursos e Treinamentos | Mover para Educação e Conhecimento |
| Indicadores Econômicos | Mover para Economia e Mercado |
| Livros | Mover para Educação e Conhecimento |
| Market Wizards | Mover para Educação e Conhecimento |
| Notícias | Manter |
| Folha, InfoMoney, Investing.com | Transformar em tags |
| Planos & Estratégias | Renomear para Estratégias e Trading |
| TradingView Ideias | Transformar em tag |
| Sem categoria | Eliminar |

# 3. Uma decisão importante sobre Candlesticks

Eu manteria Candlesticks como subcategoria de Análise Técnica.

Existe uma diferença editorial entre:

- **Figuras gráficas:** triângulos, ombro-cabeça-ombro, bandeiras, cunhas etc.
- **Candlesticks:** martelo, engolfo, doji, estrela da manhã, estrela da noite etc.

São assuntos relacionados, mas não são a mesma coisa. Separá-los dentro de Análise Técnica faz sentido.

# 4. O que eu não faria

Não criaria dezenas de subcategorias para WIN, WDO, Nasdaq, Ouro, Forex, Price Action, Smart Money e assim por diante.

Isso deve ser resolvido com tags. Categorias organizam o território editorial; tags identificam assuntos específicos.

Também não criaria uma categoria chamada Educação, outra chamada Conhecimento, outra chamada Formação. Seria fragmentação desnecessária.

---

# 5. Resultado esperado

<grid columns={2} gap={2}>
  <grid-item>
    <box border radius="lg" padding={3} gap={1}>
      <title size="2xl" color="success" tabularNums>7</title>
      **Categorias principais**
      <caption>Em vez de 18 categorias no mesmo nível de navegação.</caption>
    </box>
  </grid-item>
  <grid-item>
    <box border radius="lg" padding={3} gap={1}>
      <title size="2xl" color="success" tabularNums>10</title>
      **Subcategorias**
      <caption>Organizadas por afinidade editorial.</caption>
    </box>
  </grid-item>
</grid>

**Minha recomendação:** adote essa estrutura. Ela preserva boa parte da organização que você já construiu, elimina redundâncias e cria espaço para o crescimento do Trading Plan.

Um cuidado técnico: antes de mover ou excluir categorias, faça backup e planeje os redirecionamentos 301. Não altere os endereços das categorias indiscriminadamente, pois isso pode afetar o SEO já construído.

O próximo passo seria implementar essa árvore no WordPress e revisar a atribuição dos artigos, sem sair criando novas categorias durante o processo.

---
source_conversation: "TPC website - Categorias, Menus e Widgets"
source_conversation_id: "6afdee1a-83b0-83e8-8dda-8a798faa9d01"
source_message_timestamp_utc: "2026-11-18 20:06:03 UTC"
extraction_status: "source_recovered"
content_type: "site-seo"
source_role: "assistant"
---

# A recomendação é criar uma **paleta de 7 cores**, uma para cada categoria principal, com três critérios:

> **Origem:** conversa `TPC website - Categorias, Menus e Widgets`  
> **Conversation ID:** `6afdee1a-83b0-83e8-8dda-8a798faa9d01`  
> **Data da resposta:** 2026-11-18 20:06:03 UTC  
> **Classificação automática inicial:** `site-seo`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

O meu template do wordpress permite escolher uma cor para cada categoria. me ajude com isso

## Conteúdo recuperado

Eu usaria as cores como um sistema de identificação visual das áreas editoriais do Trading Plan, não apenas como decoração.

A recomendação é criar uma **paleta de 7 cores**, uma para cada categoria principal, com três critérios:

1. Cores visualmente distintas, para o leitor reconhecer rapidamente o assunto.
2. Aparência profissional, evitando um blog com aspecto excessivamente colorido.
3. Boa legibilidade em etiquetas sobre as imagens e nos títulos dos artigos.

Minha preferência é por uma paleta de tons mais sóbrios, com personalidade e identidade visual ligada ao mercado financeiro e à tecnologia.

# 1. Paleta de cores recomendada

<box border radius="lg" padding={3} gap={3}>
  {#each [{name:"Análise Técnica",hex:"#2457A6",desc:"Azul — análise, precisão e leitura gráfica"},{name:"Ativos e Mercados",hex:"#0F6B78",desc:"Azul-petróleo — mercados e instrumentos financeiros"},{name:"Estratégias e Trading",hex:"#6542A6",desc:"Roxo — estratégia, planejamento e inteligência"},{name:"Ferramentas e Tecnologia",hex:"#334155",desc:"Cinza-azulado — tecnologia e ferramentas"},{name:"Educação e Conhecimento",hex:"#166534",desc:"Verde — aprendizado e desenvolvimento"},{name:"Economia e Mercado",hex:"#8A4B08",desc:"Âmbar escuro — economia e indicadores"},{name:"Notícias",hex:"#A3263E",desc:"Vinho — notícias e acontecimentos relevantes"}] as c}
    <row align=center gap={3}>
      <box size="48px" radius="md" background={c.hex} align=center justify=center>
        <icon name="tag" color="#FFFFFF" size="lg"/>
      </box>
      <box flex="1" gap={0}>
        **{c.name}**
        <text color="secondary" size="xs">{c.desc}</text>
        <text color="secondary" size="xs" tabularNums>{c.hex}</text>
      </box>
      <button size="sm" color="secondary" variant="outline" onClick={() => GenUI.copy(c.hex)}>
        <icon name="copy" size="xs"/> Copiar
      </button>
    </row>
  {/each}
</box>

# 2. Aplicação nas subcategorias

Minha recomendação é manter a mesma cor da categoria principal em todas as suas subcategorias.

| Categoria | Cor das subcategorias |
|---|---|
| Análise Técnica | Azul |
| Análise Gráfica | Azul |
| Figuras e Padrões Gráficos | Azul |
| Candlesticks | Azul |
| Padrões de Continuidade | Azul |
| Padrões de Reversão | Azul |
| Indicadores Técnicos | Azul |
| Ativos e Mercados | Azul-petróleo |
| Estratégias e Trading | Roxo |
| Ferramentas e Tecnologia | Cinza-azulado |
| Aplicativos e Ferramentas | Cinza-azulado |
| Educação e Conhecimento | Verde |
| Livros | Verde |
| Market Wizards | Verde |
| Cursos e Treinamentos | Verde |
| Economia e Mercado | Âmbar |
| Indicadores Econômicos | Âmbar |
| Notícias | Vinho |

Isso cria consistência visual: o leitor identifica a família editorial mesmo quando acessa um artigo de uma subcategoria.

# 3. Como eu aplicaria no template

<box border radius="lg" padding={3} gap={3}>
  **Exemplo de etiquetas sobre os artigos**
  <grid columns={2} gap={3}>
    <grid-item>
      <box gap={1}>
        <box background="#2457A6" radius="xs" padding={2}>
          <text color="#FFFFFF" weight="bold" size="xs">ANÁLISE TÉCNICA</text>
        </box>
        <caption>Artigos de análise gráfica</caption>
      </box>
    </grid-item>
    <grid-item>
      <box gap={1}>
        <box background="#0F6B78" radius="xs" padding={2}>
          <text color="#FFFFFF" weight="bold" size="xs">ATIVOS E MERCADOS</text>
        </box>
        <caption>Artigos sobre WIN, WDO, Nasdaq etc.</caption>
      </box>
    </grid-item>
    <grid-item>
      <box gap={1}>
        <box background="#6542A6" radius="xs" padding={2}>
          <text color="#FFFFFF" weight="bold" size="xs">ESTRATÉGIAS</text>
        </box>
        <caption>Planos e estratégias operacionais</caption>
      </box>
    </grid-item>
    <grid-item>
      <box gap={1}>
        <box background="#334155" radius="xs" padding={2}>
          <text color="#FFFFFF" weight="bold" size="xs">FERRAMENTAS</text>
        </box>
        <caption>Aplicativos e tecnologia</caption>
      </box>
    </grid-item>
    <grid-item>
      <box gap={1}>
        <box background="#166534" radius="xs" padding={2}>
          <text color="#FFFFFF" weight="bold" size="xs">EDUCAÇÃO</text>
        </box>
        <caption>Livros e treinamentos</caption>
      </box>
    </grid-item>
    <grid-item>
      <box gap={1}>
        <box background="#8A4B08" radius="xs" padding={2}>
          <text color="#FFFFFF" weight="bold" size="xs">ECONOMIA</text>
        </box>
        <caption>Indicadores econômicos</caption>
      </box>
    </grid-item>
    <grid-item>
      <box gap={1}>
        <box background="#A3263E" radius="xs" padding={2}>
          <text color="#FFFFFF" weight="bold" size="xs">NOTÍCIAS</text>
        </box>
        <caption>Notícias do mercado financeiro</caption>
      </box>
    </grid-item>
  </grid>
</box>

# 4. Regras visuais que eu adotaria

- **Texto branco** sobre todas essas cores.
- Não usar gradientes nas etiquetas.
- Não utilizar cores diferentes para artigos da mesma categoria.
- Manter a mesma cor nas etiquetas da página inicial, arquivos de categorias e artigos individuais.
- Usar tons claros dessas cores apenas em fundos de blocos ou elementos secundários, se necessário.

As cores propostas têm contraste adequado com texto branco, inclusive para etiquetas pequenas.

# 5. Uma questão antes de implementar

Quero confirmar um detalhe do seu template WordPress, porque isso pode mudar a aplicação da paleta.

{@body const [colorMode,setColorMode] = DIL.useState("background")}
{@body const [inherit,setInherit] = DIL.useState("yes")}
<box border radius="lg" padding={3} gap={3}>
  **1. Como o template permite escolher a cor?**
  <radio-group direction="col" value={colorMode} onChange={setColorMode}>
    <radio value="background">Escolho apenas a cor de fundo da etiqueta.</radio>
    <radio value="background-text">Escolho a cor de fundo e a cor do texto.</radio>
    <radio value="other">É outro tipo de configuração.</radio>
  </radio-group>
  <divider color="subtle"/>
  **2. As subcategorias também permitem configurar cores individualmente?**
  <radio-group direction="col" value={inherit} onChange={setInherit}>
    <radio value="yes">Sim, cada categoria tem sua própria cor.</radio>
    <radio value="no">Não, herdam a cor da categoria principal.</radio>
    <radio value="unknown">Ainda não verifiquei.</radio>
  </radio-group>
  <button block onClick={() => GenUI.issueNewTurn("No meu template WordPress: "+({background:"Escolho apenas a cor de fundo.", "background-text":"Escolho fundo e texto.",other:"A configuração de cores é diferente."}[colorMode])+" Subcategorias: "+({yes:"Cada uma tem sua própria cor.",no:"Herdam a cor da categoria principal.",unknown:"Ainda não verifiquei."}[inherit]))}>Confirmar</button>
</box>

Com isso, conseguimos fechar a aplicação das cores sem criar inconsistências entre categorias, etiquetas e páginas de artigos.

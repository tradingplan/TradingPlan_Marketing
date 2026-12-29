---
source_conversation: "Monorepo para Landing Pages"
source_conversation_id: "6a7528c8-1414-83e9-9b11-6143c299bb6d"
source_message_timestamp_utc: "2026-08-07 00:44:18 UTC"
extraction_status: "source_recovered"
content_type: "landing-pages"
source_role: "assistant"
---

# Pelo que você descreveu, eu **não** colocaria tudo dentro de um único monorepo do Azimuth.

> **Origem:** conversa `Monorepo para Landing Pages`  
> **Conversation ID:** `6a7528c8-1414-83e9-9b11-6143c299bb6d`  
> **Data da resposta:** 2026-08-07 00:44:18 UTC  
> **Classificação automática inicial:** `landing-pages`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

Outro ponto, esse azimute náutica é o mesmo que estou desenvolvendo o International Yacht Training Translation Framework. Quer dizer, lá também é um monorepo, que tem AI Content, tem Lover Landing Pages. Talvez seja bom eu fazer o IYT Translation Framework, o monorepo separado, e o Azimute Landing Page, o monorepo separado, e o AI Content, o monorepo separado.

## Conteúdo recuperado

Eu acho que aí você está chegando na pergunta certa, que não é "monorepo ou não?", mas **qual é o limite do domínio de cada monorepo**.

Pelo que você descreveu, eu **não** colocaria tudo dentro de um único monorepo do Azimuth.

Eu separaria por produto ou capacidade.

Por exemplo:

```text
github.com/azimuth-yachting/

├── iyt-translation-framework
├── azimuth-marketing
├── ai-content
```

E cada um tem um propósito muito claro.

**`iyt-translation-framework`**
- Engine de tradução.
- Prompts.
- Scripts.
- Pipeline.
- Banco de termos.
- Testes.
- Ferramentas internas.

Esse é um software.

**`azimuth-marketing`**
- Landing pages.
- Site institucional.
- Componentes visuais.
- Blog.
- SEO.
- Analytics.

Esse é marketing.

**`ai-content`**
- Geração de artigos.
- Geração de posts.
- Templates.
- Agentes.
- Workflows.
- Automação editorial.

Essa é produção de conteúdo.

Esses três projetos provavelmente evoluem em ritmos diferentes, têm dependências diferentes e podem até ser implantados de formas diferentes.

O único ponto que eu questionaria é: **o AI Content é realmente um produto independente?**

Porque, pelo que tenho entendido das nossas conversas, ele parece ser uma infraestrutura usada pelos outros projetos. Se for esse o caso, talvez ele faça mais sentido como uma biblioteca compartilhada ou um conjunto de ferramentas internas do que como um repositório separado.

A pergunta que eu faria é:

> Se amanhã você descontinuar o Azimuth Marketing, o AI Content continua existindo e sendo útil?

Se a resposta for "sim", ele merece um repositório próprio.

Se a resposta for "não, ele só existe para alimentar o marketing do Azimuth", então provavelmente ele está no nível errado de abstração e deveria viver dentro do ecossistema de marketing.

Então eu acabaria com uma regra simples:

- **Um monorepo por produto.**
- **Um produto pode ter vários apps e vários packages.**
- **Não misture produtos diferentes só porque usam React, Vite ou Lovable.**

Essa regra costuma continuar fazendo sentido mesmo quando o projeto cresce bastante e evita que um repositório vire um "depósito" de coisas apenas porque pertencem à mesma empresa.

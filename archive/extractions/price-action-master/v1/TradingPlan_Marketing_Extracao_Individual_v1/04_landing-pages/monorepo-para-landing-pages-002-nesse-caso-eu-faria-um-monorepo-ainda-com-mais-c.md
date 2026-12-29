---
source_conversation: "Monorepo para Landing Pages"
source_conversation_id: "6a7528c8-1414-83e9-9b11-6143c299bb6d"
source_message_timestamp_utc: "2026-08-07 00:43:08 UTC"
extraction_status: "source_recovered"
content_type: "landing-pages"
source_role: "assistant"
---

# Nesse caso, eu faria um monorepo ainda com mais convicção.

> **Origem:** conversa `Monorepo para Landing Pages`  
> **Conversation ID:** `6a7528c8-1414-83e9-9b11-6143c299bb6d`  
> **Data da resposta:** 2026-08-07 00:43:08 UTC  
> **Classificação automática inicial:** `landing-pages`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

Yeah.

## Conteúdo recuperado

Nesse caso, eu faria um monorepo ainda com mais convicção.

Em vez de pensar em "um repositório de landing pages do Lovable", eu pensaria em **"o repositório de marketing do Azimuth"**.

Algo assim:

```text
azimuth-marketing/
├── apps/
│   ├── home/
│   ├── charter/
│   ├── maintenance/
│   ├── marina/
│   ├── blog/
│   └── lead-magnet/
│
├── packages/
│   ├── ui/
│   ├── sections/
│   ├── branding/
│   ├── analytics/
│   └── config/
```

A parte interessante é que o Lovable vai continuar gerando uma aplicação completa. Mas, em vez de você subir aquele projeto inteiro como ele veio, você faz uma etapa de integração.

Por exemplo, o Lovable gerou uma Hero, uma seção de depoimentos, um formulário... Você pega essas partes e coloca onde faz sentido. Se percebe que uma Hero ficou muito boa, ela vira um componente em `packages/sections` e passa a ser reutilizada pelas próximas landing pages.

Com o tempo, você cria uma biblioteca própria do Azimuth: Hero, CTA, Gallery, Booking Form, FAQ, Footer... Cada nova landing fica mais rápida de montar porque você reaproveita tudo.

A única coisa que eu evitaria é tentar compartilhar **o projeto inteiro** exportado pelo Lovable. O código que ele gera costuma vir bastante acoplado àquela página específica. Vale mais a pena compartilhar componentes e infraestrutura do que compartilhar aplicações completas.

Eu até iria um passo além: criaria um pequeno guia para mim mesmo. Sempre que importar uma landing do Lovable, seguir este processo:

1. importar para `apps`;
2. fazer a limpeza do código;
3. extrair componentes reutilizáveis para `packages`;
4. publicar na Vercel.

Assim o repositório vai ficando melhor a cada landing, em vez de acumular projetos gerados automaticamente. É uma estratégia que escala muito melhor ao longo do tempo.

---
source_conversation: "Monorepo para Landing Pages"
source_conversation_id: "6a7528c8-1414-83e9-9b11-6143c299bb6d"
source_message_timestamp_utc: "2026-08-07 00:38:15 UTC"
extraction_status: "source_recovered"
content_type: "landing-pages"
source_role: "assistant"
---

# Uma estrutura como esta funciona muito bem:

> **Origem:** conversa `Monorepo para Landing Pages`  
> **Conversation ID:** `6a7528c8-1414-83e9-9b11-6143c299bb6d`  
> **Data da resposta:** 2026-08-07 00:38:15 UTC  
> **Classificação automática inicial:** `landing-pages`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

Tenho uma dúvida sobre monorepos para landing pages criadas no Lovable. Este é o cenário: eu costumo criar landing pages no Lovable e geralmente elas são geradas com tank, enfim, aquelas tecnologias Vite lá e tal. E para cada uma, eu baixo o código e gera um repositório que, enfim, acaba sendo para cada landing page. Eu tava pensando em fazer um monorepo para todas as landing pages do Lovable, para compartilhar os mesmos módulos. Como eu faria isso?

## Conteúdo recuperado

Faz sentido, mas há um detalhe importante: **não transforme cada landing page em um projeto Vite independente dentro do mesmo repositório**. Você perde boa parte das vantagens do monorepo.

O ideal é transformar todas as landing pages em **aplicações de um workspace**, compartilhando componentes, estilos e infraestrutura.

Uma estrutura como esta funciona muito bem:

```text
lovable-landings/
├── apps/
│   ├── landing-01/
│   ├── landing-02/
│   ├── landing-03/
│   └── landing-n/
│
├── packages/
│   ├── ui/
│   ├── icons/
│   ├── hooks/
│   ├── utils/
│   ├── config-eslint/
│   ├── config-typescript/
│   └── design-system/
│
├── package.json
├── pnpm-workspace.yaml
├── turbo.json
└── tsconfig.json
```

Eu usaria:

- **pnpm Workspaces** para gerenciar os pacotes.
- **Turborepo** para cache e builds.
- **Vite** continua sendo o bundler de cada landing.

O fluxo seria:

1. Criar o monorepo vazio.
2. Cada projeto exportado do Lovable entra em `apps/landing-x`.
3. Remover das landings tudo que é duplicado.
4. Colocar o código compartilhado em `packages/ui`.
5. Fazer todas as landings importarem esses componentes.

Por exemplo:

```tsx
import { Button } from "@landing/ui";
import { Hero } from "@landing/ui";
import { Footer } from "@landing/ui";
```

Em vez de copiar os mesmos componentes em todos os projetos.

## O que vale a pena compartilhar

- Componentes (Button, Card, CTA, FAQ...)
- Ícones
- Hooks
- Funções utilitárias
- Tema
- Tailwind
- Fonts
- ESLint
- TypeScript
- Animações
- Integrações (Analytics, Meta Pixel, GTM)

## O que não vale a pena compartilhar

Cada landing deve manter seu próprio:

- conteúdo;
- imagens;
- copy;
- cores específicas;
- formulários;
- lógica de campanha.

Assim você evita acoplamento desnecessário.

## Publicação

Cada pasta em `apps` vira um site independente.

Exemplo:

```
apps/
   ouro/
   nautica/
   quant/
   curso-daytrade/
```

Na Vercel:

```
landing.mytrading.life
gold.mytrading.life
nautica.azimuth.app
curso.meusite.com
```

Tudo saindo do mesmo repositório.

## No seu caso

Pelos projetos que você já mencionou (MyTrading Quant, Azimuth Náutica, Trading Plan e outros), eu iria um passo além e criaria um **repositório único para marketing**, por exemplo:

```text
marketing-monorepo/
    apps/
        quant/
        azimuth/
        tradingplan/
        kanimambo/
        future-product/
    packages/
        ui/
        marketing/
        analytics/
        design-system/
```

Assim, qualquer melhoria em SEO, performance, componentes, formulários, consentimento de cookies ou analytics beneficia todas as landing pages imediatamente.

Esse é um padrão bastante usado por equipes que mantêm muitas landing pages e tende a escalar muito melhor do que dezenas de repositórios Vite isolados.

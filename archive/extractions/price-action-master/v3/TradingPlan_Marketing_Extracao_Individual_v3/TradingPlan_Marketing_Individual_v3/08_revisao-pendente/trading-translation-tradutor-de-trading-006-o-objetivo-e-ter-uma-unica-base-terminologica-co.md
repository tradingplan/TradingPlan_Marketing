---
source_conversation: "Trading Translation (Tradutor de Trading)"
source_conversation_id: "6a18fceb-2f1c-83e9-85ae-6b03c6fed485"
source_message_timestamp_utc: "2026-11-29 19:59:29 UTC"
extraction_status: "source_recovered"
content_type: "site-seo"
source_role: "assistant"
---

# O objetivo é ter uma única base terminológica, consultada pelos três agentes.

> **Origem:** conversa `Trading Translation (Tradutor de Trading)`  
> **Conversation ID:** `6a18fceb-2f1c-83e9-85ae-6b03c6fed485`  
> **Data da resposta:** 2026-11-29 19:59:29 UTC  
> **Classificação automática inicial:** `site-seo`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

E como fazer esse glossário técnico centralizado para os três agente?

## Conteúdo recuperado

Minha recomendação é criar um **Trading Plan — Master Trading Glossary**, um glossário técnico centralizado que funcione como a fonte oficial de terminologia de todos os agentes tradutores do Trading Plan.

Não recomendo manter três glossários independentes. Isso criaria divergências: um agente traduziria *Liquidity Sweep* como "varrida de liquidez", outro como "captura de liquidez" e o terceiro poderia escolher uma expressão diferente.

O objetivo é ter uma única base terminológica, consultada pelos três agentes.

## 1. Arquitetura do glossário

<box border radius="lg" padding={3} gap={3}>
  <box background="#17334A" theme="dark" radius="md" padding={3} align="center">
    <title size="lg" color="#FFFFFF">Trading Plan</title>
    <text color="#FFFFFF" weight="medium" size="sm">MASTER TRADING GLOSSARY</text>
    <caption color="#D6E3EF">Fonte oficial de terminologia</caption>
  </box>
  <box align="center">
    <icon name="arrow-down" color="secondary" size="lg"/>
  </box>
  <grid columns={3} gap={2}>
    <grid-item>
      <box border radius="md" padding={2} align="center" gap={1}>
        <icon name="languages" size="xl"/>
        **Agente BR**
        <caption>EN → PT-BR</caption>
      </box>
    </grid-item>
    <grid-item>
      <box border radius="md" padding={2} align="center" gap={1}>
        <icon name="languages" size="xl"/>
        **Agente US**
        <caption>PT → EN-US</caption>
      </box>
    </grid-item>
    <grid-item>
      <box border radius="md" padding={2} align="center" gap={1}>
        <icon name="languages" size="xl"/>
        **Agente LATAM**
        <caption>PT → ES</caption>
      </box>
    </grid-item>
  </grid>
  <box align="center">
    <icon name="arrow-down" color="secondary" size="lg"/>
  </box>
  <box background="surface-secondary" radius="md" padding={3} align="center">
    **Terminologia consistente**
    <text color="secondary" size="xs">Traduções aprovadas, definições e regras de utilização</text>
  </box>
</box>

## 2. Estrutura de cada entrada

Não basta registrar a tradução. Cada termo deve ter definição técnica, equivalentes aprovados e instruções de uso.

Exemplo:

| Campo | Conteúdo |
|---|---|
| ID | TPG-001 |
| Termo original | Liquidity Sweep |
| Português | Varrida de liquidez |
| Inglês | Liquidity Sweep |
| Espanhol | Barrida de liquidez |
| Categoria | Smart Money / Liquidity |
| Definição | Movimento que ultrapassa um nível de liquidez e aciona ordens posicionadas naquela região. |
| Status | Aprovado |

Também teremos:
- Sinônimos aceitos.
- Traduções proibidas ou desaconselhadas.
- Contexto de utilização.
- Exemplos de aplicação.

Isso é importante porque nem todo termo possui equivalência direta entre idiomas.

## 3. Onde armazenar?

Minha sugestão é criar um repositório próprio para essa base de conhecimento.

Nome sugerido: `trading-plan-glossary`

Estrutura:

```text
trading-plan-glossary/
│
├── README.md
│
├── glossary/
│   ├── master-glossary.md
│   ├── master-glossary.csv
│   └── master-glossary.json
│
├── categories/
│   ├── 01-market-structure.md
│   ├── 02-price-action.md
│   ├── 03-smart-money-ict.md
│   ├── 04-order-flow.md
│   ├── 05-volume-profile.md
│   ├── 06-risk-management.md
│   ├── 07-quantitative-trading.md
│   ├── 08-futures-markets.md
│   ├── 09-options-and-gex.md
│   ├── 10-trading-psychology.md
│   └── 11-macroeconomics.md
│
└── standards/
    ├── portuguese-br.md
    ├── english-us.md
    └── spanish-latam.md
```

**Qual a função de cada formato?**

- Markdown: documentação e consulta pelos agentes.
- CSV: manutenção, revisão e edição em planilhas.
- JSON: integração futura com aplicativos, APIs e sistemas de tradução.

O Markdown será a documentação principal. Os outros formatos serão derivados da mesma base.

## 4. Exemplo de glossário multilíngue

Veja como ficariam algumas entradas iniciais:

| Conceito | Inglês | Português | Espanhol |
|---|---|---|---|
| Liquidity Sweep | Liquidity Sweep | Varrida de liquidez | Barrida de liquidez |
| Order Block | Order Block | Bloco de ordens | Bloque de órdenes |
| Fair Value Gap | Fair Value Gap | Fair Value Gap (FVG) | Fair Value Gap (FVG) |
| Swing High | Swing High | Topo de swing | Máximo de giro |
| Swing Low | Swing Low | Fundo de swing | Mínimo de giro |
| Break of Structure | Break of Structure (BOS) | Rompimento de estrutura | Ruptura de estructura |
| Market Structure | Market Structure | Estrutura de mercado | Estructura del mercado |
| Drawdown | Drawdown | Drawdown | Drawdown |
| Risk-Reward Ratio | Risk-Reward Ratio | Relação risco-retorno | Relación riesgo-beneficio |
| Volume Delta | Volume Delta | Delta de volume | Delta de volumen |
| Opening Range | Opening Range | Faixa de abertura | Rango de apertura |
| Failed Auction | Failed Auction | Leilão falho | Subasta fallida |

Importante: essas são traduções iniciais sugeridas. Cada entrada precisa passar por validação contextual antes de receber status de aprovada.

## 5. Como conectar aos três agentes

Se você criou os três como GPTs personalizados, o procedimento inicial é simples.

<list connector="solid" marker="number" gap={2}>
  <list-item>
    **Prepare o arquivo master-glossary.md.**

    Ele conterá todas as entradas aprovadas e as regras de utilização.
  </list-item>
  <list-item>
    **Abra a configuração do primeiro GPT.**

    Acesse a área de configuração e procure a seção Knowledge (Conhecimento).
  </list-item>
  <list-item>
    **Carregue o glossário.**

    Faça upload do mesmo arquivo nos três agentes.
  </list-item>
  <list-item>
    **Atualize as instruções dos agentes.**

    Acrescente a regra de consulta obrigatória ao glossário.
  </list-item>
  <list-item>
    **Teste os três agentes.**

    Envie o mesmo texto técnico e verifique a consistência das traduções.
  </list-item>
</list>

Uma limitação importante: o upload do arquivo nos GPTs cria cópias independentes. Atualizar o arquivo no GitHub não atualiza automaticamente os três agentes. Será necessário substituir os arquivos nas configurações de cada GPT.

Para uma integração automatizada futura, podemos implementar uma API de consulta ao glossário.

## 6. Instrução adicional para os três agentes

Acrescente este bloco às instruções dos três tradutores:

<WritingBlock id="82520" variant="standard">## CENTRALIZED TERMINOLOGY DATABASE

You have access to the official Trading Plan Master Trading Glossary.

This glossary is the authoritative source of approved trading terminology across Portuguese (Brazil), English (US), and Spanish (Latin America).

MANDATORY RULES:

1. Always consult the glossary when translating technical trading terminology.
2. Prioritize approved translations over your own translation preferences.
3. Preserve the original technical concept, even when the terminology differs between languages.
4. Never introduce alternative translations for approved terms without justification.
5. Respect terminology distinctions between related but different trading concepts.
6. Preserve universally recognized English expressions when specified by the glossary.
7. If a term is missing, propose a translation based on its technical context.
8. Clearly identify new terms that require inclusion in the central glossary.
9. Never modify the official glossary or claim that a new term has been approved.
10. If the glossary conflicts with the source context, flag the inconsistency instead of blindly applying an incorrect translation.

The Trading Plan Master Trading Glossary takes precedence over generic translation conventions.</WritingBlock>

## 7. Como administrar a evolução

Estabeleça um processo de governança:

| Status | Significado |
|---|---|
| <badge color="success">Approved</badge> | Tradução validada e oficial |
| <badge color="warning">Under Review</badge> | Aguardando validação |
| <badge color="info">Proposed</badge> | Nova tradução sugerida |
| <badge color="danger">Deprecated</badge> | Tradução descontinuada |

Toda vez que um tradutor encontrar um termo novo, ele poderá sugerir uma entrada. A inclusão definitiva será feita na base central, após revisão.

---

## 8. Minha recomendação estratégica

Eu não pararia em um simples glossário. Criaria um pequeno sistema de gestão terminológica do Trading Plan.

<box border radius="lg" padding={3} gap={3}>
  <title size="lg">Trading Plan Terminology System</title>
  <badge color="success">Arquitetura proposta</badge>
  <box gap={1}>
    **01. Master Glossary**

    <text color="secondary" size="sm">Base central de conceitos e equivalências multilíngues.</text>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    **02. Translation Standards**

    <text color="secondary" size="sm">Regras editoriais específicas para PT-BR, EN-US e ES-LATAM.</text>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    **03. Translation Agents**

    <text color="secondary" size="sm">Os três agentes consultam a mesma terminologia oficial.</text>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    **04. Terminology Review**

    <text color="secondary" size="sm">Processo de aprovação de novos termos e revisão de traduções.</text>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    **05. API / RAG (futuro)**

    <text color="secondary" size="sm">Consulta automatizada da base por qualquer aplicação do ecossistema.</text>
  </box>
</box>

### Ordem de implementação

1. Criar o glossário mestre com aproximadamente 300 termos fundamentais.
2. Organizar os termos por categorias.
3. Validar as equivalências nos três idiomas.
4. Publicar a primeira versão no GitHub.
5. Conectar os três agentes.
6. Estabelecer um processo de atualização e versionamento.

**Uma decisão importante:** o glossário deve ser orientado por conceitos, não por palavras. Por exemplo, *Liquidity Sweep* precisa ter uma identidade conceitual única, mesmo que sua tradução varie conforme o contexto.

Assim, você constrói um patrimônio terminológico próprio do Trading Plan, reutilizável em GPTs, e-books, cursos, aplicativos, artigos e futuramente em todo o ecossistema multilíngue.

Minha sugestão é começar pela construção da **versão 1.0 do Master Trading Glossary**, com 300 termos, antes de implementar qualquer integração tecnológica.

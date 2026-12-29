---
source_conversation: "TPC áudio assets - Criar áudio Eleven Labs"
source_conversation_id: "6aa2c8d0-0268-83e9-ace4-a935d82bb558"
source_message_timestamp_utc: "2026-12-06 20:29:36 UTC"
extraction_status: "source_recovered"
content_type: "protocolos-roteiros"
source_role: "assistant"
---

# O fluxo que recomendo

> **Origem:** conversa `TPC áudio assets - Criar áudio Eleven Labs`  
> **Conversation ID:** `6aa2c8d0-0268-83e9-ace4-a935d82bb558`  
> **Data da resposta:** 2026-12-06 20:29:36 UTC  
> **Classificação automática inicial:** `protocolos-roteiros`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

# Selected text:

## Selection 1
O agente de desenvolvimento cria a pasta do episódio e seu metadata.json, se ainda não existirem.

## My request:
Como ele vais aber que precisa criar pasta do episódio? O que eu devo fazer?

## Conteúdo recuperado

Ele não vai saber sozinho. Esse é justamente o ponto que precisamos resolver: **o agente precisa receber um comando que identifique o novo ativo e determine onde ele deve ser criado.**

Não recomendo depender de ele interpretar o conteúdo do roteiro e tentar adivinhar o que fazer. Precisamos de um procedimento padronizado.

## O fluxo que recomendo

Você terá duas etapas distintas:

**1. Produção editorial**

Você pede aqui:

> Produza o próximo episódio do Trading Rehab: TR-004 — Revenge Trading.

Eu entrego:
- Roteiro completo.
- ID e título.
- Categoria.
- Slug.
- Metadados necessários.

**2. Registro no repositório**

Você envia o roteiro ao agente de desenvolvimento no VS Code e informa:

> Registre este novo ativo no repositório tpc-audio-assets, utilizando o padrão de nomenclatura e estrutura existente. Crie as pastas necessárias, salve o roteiro e gere o metadata.json. Atualize o asset-catalog.csv. Não sobrescreva arquivos existentes.

O agente terá informações suficientes para criar a estrutura.

## Mas podemos melhorar: automatizar essa etapa

Minha recomendação é implementar um comando próprio no repositório:

<box border radius="lg" padding={3} gap={2}>
  **Novo ativo de áudio**
  <text color="secondary" size="xs">Exemplo de utilização futura no terminal</text>
  ```bash
  python tools/create_asset.py \
    --id TR-004 \
    --title "Revenge Trading" \
    --category intervention \
    --project trading-rehab
  ```
  <divider color="subtle"/>
  <text color="secondary" size="xs" weight="medium">O comando cria automaticamente</text>
  <list marker="none" gap={1}>
    <list-item marker={<icon name="check-circle-filled" color="success"/>}>Diretório do episódio</list-item>
    <list-item marker={<icon name="check-circle-filled" color="success"/>}>Pasta script/</list-item>
    <list-item marker={<icon name="check-circle-filled" color="success"/>}>Pasta master/</list-item>
    <list-item marker={<icon name="check-circle-filled" color="success"/>}>Pasta distribution/</list-item>
    <list-item marker={<icon name="check-circle-filled" color="success"/>}>metadata.json</list-item>
    <list-item marker={<icon name="check-circle-filled" color="success"/>}>Registro no catálogo central</list-item>
  </list>
</box>

Depois, você só precisa colocar o roteiro no diretório criado.

## O que eu faria agora

Criaria essa ferramenta uma única vez, no próprio `tpc-audio-assets`.

Assim, ela não será exclusiva do Trading Rehab. Quando começarmos a produzir áudios para Aurora Velloso ou Trading Plan Education, utilizaremos o mesmo mecanismo.

**A decisão arquitetural é simples:** você informa o que quer produzir; a ferramenta cuida da organização, dos metadados e do catálogo.

Não faz sentido transformar a produção de cada áudio em uma tarefa de administração de arquivos.

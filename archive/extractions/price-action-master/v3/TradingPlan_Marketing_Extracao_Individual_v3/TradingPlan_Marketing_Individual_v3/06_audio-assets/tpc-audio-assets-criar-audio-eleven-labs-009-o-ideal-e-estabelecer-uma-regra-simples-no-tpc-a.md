---
source_conversation: "TPC áudio assets - Criar áudio Eleven Labs"
source_conversation_id: "6aa2c8d0-0268-83e9-ace4-a935d82bb558"
source_message_timestamp_utc: "2026-12-06 20:25:39 UTC"
extraction_status: "source_recovered"
content_type: "protocolos-roteiros"
source_role: "assistant"
---

# O ideal é estabelecer uma regra simples no `tpc-audio-assets`:

> **Origem:** conversa `TPC áudio assets - Criar áudio Eleven Labs`  
> **Conversation ID:** `6aa2c8d0-0268-83e9-ace4-a935d82bb558`  
> **Data da resposta:** 2026-12-06 20:25:39 UTC  
> **Classificação automática inicial:** `protocolos-roteiros`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

Sempre que eu for copiar e colar um script tenho que criar um metadata.json em outra pasta?

## Conteúdo recuperado

Não. **Você não deve ter que criar manualmente um `metadata.json` toda vez que produzir um áudio.** Isso seria um processo burocrático e sujeito a erros.

O ideal é estabelecer uma regra simples no `tpc-audio-assets`:

**Cada episódio possui seu próprio `metadata.json`, armazenado junto aos arquivos daquele episódio.**

Por exemplo:

```text
02_PROJECT_ASSETS/
└── trading-rehab/
    └── 01-recognition/
        ├── TR-001-o-trader-e-a-indisciplina/
        │   ├── script/
        │   │   └── roteiro.md
        │   ├── master/
        │   ├── distribution/
        │   └── metadata.json
        │
        └── TR-002-o-ciclo-do-overtrading/
            ├── script/
            │   └── roteiro.md
            ├── master/
            ├── distribution/
            └── metadata.json
```

### Como deve funcionar daqui para frente

1. Eu produzo o roteiro e entrego o arquivo `.md`.
2. O agente de desenvolvimento cria a pasta do episódio e seu `metadata.json`, se ainda não existirem.
3. Você gera o áudio no ElevenLabs.
4. O arquivo WAV é colocado em `master/` e o MP3 em `distribution/`.
5. O agente atualiza os metadados com Voice ID, duração, modelo, versão e status.

### Vamos automatizar isso

Minha recomendação é criar um pequeno script no repositório, por exemplo:

`tools/create-audio-asset.ts`

Ele receberia informações como ID, título, categoria e slug e criaria automaticamente:

- Diretório do episódio.
- Pasta `script/`.
- Pasta `master/`.
- Pasta `distribution/`.
- `metadata.json`.
- Registro no `asset-catalog.csv`.

**Uma única operação criaria toda a estrutura.**

Assim, você não precisa gerenciar manualmente arquivos auxiliares. O catálogo central e os metadados devem ser responsabilidade da infraestrutura, não uma tarefa repetitiva sua.

---
source_conversation: "TPC áudio assets - Criar áudio Eleven Labs"
source_conversation_id: "6aa2c8d0-0268-83e9-ace4-a935d82bb558"
source_message_timestamp_utc: "2026-12-06 20:32:01 UTC"
extraction_status: "source_recovered"
content_type: "protocolos-roteiros"
source_role: "assistant"
---

# Então vamos cortar toda a complexidade desnecessária.

> **Origem:** conversa `TPC áudio assets - Criar áudio Eleven Labs`  
> **Conversation ID:** `6aa2c8d0-0268-83e9-ace4-a935d82bb558`  
> **Data da resposta:** 2026-12-06 20:32:01 UTC  
> **Classificação automática inicial:** `protocolos-roteiros`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

Na real eu só quewria um repositório organziado de roteiros e audios. Sem toda essa complexidade

## Conteúdo recuperado

Então vamos cortar toda a complexidade desnecessária.

Você quer uma **biblioteca organizada de roteiros e arquivos de áudio**, não um sistema de gerenciamento de ativos.

Eu compliquei algo que deveria ser simples.

## Estrutura definitiva do `tpc-audio-assets`

Manteria apenas esta organização:

```text
tpc-audio-assets/
│
├── 01_VOICE_LIBRARY/
│
├── 02_PROJECT_ASSETS/
│   │
│   ├── trading-rehab/
│   │   ├── 01-recognition/
│   │   │   ├── TR-001-o-trader-e-a-indisciplina/
│   │   │   │   ├── roteiro.md
│   │   │   │   ├── audio.mp3
│   │   │   │   └── master.wav
│   │   │   │
│   │   │   ├── TR-002-o-ciclo-do-overtrading/
│   │   │   │   ├── roteiro.md
│   │   │   │   ├── audio.mp3
│   │   │   │   └── master.wav
│   │   │
│   │   ├── 02-intervention/
│   │   └── 03-reconstruction/
│   │
│   ├── trading-plan-education/
│   ├── aurora-velloso/
│   ├── trading-plan-club/
│   └── shared/
│
├── 03_SOUND_LIBRARY/
│   ├── music/
│   └── sound-effects/
│
└── README.md
```

## Como vamos trabalhar

1. Eu escrevo o roteiro aqui na conversa.
2. Você copia e salva como `roteiro.md` na pasta do episódio.
3. Você gera o áudio no ElevenLabs.
4. Salva o MP3 como `audio.mp3`.
5. Se quiser preservar a versão original em alta qualidade, salva também como `master.wav`.

Só isso.

## O que não precisamos

- `metadata.json`
- Catálogo CSV.
- Banco de dados.
- Scripts de automação.
- Gerenciador de ativos.
- API ou backend.
- Sistema de versionamento de áudios.

O Git já pode controlar os roteiros e a organização dos arquivos. Para áudios grandes, podemos avaliar armazenamento externo posteriormente.

**A partir de agora, nossa prioridade é produzir os sete episódios do Trading Rehab e organizar seus roteiros e áudios nessa estrutura.** Não vamos desenvolver infraestrutura que não resolve um problema real neste momento.

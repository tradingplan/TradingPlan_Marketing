---
source_conversation: "TPC áudio assets - Criar áudio Eleven Labs"
source_conversation_id: "6aa2c8d0-0268-83e9-ace4-a935d82bb558"
source_message_timestamp_utc: "2026-12-06 20:33:14 UTC"
extraction_status: "source_recovered"
content_type: "audio-assets"
source_role: "assistant"
---

# 1. O que manter e o que remover

> **Origem:** conversa `TPC áudio assets - Criar áudio Eleven Labs`  
> **Conversation ID:** `6aa2c8d0-0268-83e9-ace4-a935d82bb558`  
> **Data da resposta:** 2026-12-06 20:33:14 UTC  
> **Classificação automática inicial:** `audio-assets`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

O que faço com a estrutura criada?

## Conteúdo recuperado

Minha recomendação: **não apague o repositório nem comece tudo de novo. Vamos simplificar a estrutura que já foi criada.**

Você tem duas opções: reorganizar manualmente ou pedir ao agente do VS Code para fazer a limpeza. Recomendo a segunda.

### 1. O que manter e o que remover

| Estrutura atual | Decisão |
|---|---|
| `01_VOICE_LIBRARY` | Manter |
| `02_PROJECT_ASSETS` | Manter |
| `03_SOUND_LIBRARY` | Manter |
| `04_BRAND_AUDIO` | Incorporar em `03_SOUND_LIBRARY` ou manter se já tiver conteúdo |
| `05_SCRIPTS` | Remover após transferir os roteiros para as pastas dos episódios |
| `06_METADATA` | Remover |
| `07_DOCUMENTATION` | Manter apenas README |
| `99_ARCHIVE` | Remover se estiver vazia |

### 2. Estrutura final desejada

```text
tpc-audio-assets/
│
├── README.md
│
├── 01_VOICE_LIBRARY/
│
├── 02_PROJECT_ASSETS/
│   ├── trading-rehab/
│   │   ├── 01-recognition/
│   │   ├── 02-intervention/
│   │   └── 03-reconstruction/
│   │
│   ├── trading-plan-education/
│   ├── aurora-velloso/
│   ├── trading-plan-club/
│   └── shared/
│
└── 03_SOUND_LIBRARY/
    ├── music/
    └── sound-effects/
```

Cada episódio terá somente:

```text
TR-001-o-trader-e-a-indisciplina/
├── roteiro.md
├── audio.mp3
└── master.wav
```

### 3. Prompt para o agente reorganizar o repositório

<WritingBlock id="73192" variant="document">Revise e simplifique a estrutura do repositório `tpc-audio-assets`.

OBJETIVO:
Transformar o repositório em uma biblioteca simples e independente para armazenar roteiros e arquivos de áudio de todos os projetos do ecossistema Trading Plan.

INSTRUÇÕES:

1. Inspecione a estrutura existente antes de fazer qualquer alteração.

2. Mantenha:
- 01_VOICE_LIBRARY/
- 02_PROJECT_ASSETS/
- 03_SOUND_LIBRARY/
- README.md

3. Organize os projetos dentro de 02_PROJECT_ASSETS:
- trading-rehab/
- trading-plan-education/
- aurora-velloso/
- trading-plan-club/
- shared/

4. Dentro de trading-rehab, mantenha:
- 01-recognition/
- 02-intervention/
- 03-reconstruction/

5. Cada episódio deverá ter uma pasta contendo diretamente:
- roteiro.md
- audio.mp3
- master.wav

Os arquivos de áudio podem ser adicionados posteriormente. Não crie arquivos de áudio vazios.

6. Transfira os roteiros existentes para suas respectivas pastas de episódios, preservando integralmente seu conteúdo.

7. Remova a estrutura separada de scripts e metadados, incluindo JSONs e CSVs, somente depois de verificar que nenhum conteúdo útil será perdido.

8. Elimine diretórios redundantes ou vazios que não façam parte da estrutura final.

9. Atualize o README.md com uma explicação breve da organização e das convenções de nomenclatura.

RESTRIÇÕES:
- Não altere o conteúdo dos roteiros.
- Não exclua nenhum áudio ou roteiro existente.
- Não modifique outros projetos.
- Não crie automações, scripts, APIs ou bancos de dados.
- Não sobrescreva arquivos em caso de conflito.
- Se houver arquivos cuja localização não esteja clara, preserve-os e relate a situação.

Ao terminar, apresente a árvore final do repositório e a relação de arquivos movidos, mantidos e removidos.</WritingBlock>

**Importante:** execute esse prompt e confira o relatório antes de aceitar exclusões. Depois disso, voltamos à produção do TR-004.

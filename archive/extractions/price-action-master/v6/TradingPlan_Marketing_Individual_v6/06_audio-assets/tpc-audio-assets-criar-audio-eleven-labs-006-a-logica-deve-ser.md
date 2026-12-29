---
source_conversation: "TPC áudio assets - Criar áudio Eleven Labs"
source_conversation_id: "6aa2c8d0-0268-83e9-ace4-a935d82bb558"
source_message_timestamp_utc: "2026-12-06 19:43:27 UTC"
extraction_status: "source_recovered"
content_type: "protocolos-roteiros"
source_role: "assistant"
---

# A lógica deve ser:

> **Origem:** conversa `TPC áudio assets - Criar áudio Eleven Labs`  
> **Conversation ID:** `6aa2c8d0-0268-83e9-ace4-a935d82bb558`  
> **Data da resposta:** 2026-12-06 19:43:27 UTC  
> **Classificação automática inicial:** `protocolos-roteiros`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

Nào quero criar dentro do projeto e sim uma pasta/projeto independente, com os Elevenlabs assets. Será acentrald e audio para reutilizar em todos os outros projetos do Ecosistema

## Conteúdo recuperado

Correto. A arquitetura anterior estava errada porque colocava os ativos dentro de um projeto consumidor. O que você precisa é de um **repositório central e independente de áudio**, que funcione como uma biblioteca compartilhada por todo o ecossistema Trading Plan.

A lógica deve ser:

- **Um único repositório central:** concentra todos os ativos gerados ou gerenciados pelo ElevenLabs.
- **Projetos independentes:** Trading Rehab, Trading Plan Education, Aurora Velloso, Trading Plan Club e outros não armazenam cópias-mestre dos áudios.
- **Distribuição por referência:** cada aplicação consome os arquivos publicados na biblioteca central, por URL, CDN ou integração própria.
- **Governança centralizada:** identidade vocal, modelos, configurações de geração, roteiros, metadados, versões e licenças ficam em um só lugar.

Eu trataria isso como um projeto de infraestrutura do ecossistema, não como uma pasta auxiliar de um dos produtos.

## Arquitetura proposta: Trading Plan — Central Audio Assets

<box gap={2}>
  <row align="center" gap={3}>
    <box background="surface-secondary" radius="lg" size="48px" align="center" justify="center">
      <icon name="audio-waveform" size="2xl"/>
    </box>
    <box flex="1" gap={0}>
      **Trading Plan Audio Library**
      <text color="secondary" size="xs">Repositório independente · Biblioteca central de áudio</text>
    </box>
    <badge color="success">Central</badge>
  </row>
  <divider color="subtle"/>
  <text color="secondary" size="xs" weight="medium">PROJETOS CONSUMIDORES</text>
  <grid columns={2} gap={2}>
    <grid-item>
      <box border radius="md" padding={2}>
        <icon name="activity" size="lg"/>
        **Trading Rehab**
      </box>
    </grid-item>
    <grid-item>
      <box border radius="md" padding={2}>
        <icon name="graduation-cap" size="lg"/>
        **Trading Plan Education**
      </box>
    </grid-item>
    <grid-item>
      <box border radius="md" padding={2}>
        <icon name="sparkles" size="lg"/>
        **Aurora Velloso**
      </box>
    </grid-item>
    <grid-item>
      <box border radius="md" padding={2}>
        <icon name="megaphone" size="lg"/>
        **Trading Plan Club**
      </box>
    </grid-item>
  </grid>
  <box align="center" gap={1}>
    <icon name="arrow-up-down" color="secondary" size="lg"/>
    <box background="surface" border radius="lg" padding={3} width="100%" align="center" gap={1}>
      <icon name="database" size="2xl"/>
      **TRADING PLAN — CENTRAL AUDIO ASSETS**
      <text color="secondary" size="xs">Masters · MP3 · Scripts · Voice Profiles · Metadata · SFX · Music</text>
    </box>
  </box>
</box>

### 1. Estrutura de diretórios

Minha recomendação é separar os ativos por natureza e depois por projeto de destino. Assim, uma voz institucional pode ser reutilizada em vários produtos sem duplicação.

```text
trading-plan-audio-assets/
│
├── README.md
├── LICENSE.md
├── .gitignore
│
├── 01_VOICE_LIBRARY/
│   ├── voice-profiles/
│   ├── brand-voices/
│   ├── narration/
│   ├── announcements/
│   └── character-voices/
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
├── 03_SOUND_LIBRARY/
│   ├── music/
│   ├── sound-effects/
│   ├── transitions/
│   └── ambience/
│
├── 04_BRAND_AUDIO/
│   ├── intros/
│   ├── outros/
│   ├── jingles/
│   └── sonic-identities/
│
├── 05_SCRIPTS/
│   ├── trading-rehab/
│   ├── trading-plan-education/
│   ├── aurora-velloso/
│   └── shared/
│
├── 06_METADATA/
│   ├── asset-catalog.csv
│   ├── voice-catalog.json
│   ├── project-catalog.json
│   └── generation-history.csv
│
├── 07_DOCUMENTATION/
│   ├── elevenlabs-settings.md
│   ├── voice-guidelines.md
│   ├── audio-standards.md
│   └── publishing-workflow.md
│
└── 99_ARCHIVE/
```

Cada áudio terá seus próprios arquivos organizados:

```text
TR-001-o-trader-e-a-indisciplina/
├── script/
│   └── roteiro.md
├── master/
│   └── TR-001-master.wav
├── distribution/
│   └── TR-001.mp3
└── metadata.json
```

### 2. Prompt para o agente de desenvolvimento

Este é o prompt corrigido para executar a criação do projeto independente.

<WritingBlock id="62841" variant="document"># TASK: Create Trading Plan Central Audio Assets Repository

## OBJECTIVE

Create a completely independent project/repository named:

`trading-plan-audio-assets`

This repository will serve as the centralized audio asset library for the entire Trading Plan ecosystem.

It must NOT be created inside any existing application, website, SaaS, or project repository.

It must be an independent, reusable infrastructure project that can serve multiple applications and brands.

## 1. LOCATION AND PROJECT ISOLATION

First, inspect the existing workspace and identify the appropriate location for independent repositories.

Create `trading-plan-audio-assets` as a sibling project, not as a subdirectory of Trading Plan, Trading Rehab, Aurora Velloso, or any other existing project.

If the workspace has a dedicated directory for independent projects, use it.

Do not move, rename, modify, or delete existing projects.

If the destination is ambiguous, report the available options instead of guessing.

## 2. PROJECT PURPOSE

This repository centralizes:

- ElevenLabs-generated voice assets.
- Voice profiles and voice identity documentation.
- Narration scripts and approved texts.
- Audio masters and distribution-ready files.
- Brand audio identities.
- Music and sound effects.
- Metadata and generation history.
- Audio production standards and documentation.

The repository must support reuse across all current and future Trading Plan ecosystem projects.

Initial consumers include:

- Trading Rehab
- Trading Plan Education
- Aurora Velloso
- Trading Plan Club
- Future Trading Plan applications and services

These are consumers of the central library, not owners of separate copies of the master assets.

## 3. DIRECTORY STRUCTURE

Create the following structure:

```text
trading-plan-audio-assets/
├── README.md
├── LICENSE.md
├── .gitignore
├── 01_VOICE_LIBRARY/
│   ├── voice-profiles/
│   ├── brand-voices/
│   ├── narration/
│   ├── announcements/
│   └── character-voices/
├── 02_PROJECT_ASSETS/
│   ├── trading-rehab/
│   │   ├── 01-recognition/
│   │   ├── 02-intervention/
│   │   └── 03-reconstruction/
│   ├── trading-plan-education/
│   ├── aurora-velloso/
│   ├── trading-plan-club/
│   └── shared/
├── 03_SOUND_LIBRARY/
│   ├── music/
│   ├── sound-effects/
│   ├── transitions/
│   └── ambience/
├── 04_BRAND_AUDIO/
│   ├── intros/
│   ├── outros/
│   ├── jingles/
│   └── sonic-identities/
├── 05_SCRIPTS/
│   ├── trading-rehab/
│   ├── trading-plan-education/
│   ├── aurora-velloso/
│   └── shared/
├── 06_METADATA/
│   ├── asset-catalog.csv
│   ├── voice-catalog.json
│   ├── project-catalog.json
│   └── generation-history.csv
├── 07_DOCUMENTATION/
│   ├── elevenlabs-settings.md
│   ├── voice-guidelines.md
│   ├── audio-standards.md
│   └── publishing-workflow.md
└── 99_ARCHIVE/
```

## 4. ASSET ORGANIZATION STANDARD

Each audio asset must have its own directory.

Example:

```text
TR-001-o-trader-e-a-indisciplina/
├── script/
│   └── roteiro.md
├── master/
│   └── TR-001-master.wav
├── distribution/
│   └── TR-001.mp3
└── metadata.json
```

Use these standards:

- WAV: archival master, when applicable.
- MP3: distribution and application delivery.
- Markdown: original narration script.
- JSON: asset metadata.
- CSV: centralized asset inventory.

Do not generate empty audio files or fake production assets.

## 5. INITIAL TRADING REHAB CONTENT

Create the initial episode directories and metadata placeholders for:

### Recognition
- TR-001 — O Trader e a Indisciplina
- TR-002 — O Ciclo do Overtrading
- TR-005 — O Problema Não É o Mercado

### Intervention
- TR-003 — Como Aceitar um Stop Loss
- TR-004 — Revenge Trading

### Reconstruction
- TR-006 — Reconstrução da Disciplina
- TR-007 — O Processo Acima do Resultado

Create the corresponding directories under:

`02_PROJECT_ASSETS/trading-rehab/`

And organize their scripts under:

`05_SCRIPTS/trading-rehab/`

Do not invent or fabricate missing scripts. Create placeholders only when necessary and identify them as pending.

## 6. METADATA STANDARD

Each asset must have a `metadata.json` file with the following structure:

```json
{
  "id": "TR-001",
  "title": "O Trader e a Indisciplina",
  "slug": "o-trader-e-a-indisciplina",
  "project": "trading-rehab",
  "category": "recognition",
  "language": "pt-BR",
  "asset_type": "narration",
  "voice_profile": null,
  "elevenlabs_voice_id": null,
  "elevenlabs_model": null,
  "formats": ["wav", "mp3"],
  "duration_seconds": null,
  "status": "planned",
  "created_at": null,
  "updated_at": null
}
```

Use appropriate values for each episode.

## 7. CENTRALIZED VOICE MANAGEMENT

Create documentation for voice profiles.

Each voice profile should support:

- Internal voice name.
- ElevenLabs Voice ID.
- Provider.
- Model.
- Language.
- Intended use.
- Vocal characteristics.
- Stability settings.
- Similarity settings.
- Style settings.
- Speed settings.
- Approved projects.
- Notes and usage restrictions.

Never store API keys, passwords, tokens, or other secrets in this repository.

## 8. CENTRALIZED CATALOG

Create the following files:

### asset-catalog.csv

Columns:

`id,title,slug,project,category,asset_type,language,voice_profile,duration_seconds,status,master_path,distribution_path,script_path`

### voice-catalog.json

Central registry of voice profiles.

### project-catalog.json

Registry of all projects authorized to consume assets from this repository.

### generation-history.csv

Track production history, including:

- Asset ID
- Generation date
- Provider
- Model
- Voice ID
- Generation settings
- Output format
- Duration
- Version
- Status

## 9. REUSABILITY AND DISTRIBUTION

Design the repository so that assets can eventually be published and consumed by external applications.

Document a future-compatible publishing architecture based on:

- Stable asset identifiers.
- Versioned assets.
- Public or authenticated distribution URLs.
- CDN/object storage compatibility.
- Metadata-driven asset lookup.

Do not implement a backend, API, CDN, cloud storage integration, or application code at this stage.

The repository must remain independent of any particular frontend or backend technology.

## 10. GIT AND STORAGE

Prepare the repository for Git version control.

Configure `.gitignore` to exclude:

- Environment files.
- API keys and credentials.
- Temporary audio files.
- Local caches.
- Unnecessary generated artifacts.

Do not automatically commit large WAV files.

Document the possibility of using Git LFS or external object storage for large binary assets.

Do not install dependencies or initialize unnecessary application frameworks.

## 11. DOCUMENTATION

Create a useful README explaining:

- Project purpose.
- Repository independence.
- Directory structure.
- Naming conventions.
- Audio formats.
- Metadata conventions.
- Voice management.
- Production workflow.
- How other Trading Plan projects should consume the library.

The documentation must be in Portuguese (Brazil).

## 12. SAFETY AND VALIDATION

Before creating files:

1. Inspect the target location.
2. Check whether the repository already exists.
3. Avoid overwriting existing content.
4. Reuse existing directories if they are already correct.
5. Report any conflicts before making destructive changes.

After creation, validate:

- Directory structure.
- Seven Trading Rehab episode directories.
- JSON syntax.
- CSV headers and structure.
- README completeness.
- `.gitignore` presence.
- No secrets or credentials created.
- No changes to existing projects.

## 13. FINAL REPORT

At the end, report:

1. Absolute path of the new independent repository.
2. Complete directory tree.
3. Files and directories created.
4. Initial Trading Rehab assets registered.
5. Metadata and documentation created.
6. Git readiness.
7. Pending decisions or limitations.

IMPORTANT:

This task is to create a centralized, independent audio asset repository for the entire Trading Plan ecosystem.

Do not create this structure inside an existing application or project.

Do not modify existing applications.

Do not implement application code.

Focus exclusively on establishing the central audio asset infrastructure.</WritingBlock>

### 3. Uma decisão arquitetural importante

Não confunda centralizar os arquivos com simplesmente manter tudo em uma pasta compartilhada no computador.

A estrutura física é apenas a primeira etapa. A arquitetura de distribuição deve evoluir para algo assim:

| Camada | Responsabilidade |
|---|---|
| Repositório central | Scripts, metadados, documentação, controle de versões |
| Armazenamento de áudio | WAV e MP3, preferencialmente object storage |
| CDN | Entrega rápida dos arquivos aos aplicativos |
| Catálogo | Identificação, versão e localização de cada áudio |
| Aplicações | Consumo dos ativos por identificador ou URL |

**Minha recomendação:** não transforme esse repositório em um monólito de arquivos binários. Git deve controlar a estrutura, os scripts e os metadados. Os áudios pesados podem migrar para armazenamento externo, mantendo seus identificadores e referências no catálogo.

Isso evita que cada aplicativo tenha sua própria biblioteca de áudio e permite atualizar um ativo central sem precisar reconstruir todos os projetos.

O primeiro passo é criar esse repositório independente. Depois, podemos definir o padrão de publicação e consumo dos áudios pelos aplicativos.

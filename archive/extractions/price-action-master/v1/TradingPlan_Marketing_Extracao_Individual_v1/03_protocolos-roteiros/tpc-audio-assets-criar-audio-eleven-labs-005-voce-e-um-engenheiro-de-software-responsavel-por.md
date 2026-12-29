---
source_conversation: "TPC áudio assets - Criar áudio Eleven Labs"
source_conversation_id: "6aa2c8d0-0268-83e9-ace4-a935d82bb558"
source_message_timestamp_utc: "2026-12-06 19:39:40 UTC"
extraction_status: "source_recovered"
content_type: "protocolos-roteiros"
source_role: "assistant"
---

# Você é um engenheiro de software responsável por organizar os ativos digitais do ecossistema Trading Plan.

> **Origem:** conversa `TPC áudio assets - Criar áudio Eleven Labs`  
> **Conversation ID:** `6aa2c8d0-0268-83e9-ace4-a935d82bb558`  
> **Data da resposta:** 2026-12-06 19:39:40 UTC  
> **Classificação automática inicial:** `protocolos-roteiros`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

# Selected text:

## Selection 1
5. Padrão de nomenclatura e armazenamento
A estrutura deve permitir localizar e reutilizar os arquivos em qualquer aplicativo do ecossistema.

## My request:
Me entregue um prompt para o agente criar esta estritura de pastas e arquivos dentro de projeto.

## Conteúdo recuperado

Abaixo está um prompt para entregar ao seu agente de desenvolvimento (Codex, Claude Code ou outro agente com acesso ao filesystem). Ele deverá criar a estrutura dentro do projeto existente, sem interferir no código-fonte da aplicação.

<WritingBlock id="84621" variant="document"># Tarefa: Criar estrutura de armazenamento de ativos de áudio — Trading Rehab

Você é um engenheiro de software responsável por organizar os ativos digitais do ecossistema Trading Plan.

## OBJETIVO

Criar dentro do projeto atual uma estrutura padronizada para armazenar, organizar, versionar e reutilizar ativos de áudio produzidos através do ElevenLabs.

A estrutura deverá ser escalável para receber conteúdos de outros produtos do ecossistema Trading Plan.

**IMPORTANTE:** Antes de executar qualquer alteração, inspecione a estrutura existente do projeto e identifique sua raiz. Não crie uma nova aplicação, não modifique componentes, configurações ou funcionalidades existentes.

## 1. ESTRUTURA DE DIRETÓRIOS

Criar a seguinte estrutura na raiz do projeto, preferencialmente dentro de `assets/audio/`, caso não exista uma convenção equivalente:

```text
assets/
└── audio/
    ├── 01_TRADING_PLAN_EDUCATION/
    │   ├── masters/
    │   ├── distribution/
    │   └── scripts/
    │
    ├── 02_TRADING_REHAB/
    │   ├── 01_RECOGNITION/
    │   ├── 02_INTERVENTION/
    │   ├── 03_RECONSTRUCTION/
    │   ├── masters/
    │   ├── distribution/
    │   └── scripts/
    │
    ├── 03_AURORA_VELLOSO/
    │   ├── VOICE/
    │   ├── MUSIC/
    │   ├── SFX/
    │   ├── masters/
    │   ├── distribution/
    │   └── scripts/
    │
    ├── 04_TRADING_PLAN_BRAND/
    │   ├── masters/
    │   ├── distribution/
    │   └── scripts/
    │
    ├── 05_COMPLEMENTARY/
    │   ├── masters/
    │   ├── distribution/
    │   └── scripts/
    │
    └── 99_DOCUMENTATION/
        ├── voice-profiles.md
        ├── asset-catalog.csv
        ├── generation-settings.md
        └── README.md
```

## 2. ORGANIZAÇÃO DOS ATIVOS TRADING REHAB

Dentro de `02_TRADING_REHAB/`, preparar os diretórios para os sete episódios planejados:

### 01_RECOGNITION

- TR-001 — O Trader e a Indisciplina
- TR-002 — O Ciclo do Overtrading
- TR-005 — O Problema Não É o Mercado

### 02_INTERVENTION

- TR-003 — Como Aceitar um Stop Loss
- TR-004 — Revenge Trading

### 03_RECONSTRUCTION

- TR-006 — Reconstrução da Disciplina
- TR-007 — O Processo Acima do Resultado

Criar um diretório individual para cada episódio, seguindo este padrão:

```text
TR-001-o-trader-e-a-indisciplina/
├── script/
│   └── TR-001-roteiro.md
├── master/
│   └── TR-001-voz-master.wav
├── distribution/
│   └── TR-001-voz.mp3
└── metadata.json
```

Repetir para os sete episódios.

## 3. PADRÃO DE NOMENCLATURA

Utilizar os seguintes padrões:

- Identificador único do ativo: TR-001.
- Nome legível em português, sem acentos no nome do arquivo.
- Letras minúsculas para os slugs.
- Formato WAV para master.
- Formato MP3 para distribuição.
- Extensões e identificadores consistentes.

Exemplos:

```text
TR-001-voz-master.wav
TR-001-voz.mp3
TR-001-roteiro.md
metadata.json
```

Não utilizar nomes genéricos como `audio-final-2.mp3`, `novo-audio.wav` ou `teste.mp3`.

## 4. METADADOS DOS EPISÓDIOS

Criar um arquivo `metadata.json` para cada episódio, com esta estrutura:

```json
{
  "id": "TR-001",
  "title": "O Trader e a Indisciplina",
  "slug": "o-trader-e-a-indisciplina",
  "project": "Trading Rehab",
  "category": "recognition",
  "sequence": 1,
  "language": "pt-BR",
  "voice": "trading-rehab",
  "provider": "ElevenLabs",
  "model": "eleven_multilingual_v2",
  "formats": {
    "master": "master/TR-001-voz-master.wav",
    "distribution": "distribution/TR-001-voz.mp3",
    "script": "script/TR-001-roteiro.md"
  },
  "duration_seconds": null,
  "status": "planned",
  "created_at": null,
  "updated_at": null
}
```

Os campos ainda desconhecidos devem permanecer como `null` ou utilizar o status apropriado. Não inventar informações sobre arquivos que ainda não foram produzidos.

## 5. DOCUMENTAÇÃO

Criar os seguintes documentos:

### README.md

Documentar:
- Finalidade da biblioteca.
- Organização dos diretórios.
- Convenções de nomenclatura.
- Formatos de áudio.
- Procedimento para adicionar novos episódios.

### voice-profiles.md

Criar o perfil inicial da voz Trading Rehab:

- Idioma: Português brasileiro.
- Perfil: masculino, maduro e grave.
- Estilo: documental e reflexivo.
- Interpretação: assertiva e natural.
- Ritmo: moderado.
- Consistência vocal: manter a mesma voz nos sete episódios.

Não inventar Voice ID do ElevenLabs. Deixar campo para preenchimento posterior.

### generation-settings.md

Criar campos para registrar:
- ElevenLabs Voice ID.
- Modelo utilizado.
- Stability.
- Similarity Boost.
- Style.
- Speed.
- Data da geração.
- Observações de qualidade.

### asset-catalog.csv

Criar um catálogo CSV contendo os sete episódios, com as colunas:

```csv
id,title,slug,project,category,sequence,language,voice,duration_seconds,status,master_path,distribution_path,script_path
```

Utilizar `planned` como status inicial dos episódios.

## 6. PROTEÇÃO DO PROJETO

Regras obrigatórias:

1. Não sobrescrever arquivos existentes.
2. Não excluir arquivos ou diretórios.
3. Não alterar arquivos de configuração do projeto.
4. Não modificar código-fonte.
5. Não instalar dependências.
6. Não inserir arquivos de áudio fictícios ou vazios.
7. Criar somente diretórios e documentos de organização.
8. Se encontrar estrutura equivalente, analisar antes de duplicar.
9. Utilizar caminhos relativos à raiz do projeto.
10. Se houver conflitos, interromper a operação e apresentar o diagnóstico.

## 7. VALIDAÇÃO FINAL

Após a execução:

1. Verificar se todos os diretórios foram criados.
2. Verificar a existência dos sete diretórios de episódios.
3. Validar a sintaxe dos sete arquivos JSON.
4. Validar a estrutura do CSV.
5. Conferir os caminhos relativos registrados nos metadados.
6. Confirmar que nenhum arquivo preexistente foi sobrescrito.

## 8. RELATÓRIO DE EXECUÇÃO

Ao concluir, apresentar:

- Caminho absoluto da estrutura criada.
- Árvore completa de diretórios.
- Quantidade de diretórios criados.
- Quantidade de arquivos criados.
- Lista dos sete episódios cadastrados.
- Resultado das validações.
- Eventuais conflitos ou pendências.

**CRITÉRIO DE CONCLUSÃO:** a estrutura deve estar criada e documentada, pronta para receber os roteiros finais e os arquivos WAV/MP3 produzidos no ElevenLabs.

Execute a tarefa no filesystem do projeto atual. Não se limite a apresentar exemplos ou instruções: crie efetivamente os diretórios e arquivos.</WritingBlock>

## Minha recomendação

Uma decisão arquitetural importante: mantenha os arquivos master e os roteiros separados dos arquivos de distribuição.

- `master/`: preservação da qualidade original.
- `distribution/`: arquivos otimizados para o aplicativo.
- `script/`: fonte textual que permite corrigir, atualizar ou regenerar a narração.

Assim, futuramente você poderá alimentar o MyTrading.Life, Trading Rehab e outros aplicativos sem misturar conteúdo editorial com arquivos específicos de uma aplicação.

**Importante:** se o projeto estiver no GitHub, peça ao agente para verificar também o `.gitignore`. Os masters WAV podem ser grandes; não é necessariamente adequado versionar todos os arquivos binários no Git.

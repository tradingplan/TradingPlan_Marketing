---
source_conversation: "TPC áudio assets - Criar áudio Eleven Labs"
source_conversation_id: "6aa2c8d0-0268-83e9-ace4-a935d82bb558"
source_message_timestamp_utc: "2026-12-06 20:58:40 UTC"
extraction_status: "source_recovered"
content_type: "protocolos-roteiros"
source_role: "assistant"
---

# <WritingBlock id="85319" variant="document"># Trading Rehab — Fluxo de Produção de Roteiros e Áudios

> **Origem:** conversa `TPC áudio assets - Criar áudio Eleven Labs`  
> **Conversation ID:** `6aa2c8d0-0268-83e9-ace4-a935d82bb558`  
> **Data da resposta:** 2026-12-06 20:58:40 UTC  
> **Classificação automática inicial:** `protocolos-roteiros`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

Reescreva o fluxo de trabalho, levando em conta a nova arquitetura simplificada do repo

## Conteúdo recuperado

O fluxo de trabalho precisa refletir a arquitetura atual: **o repositório é uma biblioteca de arquivos, não um sistema de gerenciamento de conteúdo**.

A lógica será simples: planejar o episódio, produzir o roteiro, salvar no diretório correto, gerar a narração no ElevenLabs, armazenar os áudios e fazer uma revisão de qualidade.

Abaixo está o procedimento atualizado para o Trading Rehab. Ele também pode ser adaptado aos demais projetos do repositório.

<WritingBlock id="85319" variant="document"># Trading Rehab — Fluxo de Produção de Roteiros e Áudios

## 1. Objetivo

Estabelecer um fluxo simples e padronizado para produzir, organizar e armazenar os roteiros e as narrações em áudio do Trading Rehab.

Todos os arquivos serão armazenados no repositório central `tpc-audio-assets`, permitindo sua reutilização em diferentes canais e aplicações do ecossistema Trading Plan.

O repositório funciona como uma biblioteca de arquivos. Não utiliza banco de dados, catálogo, arquivos de metadados ou sistemas adicionais de gerenciamento.

---

## 2. Estrutura do projeto

Os conteúdos do Trading Rehab ficam organizados em três categorias editoriais:

```text
tpc-audio-assets/
└── 02_PROJECT_ASSETS/
    └── trading-rehab/
        ├── 01-recognition/
        ├── 02-intervention/
        └── 03-reconstruction/
```

**Categorias editoriais:**

- `01-recognition`: conteúdos que ajudam o trader a reconhecer comportamentos, erros e padrões prejudiciais.
- `02-intervention`: conteúdos que apresentam estratégias práticas para interromper comportamentos inadequados.
- `03-reconstruction`: conteúdos voltados à construção de novos hábitos, disciplina e consistência operacional.

---

## 3. Etapa 1 — Planejamento editorial

Antes de escrever, definir:

- Identificador do episódio: TR-001, TR-002 etc.
- Título.
- Categoria editorial.
- Problema ou comportamento abordado.
- Objetivo principal da mensagem.
- Duração estimada da narração.

Cada episódio deve abordar um problema central. Evitar repetir argumentos e exemplos já utilizados em outros conteúdos.

A sequência editorial deve construir uma jornada: reconhecimento do problema, intervenção e reconstrução do comportamento.

---

## 4. Etapa 2 — Produção do roteiro

O roteiro será desenvolvido em português brasileiro, com linguagem clara, direta e acessível.

**Diretrizes de redação:**

- Tom documental, reflexivo e assertivo.
- Linguagem natural, adequada à narração.
- Parágrafos curtos e transições fluidas.
- Exemplos relacionados à rotina real de um trader.
- Orientações práticas, sempre que aplicáveis.
- Sem frases motivacionais genéricas ou dramatização excessiva.

**Duração de referência:** aproximadamente cinco minutos por episódio.

O roteiro deve ser entregue integralmente, pronto para copiar e salvar.

---

## 5. Etapa 3 — Armazenamento do roteiro

Cada episódio terá uma pasta própria, dentro de sua categoria editorial.

Padrão de nomenclatura:

`TR-001-nome-do-episodio`

Exemplo:

```text
02_PROJECT_ASSETS/
└── trading-rehab/
    └── 01-recognition/
        └── TR-001-o-trader-e-a-indisciplina/
            └── roteiro.md
```

O arquivo deve se chamar sempre:

`roteiro.md`

O roteiro é salvo diretamente na pasta do episódio. Não criar diretórios separados para scripts ou documentos.

---

## 6. Etapa 4 — Geração da narração no ElevenLabs

Após salvar o roteiro, gerar a narração utilizando o ElevenLabs.

**Identidade vocal do Trading Rehab:**

- Voz masculina madura.
- Timbre grave e natural.
- Português brasileiro.
- Tom documental e reflexivo.
- Ritmo moderado.
- Pausas naturais.
- Sem interpretação exagerada.

Manter a mesma voz e as mesmas configurações de referência em todos os episódios, para preservar a identidade sonora da série.

Antes de gerar o áudio definitivo, conferir o texto e testar a pronúncia de termos técnicos, siglas e expressões em inglês.

---

## 7. Etapa 5 — Armazenamento dos áudios

Os arquivos de áudio devem ser salvos diretamente na pasta do episódio, junto com o roteiro.

Padrão de nomenclatura:

- `audio.mp3`: versão final para distribuição.
- `master.wav`: versão master em alta qualidade, quando aplicável.

Exemplo:

```text
TR-001-o-trader-e-a-indisciplina/
├── roteiro.md
├── audio.mp3
└── master.wav
```

Não criar subpastas de distribuição ou masters.

Não criar arquivos vazios para formatos ainda não produzidos.

---

## 8. Etapa 6 — Controle de qualidade

Antes de considerar um episódio concluído, verificar:

**Roteiro**
- [ ] Texto revisado.
- [ ] Ideia central bem definida.
- [ ] Linguagem adequada à narração.
- [ ] Ausência de repetições desnecessárias.

**Áudio**
- [ ] Narração completa.
- [ ] Pronúncia correta.
- [ ] Ritmo e pausas naturais.
- [ ] Volume consistente.
- [ ] Ausência de cortes ou falhas.
- [ ] Arquivo MP3 salvo corretamente.
- [ ] Arquivo WAV salvo, quando aplicável.

O episódio só deve ser considerado finalizado depois da revisão do áudio.

---

## 9. Etapa 7 — Uso e distribuição

Os arquivos armazenados no repositório poderão ser utilizados em:

- Aplicativo Trading Rehab.
- Vídeos e conteúdos para YouTube.
- Publicações e conteúdos para redes sociais.
- Materiais educativos do Trading Plan.
- Outros produtos e aplicações do ecossistema.

O repositório será a fonte central dos roteiros e áudios originais.

---

## 10. Padrão operacional resumido

O fluxo de produção é:

1. Definir o tema e a categoria.
2. Escrever o roteiro.
3. Revisar e aprovar o texto.
4. Salvar `roteiro.md` na pasta do episódio.
5. Gerar a narração no ElevenLabs.
6. Revisar o áudio.
7. Salvar `audio.mp3` e, quando aplicável, `master.wav`.
8. Marcar o episódio como concluído no controle editorial externo, se houver.

**Regra principal:** cada episódio é uma pasta. Dentro dela ficam o roteiro e os arquivos de áudio correspondentes. Nada além disso é necessário.

---

## 11. Exemplo de episódio concluído

```text
TR-001-o-trader-e-a-indisciplina/
├── roteiro.md
├── audio.mp3
└── master.wav
```

Essa estrutura deve ser repetida para todos os episódios, independentemente da categoria ou do projeto.

A simplicidade é intencional: facilitar a produção, preservar os arquivos originais e permitir que qualquer projeto do ecossistema Trading Plan utilize os mesmos ativos sem depender de uma estrutura complexa.</WritingBlock>

## O que muda na prática

O fluxo agora tem apenas três elementos centrais:

1. **Roteiro:** produzido e salvo em `roteiro.md`.
2. **Narração:** gerada no ElevenLabs e salva em `audio.mp3`.
3. **Master:** `master.wav`, quando necessário.

Não precisamos mais de `metadata.json`, pastas `scripts/`, `distribution/`, catálogos ou registros paralelos para cada episódio.

**Minha recomendação:** adote esse procedimento como padrão para todos os projetos do `tpc-audio-assets`. A organização deve ser consistente, mas não precisa ser sofisticada.

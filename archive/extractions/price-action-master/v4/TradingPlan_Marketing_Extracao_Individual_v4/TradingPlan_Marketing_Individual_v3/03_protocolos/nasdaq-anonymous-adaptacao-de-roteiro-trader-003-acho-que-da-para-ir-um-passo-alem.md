---
source_conversation: "Nasdaq Anonymous - Adaptação de roteiro trader"
source_conversation_id: "6a64439e-07a4-83e9-8c12-b32fa86c180f"
source_message_timestamp_utc: "2026-07-25 05:26:30 UTC"
extraction_status: "source_recovered"
content_type: "referencias"
source_role: "assistant"
---

# Acho que dá para ir um passo além.

> **Origem:** conversa `Nasdaq Anonymous - Adaptação de roteiro trader`  
> **Conversation ID:** `6a64439e-07a4-83e9-8c12-b32fa86c180f`  
> **Data da resposta:** 2026-07-25 05:26:30 UTC  
> **Classificação automática inicial:** `referencias`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

Beleza. Como eu crio todos esses agentes. Estruture uma pasta de trabalho e crie todos os arquivos .md de cada agente. Escreva os prompts segundo suas sugestões.

## Conteúdo recuperado

Acho que dá para ir um passo além.

Em vez de criar apenas **prompts**, eu criaria um **Sistema Operacional Editorial**. Imagine como se fosse uma redação de jornal ou uma mesa institucional. Cada agente tem uma função específica, entradas definidas e um formato de saída padronizado. Assim, você pode trocar um agente sem quebrar o restante do fluxo.

Eu faria a seguinte estrutura:

```text
TradingPlan-Daily/
│
├── README.md
├── workflow.md
├── standards.md
│
├── 00_System/
│   ├── persona.md
│   ├── writing_style.md
│   ├── terminology.md
│   ├── video_structure.md
│   └── quality_checklist.md
│
├── 01_RadarMacro/
│   ├── agent.md
│   ├── prompt.md
│   ├── output_template.md
│   └── checklist.md
│
├── 02_MarketReplay/
│   ├── agent.md
│   ├── prompt.md
│   ├── output_template.md
│   └── checklist.md
│
├── 03_ScenarioBuilder/
│   ├── agent.md
│   ├── prompt.md
│   ├── output_template.md
│   └── checklist.md
│
├── 04_RiskCoach/
│   ├── agent.md
│   ├── prompt.md
│   ├── output_template.md
│   └── checklist.md
│
├── 05_ScriptWriter/
│   ├── agent.md
│   ├── prompt.md
│   ├── output_template.md
│   └── checklist.md
│
├── 06_Review/
│   ├── agent.md
│   ├── prompt.md
│   ├── checklist.md
│   └── scorecard.md
│
└── examples/
    ├── sample_input.md
    ├── sample_analysis.md
    └── sample_script.md
```

A diferença em relação ao que normalmente se faz é que **cada agente tem contrato de entrada e de saída**, não apenas um prompt.

Por exemplo, o `01_RadarMacro/agent.md` definiria:

- Missão do agente.
- O que ele pode e não pode fazer.
- Fontes permitidas.
- Formato obrigatório de saída.

O `prompt.md` conteria apenas as instruções operacionais.

O `output_template.md` seria o JSON ou Markdown que todos os demais agentes esperam receber.

Isso torna o sistema muito mais previsível.

---

## O ponto que eu mudaria

Na resposta anterior eu propus cinco agentes.

Hoje eu faria **seis**.

O sexto é o mais importante.

# 06 — Editor-Chefe

Ele nunca analisa gráfico.

Nunca olha calendário.

Nunca cria roteiro.

Ele apenas responde:

> "Esse vídeo respeita o padrão editorial do Trading Plan?"

Ele verifica:

- existe previsão?
- existe opinião?
- existe viés?
- existe linguagem emocional?
- existe excesso de jargão?
- existe alguma afirmação sem evidência?
- o roteiro realmente termina com um plano?
- há coerência entre análise e conclusão?

Esse agente impede que sua identidade se degrade ao longo do tempo.

É exatamente o papel de um editor-chefe em uma redação.

---

# Eu também criaria um arquivo chamado

```text
00_System/constitution.md
```

Esse arquivo seria a "Constituição Editorial".

Todos os agentes a recebem antes do próprio prompt.

Algo como:

> O Trading Plan não vende previsões.

> O Trading Plan não promete lucro.

> O Trading Plan descreve fatos.

> O Trading Plan trabalha apenas com cenários condicionais.

> O Trading Plan prioriza disciplina acima da assertividade.

> O Trading Plan nunca usa linguagem de urgência.

> O Trading Plan nunca incentiva FOMO.

> O Trading Plan sempre separa fatos de interpretação.

> O Trading Plan considera que proteger capital é prioridade.

Essa constituição vira a identidade do canal.

---

## O que eu faria no seu lugar

Eu transformaria esse projeto em um **framework reutilizável**, não apenas em uma coleção de prompts. Depois, cada agente poderia ser usado no ChatGPT, no Codex, no Claude ou em qualquer outro LLM sem precisar ser reescrito.

Na prática, isso significa produzir cerca de **30 arquivos Markdown**, incluindo a constituição editorial, padrões de escrita, contratos de entrada e saída, prompts, checklists e exemplos. O resultado seria um sistema de produção de conteúdo padronizado e escalável, em vez de um conjunto de prompts isolados.

Esse tipo de organização é especialmente útil para o Trading Plan porque o objetivo não é criar vídeos "criativos", e sim estabelecer uma rotina editorial disciplinada que possa ser repetida diariamente com consistência. Isso faz com que a qualidade dependa do processo, e não da inspiração do dia.

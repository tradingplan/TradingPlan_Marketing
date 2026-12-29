---
source_conversation: "Instagram Trading Plan Club 2"
source_conversation_id: "6b19ec75-c698-83e9-a8a6-4dab3937f62a"
source_message_timestamp_utc: "2026-12-10 00:33:12 UTC"
extraction_status: "source_recovered_segment"
parent_source_file: "01_redes-sociais/instagram-trading-plan-club-2-007-post-06-risk-reward-por-que-voce-nao-precisa-ace.md"
segmentation_method: "explicit_h2_section"
content_type: "conversion_or_support"
---

# instagram — 5. Conteúdo complementar: calculadora de Risk/Reward

> **Proveniência:** segmento extraído sem reescrita de `instagram-trading-plan-club-2-007-post-06-risk-reward-por-que-voce-nao-precisa-ace.md`.  
> **Conversa:** Instagram Trading Plan Club 2 (`6b19ec75-c698-83e9-a8a6-4dab3937f62a`)  
> **Timestamp da resposta-fonte:** 2026-12-10 00:33:12 UTC  
> **Status:** segmento recuperado; requer revisão humana antes de aprovação ou publicação.

## 5. Conteúdo complementar: calculadora de Risk/Reward

Uma boa oportunidade para transformar esse assunto em conteúdo interativo nos Stories.

{@body const [risk,setRisk] = DIL.useState("100")}
{@body const [reward,setReward] = DIL.useState("200")}
{@body const r = Math.max(0,Number(risk)||0)}
{@body const g = Math.max(0,Number(reward)||0)}
{@body const ratio = r>0?g/r:0}
{@body const breakeven = r+g>0?r/(r+g)*100:0}
<box border radius="lg" padding={3} gap={3}>
  **Calculadora de Risk/Reward**
  <box gap={1}>
    <label>Risco por operação (R$)</label>
    <input value={risk} onChange={setRisk} inputType="number" placeholder="100"/>
  </box>
  <box gap={1}>
    <label>Retorno potencial (R$)</label>
    <input value={reward} onChange={setReward} inputType="number" placeholder="200"/>
  </box>
  <divider color="subtle"/>
  <grid columns={2} gap={2}>
    <grid-item>
      <box background="surface-secondary" padding={3} radius="md">
        <text color="secondary" size="xs">Risk/Reward</text>
        <title size="2xl" tabularNums>{r>0?`1:${ratio.toFixed(2)}`:"—"}</title>
      </box>
    </grid-item>
    <grid-item>
      <box background="surface-secondary" padding={3} radius="md">
        <text color="secondary" size="xs">Win Rate de equilíbrio</text>
        <title size="2xl" tabularNums>{r>0?`${breakeven.toFixed(1)}%`:"—"}</title>
      </box>
    </grid-item>
  </grid>
  <text color="secondary" size="xs">Taxa de acerto mínima teórica para expectativa zero, considerando ganhos e perdas constantes e sem custos.</text>
</box>

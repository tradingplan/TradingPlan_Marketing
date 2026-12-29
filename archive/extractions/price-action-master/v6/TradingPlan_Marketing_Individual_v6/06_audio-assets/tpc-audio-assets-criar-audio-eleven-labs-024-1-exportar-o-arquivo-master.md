---
source_conversation: "TPC áudio assets - Criar áudio Eleven Labs"
source_conversation_id: "6aa2c8d0-0268-83e9-ace4-a935d82bb558"
source_message_timestamp_utc: "2026-12-06 23:40:00 UTC"
extraction_status: "source_recovered"
content_type: "audio-assets"
source_role: "assistant"
---

# 1. Exportar o arquivo master

> **Origem:** conversa `TPC áudio assets - Criar áudio Eleven Labs`  
> **Conversation ID:** `6aa2c8d0-0268-83e9-ace4-a935d82bb558`  
> **Data da resposta:** 2026-12-06 23:40:00 UTC  
> **Classificação automática inicial:** `audio-assets`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

ElevenLabs Studio

## Conteúdo recuperado

No ElevenLabs Studio, o processo é diferente do Text to Speech. Você deve exportar o projeto ou capítulo pelo próprio botão **Exportar**.

## 1. Exportar o arquivo master

<AsyncImage query="ElevenLabs Studio audio project export settings WAV MP3 export dialog" aspectRatio="16:9" width="100%" maxHeight={230} fit="contain"/>

1. Abra seu projeto no ElevenLabs Studio.
2. Clique em **Exportar (Export)**.
3. Escolha o capítulo atual ou o projeto completo.
4. Selecione **WAV** como formato.
5. Confirme a exportação.
6. Aguarde a renderização e o download.

Se o projeto tiver vários capítulos, você pode exportar cada capítulo individualmente ou gerar um ZIP com os arquivos separados. <Cite refs={["turn839138search2","turn839138search3"]}/>

## 2. Atenção à qualidade: depende do plano

Este é o detalhe mais importante.

| Plano ElevenLabs | Qualidade disponível no Studio |
|---|---|
| Free, Starter e Creator | WAV derivado de fonte MP3 128 kbps |
| Pro, Scale, Business e Enterprise | WAV 44,1 kHz / 16 bits |

Nos planos Pro ou superiores, também há MP3 de 192 kbps Ultra Lossless. <Cite refs={["turn839138search2","turn839138search3"]}/>

<badge color="success">Recomendação</badge> Para o Trading Plan, se você tiver acesso à qualidade superior, escolha WAV 44,1 kHz / 16 bits como master.

## 3. Como verificar a qualidade do seu projeto

Dentro do Studio:

1. Abra as configurações de exportação.
2. Localize a opção **Format**.
3. Passe o cursor sobre ela.
4. Verifique a qualidade indicada.

Projetos antigos podem manter a configuração de qualidade definida quando foram criados, sem possibilidade de alteração posterior. <Cite refs={["turn839138search2","turn839138search3"]}/>

## 4. Organização dos arquivos

Para cada episódio, mantenha:

```text
TPB-001-manifesto-trading-plan/
├── roteiro.md
├── master.wav
└── audio.mp3
```

Não precisa exportar duas vezes se o Studio permitir obter ambos os formatos na mesma sessão de trabalho.

---

## Preciso confirmar uma informação

{@body const [plan,setPlan] = DIL.useState("creator")}
{@body const [quality,setQuality] = DIL.useState("unknown")}
<box border radius="lg" padding={3} gap={3}>
  **Qual é o seu plano ElevenLabs atualmente?**
  <radio-group direction="col" value={plan} onChange={setPlan}>
    <radio value="starter">Starter</radio>
    <radio value="creator">Creator</radio>
    <radio value="pro">Pro</radio>
    <radio value="scale">Scale</radio>
    <radio value="other">Outro / Não sei</radio>
  </radio-group>
  <divider color="subtle"/>
  **O que aparece quando você passa o mouse sobre Format?**
  <radio-group direction="col" value={quality} onChange={setQuality}>
    <radio value="128">128 kbps</radio>
    <radio value="192">192 kbps Ultra Lossless</radio>
    <radio value="44100">WAV 44,1 kHz / 16 bits</radio>
    <radio value="unknown">Ainda não verifiquei</radio>
  </radio-group>
  <button block onClick={()=>GenUI.issueNewTurn("Meu plano ElevenLabs é: "+plan+". Qualidade indicada em Format: "+quality+". Oriente a melhor configuração de exportação.")}>Enviar</button>
</box>

Com isso, consigo indicar exatamente como preservar os masters dos sete episódios do Trading Rehab e dos quatro ativos institucionais do Trading Plan.

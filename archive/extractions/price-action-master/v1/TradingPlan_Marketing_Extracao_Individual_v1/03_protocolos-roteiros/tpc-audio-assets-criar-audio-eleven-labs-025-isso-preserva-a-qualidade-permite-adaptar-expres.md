---
source_conversation: "TPC áudio assets - Criar áudio Eleven Labs"
source_conversation_id: "6aa2c8d0-0268-83e9-ace4-a935d82bb558"
source_message_timestamp_utc: "2026-12-06 23:57:01 UTC"
extraction_status: "source_recovered"
content_type: "protocolos-roteiros"
source_role: "assistant"
---

# Isso preserva a qualidade, permite adaptar expressões ao idioma e mantém a identidade editorial da série.

> **Origem:** conversa `TPC áudio assets - Criar áudio Eleven Labs`  
> **Conversation ID:** `6aa2c8d0-0268-83e9-ace4-a935d82bb558`  
> **Data da resposta:** 2026-12-06 23:57:01 UTC  
> **Classificação automática inicial:** `protocolos-roteiros`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

E como devo fazer a traduçao dos áudios para inglês e espanhol?

## Conteúdo recuperado

Minha recomendação é **não traduzir os áudios prontos diretamente como primeira opção**. Para o Trading Rehab, o melhor fluxo é traduzir os roteiros originais e gerar novas narrações em inglês e espanhol.

Isso preserva a qualidade, permite adaptar expressões ao idioma e mantém a identidade editorial da série.

Eu estruturaria o processo como uma produção multilíngue, com o português como idioma-fonte.

## 1. Fluxo de produção

<box border radius="lg" padding={3} gap={2}>
  <box background="rgba(59,130,246,0.10)" radius="md" padding={3} align="center">
    **Português — roteiro original**

    <text color="secondary" size="xs">Versão de referência e conteúdo oficial</text>
  </box>
  <row justify="center">
    <icon name="arrow-down" color="secondary" size="lg"/>
  </row>
  <grid columns={2} gap={2}>
    <grid-item>
      <box background="rgba(59,130,246,0.08)" radius="md" padding={3} align="center">
        **Inglês**

        <text color="secondary" size="xs">Tradução e adaptação en-US</text>
      </box>
    </grid-item>
    <grid-item>
      <box background="rgba(59,130,246,0.08)" radius="md" padding={3} align="center">
        **Espanhol**

        <text color="secondary" size="xs">Tradução e adaptação es-419</text>
      </box>
    </grid-item>
  </grid>
  <row justify="center">
    <icon name="arrow-down" color="secondary" size="lg"/>
  </row>
  <box background="rgba(16,185,129,0.09)" radius="md" padding={3} align="center">
    **ElevenLabs Studio**

    <text color="secondary" size="xs">Novas narrações em cada idioma</text>
  </box>
  <row justify="center">
    <icon name="arrow-down" color="secondary" size="lg"/>
  </row>
  <box border radius="md" padding={3} align="center">
    **Revisão e exportação**

    <text color="secondary" size="xs">WAV master e MP3 de distribuição</text>
  </box>
</box>

## 2. Tradução: não faça uma conversão literal

Os roteiros do Trading Rehab têm uma linguagem documental, provocativa e reflexiva. A tradução precisa preservar essa personalidade.

Recomendo:

| Idioma | Variante | Diretriz |
|---|---|---|
| Português | pt-BR | Original |
| Inglês | en-US | Inglês americano natural |
| Espanhol | es-419 | Espanhol latino-americano neutro |

Também precisamos criar um pequeno glossário para manter a terminologia consistente:

| Português | Inglês | Espanhol |
|---|---|---|
| Trader | Trader | Trader |
| Overtrading | Overtrading | Sobreoperar |
| Revenge Trading | Revenge Trading | Trading por venganza |
| Stop Loss | Stop Loss | Stop Loss |
| Gestão de risco | Risk Management | Gestión del riesgo |
| Disciplina operacional | Trading Discipline | Disciplina operativa |
| Gestão emocional | Emotional Management | Gestión emocional |

Não é necessário traduzir termos técnicos que já são amplamente utilizados internacionalmente.

## 3. Geração dos áudios no ElevenLabs

Minha recomendação é produzir uma identidade vocal para cada idioma.

<box gap={3}>
  <row align=start gap={3}>
    <AsyncImage query="professional male voice actor recording narration microphone studio" aspectRatio="1:1" maxWidth="88px"/>
    <box flex="1" gap={1}>
      **Português — pt-BR**

      Voz masculina madura, grave, documental e firme. É a referência original.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="American male professional narrator recording voiceover studio microphone" aspectRatio="1:1" maxWidth="88px"/>
    <box flex="1" gap={1}>
      **Inglês — en-US**

      Voz masculina americana, madura, com interpretação de documentário.
    </box>
  </row>
  <divider color="subtle"/>
  <row align=start gap={3}>
    <AsyncImage query="Latin American Spanish male voice actor recording studio microphone" aspectRatio="1:1" maxWidth="88px"/>
    <box flex="1" gap={1}>
      **Espanhol — es-419**

      Voz masculina latino-americana, neutra, natural e sem regionalismos excessivos.
    </box>
  </row>
</box>

Você pode utilizar uma mesma voz multilíngue se ela apresentar boa naturalidade nos três idiomas. Mas não escolha uma voz apenas para manter uniformidade: uma pronúncia artificial prejudicaria a percepção de qualidade da marca.

## 4. Organização dos arquivos

Não precisamos criar uma estrutura complexa para idiomas. Basta acrescentar o sufixo correspondente aos arquivos traduzidos.

Exemplo para TR-001:

```text
TR-001-o-trader-e-a-indisciplina/
│
├── roteiro.md
├── audio.mp3
├── master.wav
│
├── roteiro-en-US.md
├── audio-en-US.mp3
├── master-en-US.wav
│
├── roteiro-es-419.md
├── audio-es-419.mp3
└── master-es-419.wav
```

Assim, cada episódio continua sendo uma única pasta, com os materiais dos três idiomas. <MemoryCite />

## 5. Ordem de produção recomendada

Não traduza os sete episódios simultaneamente sem antes validar o padrão.

Eu faria assim:

1. Escolher o TR-001 como episódio-piloto.
2. Traduzir e adaptar para inglês.
3. Revisar o texto em inglês.
4. Gerar a narração no ElevenLabs Studio.
5. Avaliar pronúncia, ritmo e naturalidade.
6. Repetir o processo para espanhol.
7. Aprovar as duas versões.
8. Aplicar o padrão aos outros seis episódios.

Isso evita produzir 14 áudios com uma voz, tradução ou configuração que depois precise ser descartada.

## 6. Como vamos trabalhar daqui em diante

Minha sugestão é estabelecer este procedimento:

- Você mantém o roteiro original em português.
- Eu produzo a versão `en-US`, preservando conteúdo, intenção e personalidade.
- Depois produzo a versão `es-419`.
- Cada tradução será entregue integralmente, pronta para salvar.
- Você gera as duas narrações no ElevenLabs Studio.

**Uma decisão importante:** vamos preservar o conteúdo e os argumentos dos roteiros originais, adaptando apenas expressões, construções e referências linguísticas. Não vamos criar duas séries com mensagens diferentes.

## Próximo passo

Começaria pelo **TR-001 — O Trader e a Indisciplina**, produzindo primeiro a versão americana e depois a latino-americana.

Assim teremos um episódio-piloto para validar o padrão de tradução e narração antes de escalar para os outros seis.

# Extração editorial — Instagram Trading Plan Club 2

## Fonte
- Arquivo: `chatgpt-export-2026-12-20.zip`
- Conversation ID: `6b19ec75-c698-83e9-a8a6-4dab3937f62a`

## Conteúdo
- `conversation-original.json`: objeto integral da conversa exportada, incluindo mapping e metadados.
- `transcript-structured.json`: mensagens em ordem cronológica, com papel, timestamp, IDs e conteúdo bruto de cada mensagem.
- `CONVERSATION_FULL.md`: todas as mensagens em sequência cronológica; conteúdo textual e DIL são reproduzidos, e tipos não textuais são sinalizados com referência ao JSON integral.
- `markdown/`: uma mensagem textual do assistente por arquivo, sem reescrita.
- `assets/`: arquivos binários ligados por token explícito, quando encontrados.
- `manifest.json`: contagens, referências de assets e observações de integridade.

## Observações de fidelidade
A extração não resume nem reescreve o conteúdo. Blocos DIL (`<grid>`, `<box>`, `<AsyncImage>`, etc.), atributos e texto foram mantidos como aparecem no JSON exportado. Mensagens do usuário, mensagens auxiliares e outros tipos de conteúdo permanecem no JSON estruturado e no JSON original; o Markdown consolidado contém todas as mensagens em sequência. Conteúdos não textuais e auxiliares permanecem integralmente no JSON.

As imagens com `AsyncImage` e `AsyncImageGroup` aparecem como consultas/referências textuais no conteúdo original. O export não as apresenta como anexos binários diretamente associados às mensagens desta conversa. Por isso, não foram inventados nem reconstruídos arquivos de imagem. Consulte `manifest.json` para as referências e lacunas identificadas.

## Uso
1. Abra `CONVERSATION_FULL.md` para leitura sequencial.
2. Use `markdown/` para reutilizar peças individualmente.
3. Consulte `transcript-structured.json` para recuperar mensagens do usuário e metadados.
4. Use `conversation-original.json` como fonte de máxima fidelidade e para reprocessamento.

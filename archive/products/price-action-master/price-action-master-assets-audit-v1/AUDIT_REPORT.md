# Price Action Master — Auditoria de assets v1

**Fonte examinada:** `price-action-master-campaign-editorial-v2(1).zip`  
**Escopo:** inventário técnico e inspeção visual preliminar dos arquivos de imagem preservados no pacote.  
**Data da auditoria:** 29/12/2026.

## Resultado do inventário

Foram identificados **43 arquivos visuais**:

| Grupo | Arquivos |
|---|---:|
| `assets/app-screenshots/` — capturas do aplicativo | 29 |
| `assets/generated/` — artes geradas | 10 |
| `assets/source/` — artes-fonte | 4 |
| **Total** | **43** |

## Divergência de contagem

O documento `06-audit/asset-mapping.md` do pacote de origem declara **29 capturas do aplicativo**. A inspeção direta do ZIP encontrou **29 arquivos** em `assets/app-screenshots/`. A diferença de **0 arquivos** deve ser reconciliada com o inventário histórico ou com outra versão do pacote. Não foram criados arquivos para preencher essa diferença.

## Duplicidades

Foram encontrados **1 grupos de duplicidade binária** por SHA-256:
\n- assets/app-screenshots/Screenshot_1796493803.webp, assets/app-screenshots/Screenshot_1796493803(1).webp (SHA-256: a8968efb5e69dd5262f59cac4dffbce1c1ec8fce0fe4ea549a706e62c1e38f71)\n

## Classificação visual preliminar

- `app-screenshots`: as capturas cobrem cursos, módulos, lições, exercícios, quizzes, Candlesticks, Playbook operacional, notícias, guia de ativos, horários e calculadoras.
- `generated`: predominam artes verticais e triptychs de quizzes de Candlesticks, além de composições multipainel de carrossel.
- `source`: quatro imagens-fonte com composições de quizzes/story e carrossel.

A folha de contato permite comparar visualmente os 43 arquivos. O CSV contém dimensões, tamanho, SHA-256, categoria, classificação visual e sugestão de associação.

## Associações com peças editoriais

**Nenhuma associação arte → peça foi promovida a confirmada apenas por semelhança visual.** As sugestões no CSV são candidatas, não evidência de vínculo histórico.

Candidatos que merecem conferência:
- Artes de quizzes de Candlesticks: Stories QUIZ-01 a QUIZ-07; resolver a duplicidade temática Engolfo de Alta e revisar a arte com gabarito destacado.
- Arte multipainel com oito quadros: candidata a CAR-002, ainda sem comprovação.
- Capturas de Candlesticks: candidatas a CAR-001.
- Capturas do Playbook operacional: candidatas aos REEL-001 e REEL-002.
- Capturas de módulos diversos: candidatas ao REEL-003 e ao POST-001.
- Capturas de notícias, ativos e horários: candidatas a CAR-003/CAR-004/CAR-005, conforme o conteúdo específico; validar informações variáveis antes da publicação.

## Problemas técnicos de enquadramento

Duas capturas têm largura extremamente reduzida em relação à altura:
- `ativos-guia win.webp` — 87 × 2047 px.
- `noticias-EUA.webp` — 181 × 2048 px.

Também há outras capturas estreitas, embora menos extremas. Não devem ser usadas em peças sem verificar legibilidade e enquadramento. O arquivo original foi preservado sem alteração.

## Limites

Esta auditoria:
1. confirma presença, formato, dimensões, tamanho e hash dos arquivos do ZIP examinado;
2. registra classificação visual por inspeção da folha de contato;
3. não comprova a sequência de geração das artes nem a associação histórica exata com cada publicação;
4. não valida o conteúdo funcional do aplicativo;
5. não aprova as artes para publicação;
6. não comprova publicação de nenhuma peça.

## Próxima etapa recomendada

Fazer a reconciliação asset → peça com as mensagens originais da campanha/exportação do ChatGPT. Até essa evidência estar disponível, manter as associações como **PENDENTES**. Em seguida, revisar individualmente legibilidade, cortes, textos, gabaritos e aderência ao Design System antes de liberar artes para produção.

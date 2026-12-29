# TradingPlan Marketing — Definição do Projeto

**Versão:** 1.1.0  
**Status:** Diretriz operacional  
**Data:** 29/12/2026  
**Documento de referência:** este arquivo define o propósito, as prioridades e as regras práticas do repositório.

---

## 1. Propósito

O TradingPlan Marketing é a base de recuperação, organização e reutilização do conhecimento e dos materiais de marketing produzidos pelo ecossistema Trading Plan Club.

Seu propósito principal é localizar o que já foi criado, extrair conteúdos e ativos úteis, organizá-los de forma acessível e encaminhá-los para revisão humana e eventual reutilização.

O repositório deve transformar o histórico de conversas, documentos e projetos em um acervo prático de peças e recursos de marketing. Não deve se transformar em um projeto de auditoria, documentação ou governança por si só.

## 2. Objetivo prioritário

**Identificar e extrair conteúdo.**

O trabalho deve priorizar a recuperação de materiais concretos, incluindo:

- Posts e carrosséis.
- Stories e sequências de stories.
- Roteiros e ideias para Reels e vídeos.
- Legendas, chamadas, títulos e textos promocionais.
- Campanhas, conceitos e ângulos criativos.
- Direções de arte, referências visuais e prompts.
- Imagens, ilustrações, arquivos editáveis e demais assets.
- Materiais educativos e conteúdos que possam ser adaptados para divulgação dos produtos.

O resultado esperado de cada recuperação é um conjunto de materiais legíveis, organizados e prontos para avaliação e uso posterior.

## 3. Escopo

O projeto abrange:

1. Localizar conteúdos e ativos nas fontes disponíveis.
2. Extrair e organizar os materiais relevantes.
3. Preservar a referência à fonte de origem.
4. Identificar, associar e recuperar assets quando estiverem disponíveis.
5. Indicar de forma objetiva o que não pôde ser recuperado.
6. Encaminhar os materiais para revisão humana.
7. Preparar conteúdos aprovados para adaptação, produção ou publicação.
8. Recriar no Canva peças cujos elementos visuais não estejam disponíveis ou precisem de atualização.
9. Apoiar o planejamento e a produção de marketing dos produtos e iniciativas do Trading Plan Club.

A extração não equivale à aprovação editorial, à confirmação de publicação ou à validação de resultados. Essas decisões pertencem à revisão humana e à operação responsável.

## 4. Princípios operacionais

### 4.1 Extração antes de auditoria

A prioridade é avançar na identificação e extração dos materiais. Auditorias e verificações técnicas são auxiliares: só devem ser realizadas quando uma dúvida ou falha concreta impedir a recuperação, a localização, a compreensão ou a utilização do conteúdo.

Não realizar auditorias de auditorias. Não repetir verificações já suficientes apenas para produzir novas confirmações ou relatórios.

### 4.2 Entrega prática

O trabalho deve resultar em peças, textos, criativos, assets ou inventários úteis para a próxima etapa. Relatórios e documentação só devem ser produzidos quando ajudarem diretamente a localizar, compreender ou utilizar os materiais.

### 4.3 Revisão humana

Todo conteúdo recuperado deve ser considerado material de trabalho até passar pela revisão humana. Não é necessário criar processos complexos de aprovação para realizar a extração.

### 4.4 Preservação da origem

Sempre que viável, manter uma referência simples à conversa, arquivo, projeto ou fonte de onde o material foi extraído. A rastreabilidade deve permitir retornar à origem sem criar burocracia ou metadados desnecessários.

### 4.5 Preservar sem bloquear

Não alterar nem substituir fontes históricas durante a extração. Entretanto, uma pendência técnica ou visual não deve bloquear a recuperação dos elementos que já estão disponíveis.

### 4.6 Não inventar recuperação

Distinguir claramente:
- Conteúdo textual efetivamente recuperado.
- Asset original efetivamente disponível.
- Referência visual, descrição ou prompt preservado.
- Elemento que precisará ser localizado, adaptado ou recriado.

Uma descrição ou referência de imagem não deve ser apresentada como se fosse o arquivo original.

### 4.7 Simplicidade e agilidade

Evitar burocracia, estruturas excessivas, processos paralelos e documentação redundante. Antes de criar uma pasta, subpasta, arquivo de controle ou procedimento, verificar se existe uma necessidade operacional concreta. Se não houver benefício claro para a extração ou utilização dos materiais, não criar.

## 5. Fluxo de trabalho

O fluxo padrão é simples e pode ser adaptado à fonte:

1. **Identificar:** localizar conversas, documentos, projetos e materiais que contenham conteúdo de marketing.
2. **Extrair:** recuperar as peças e seus componentes — texto, formato, sequência, legenda, direção de arte e referências.
3. **Associar assets:** vincular imagens e arquivos disponíveis às peças correspondentes; registrar objetivamente os elementos ausentes.
4. **Organizar:** agrupar por produto, campanha, canal ou formato, conforme facilitar a consulta e a reutilização.
5. **Encaminhar para revisão:** disponibilizar o material recuperado para avaliação humana, sem presumir aprovação.
6. **Preparar para uso:** adaptar ou recriar no Canva quando necessário e, após aprovação, incorporar à operação de marketing.

Não é necessário concluir uma auditoria geral da fonte antes de começar a extrair conteúdos úteis.

### 5.1 Relatório individual de revisão — obrigatório

Cada peça extraída deve receber um relatório individual de revisão, no mesmo padrão editorial utilizado nas extrações do Instagram Trading Plan Club 2.

O relatório deve ser salvo junto à peça, na pasta dedicada ao produto ou tema em `current/products/<produto>/` ou `current/institutional/`, conforme sua classificação.

O relatório deve conter, de forma objetiva e útil para revisão posterior:

- Identificação da peça e referência à fonte original.
- Síntese do conteúdo e finalidade editorial.
- Pontos aproveitáveis e aspectos que funcionam.
- Problemas, imprecisões e ajustes necessários.
- Validações técnicas ou de produto pendentes, quando aplicáveis.
- Orientação para produção/adaptação visual.
- Checklist de revisão humana.
- Decisão editorial sugerida, sem substituir a aprovação humana.

O relatório é um instrumento de revisão, não uma auditoria técnica da extração. Não deve gerar verificações redundantes nem burocracia. Seu propósito é permitir que a revisão humana seja feita posteriormente sem precisar reler a conversa de origem.

Usar nome de arquivo claro e associado à peça, por exemplo: `REVISAO-POST-01-titulo-da-peca.md`.

Essa exigência vale para cada peça recuperada, inclusive quando várias peças forem extraídas de uma mesma conversa ou fonte. A peça e seu relatório devem permanecer juntos no destino operacional correspondente; a fonte histórica continua preservada em `archive/`.

## 6. Organização do repositório

A estrutura existente deve ser utilizada de forma pragmática. As pastas de nível principal têm as seguintes finalidades:

| Local | Finalidade |
|---|---|
| `source/` | Fontes originais disponibilizadas ao projeto, quando necessário mantê-las separadas. |
| `archive/` | Histórico preservado, pacotes de extração, versões antigas e materiais de referência. |
| `current/` | Materiais selecionados e aprovados para uso atual na operação de marketing. |
| `governance/` | Regras e padrões que sejam realmente necessários para orientar o trabalho. |
| `agents/` | Instruções e definições de agentes utilizados pelo projeto. |
| `workflows/` | Fluxos recorrentes que tragam ganho operacional concreto. |
| `tools/` | Scripts e utilitários usados na recuperação, conversão ou produção. |
| `reports/` | Relatórios pontuais que apoiem decisões ou resolvam questões concretas. |
| `docs/` | Documentação essencial do projeto. |

A estrutura não é uma obrigação de preenchimento. Pastas podem permanecer vazias ou não ser utilizadas. Não criar subpastas para antecipar necessidades hipotéticas.

### Histórico e materiais ativos

- O material original e os pacotes históricos devem permanecer preservados.
- As extrações devem manter vínculo com sua fonte.
- Materiais extraídos ainda não revisados não devem ser apresentados como aprovados.
- Somente materiais selecionados e aprovados devem ser tratados como referência operacional em `current/`.
- A adaptação ou recriação de uma peça deve preservar, quando relevante, a referência ao material que lhe deu origem.

## 7. Identificação e rastreabilidade dos materiais

A organização deve priorizar informações simples que ajudem a encontrar e compreender cada peça:

- Título ou identificação da peça.
- Produto, projeto ou campanha relacionada, quando identificável.
- Tipo de conteúdo ou formato.
- Fonte de origem ou caminho para o material original.
- Situação da recuperação ou revisão, quando relevante.
- Referências aos assets associados, quando disponíveis.

Essas informações podem constar no próprio documento, no nome do arquivo ou em um inventário simples. Não exigir um manifesto, hash, identificador ou esquema de metadados para cada peça quando isso não trouxer benefício prático.

Não preencher lacunas por suposição. Usar indicações objetivas como “não localizado”, “não disponível na fonte” ou “recriação necessária”.

## 8. Situação dos conteúdos

Para evitar confusão entre recuperação e aprovação, utilizar estados simples quando necessário:

- **Localizado:** material identificado na fonte.
- **Extraído:** conteúdo recuperado e organizado.
- **Em revisão:** aguardando avaliação humana.
- **Aprovado:** liberado para uso operacional.
- **Arquivado:** mantido como histórico ou substituído.

Esses estados são orientações de trabalho, não uma exigência de criar campos ou registros adicionais para todo arquivo.

## 9. Revisão, Canva e reutilização

A revisão humana deve avaliar, conforme o tipo de material:

- Adequação à marca e ao produto.
- Clareza e qualidade da mensagem.
- Atualidade das informações.
- Adequação ao público e ao canal.
- Necessidade de ajustes no texto ou no conceito visual.
- Disponibilidade e qualidade dos assets.

Quando a imagem original não estiver disponível, a peça textual ainda deve ser extraída. A direção de arte, o prompt ou a descrição visual podem servir de referência para localizar um asset equivalente ou recriar a peça no Canva.

A recriação deve ser identificada como uma nova versão ou adaptação, e não como recuperação do arquivo original.

## 10. Auditorias e verificações técnicas

Auditorias não são o objetivo do projeto nem uma etapa obrigatória anterior à extração.

Realizar uma verificação técnica somente quando houver uma questão concreta, por exemplo:
- Arquivo que não abre ou parece incompleto.
- Divergência que impeça identificar a versão correta.
- Ausência de conteúdo esperado que afete a extração.
- Dúvida real sobre a origem de um material.
- Problema que comprometa a possibilidade de reutilização.

A verificação deve ter escopo limitado à questão identificada. Resolvida a dúvida, retomar a extração. Não criar novas rodadas de auditoria, relatórios ou documentos de controle sem uma necessidade específica.

## 11. Critérios de sucesso

O projeto avança quando:

- Conteúdos e assets existentes são identificados e recuperados.
- As peças ficam organizadas por produto, campanha, canal ou formato.
- É possível localizar a fonte de origem dos materiais relevantes.
- Pendências de texto ou imagem ficam claras sem impedir o uso do que foi recuperado.
- Os materiais chegam à revisão humana em formato acessível.
- Peças aprovadas podem ser adaptadas, recriadas no Canva e incorporadas à operação.
- O acervo reduz retrabalho e evita que conteúdos já produzidos precisem ser criados novamente sem necessidade.

O sucesso não é medido pela quantidade de auditorias, hashes, manifestos, relatórios ou documentos de governança produzidos.

## 12. Regra central

**Menos auditoria e burocracia; mais identificação, extração e disponibilização de conteúdo.**

O TradingPlan Marketing existe para transformar o conhecimento e os materiais já produzidos em recursos concretos para a comunicação, divulgação e evolução dos produtos do Trading Plan Club. A documentação, a governança e as ferramentas devem servir a esse objetivo — nunca competir com ele.

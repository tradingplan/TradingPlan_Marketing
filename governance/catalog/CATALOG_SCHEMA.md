# Catálogo inicial — Trading Plan Marketing

Versão: 1.0.0
Data de geração: 2026-12-28

## Objetivo

Criar índices rastreáveis do acervo recuperado da extração V7, sem alterar os arquivos originais e sem promover automaticamente conteúdo recuperado a conhecimento oficial.

## Arquivos

- `SOURCES_CATALOG.csv`: registro dos 139 documentos-fonte do `MANIFEST_v2.csv`.
- `ASSETS_CATALOG.csv`: registro das 41 peças segmentadas do `PIECES_MANIFEST_v3.csv`.

## Identificadores

- `TPSRC-####`: identificador atribuído ao registro de documento-fonte.
- `TPAST-####`: identificador atribuído ao registro de peça/ativo.
- `parent_source_id`: vínculo da peça com o documento-fonte, resolvido pelo campo `parent_source_file` contra `filename` do manifesto de fontes.

Os IDs são identificadores de catálogo, não IDs originais do extrator. A ordem segue a ordem dos registros nos manifestos de entrada.

## Regras de interpretação

1. `source_recovered` indica recuperação da fonte; não significa revisão, aprovação ou publicação.
2. `source_recovered_segment_needs_review` indica peça segmentada que ainda exige revisão humana.
3. `classification_confidence` descreve confiança na classificação automática, não qualidade editorial.
4. `catalog_status` é um estado administrativo deste catálogo; não substitui o status original.
5. Os campos originais dos manifestos foram preservados. Foram acrescentados apenas identificadores e campos de controle do catálogo.
6. Nenhum arquivo original foi movido, renomeado, reescrito ou excluído.
7. Os caminhos e nomes originais devem ser preservados como referência à extração V7.

## Limites desta versão

- O catálogo de fontes registra documentos recuperados, não conhecimento institucional validado.
- O catálogo de ativos registra peças identificadas automaticamente, não peças prontas para publicação.
- Ainda não foi criado um `KNOWLEDGE_CATALOG.csv`: decisões, diretrizes e fatos institucionais só devem entrar nele após revisão de suas fontes.
- Este pacote foi gerado a partir dos dois manifestos fornecidos. Não verifica novamente os 139 documentos Markdown nem os 41 arquivos segmentados no disco.

## Próxima etapa

Revisar os 41 ativos em lotes temáticos e selecionar documentos-fonte relevantes para construir a base institucional aprovada em `current/`. Não copiar todo o acervo para `current/`.

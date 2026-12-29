# Relatório de revisão editorial — Tarot Trader: 22 arquétipos

**Origem:** anexo `tarot-trader-arcanos.html` e arquivo-fonte `tarot-trader-cartas.json` no export ChatGPT de 20/12/2026.  
**Status:** extração concluída; revisão humana pendente.

## Conteúdo recuperado

- JSON de conteúdo versão 1.0, idioma pt-BR.
- 22 cartas, cada uma com identificador estável, nome, emoção, polaridade, ícone, carga psicológica base, viés, texto de sabedoria, dois sinais de reconhecimento, antídoto e referência de fonte.
- Regras de uso, aviso de finalidade, faixas internas de carga/viés e convenção de polaridade.
- HTML de documentação que descreve integração, regras de pontuação dos testes e catálogo de estudo.

## Lista dos 22 arquétipos

1. O Vingador do Mercado
2. O Caçador de Fantasmas
3. A Mão de Alface
4. O Violinado
5. O Eterno Esperançoso
6. O Invencível
7. O Confirmador
8. A Metralhadora
9. O Navegador Sem Bússola
10. O Alavancado
11. O Trader Sem Stop
12. O Devoto do Indicador
13. O Seguidor de Sinais
14. O Estudante Estagnado
15. O Errático
16. O Maratonista Exausto
17. O Planejador
18. O Guardião do Capital
19. O Cronista
20. Aquele Que Sabe Parar
21. O Observador Paciente
22. O Equânime

## Pontos aproveitáveis

- A separação entre armadilhas comportamentais (bear) e hábitos disciplinados (bull) dá estrutura clara ao baralho.
- Cada carta conecta comportamento, sinais observáveis e ação prática.
- O aviso deixa explícito que o produto não fornece sinais de operação nem aconselhamento financeiro.
- Os identificadores estáveis e o formato estruturado favorecem reutilização no aplicativo e em conteúdos editoriais.

## Ajustes e validações necessárias

1. Conferir a consistência das recomendações de risco: algumas frases soam absolutas, por exemplo, “nenhuma sequência ruim consegue eliminar você do jogo”. Isso não deve ser tratado como garantia.
2. Revisar afirmações sobre stop, tamanho de posição e resultados para evitar prescrições universais sem contexto.
3. Verificar as referências abreviadas em `fonte` e documentar bibliografia rastreável antes de publicar citações ou atribuições.
4. Confirmar se o HTML e o JSON pertencem à mesma versão. O HTML menciona `tarot-trader-testes.json` e `testes.schema.json`, mas esses arquivos não foram localizados neste conjunto do ZIP.
5. O HTML descreve seis testes, motor de pontuação e catálogo de estudo; seus conteúdos completos não estão presentes no JSON de cartas recuperado. Não reconstruir os testes por inferência.
6. Confirmar se as faixas de carga psicológica são apresentadas ao usuário com linguagem não diagnóstica. O próprio documento define o recurso como autoavaliação lúdica, não como avaliação clínica.

## Orientação de produção

- Usar o JSON como fonte editorial das 22 cartas, sem transcrever manualmente a partir do HTML.
- Para carrosséis, selecionar uma carta por peça ou agrupar arquétipos por comportamento, mantendo os textos e a polaridade fiéis à fonte.
- Não transformar a carta diária em previsão, sinal de trade ou recomendação financeira.
- Aplicar o Design System do Trading Plan Club; vermelho e verde têm função semântica reservada às polaridades.
- Manter os textos originais recuperados separados de qualquer versão promocional reescrita.

## Checklist de revisão humana

- [ ] Conferir os 22 textos e nomes.
- [ ] Validar as referências bibliográficas.
- [ ] Revisar as afirmações de risco e as frases absolutas.
- [ ] Recuperar os seis testes e o catálogo a partir dos JSONs originais.
- [ ] Confirmar a versão correspondente do HTML e dos arquivos-fonte.
- [ ] Aprovar linguagem, identidade visual e chamadas comerciais.

## Decisão editorial sugerida

**Aproveitar com revisão técnica e editorial.** O baralho está integralmente recuperado em JSON. Os testes e o catálogo estão documentados como componentes existentes, mas ainda não foram recuperados em sua fonte estruturada. Não declarar o pacote Tarot Trader completo até localizar esses arquivos.

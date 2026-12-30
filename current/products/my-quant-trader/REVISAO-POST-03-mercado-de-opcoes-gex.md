# Relatório de revisão — POST 03: Mercado de opções e GEX

**Origem:** `archive/extractions/instagram-trading-plan-club-2/POST-03-mercado-de-opcoes-gex.md`  
**Peça relacionada:** `POST-03-mercado-de-opcoes-gex.md`  
**Destino:** MyQuant Trader  
**Status:** Pendente de revisão humana e validação técnica. Não publicar.

## Síntese
Carrossel de meio de funil que apresenta GEX, Call Wall, Put Wall e Gamma Flip e conecta esses conceitos à leitura de Nasdaq e S&P 500. A relação com MyQuant Trader é direta, desde que a interface atual realmente ofereça os dados e visualizações mencionados.

## O que está aproveitável
- Progressão didática do mercado de opções à aplicação na leitura de mercado.
- Ressalvas explícitas de que níveis não são sinais automáticos.
- Integração conceitual com estrutura, VWAP, Price Action e contexto macro.
- Direção visual quantitativa e institucional adequada ao posicionamento do produto.

## Validações técnicas obrigatórias
1. **Metodologia GEX:** documentar internamente qual metodologia e convenções de sinal o MyQuant Trader utiliza.
2. **Call Wall / Put Wall:** confirmar definição operacional e como são selecionados os strikes exibidos.
3. **Gamma Flip:** confirmar cálculo, convenção e limitações; não apresentar como nível universal ou exato.
4. **Dealer positioning:** deixar claro que GEX é estimativa baseada em dados e premissas, não observação direta das posições dos dealers.
5. **Gamma positivo/negativo:** qualificar os efeitos como possíveis dinâmicas de hedge, não regras determinísticas de preço.
6. **Open Interest:** preservar a ressalva de que OI isolado não identifica quem está comprado ou vendido.
7. **Instrumentos e dados:** confirmar ativos, vencimentos, horários e atualização cobertos pelo produto.

## Validações de produto
- Capturar telas reais de GEX, níveis e demais recursos citados.
- Não simular heatmaps nem dashboards.
- Confirmar que os exemplos correspondem à interface e aos dados efetivamente disponíveis.
- Confirmar URL e CTA atuais.

## Direção para produção
Usar capturas reais do MyQuant Trader nos slides de demonstração. Separar visualmente conceito, estimativa/modelo e observação do preço. Inserir nota curta de metodologia/limitações quando necessário.

## Checklist de revisão humana
- [ ] Confirmar metodologia GEX e convenção de sinal.
- [ ] Validar Call Wall, Put Wall e Gamma Flip.
- [ ] Conferir ressalvas sobre dealers e Open Interest.
- [ ] Capturar telas reais do MyQuant Trader.
- [ ] Conferir ativos e cobertura de dados.
- [ ] Revisar texto, CTA e URL.
- [ ] Aprovar versão final.

## Decisão editorial sugerida
**Aproveitar com validação técnica rigorosa.** É a peça de maior aderência comercial ao MyQuant Trader, mas qualquer imprecisão metodológica compromete a credibilidade do produto.

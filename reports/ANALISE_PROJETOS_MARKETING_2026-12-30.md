# Análise Comparativa e Plano de Ação — Projetos de Marketing TradingPlan Club

**Data:** 30/12/2026  
**Escopo:** `TradingPlan_Marketing` e `tpc-marketing-site`  
**Objetivo:** Inventário de criações, diagnóstico de organização/limpeza e plano de integração de novos conteúdos para o Playbook (`tpc-marketing-site`).

---

## 1. `TradingPlan_Marketing` — Acervo de Recuperação e Revisão

**Caminho:** `D:\projects\tradingplan\TradingPlan_Marketing`

### Quantidade de Criações e Volume
- **Total do repositório (sem `.git`):** **1.451 arquivos (231,7 MB)**.
- **Em `current/` (excluindo `archive/` e `_zip/` internos):** **214 arquivos**, distribuídos em:
  - **73 peças e documentos `.md`** (carrosséis, posts estáticos, roteiros de Reels, stories, protocolos e definições de produto).
  - **40 relatórios de revisão editorial** (`RELATORIO-REVISAO-*`, `REVISAO-*`, `AUDITORIA-*`).
  - **85 imagens/assets** (`.png`, `.webp`, `.jpg`).
- **Por produto/tema em `current/` (fora `archive/` e `_zip/`):**
  - `price-action-master`: 110 arquivos (carrosséis, posts, reels, 6 quizzes de stories com PNGs + 43 assets).
  - `tarot-trader`: 36 arquivos (3 carrosséis, 3 posts estáticos, 4 reels, 2 stories, JSON dos 22 arcanos + 9 assets).
  - `trading-mindset-discipline`: 19 arquivos (Método STOP ZERO, SZ-01 a SZ-03, Protocolo 21 Dias + `.xlsx`, roteiros de áudios guiados, prompt ElevenLabs).
  - `my-quant-trader` + `myquant-trader`: 22 arquivos somados (carrossel GEX, post estático Call/Put Wall, 2 roteiros de Reels, `POST-03` V1/V2 + 9 PNGs).
  - `institutional`: 15 arquivos (`BRAND_FOUNDATION.md`, `POST-01`, `04`, `05`, `06` com versões `V2` e relatórios).
  - `mytrading-life`: 6 arquivos (`POST-02`, `POST-04` e revisões).

### Como Funciona
É um **repositório de extração, catalogação e triagem editorial** (definido em `docs/PROJECT_DEFINITION.md`):
1. Recupera conteúdos de conversas e projetos antigos para `archive/`.
2. Separa peças aproveitáveis em `current/institutional/` e `current/products/<produto>/`.
3. Gera um relatório individual de revisão ao lado de cada peça para validação humana antes de ir para produção/publicação.

### O que Pode Melhorar e o que Limpar
- [ ] **Unificar pastas duplicadas de produto:** mesclar `current/products/my-quant-trader/` (18 arquivos) e `current/products/myquant-trader/` (4 arquivos) em uma única pasta.
- [ ] **Remover/mover arquivos pesados de `current/` (~160 MB):**
  - `current/products/_zip/` ocupa **77,16 MB** (13 `.zip` dentro da pasta que deveria conter apenas peças ativas).
  - `current/products/price-action-master/archive/` ocupa **83,26 MB** (246 arquivos arquivados dentro de `current/`).
  - `current/products/trading-mindset-discipline/STOP-ZERO-recuperacao-materiais.zip`.
- [ ] **Organizar a raiz e pastas vazias:**
  - Mover os 4 scripts `.ps1` da raiz (`auditar_estrutura.ps1`, `auditar_integridade_v3.ps1`, `organizar_archive.ps1`, `organizar_price_action_master.ps1`) para `tools/`.
  - Remover `WizTree_20261229152240.csv` da raiz e revisar `_temp/` (4 PNGs, 7,9 MB).
  - Avaliar se `source/` (vazia, 0 arquivos) e `archive/legacy/` + `archive/releases/` (8,37 MB de zips antigos) podem ir para backup externo.
- [ ] **Atualizar o catálogo:** `governance/catalog/ASSETS_CATALOG.csv` (42 linhas) ainda aponta para caminhos antigos (`09_pecas-individuais/...`) em vez dos caminhos atuais em `current/`.

---

## 2. `tpc-marketing-site` — Playbook Interativo e Site de Operação

**Caminho:** `D:\projects\tradingplan\tpc-marketing-site`

### Quantidade de Criações e Volume
- **Total do repositório (sem `.git`):** **461 arquivos (48,01 MB)**.
- **Conteúdo de marketing estruturado:**
  - **6 hubs de campanha ativos (`cp-*`) + 1 template (`cp-_template`):** em `01_Calendario_Editorial/Planejamento_Campanhas/` (`cp-ecossistema-30d`, `cp-trading-mindset`, `cp-tarot-trader`, `cp-market-wizards`, `cp-educativos-quant`, `cp-price-action-master`), cada um com `index.html` e `README.md`.
  - **44 arquivos de planejamento/dados** em `01_Calendario_Editorial/` (calendário 30 dias, roteiros, planilhas/JSON de Tarot e Price Action Master).
  - **17 arquivos** em `03_Carrosseis/` (4 educativos `.md`, 4 Market Wizards `.md/.csv/.xlsx`, 3 TPC `.md`, 6 imagens de PAM).
  - **4 arquivos** em `02_Artes_Canva/` e **3 prompts** em `00_Prompts/`.
- **Sistema e Identidade Visual:**
  - **328 arquivos (11,58 MB)** em `05_Identidade_Visual/` (Design System completo em HTML/CSS/JSX/TS, fontes locais `ITC Eras Std`, logos e 21 templates Canva PNG).

### Como Funciona
É um **Playbook Web Estático + Editor Leve** (documentado em `docs/GUIA_PLAYBOOK_E_CONTEUDOS.md`):
- Funciona **100% offline** abrindo o `index.html` raiz, com tema claro/escuro, cópia rápida de HEX e blocos de texto (`copyTextFrom`), abas por campanha e checklists persistidos no `localStorage`.
- Possui **Modo Revisor (`Editar Textos`)** via `_shared/playbook.js`, permitindo editar blocos `data-editable` direto no navegador e baixar o HTML ou publicar no servidor PHP via `salvar.php` (autenticação por PIN e gravação atômica restrita a `cp-*/index.html`).

### O que Pode Melhorar e o que Limpar
- [ ] **Pasta vazia:** `04_Reels_Videos/` está com **0 arquivos** (os roteiros estão espalhados em `01_Calendario_Editorial/` ou nas campanhas HTML).
- [ ] **Limpeza em `_temp/`:** `_temp/` contém 7 arquivos de banners/logos de terceiros (`bulenox`, `zero7`, `Apex`, etc.) que não pertencem ao site de campanhas.
- [ ] **Nome de arquivo problemático:** em `03_Carrosseis/PAM/` há uma imagem com nome de ~200 caracteres (`1S-xbPQ8ITOMex...jpeg`); renomear para algo semântico.
- [ ] **Documentação desatualizada:** o `README.md` raiz ainda exibe `TradingPlan_Marketing/` na árvore de diretórios e não reflete a estrutura atual do Playbook.
- [ ] **Segurança do `salvar.php`:** usa senha padrão `tpc2026` no código (`$DEFAULT_PIN`); se estiver publicado na Hostinger, garantir que `TPC_EDITOR_PIN` esteja configurado no hPanel.

---

## 3. Plano de Integração — Alimentar `tpc-marketing-site` com `TradingPlan_Marketing`

O `TradingPlan_Marketing` possui conteúdos novos já estruturados e com relatórios de revisão que ainda não constam nos hubs `cp-*` do `tpc-marketing-site`. Recomenda-se integrar **apenas peças revisadas/aprovadas**, seguindo o mapeamento abaixo:

| Origem em `TradingPlan_Marketing/current/` | Conteúdo Novo Disponível | Destino no `tpc-marketing-site` |
|---|---|---|
| `products/my-quant-trader/` + `myquant-trader/` | `CARROSSEL-02-como-ler-gex.md`, `POST-ESTATICO-01-call-wall-put-wall.md`, `REEL-01-o-que-e-gex.md`, `REEL-03-apresentacao-myquant-pro.md`, `POST-03-mercado-de-opcoes-gex-V2.md` + 9 PNGs | Atualizar `cp-educativos-quant/index.html` (ou criar `cp-myquant-trader/` usando `cp-_template/`) |
| `products/tarot-trader/` | 3 Carrosséis novos (`CARROSSEL-01` a `03`), 3 Posts Estáticos (`POST-ESTATICO-01` a `03`), 4 Roteiros de Reels (`REEL-01` a `04`), 2 Stories (`STORIES-01`, `02`) + 9 artes conceituais | Adicionar novas abas/blocos `.tpc-copy-box` em `cp-tarot-trader/index.html` |
| `products/trading-mindset-discipline/` | **Método STOP ZERO** (`METODO-STOP-ZERO-DOCUMENTO-MESTRE.md`, `SZ-01` a `SZ-03`), `PROTOCOLO-RECONDICIONAMENTO-21-DIAS.md`, `ROTEIROS-AUDIOS-GUIADOS-3-FASES-RESPOSTA-ORIGINAL.md`, `PROMPT-VOZ-ELEVENLABS.md` | Adicionar aba "Método STOP ZERO & Protocolo 21 Dias" em `cp-trading-mindset/index.html` |
| `institutional/` e `products/mytrading-life/` | Versões revisadas `-V2.md` (`POST-01`, `POST-02`, `POST-04`, `POST-05`, `POST-06`) | Atualizar os blocos correspondentes em `cp-ecossistema-30d/index.html` e `03_Carrosseis/TPC/` |
| `products/price-action-master/` | 6 Stories Quiz (`QUIZ-01` a `QUIZ-06` com PNGs e `.md`), carrosséis e roteiros de Reels | Sincronizar e conferir cobertura em `cp-price-action-master/index.html` e povoar `04_Reels_Videos/` |

---

## 4. Próximos Passos Sugeridos para Amanhã
1. **Limpeza e unificação do `TradingPlan_Marketing`:** mesclar `my-quant-trader` + `myquant-trader`, remover zips/archives de `current/`, mover `.ps1` para `tools/` e limpar `_temp/` + `WizTree_*.csv`.
2. **Alimentação do `tpc-marketing-site`:** escolher uma campanha prioritária (ex.: `cp-tarot-trader`, `cp-educativos-quant` ou `cp-trading-mindset`) e converter as peças aprovadas do `TradingPlan_Marketing` para blocos `.tpc-copy-box` no HTML do Playbook.

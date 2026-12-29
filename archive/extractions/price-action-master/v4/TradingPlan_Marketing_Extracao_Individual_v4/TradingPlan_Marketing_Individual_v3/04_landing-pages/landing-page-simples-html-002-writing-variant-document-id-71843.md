---
source_conversation: "Landing Page Simples HTML"
source_conversation_id: "6a3eabf5-44e0-83e9-b40f-d83f07081d8c"
source_message_timestamp_utc: "2026-06-26 16:55:25 UTC"
extraction_status: "source_recovered"
content_type: "landing-pages"
source_role: "assistant"
---

# :::writing{variant="document" id="71843"}

> **Origem:** conversa `Landing Page Simples HTML`  
> **Conversation ID:** `6a3eabf5-44e0-83e9-b40f-d83f07081d8c`  
> **Data da resposta:** 2026-06-26 16:55:25 UTC  
> **Classificação automática inicial:** `landing-pages`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

Reescreva o prompt considerando que eu vou anexar na conversa o arquivo css de cor e tipografia, os logos, favicon e imagens.

## Conteúdo recuperado

:::writing{variant="document" id="71843"}
# Prompt para criação da Landing Page

Crie uma **landing page estática premium** em um único arquivo `index.html`, utilizando apenas **HTML5, CSS3 e JavaScript puro**.

A página será publicada diretamente em:

```text
/public_html/lp/hospitality-v2/
```

Não utilize React, Vue, Tailwind, Bootstrap, jQuery, Vite, Node ou qualquer etapa de build. O projeto deve funcionar simplesmente copiando os arquivos para o servidor.

---

# Objetivo

Criar uma landing page altamente profissional para divulgar e vender o curso **Superyacht Hospitality Crew**, transmitindo exclusividade, sofisticação e confiança.

O objetivo principal é converter visitantes em contatos via WhatsApp.

---

# Arquivos que serão fornecidos nesta conversa

Considere que os seguintes arquivos serão anexados e devem ser utilizados na construção da página:

- arquivo CSS contendo **todas as cores, tipografia, tokens e identidade visual**;
- logotipo da Azimuth Náutica;
- favicon;
- logotipo da certificação International Yacht Training (IYT);
- imagens do curso;
- imagem principal (Hero);
- demais imagens institucionais.

**Não recrie a identidade visual.**

Utilize exatamente as variáveis, fontes, cores e estilos definidos no CSS fornecido.

Caso algum elemento ainda não exista, deixe um placeholder claramente identificado para fácil substituição.

---

# Conteúdo

O conteúdo textual será fornecido posteriormente nesta conversa.

Utilize-o para montar uma página organizada em seções com excelente hierarquia visual.

```
[COLE O CONTEÚDO AQUI]
```

---

# Estrutura sugerida

A página deverá conter, quando fizer sentido para o conteúdo:

- Header
- Hero
- Benefícios
- Sobre o curso
- Público-alvo
- O que será aprendido
- Diferenciais
- Certificação
- Depoimentos (caso existam)
- FAQ (caso exista)
- CTA intermediário
- Footer

---

# Estilo visual

A aparência deve transmitir:

- mercado náutico internacional
- superyachts
- hotelaria de luxo
- treinamento profissional
- elegância
- minimalismo
- alto padrão

Inspirar-se em sites institucionais premium.

Dar preferência para:

- bastante espaço em branco;
- grandes blocos de imagem;
- tipografia elegante;
- cards discretos;
- animações suaves;
- excelente experiência mobile;
- leitura confortável.

---

# CTA

Toda conversão será realizada exclusivamente via WhatsApp.

Não criar formulários.

Todos os botões devem apontar para:

```
https://api.whatsapp.com/send?phone=5512991798966&text=Olá!%20Tenho%20interesse%20no%20curso%20Superyacht%20Hospitality
```

---

# Footer

Manter exatamente estas informações.

## Produção

(Logotipo Azimuth Náutica)

Fale conosco

São Sebastião — Litoral Norte / SP

(12) 9179-8966

contato@azimuthnautica.com.br

@azimuth_escolanautica

---

## Certificação

(Logotipo International Yacht Training Worldwide)

---

# SEO

Configurar:

- title
- meta description
- Open Graph
- Twitter Cards
- favicon
- alt em todas as imagens
- apenas um H1
- HTML semântico

---

# Google Tag Manager

Inserir o container:

```
GTM-MPH2SRH5
```

Adicionar:

- script no `<head>`;
- `<noscript>` logo após abrir o `<body>`.

Ao carregar a página executar:

```javascript
window.dataLayer = window.dataLayer || [];

window.dataLayer.push({
    landing: "hospitality-v2"
});
```

Criar eventos para:

- clique no botão WhatsApp (Hero);
- clique no botão WhatsApp (CTA intermediário);
- clique no botão WhatsApp (Footer);
- scroll de 75%;
- reprodução de vídeo (caso exista).

---

# Código

Escrever código limpo, comentado e organizado.

Separar claramente HTML, CSS e JavaScript.

Utilizar nomes de classes semânticos e fáceis de manter.

Evitar código desnecessário.

Priorizar desempenho, acessibilidade e compatibilidade com navegadores modernos.

---

# Resultado esperado

Entregar uma landing page elegante, moderna, rápida e totalmente responsiva, pronta para ser publicada diretamente no subdiretório:

```
/public_html/lp/hospitality-v2/
```

sem qualquer necessidade de compilação ou build, utilizando os arquivos (CSS, logos, favicon e imagens) anexados nesta conversa como base da identidade visual.
:::

---
source_conversation: "Landing Page Simples HTML"
source_conversation_id: "6a3eabf5-44e0-83e9-b40f-d83f07081d8c"
source_message_timestamp_utc: "2026-06-26 16:46:54 UTC"
extraction_status: "source_recovered"
content_type: "landing-pages"
source_role: "assistant"
---

# :::writing{variant="document" id="58214"}

> **Origem:** conversa `Landing Page Simples HTML`  
> **Conversation ID:** `6a3eabf5-44e0-83e9-b40f-d83f07081d8c`  
> **Data da resposta:** 2026-06-26 16:46:54 UTC  
> **Classificação automática inicial:** `landing-pages`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

Contexto: o prompt é um pedido para o Lovable. mas=creio que não rpecisod e tudo isso para criar uma landing simpels e bonita. Converta o prompt para um pedido de landing page com html autosuficiente para implantar em um subdiretório. A pagina não terá rotas, nem nada complicado. Uma página html bonita para anúncio de curso. Mantenha o pedido de artefatos (logo, tipografia) e footer links de whatsapp como estão. Tb posso subir aqui os arquivos para criar um padrão.

# [Cole o conteúdo] e copie e cole este prompt em NOVO projeto do Lovable.

Crie uma landing page estática para SUPERYACHT HOSPITALITY CREW, a ser hospedada em /lp/hospitality-v2/ dentro de uma pasta `public_html` que contém um WordPress na raiz.

## Stack
- Vite + React + TypeScript (sem SSR)
- Tailwind v4 com tokens semânticos HSL em src/index.css (sem cores hardcoded)
- shadcn/ui sob demanda
- lucide-react para ícones
- Imagens importadas via ES6 (import hero from '@/assets/hero.jpg')

## Identidade visual
- Logo: [anexar arquivo]
- Favicon: [anexar arquivo]
- Logos de parceiros: [anexar arquivos, se houver]
- Paleta e Tipografia: [anexar arquivo]
- Tipografia via <link> no index.html]

## Conteúdo
[COLE O CONTEÚDO AQUI]


### Footer
Produção 
Logo Azimuth Náutica
Fale conosco

São Sebastião — Litoral Norte / SP
(12) 9179-8966
contato@azimuthnautica.com.br
@azimuth_escolanautica

Certificação
Logo International Yacht Training Worldwide

- CTA principal: botão WhatsApp → https://api.whatsapp.com/send?phone=5512991798966&text=Ol%C3%A1%21%20Tenho%20interesse%20no%20curso%20Superyacht%20Hospitality

- Sem formulários de lead (apenas WhatsApp), salvo pedido contrário

## Tracking (GTM compartilhado)
- GTM ID fixo do projeto (mesmo para todas as LPs em /lp/): GTM-MPH2SRH5
- Injete no index.html:
  - <script> do GTM no <head>, logo após <title>
  - <noscript><iframe> do GTM logo após a abertura do <body>
- NÃO instalar Meta Pixel nem GA4 direto no código — disparados via tags dentro do GTM.
- No boot da LP, identifique a landing no dataLayer:
  window.dataLayer = window.dataLayer || [];
  window.dataLayer.push({ landing: 'hospitality-v2' });
- Dispare eventos padrão via dataLayer (sempre incluir { landing: 'hospitality-v2' }):
  - cta_whatsapp_click — { location: 'hero' | 'pricing' | 'footer' }
  - form_submit — se houver formulário
  - scroll_75 — usuário rolou 75% da página
  - video_play — se houver vídeo
- Listar no README os eventos disparados, para configurar as tags no GTM uma única vez.

## SEO
- <title> e <meta description> únicos
- og:title, og:description, og:image, twitter:card
- Favicon configurado
- Alt text em todas as imagens
- Single H1, HTML semântico

## Build & deploy
- Comando: npx vite build --base=/lp/hospitality-v2/
- Incluir .htaccess no dist com:
  RewriteEngine On
  RewriteBase /lp/hospitality-v2/
  RewriteRule ^index\.html$ - [L]
  RewriteCond %{REQUEST_FILENAME} !-f
  RewriteCond %{REQUEST_FILENAME} !-d
  RewriteRule . /lp/hospitality-v2/index.html [L]
  # Cache de assets
  <FilesMatch "\.(js|css|jpg|jpeg|png|webp|svg|woff2)$">
    Header set Cache-Control "public, max-age=31536000, immutable"
  </FilesMatch>
- Empacotar conteúdo de dist/ (não a pasta dist em si) como hospitality-v2-build.zip em /mnt/documents/

## Checklist automático antes de entregar
- index.html referencia assets como /lp/hospitality-v2/assets/...
- GTM presente no <head> e <noscript> no <body>
- dataLayer.push({ landing: 'hospitality-v2' }) no boot
- .htaccess incluído no ZIP com RewriteBase /lp/hospitality-v2/
- Imagens importadas via ES6 aparecem em dist/assets/
- Nenhum caminho começa com ./ ou ../

## Conteúdo recuperado

:::writing{variant="document" id="58214"}
# Prompt para Landing Page HTML Estática (arquivo único)

Crie uma **landing page estática em um único arquivo `index.html`**, sem React, sem Vite, sem frameworks e sem dependências externas (exceto fontes do Google Fonts, se necessário).

A página será hospedada em:

```
/public_html/lp/hospitality-v2/
```

Portanto, todo o projeto deve ser composto apenas por:

```
index.html
/assets/
    logo.png
    favicon.png
    hero.jpg
    parceiros/
```

(Caso existam outros arquivos de imagem, eles deverão ficar dentro da pasta `/assets`.)

---

# Objetivo

Criar uma landing page premium para vender o curso **SUPERYACHT HOSPITALITY CREW**.

O foco é conversão.

Visual elegante, moderno e sofisticado, inspirado no mercado de iates de luxo.

A página deve ser extremamente leve, responsiva e carregar rapidamente.

Não haverá rotas, backend, banco de dados ou JavaScript complexo.

---

# Tecnologias

Utilizar apenas:

- HTML5 semântico
- CSS moderno (interno ou em style.css)
- JavaScript puro apenas para pequenas animações, menu ou tracking
- Flexbox/Grid
- Scroll suave
- Responsividade completa

Não utilizar:

- React
- Vue
- Angular
- Bootstrap
- Tailwind
- jQuery
- Node
- Build
- Vite

A página deve funcionar apenas abrindo o arquivo index.html.

---

# Identidade Visual

Serão enviados posteriormente:

- Logo
- Favicon
- Hero Image
- Logos dos parceiros
- Arquivo de identidade visual
- Paleta de cores
- Tipografia

Esses arquivos deverão ser utilizados para manter um padrão visual consistente.

Caso ainda não existam, utilizar placeholders fáceis de substituir.

---

# Conteúdo

Inserir o conteúdo abaixo exatamente onde indicado.

```
[COLE O CONTEÚDO AQUI]
```

Organizar o conteúdo em seções bem distribuídas, com boa hierarquia visual.

---

# Estilo

Transmitir:

- luxo
- sofisticação
- confiança
- mercado internacional
- super yachts
- hotelaria premium
- alto padrão

Inspirado em sites institucionais modernos.

Utilizar:

- bastante espaço em branco
- tipografia elegante
- animações discretas
- cards modernos
- botões chamativos
- imagens grandes
- boa leitura em celular

---

# CTA

Todos os botões principais deverão abrir:

https://api.whatsapp.com/send?phone=5512991798966&text=Olá!%20Tenho%20interesse%20no%20curso%20Superyacht%20Hospitality

Não criar formulários.

Toda conversão será feita via WhatsApp.

---

# Footer

Manter exatamente estas informações.

---

Produção

Logo Azimuth Náutica

Fale conosco

São Sebastião — Litoral Norte / SP

(12) 9179-8966

contato@azimuthnautica.com.br

@azimuth_escolanautica

---

Certificação

Logo International Yacht Training Worldwide

---

# SEO

Incluir:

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

Inserir o GTM:

```
GTM-MPH2SRH5
```

Adicionar:

- script no head
- noscript logo após abrir body

No carregamento da página executar:

```javascript
window.dataLayer = window.dataLayer || [];
window.dataLayer.push({
    landing: 'hospitality-v2'
});
```

Criar eventos no dataLayer para:

- clique em botão WhatsApp (hero)
- clique em botão WhatsApp (meio)
- clique em botão WhatsApp (footer)
- scroll de 75%
- reprodução de vídeo (caso exista)

---

# Organização

Escrever código limpo, comentado e fácil de editar.

Separar claramente:

- Header
- Hero
- Benefícios
- Conteúdo
- CTA
- Depoimentos (se houver)
- FAQ (se houver)
- Footer

---

# Importante

Os arquivos de identidade visual (logo, tipografia, paleta e demais imagens) serão enviados posteriormente. Estruture o HTML para que seja simples substituir esses assets sem alterar o restante da página.

O resultado esperado é uma landing page profissional, elegante, responsiva e pronta para ser publicada diretamente dentro do subdiretório `/public_html/lp/hospitality-v2/`, sem qualquer etapa de compilação ou build.
:::

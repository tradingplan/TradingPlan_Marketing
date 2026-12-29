---
source_conversation: "TPC website - Mostrar posts do subdomínio na Homepage"
source_conversation_id: "6b05a7c6-112c-83e9-a126-39d6ad639ad1"
source_message_timestamp_utc: "2026-11-24 15:05:48 UTC"
extraction_status: "source_recovered"
content_type: "site-seo"
source_role: "assistant"
---

# Você não precisa manter cópias dos artigos nas duas instalações do WordPress.

> **Origem:** conversa `TPC website - Mostrar posts do subdomínio na Homepage`  
> **Conversation ID:** `6b05a7c6-112c-83e9-a126-39d6ad639ad1`  
> **Data da resposta:** 2026-11-24 15:05:48 UTC  
> **Classificação automática inicial:** `site-seo`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

No website do TPC: [https://tradingplan.com.br/](https://tradingplan.com.br/) existe um bloco que exibe os posts do blog e atualmente estão lá os posts dentro desta instalaçao do wordpress. Acontece que eu movi o blog para uma instalaçao dedicada no subdominio [blog.](https://blog.tradingplan.com.br/)e queria uma forma de mostar neste bloco os posts vendos do subdminio de forma que o usu\ario, ao clicar saia desta instalaçao e entre no blog. No momento mostra os posts da instalaçao principal proque eu fiz a cópia, então aidan existem artigos aqui. Como posso fazer isso? mostar osa rtigos do subdminio?

## Conteúdo recuperado

Sim. E, na verdade, essa é a arquitetura mais adequada para o Trading Plan Club: **manter o site institucional em `tradingplan.com.br` e centralizar a publicação dos artigos em `blog.tradingplan.com.br`, consumindo os artigos do blog no site principal.**

Você não precisa manter cópias dos artigos nas duas instalações do WordPress.

O que precisamos fazer é transformar aquele bloco destacado em um componente que consulta automaticamente os artigos da instalação secundária.

## 1. Como deverá funcionar

<box border radius="lg" padding={3} gap={3}>
  <box background="#102A43" theme="dark" radius="md" padding={3} align="center">
    <title color="#FFFFFF" size="lg">blog.tradingplan.com.br</title>
    <text color="#D5E5F2" size="sm">WordPress dedicado — fonte oficial dos artigos</text>
    <badge color="success">Publicação centralizada</badge>
  </box>
  <box align="center" gap={1}>
    <icon name="arrow-down-up" color="secondary" size="xl"/>
    **API REST do WordPress**
    <text color="secondary" size="xs">Consulta automática dos últimos artigos</text>
  </box>
  <box border radius="md" padding={3} gap={2}>
    <title size="lg">tradingplan.com.br</title>
    **Site institucional**
    <text color="secondary" size="sm">Bloco de artigos do blog</text>
    <grid columns={2} gap={2}>
      {#each ["Artigo 1","Artigo 2","Artigo 3","Artigo 4","Artigo 5","Artigo 6"] as item}
        <grid-item>
          <box background="surface-secondary" radius="md" padding={2}>
            <text weight="medium" size="sm">{item}</text>
            <caption color="secondary">Título e data</caption>
          </box>
        </grid-item>
      {/each}
    </grid>
    <text color="secondary" size="xs">Ao clicar, o visitante é direcionado ao artigo original no subdomínio.</text>
  </box>
</box>

## 2. Minha recomendação: utilizar a API REST do WordPress

O WordPress já oferece uma API nativa que permite consultar os artigos publicados sem instalar plugins adicionais.

O endereço de consulta será:

`https://blog.tradingplan.com.br/wp-json/wp/v2/posts`

Para obter somente os seis artigos mais recentes, por exemplo:

`https://blog.tradingplan.com.br/wp-json/wp/v2/posts?per_page=6&status=publish&_embed`

O parâmetro `_embed` permite trazer informações relacionadas, como imagem destacada e autor, reduzindo a quantidade de consultas necessárias.

A vantagem é que o WordPress já disponibiliza título, link permanente, data, resumo e outros dados dos artigos. Não precisamos duplicar conteúdo nem sincronizar bancos de dados. <Cite refs={["turn618715search0","turn618715search1"]}/>

## 3. Duas formas de implementar

| Solução | Vantagem | Minha avaliação |
|---|---|---|
| Plugin agregador RSS | Pouca programação | Boa para implementação rápida |
| API REST + shortcode PHP | Controle total sobre layout e funcionamento | **Recomendada** |

Eu escolheria a segunda.

Ela permite manter exatamente o desenho que você já tem: duas colunas, três linhas, títulos em destaque, autor e data em azul/turquesa, sem imagens e sem alterar a identidade visual do site.

Também podemos adicionar um cache de 15 minutos, evitando consultar o outro WordPress a cada carregamento da página.

## 4. Implementação recomendada

No WordPress principal (`tradingplan.com.br`):

1. Instale o plugin gratuito **Code Snippets**, caso ainda não tenha uma forma de inserir código PHP.
2. Crie um novo snippet.
3. Cole o código abaixo.
4. Ative o snippet.
5. Na página inicial, substitua o bloco atual por um widget/bloco de shortcode contendo `[tpc_blog_posts]`.

<CodeBlock language="php" editable>
/**
 * Trading Plan Club
 * Exibe os artigos da instalação WordPress do subdomínio Blog.
 */

add_shortcode('tpc_blog_posts', function () {

    $cache_key = 'tpc_external_blog_posts_v1';
    $posts = get_transient($cache_key);

    if (false === $posts) {

        $api_url = 'https://blog.tradingplan.com.br/wp-json/wp/v2/posts?per_page=6&status=publish&orderby=date&order=desc&_embed';

        $response = wp_remote_get($api_url, [
            'timeout' => 8,
            'headers' => [
                'Accept' => 'application/json'
            ]
        ]);

        if (is_wp_error($response)) {
            return '<p>Artigos temporariamente indisponíveis.</p>';
        }

        if (200 !== wp_remote_retrieve_response_code($response)) {
            return '<p>Artigos temporariamente indisponíveis.</p>';
        }

        $posts = json_decode(
            wp_remote_retrieve_body($response),
            true
        );

        if (!is_array($posts)) {
            return '';
        }

        set_transient($cache_key, $posts, 15 * MINUTE_IN_SECONDS);
    }

    if (empty($posts)) {
        return '';
    }

    ob_start();
    ?>

    <div class="tpc-blog-grid">

        <?php foreach ($posts as $post) :

            $title = $post['title']['rendered'] ?? '';
            $link  = $post['link'] ?? '#';
            $date  = $post['date'] ?? '';

            $author = 'Trading Plan';

            if (!empty($post['_embedded']['author'][0]['name'])) {
                $author = $post['_embedded']['author'][0]['name'];
            }

            ?>

            <article class="tpc-blog-item">

                <a href="<?php echo esc_url($link); ?>"
                   target="_blank"
                   rel="noopener">

                    <?php echo wp_kses_post($title); ?>

                </a>

                <div class="tpc-blog-meta">
                    <?php echo esc_html($author); ?>

                    <?php if ($date) : ?>
                        /
                        <?php
                        echo esc_html(
                            wp_date(
                                'j \d\e F \d\e Y',
                                strtotime($date)
                            )
                        );
                        ?>
                    <?php endif; ?>
                </div>

            </article>

        <?php endforeach; ?>

    </div>

    <?php

    return ob_get_clean();
});


/**
 * Estilos do bloco de artigos.
 */

add_action('wp_head', function () {
    ?>

    <style>
        .tpc-blog-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 32px 30px;
            width: 100%;
        }

        .tpc-blog-item {
            min-width: 0;
        }

        .tpc-blog-item a {
            display: block;
            color: #0b2038;
            font-size: 18px;
            font-weight: 700;
            line-height: 1.3;
            text-decoration: none;
        }

        .tpc-blog-item a:hover {
            color: #45bfc3;
        }

        .tpc-blog-meta {
            margin-top: 8px;
            color: #45bfc3;
            font-size: 14px;
            line-height: 1.4;
        }

        @media (max-width: 767px) {
            .tpc-blog-grid {
                grid-template-columns: 1fr;
                gap: 24px;
            }
        }
    </style>

    <?php
});
</CodeBlock>

O código faz o seguinte:

- Busca os seis artigos mais recentes do subdomínio.
- Ordena por data de publicação.
- Recupera o título, autor, data e endereço original.
- Exibe os artigos em duas colunas no desktop.
- Adapta para uma coluna em dispositivos móveis.
- Direciona o visitante diretamente ao artigo publicado no blog.
- Atualiza os dados a cada 15 minutos.

Uma observação: o `target="_blank"` abre os artigos em uma nova aba. Se preferir substituir a página atual, basta removê-lo.

## 5. Cuidados importantes antes de publicar

**1. Testar a API**

Abra este endereço no navegador:

<Link url="https://blog.tradingplan.com.br/wp-json/wp/v2/posts?per_page=6&_embed" title="Testar API REST do Blog Trading Plan"/>

Você deverá visualizar uma resposta JSON com os artigos. Se aparecer uma lista de registros com títulos e links, a comunicação está funcionando.

**2. Evitar conteúdo duplicado no Google**

Como você manteve os artigos na instalação principal, existe uma questão adicional que não devemos ignorar:

- Confirme que os artigos foram efetivamente migrados.
- Configure redirecionamentos 301 dos antigos endereços para os novos, quando os caminhos forem diferentes.
- Depois, retire de publicação as cópias antigas.
- Atualize o sitemap e confira a indexação no Google Search Console.

Não recomendo simplesmente apagar os artigos antigos sem tratar os redirecionamentos.

**3. Não instalar outro WordPress nem criar uma integração complexa.**

A API REST já resolve essa necessidade. É uma funcionalidade nativa do WordPress. <Cite refs={["turn618715search5","turn618715search4"]}/>

## 6. Uma decisão que preciso confirmar

Antes de você implementar, quero confirmar como a página inicial foi construída.

{@body const [builder,setBuilder] = DIL.useState("Elementor")}
{@body const [access,setAccess] = DIL.useState("Sim, tenho acesso ao WordPress principal")}
<box border radius="lg" padding={3} gap={3}>
  **Qual ferramenta você utiliza para construir a página inicial do TradingPlan?**
  <radio-group direction="col" value={builder} onChange={setBuilder}>
    <radio value="Elementor">Elementor</radio>
    <radio value="Gutenberg">Editor Gutenberg (blocos nativos)</radio>
    <radio value="WPBakery">WPBakery</radio>
    <radio value="Tema WordPress com construtor próprio">Construtor do tema WordPress</radio>
    <radio value="Outro / Não sei">Outro / Não sei</radio>
  </radio-group>
  <divider color="subtle"/>
  **Você tem acesso administrativo à instalação principal?**
  <radio-group direction="col" value={access} onChange={setAccess}>
    <radio value="Sim, tenho acesso ao WordPress principal">Sim</radio>
    <radio value="Tenho acesso apenas aos arquivos/código">Apenas arquivos e código</radio>
  </radio-group>
  <button block onClick={()=>GenUI.issueNewTurn("O construtor do site principal é: "+builder+". Acesso: "+access+". Oriente a implementação definitiva do bloco de artigos externos.")}>Confirmar</button>
</box>

Minha intenção é preservar o layout atual, substituir apenas a origem dos dados e deixar o bloco funcionando automaticamente. Não há motivo para reconstruir essa seção inteira.

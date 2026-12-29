---
source_conversation: "TPC website - Mostrar posts do subdomínio na Homepage"
source_conversation_id: "6b05a7c6-112c-83e9-a126-39d6ad639ad1"
source_message_timestamp_utc: "2026-11-24 15:06:32 UTC"
extraction_status: "source_recovered"
content_type: "site-seo"
source_role: "assistant"
---

# Minha recomendação é manter a estrutura visual atual e substituir somente a consulta de conteúdo.

> **Origem:** conversa `TPC website - Mostrar posts do subdomínio na Homepage`  
> **Conversation ID:** `6b05a7c6-112c-83e9-a126-39d6ad639ad1`  
> **Data da resposta:** 2026-11-24 15:06:32 UTC  
> **Classificação automática inicial:** `site-seo`  
> **Nota:** conteúdo preservado do texto da resposta. A classificação por pasta é organizacional e deve ser validada editorialmente.

## Solicitação/contexto imediatamente anterior

O construtor do site principal é: Elementor. Acesso: Sim, tenho acesso ao WordPress principal. Oriente a implementação definitiva do bloco de artigos externos.

## Conteúdo recuperado

Como você utiliza **Elementor e tem acesso administrativo ao WordPress**, podemos implementar isso sem alterar o tema, sem mexer no banco de dados e sem reconstruir a seção.

Minha recomendação é manter a estrutura visual atual e substituir somente a consulta de conteúdo.

A arquitetura definitiva será:

- **Fonte:** `blog.tradingplan.com.br` — instalação dedicada do WordPress.
- **Integração:** API REST nativa do WordPress.
- **Processamento:** shortcode PHP instalado no WordPress principal.
- **Exibição:** widget Shortcode do Elementor.
- **Atualização:** cache de 15 minutos.
- **Destino:** cada título aponta para o endereço original do artigo no subdomínio.

Há um detalhe importante: não vamos utilizar RSS nem copiar artigos para o site principal. O blog será a única fonte de publicação.

## Etapa 1 — Preparar o WordPress principal

Acesse o painel administrativo de `tradingplan.com.br`.

**Instale o Code Snippets**, caso ainda não esteja instalado.

1. Vá em Plugins → Adicionar plugin.
2. Pesquise por Code Snippets.
3. Instale e ative o plugin.
4. Acesse Snippets → Add New.
5. Escolha a opção para adicionar um snippet PHP.

O Code Snippets permite manter esse código independente do tema. Assim, uma atualização do tema não deverá apagar nossa integração.

Documentação: <Link url="https://wordpress.org/plugins/code-snippets/" title="Code Snippets — WordPress"/>.

## Etapa 2 — Criar o componente de integração

Crie um snippet com o nome:

`TPC – External Blog Feed`

Configure para executar em todo o site (Run everywhere).

**Cole o código abaixo, sem adicionar `<?php` no início.**

Esta versão inclui uma proteção adicional: se o subdomínio ficar temporariamente indisponível, o site principal poderá continuar exibindo a última consulta bem-sucedida, por até 24 horas.

<CodeBlock language="php" editable>
/**
 * TRADING PLAN CLUB
 * Integração com o Blog externo via WordPress REST API.
 *
 * Shortcode: [tpc_blog_posts]
 */

if (!defined('ABSPATH')) {
    exit;
}

/**
 * Busca os artigos do WordPress externo.
 */
function tpc_get_external_blog_posts() {

    $cache_key = 'tpc_external_blog_posts_v2';
    $stale_key = 'tpc_external_blog_posts_stale_v2';

    // Cache principal: 15 minutos.
    $posts = get_transient($cache_key);

    if (false !== $posts) {
        return $posts;
    }

    // API REST do blog.
    $api_url = 'https://blog.tradingplan.com.br/wp-json/wp/v2/posts?per_page=6&orderby=date&order=desc&_embed=author';

    $response = wp_remote_get($api_url, [
        'timeout'     => 8,
        'redirection' => 3,
        'headers'     => [
            'Accept' => 'application/json',
        ],
    ]);

    // Se houver erro, utiliza o último cache válido.
    if (is_wp_error($response)) {
        return get_transient($stale_key) ?: [];
    }

    if (200 !== wp_remote_retrieve_response_code($response)) {
        return get_transient($stale_key) ?: [];
    }

    $posts = json_decode(
        wp_remote_retrieve_body($response),
        true
    );

    if (!is_array($posts)) {
        return get_transient($stale_key) ?: [];
    }

    // Guarda os resultados.
    set_transient(
        $cache_key,
        $posts,
        15 * MINUTE_IN_SECONDS
    );

    // Guarda uma cópia de segurança por 24 horas.
    set_transient(
        $stale_key,
        $posts,
        DAY_IN_SECONDS
    );

    return $posts;
}


/**
 * Shortcode para exibição dos artigos.
 */
function tpc_blog_posts_shortcode() {

    $posts = tpc_get_external_blog_posts();

    if (empty($posts)) {
        return '<p>Artigos temporariamente indisponíveis.</p>';
    }

    ob_start();
    ?>

    <div class="tpc-blog-grid">

        <?php foreach ($posts as $post) :

            $title = $post['title']['rendered'] ?? '';
            $link  = $post['link'] ?? '';

            if (!$title || !$link) {
                continue;
            }

            $author = 'Trading Plan';

            if (!empty($post['_embedded']['author'][0]['name'])) {
                $author = $post['_embedded']['author'][0]['name'];
            }

            $formatted_date = '';

            if (!empty($post['date'])) {

                try {
                    $post_date = new DateTimeImmutable(
                        $post['date'],
                        wp_timezone()
                    );

                    $formatted_date = wp_date(
                        'j \d\e F \d\e Y',
                        $post_date->getTimestamp(),
                        wp_timezone()
                    );

                } catch (Exception $e) {
                    $formatted_date = '';
                }
            }

            ?>

            <article class="tpc-blog-item">

                <a class="tpc-blog-title"
                   href="<?php echo esc_url($link); ?>">

                    <?php echo wp_kses_post($title); ?>

                </a>

                <div class="tpc-blog-meta">

                    <?php echo esc_html($author); ?>

                    <?php if ($formatted_date) : ?>
                        / <?php echo esc_html($formatted_date); ?>
                    <?php endif; ?>

                </div>

            </article>

        <?php endforeach; ?>

    </div>

    <?php

    return ob_get_clean();
}

add_shortcode(
    'tpc_blog_posts',
    'tpc_blog_posts_shortcode'
);


/**
 * CSS do componente.
 */
function tpc_blog_posts_styles() {
    ?>

    <style id="tpc-blog-styles">

        .tpc-blog-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            column-gap: 30px;
            row-gap: 32px;
            width: 100%;
        }

        .tpc-blog-item {
            min-width: 0;
            margin: 0;
        }

        .tpc-blog-title {
            display: block;
            color: #0b2038;
            font-size: 18px;
            font-weight: 700;
            line-height: 1.3;
            text-decoration: none;
            transition: color 0.2s ease;
        }

        .tpc-blog-title:hover {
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
                row-gap: 24px;
            }

            .tpc-blog-title {
                font-size: 16px;
            }

        }

    </style>

    <?php
}

add_action(
    'wp_head',
    'tpc_blog_posts_styles'
);
</CodeBlock>

Depois de colar:

1. Salve o snippet.
2. Ative-o.
3. Confirme que não apareceu nenhuma mensagem de erro PHP.

**Importante:** os títulos serão links para os artigos originais, abrindo na mesma aba. A data utiliza o fuso horário configurado no WordPress principal para a apresentação.

## Etapa 3 — Inserir o shortcode no Elementor

Agora vamos substituir o conteúdo antigo.

1. Acesse **Páginas → Página inicial → Editar com Elementor**.
2. Localize a seção dos artigos, aquela que aparece na imagem original.
3. Mantenha a coluna esquerda com o banner de Mesas Proprietárias.
4. Na coluna direita, mantenha o título `ARTIGOS DO BLOG`.
5. Remova os seis elementos que exibem os artigos antigos.
6. Arraste o widget **Shortcode** para a área onde estavam os artigos.
7. No campo Shortcode, insira:

<box border radius="md" padding={3} gap={2}>
  <row align="center" justify="between">
    **Shortcode**
    <badge color="success">Copiar</badge>
  </row>
  <row align="center">
    <title size="xl" color="default">[tpc_blog_posts]</title>
    <spacer/>
    <button size="sm" onClick={() => GenUI.copy("[tpc_blog_posts]")}><icon name="copy" size="sm"/> Copiar</button>
  </row>
</box>

8. Atualize a página e abra o site em uma nova aba para conferir o resultado.

O Elementor possui um widget próprio para executar shortcodes, portanto não precisamos de JavaScript ou de um widget HTML personalizado. <Cite refs={["turn278356search0","turn278356search2"]}/>

<AsyncImage query="Elementor editor WordPress shortcode widget settings panel shortcode field" aspectRatio="16:9" width="100%" fit="contain"/>

## Etapa 4 — Testes de funcionamento

Antes de considerar concluído, faça estes testes:

| Teste | Resultado esperado |
|---|---|
| Abrir API REST | Retornar JSON com artigos |
| Abrir página principal | Exibir seis artigos |
| Clicar em um título | Abrir artigo no blog |
| Publicar novo artigo | Aparecer após atualização do cache |
| Acessar pelo celular | Exibir uma coluna |
| Blog temporariamente indisponível | Exibir último cache válido |

Primeiro, teste diretamente esta URL:

<Link url="https://blog.tradingplan.com.br/wp-json/wp/v2/posts?per_page=6&orderby=date&order=desc&_embed=author" title="Verificar os seis artigos na API REST"/>.

Não consegui confirmar a resposta dessa URL pelo meu acesso de consulta. Por isso, a validação direta no navegador é uma etapa obrigatória.

Se o resultado for JSON, a API está acessível publicamente. Se retornar erro 403, 404 ou 5xx, precisamos resolver isso antes de investigar o Elementor.

**Depois da instalação:** limpe o cache do WordPress, do plugin de cache (se houver), da hospedagem e do Elementor. Em Elementor → Ferramentas, execute a opção de regenerar CSS e dados, se disponível.

## Etapa 5 — Limpeza da instalação antiga

Depois de confirmar que tudo está funcionando, faça a migração editorial corretamente:

1. Mantenha os artigos originais no subdomínio.
2. Identifique as cópias que permaneceram no WordPress principal.
3. Configure redirecionamentos 301 dos endereços antigos para os novos correspondentes.
4. Retire as cópias antigas de publicação.
5. Atualize o sitemap do site principal e do blog.
6. Verifique a indexação no Google Search Console.

Não deixe duas versões públicas do mesmo artigo competindo nos resultados de busca.

---

## Resultado arquitetural

<box border radius="lg" padding={3} gap={2}>
  <row align="center" gap={2}>
    <icon name="check-circle-filled" color="success" size="lg"/>
    **Arquitetura definida**
  </row>
  | Componente | Responsabilidade |
  |---|---|
  | TradingPlan.com.br | Institucional e apresentação |
  | Blog.tradingplan.com.br | Publicação e gestão editorial |
  | REST API | Comunicação entre instalações |
  | PHP Shortcode | Consulta e apresentação |
  | Elementor | Composição visual |
  | Cache | Desempenho e disponibilidade |
</box>

**Uma melhoria futura:** podemos transformar esse shortcode em um pequeno plugin próprio chamado `Trading Plan Blog Connector`, com configurações para quantidade de artigos, categorias, cores, cache e layout. Isso evitaria deixar a integração dependente de snippets avulsos e permitiria reutilizá-la em outras páginas do ecossistema.

Minha recomendação, entretanto, é implementar primeiro o shortcode, validar o funcionamento e só depois transformar em plugin. Não crie uma camada de software antes de comprovar que ela é necessária.

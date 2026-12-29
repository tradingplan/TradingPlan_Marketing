# Auditoria inicial de assets

- O mapa de assets da exportação lista 780 arquivos com nomes originais.
- Nas 24 conversas prioritárias, foram identificadas 36 referências a assets visuais em mensagens.
- Os 36 pointers usam identificadores `sediment://` ou `file-service://`; esses identificadores não correspondem diretamente aos nomes de arquivo do ZIP. Portanto, não marcar os binários correspondentes como recuperados.
- Foi possível recuperar um ZIP de templates de redes sociais (`trading-plan-redes-sociais.zip`) embutido no arquivo de exportação. Ele contém 20 imagens de formatos para Instagram, Facebook, X, TikTok e YouTube e um README.
- O inventário completo de nomes está em `export-asset-map.csv`; a relação das referências visuais das conversas está em `asset-pointer-inventory.csv`.
- Os nomes dos assets não provam que foram publicados ou aprovados. São pistas de identificação, não status editorial.

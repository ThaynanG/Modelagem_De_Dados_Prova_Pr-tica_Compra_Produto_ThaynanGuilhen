SELECT
    c.id_compra,
    p.descricao_produto,
    cp.quantidade_produto,
    cp.valor_parcial
FROM
    compra_produto cp
JOIN
    compra c ON cp.id_compra = c.id_compra
JOIN
    produto p ON cp.id_produto = p.id_produto
ORDER BY
    c.id_compra, p.id_produto;
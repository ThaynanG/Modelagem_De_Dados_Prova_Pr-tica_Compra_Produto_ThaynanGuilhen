SELECT
    cl.id_cliente,
    cl.nome_cliente,
    COUNT(c.id_compra) AS total_compras
FROM
    cliente cl
JOIN
    compra c ON cl.id_cliente = c.id_cliente
GROUP BY
    cl.id_cliente, cl.nome_cliente
HAVING
    COUNT(c.id_compra) > 1
ORDER BY
    total_compras DESC;
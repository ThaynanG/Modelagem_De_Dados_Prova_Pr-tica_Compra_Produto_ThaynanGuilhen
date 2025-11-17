SELECT 
    cl.nome_cliente,
    a.nome_atendente,
    SUM(cp.valor_parcial) AS valor_total_compra
FROM 
    compra c
JOIN 
    cliente cl ON c.id_cliente = cl.id_cliente
JOIN 
    atendente a ON c.id_atendente = a.id_atendente
JOIN 
    compra_produto cp ON c.id_compra = cp.id_compra
GROUP BY 
    c.id_compra, cl.nome_cliente, a.nome_atendente
ORDER BY 
    c.id_compra;
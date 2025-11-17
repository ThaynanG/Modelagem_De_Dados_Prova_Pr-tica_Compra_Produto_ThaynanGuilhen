SELECT 
    SUM(cp.valor_parcial) AS total_geral_vendas
FROM 
    compra_produto cp;

SELECT 
    descricao_produto,
    valor_unitario_produto
FROM 
    produto
WHERE 
    valor_unitario_produto = (
        SELECT MAX(valor_unitario_produto) FROM produto
    );

SELECT 
    a.nome_atendente,
    COUNT(c.id_compra) AS total_vendas
FROM 
    atendente a
LEFT JOIN 
    compra c ON a.id_atendente = c.id_atendente
GROUP BY 
    a.nome_atendente
ORDER BY 
    total_vendas DESC;

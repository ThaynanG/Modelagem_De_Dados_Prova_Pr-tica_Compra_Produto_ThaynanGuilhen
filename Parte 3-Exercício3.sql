SELECT
    c.id_compra,
    cl.nome_cliente,
    a.nome_atendente,
    c.dt_pagamento_compra,
    c.valor_compra
FROM
    compra c
JOIN
    cliente cl ON c.id_cliente = cl.id_cliente
JOIN
    atendente a ON c.id_atendente = a.id_atendente
WHERE
    c.dt_pagamento_compra > '2025-11-12'
ORDER BY
    c.dt_pagamento_compra;
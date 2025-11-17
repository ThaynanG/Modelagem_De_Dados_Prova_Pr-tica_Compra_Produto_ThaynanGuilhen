

CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    dt_nasc_cliente DATE,
    cpf_cliente VARCHAR(11),
    nome_cliente VARCHAR(100),
    email_cliente VARCHAR(100),
    telefone_cliente VARCHAR(15),
    cep_cliente VARCHAR(8),
    endereco_cliente VARCHAR(150)
);

CREATE TABLE atendente (
    id_atendente SERIAL PRIMARY KEY,
    nome_atendente VARCHAR(100),
    matricula_atendente VARCHAR(10),
    cpf_atendente VARCHAR(11),
    pis_atendente VARCHAR(11),
    cep_atendente VARCHAR(8),
    telefone_atendente VARCHAR(15),
    endereco_atendente VARCHAR(150),
    email_atendente VARCHAR(100)
);

CREATE TABLE produto (
    id_produto SERIAL PRIMARY KEY,
    marca_produto VARCHAR(50),
    valor_unitario_produto DECIMAL(10,2),
    descricao_produto VARCHAR(150)
);

CREATE TABLE compra (
    id_compra SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES cliente(id_cliente),
    id_atendente INT REFERENCES atendente(id_atendente),
    dt_pagamento_compra DATE,
    valor_compra DECIMAL(10,2),
    forma_pagamento_compra VARCHAR(20),
    hora_pagamento_compra TIME
);

CREATE TABLE compra_produto (
    id_compra INT REFERENCES compra(id_compra),
    id_produto INT REFERENCES produto(id_produto),
    quantidade_produto INT,
    valor_parcial DECIMAL(10,2)
);


INSERT INTO cliente (id_cliente, dt_nasc_cliente, cpf_cliente, nome_cliente, email_cliente, telefone_cliente, cep_cliente, endereco_cliente)
VALUES
(1, '1990-05-15', '12345678901', 'Lucas Ferreira', 'lucas.ferreira@email.com', '6599999001', '78000001', 'Rua das Palmeiras, 100'),
(2, '1985-11-22', '98765432100', 'Mariana Souza', 'mariana.souza@email.com', '6598888112', '78000002', 'Avenida Central, 200'),
(3, '2000-03-08', '11122233344', 'Carlos Mendes', 'carlos.mendes@email.com', '6597777223', '78000003', 'Rua do Sol, 300');


INSERT INTO atendente (id_atendente, nome_atendente, matricula_atendente, cpf_atendente, pis_atendente, cep_atendente, telefone_atendente, endereco_atendente, email_atendente)
VALUES
(1, 'Ana Silva', 'MAT1001', '12345678900', '12345678901', '78000000', '6599999001', 'Rua das Flores, 123', 'ana.silva@email.com'),
(2, 'Bruno Souza', 'MAT1002', '98765432100', '98765432101', '78005111', '6598888112', 'Avenida Central, 456', 'bruno.souza@email.com'),
(3, 'Carla Mendes', 'MAT1003', '11122233344', '11122233445', '78010222', '6597777223', 'Rua do Sol, 789', 'carla.mendes@email.com');


INSERT INTO produto (id_produto, marca_produto, valor_unitario_produto, descricao_produto)
VALUES
(1, 'Samsung', 1500.00, 'Smartphone Galaxy S21 128GB'),
(2, 'Apple', 4500.00, 'iPhone 14 256GB'),
(3, 'LG', 1200.00, 'Smart TV 43" Full HD');


INSERT INTO compra (id_compra, id_cliente, id_atendente, dt_pagamento_compra, valor_compra, forma_pagamento_compra, hora_pagamento_compra)
VALUES
(1, 1, 1, '2025-11-11', 3000.00, 'Cartão', '10:30:00'),
(2, 2, 2, '2025-11-12', 4500.00, 'Dinheiro', '14:15:00'),
(3, 3, 3, '2025-11-13', 3600.00, 'Pix', '09:45:00');


INSERT INTO compra_produto (id_compra, id_produto, quantidade_produto, valor_parcial)
VALUES
(1, 1, 2, 3000.00),
(2, 2, 1, 4500.00),
(3, 3, 3, 3600.00);


SELECT cl.nome_cliente, a.nome_atendente, SUM(cp.valor_parcial) AS valor_total_compra
FROM compra c
JOIN cliente cl ON c.id_cliente = cl.id_cliente
JOIN atendente a ON c.id_atendente = a.id_atendente
JOIN compra_produto cp ON c.id_compra = cp.id_compra
GROUP BY c.id_compra, cl.nome_cliente, a.nome_atendente
ORDER BY c.id_compra;


SELECT c.id_compra, p.descricao_produto, cp.quantidade_produto, cp.valor_parcial
FROM compra_produto cp
JOIN compra c ON cp.id_compra = c.id_compra
JOIN produto p ON cp.id_produto = p.id_produto
ORDER BY c.id_compra;


SELECT c.id_compra, cl.nome_cliente, a.nome_atendente, c.dt_pagamento_compra, c.valor_compra
FROM compra c
JOIN cliente cl ON c.id_cliente = cl.id_cliente
JOIN atendente a ON c.id_atendente = a.id_atendente
WHERE c.dt_pagamento_compra > '2025-11-12';


SELECT cl.id_cliente, cl.nome_cliente, COUNT(c.id_compra) AS total_compras
FROM cliente cl
JOIN compra c ON cl.id_cliente = c.id_cliente
GROUP BY cl.id_cliente, cl.nome_cliente
HAVING COUNT(c.id_compra) > 1;



ALTER TABLE produto ADD COLUMN estoque INTEGER;
UPDATE produto SET estoque = 100;
UPDATE cliente SET email_cliente = 'carla.mends@novoemail.com' WHERE nome_cliente = 'Carla Mendes';

SELECT SUM(valor_parcial) AS total_geral_vendas FROM compra_produto;


SELECT descricao_produto, valor_unitario_produto
FROM produto
WHERE valor_unitario_produto = (SELECT MAX(valor_unitario_produto) FROM produto);


SELECT a.nome_atendente, COUNT(c.id_compra) AS total_vendas
FROM atendente a
LEFT JOIN compra c ON a.id_atendente = c.id_atendente
GROUP BY a.nome_atendente
ORDER BY total_vendas DESC;

INSERT INTO atendente(
    id_atendente, nome_atendente, matricula_atendente, cpf_atendente, 
    pis_atendente, cep_atendente, telefone_atendente, endereco_atendente, 
    email_atendente)
VALUES
(4, 'Ana Silva', 'MAT1004', '12345678900', '12345678901', '78000000', '6599999004', 'Rua das Flores, 123', 'ana.silva@email.com'),
(5, 'Bruno Souza', 'MAT1005', '98765432100', '98765432101', '78005111', '6598888115', 'Avenida Central, 456', 'bruno.souza@email.com'),
(6, 'Carla Mendes', 'MAT1006', '11122233344', '11122233445', '78010222', '6597777226', 'Rua do Sol, 789', 'carla.mendes@email.com');



INSERT INTO cliente(
    id_cliente, dt_nasc_cliente, cpf_cliente, nome_cliente, email_cliente, 
    telefone_cliente, cep_cliente, endereco_cliente)
VALUES
(1, '1990-05-15', '12345678901', 'Lucas Ferreira', 'lucas.ferreira@email.com', '6599999001', '78000001', 'Rua das Palmeiras, 100'),
(2, '1985-11-22', '98765432100', 'Mariana Souza', 'mariana.souza@email.com', '6598888112', '78000002', 'Avenida Central, 200'),
(3, '2000-03-08', '11122233344', 'Carlos Mendes', 'carlos.mendes@email.com', '6597777223', '78000003', 'Rua do Sol, 300');


INSERT INTO compra(
    id_compra, id_cliente, id_atendente, dt_pagamento_compra, valor_compra, 
    forma_pagamento_compra, hora_pagamento_compra)
VALUES
(1, 1, 1, '2025-11-11', 250.75, 'Cartão', '10:30:00'),
(2, 2, 2, '2025-11-12', 120.50, 'Dinheiro', '14:15:00'),
(3, 3, 3, '2025-11-13', 340.00, 'Pix', '09:45:00');


INSERT INTO produto(
    id_produto, marca_produto, valor_unitario_produto, descricao_produto)
VALUES
(1, 'Samsung', 1500.00, 'Smartphone Galaxy S21 128GB'),
(2, 'Apple', 4500.00, 'iPhone 14 256GB'),
(3, 'LG', 1200.00, 'Smart TV 43" Full HD');



INSERT INTO compra_produto(
    id_compra, id_produto, quantidade_produto, valor_parcial)
VALUES
(1, 1, 2, 3000.00),  -- Compra 1 com 2 unidades do produto 1
(2, 2, 1, 4500.00),  -- Compra 2 com 1 unidade do produto 2
(3, 3, 3, 3600.00);  -- Compra 3 com 3 unidades do produto 3


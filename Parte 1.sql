-- Geração de Modelo físico
-- Sql ANSI 2003 - brModelo.



CREATE TABLE Cliente (
id_cliente integer PRIMARY KEY,
dt_nasc_cliente date,
cpf_cliente varchar(11),
nome_cliente varchar(70),
email_cliente varchar(70),
telefone_cliente varchar(12),
cep_cliente varchar(8),
endereco_cliente varchar(80)
)

CREATE TABLE Compra (
id_compra integer PRIMARY KEY,
id_cliente integer,
id_atendente integer,
dt_pagamento_compra Date,
valor_compra DECIMAL,
forma_pagamento_compra varchar(11),
hora_pagamento_compra time stamp,
FOREIGN KEY(id_cliente) REFERENCES Cliente (id_cliente)
)

CREATE TABLE Atendente (
id_atendente integer PRIMARY KEY,
nome_atendente varchar(80),
matricula_atendente varchar(11),
cpf_atendente varchar(11),
pis_atendente varchar(11),
cep_atendente varchar(8),
telefone_atendente varchar(12),
endereco_atendente varchar(80),
email_atendente varchar(80)
)

CREATE TABLE Compra_Produto (
id_compra integer,
id_produto integer,
quantidade_produto INT,
valor_parcial DECIMAL,
FOREIGN KEY(id_compra) REFERENCES Compra (id_compra)
)

CREATE TABLE Produto (
id_produto integer PRIMARY KEY,
marca_produto varchar(20),
valor_unitario_produto DECIMAL,
descricao_produto varchar(300)
)

ALTER TABLE Compra ADD FOREIGN KEY(id_atendente) REFERENCES Atendente (id_atendente)
ALTER TABLE Compra_Produto ADD FOREIGN KEY(id_produto) REFERENCES Produto (id_produto)

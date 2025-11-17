ALTER TABLE produto
ADD COLUMN estoque INTEGER;

UPDATE produto
SET estoque = 100;

UPDATE cliente
SET email_cliente = 'carlos.mendes@novoemail.com'
WHERE nome_cliente = 'Carlos Mendes';
CREATE TABLE vendas (
    id SERIAL PRIMARY KEY,
    produto VARCHAR(50),
    categoria VARCHAR(30),
    vendedor VARCHAR(30),
    quantidade INT,
    preco_unitario DECIMAL(10,2),
    data_venda DATE
);

INSERT INTO vendas (produto, categoria, vendedor, quantidade, preco_unitario, data_venda) VALUES
('Notebook', 'Eletrônicos', 'Carlos', 5, 3500.0, '2025-01-10'),
('Smartphone', 'Eletrônicos', 'Ana', 10, 1800.0, '2025-01-12'),
('Geladeira', 'Eletrodomésticos', 'João', 3, 2800.0, '2025-01-15'),
('Fogão', 'Eletrodomésticos', 'Maria', 7, 1200.0, '2025-01-18'),
('Mesa', 'Móveis', 'Pedro', 4, 900.0, '2025-02-01'),
('Cadeira', 'Móveis', 'Ana', 12, 300.0, '2025-02-03'),
('Notebook', 'Eletrônicos', 'Carlos', 2, 3500.0, '2025-02-05'),
('Smartphone', 'Eletrônicos', 'João', 6, 1800.0, '2025-02-07'),
('Geladeira', 'Eletrodomésticos', 'Maria', 1, 2800.0, '2025-02-10'),
('Fogão', 'Eletrodomésticos', 'Pedro', 5, 1200.0, '2025-02-12');

SELECT categoria, SUM(quantidade * preco_unitario) AS total_vendas
FROM vendas
WHERE EXTRACT(MONTH FROM data_venda) = 1 GROUP BY categoria;

SELECT categoria, AVG(preco_unitario) AS media_preco FROM vendas
GROUP BY categoria;

SELECT vendedor, COUNT(*) AS total_vendas FROM vendas
GROUP BY vendedor;

SELECT produto, quantidade FROM vendas ORDER BY quantidade
DESC LIMIT 1;

SELECT categoria, SUM(quantidade * preco_unitario) AS total_vendas
FROM vendas GROUP BY categoria;

SELECT produto, EXTRACT(MONTH FROM data_venda) AS mes, SUM(quantidade * preco_unitario) AS receita_total FROM vendas
GROUP BY produto, mes ORDER BY produto, mes;

SELECT categoria, MIN(preco_unitario) AS menor_preco, MAX(preco_unitario)
AS maior_preco FROM vendas GROUP BY categoria;

SELECT vendedor, SUM(quantidade) AS total_quantidade FROM vendas
GROUP BY vendedor;

SELECT produto, AVG(quantidade * preco_unitario) AS media_faturamento
FROM vendas GROUP BY produto;

SELECT EXTRACT(MONTH FROM data_venda) AS mes,
SUM(quantidade * preco_unitario) AS total_vendas FROM vendas
GROUP BY mes ORDER BY mes;
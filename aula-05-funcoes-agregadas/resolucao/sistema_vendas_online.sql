-- Aula 05 - Atividade prática: sistema de vendas online (resolução corrigida)
-- Banco: vendas_online

-- ===== Entrega 2: criação das tabelas =====

create table clientes (
	id serial primary key,
	nome varchar (100) not null,
	email varchar (100) not null,
	endereco varchar (100) not null
);

create table categorias (
	id serial primary key,
	nome varchar (100) not null
);

create table produtos (
	id serial primary key,
	nome varchar (100) not null,
	categoria_id integer not null references categorias (id),
	quantidade integer not null,
	preco numeric (10,2) not null
);

create table pedidos (
	id serial primary key,
	data date not null,
	cliente_id integer not null references clientes (id),
	valor_total numeric (10,2) not null
);

create table itens_pedido (
	id serial primary key,
	pedido_id integer not null references pedidos (id),
	produto_id integer not null references produtos (id),
	quantidade integer not null,
	valor_unitario numeric (10,2) not null,
	valor_total numeric (10,2) not null
);


-- ===== Entrega 3: dados =====

-- O id é gerado pelo serial (1, 2, 3...), na ordem das linhas.
-- Por isso as linhas de cada INSERT seguem a ordem dos ids usados nas chaves estrangeiras abaixo.

INSERT INTO clientes (nome, email, endereco) VALUES
('João Silva', 'joao.silva@email.com', 'Rua A, 123'),             -- id 1
('Maria Oliveira', 'maria.oliveira@email.com', 'Avenida B, 456'), -- id 2
('Carlos Pereira', 'carlos.pereira@email.com', 'Rua C, 789'),     -- id 3
('Ana Souza', 'ana.souza@email.com', 'Praça D, 101'),             -- id 4
('Felipe Lima', 'felipe.lima@email.com', 'Rua E, 202');           -- id 5

INSERT INTO categorias (nome) VALUES
('Tênis Esportivos'),      -- id 1
('Sapatos Sociais'),       -- id 2
('Botas'),                 -- id 3
('Chinelos e Sandálias'),  -- id 4
('Calçados Casuais');      -- id 5

INSERT INTO produtos (nome, categoria_id, quantidade, preco) VALUES
('Nike Air Max 270', 1, 50, 750.00),           -- id 1
('Adidas Ultraboost', 1, 30, 850.00),          -- id 2
('Mizuno Wave Rider 24', 1, 40, 600.00),       -- id 3
('Oxford Clássico', 2, 60, 350.00),            -- id 4
('Sapato Derby', 2, 50, 400.00),               -- id 5
('Bota Timberland', 3, 35, 800.00),            -- id 6
('Bota de Couro Dr. Martens', 3, 25, 950.00),  -- id 7
('Chinelos Havaianas', 4, 100, 30.00),         -- id 8
('Sandália Anabela', 4, 80, 120.00),           -- id 9
('Tênis Casual Vans Old Skool', 5, 60, 220.00);-- id 10

-- 5 pedidos; o valor_total de cada um é a soma dos seus itens (conferido abaixo, na tabela itens_pedido).
INSERT INTO pedidos (data, cliente_id, valor_total) VALUES
('2025-09-01', 1, 1100.00),  -- id 1: 750 + 350
('2025-09-02', 2, 1250.00),  -- id 2: 850 + 400
('2025-09-03', 3, 830.00),   -- id 3: 800 + 30
('2025-09-04', 4, 1070.00),  -- id 4: 950 + 120
('2025-09-05', 5, 370.00);   -- id 5: 220 + 30 + 120

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, valor_unitario, valor_total) VALUES
(1, 1, 1, 750.00, 750.00),  -- id 1:  Nike Air Max 270
(1, 4, 1, 350.00, 350.00),  -- id 2:  Oxford Clássico
(2, 2, 1, 850.00, 850.00),  -- id 3:  Adidas Ultraboost
(2, 5, 1, 400.00, 400.00),  -- id 4:  Sapato Derby
(3, 6, 1, 800.00, 800.00),  -- id 5:  Bota Timberland
(3, 8, 1, 30.00, 30.00),    -- id 6:  Chinelos Havaianas
(4, 7, 1, 950.00, 950.00),  -- id 7:  Bota de Couro Dr. Martens
(4, 9, 1, 120.00, 120.00),  -- id 8:  Sandália Anabela
(5, 10, 1, 220.00, 220.00), -- id 9:  Tênis Casual Vans Old Skool
(5, 8, 1, 30.00, 30.00),    -- id 10: Chinelos Havaianas
(5, 9, 1, 120.00, 120.00);  -- id 11: Sandália Anabela


-- ===== Entrega 4: consultas =====

--1 Quantos pedidos cada cliente já fez?
SELECT c.nome AS clientes, COUNT(p.id) AS total_pedidos
FROM clientes c
LEFT JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.nome
ORDER BY total_pedidos DESC, c.nome;


--2 Qual o valor total gasto por cada cliente?
SELECT c.nome AS cliente, SUM(p.valor_total) AS total_gasto
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.nome
ORDER BY total_gasto DESC, c.nome;


--3 Qual o produto mais vendido em quantidade?
-- Dois produtos empatam (Chinelos Havaianas e Sandália Anabela, 2 unidades cada);
-- o desempate por nome faz o LIMIT 1 devolver sempre a mesma linha.
SELECT pr.nome AS produto, SUM(ip.quantidade) AS total_vendido
FROM produtos pr
JOIN itens_pedido ip ON pr.id = ip.produto_id
GROUP BY pr.nome
ORDER BY total_vendido DESC, pr.nome
LIMIT 1;


--3 (alternativa) Todos os produtos empatados na primeira posição
SELECT pr.nome AS produto, SUM(ip.quantidade) AS total_vendido
FROM produtos pr
JOIN itens_pedido ip ON pr.id = ip.produto_id
GROUP BY pr.nome
ORDER BY total_vendido DESC
FETCH FIRST 1 ROWS WITH TIES;


--4 Qual a média de valor dos pedidos por cliente?
SELECT  c.nome AS cliente,  ROUND(AVG(p.valor_total), 2) AS media_pedidos
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.nome
ORDER BY media_pedidos DESC, c.nome;


--5 Total de vendas por categoria de produto
SELECT cat.nome AS categoria, SUM(ip.valor_total) AS total_vendas
FROM categorias cat
JOIN produtos pr ON cat.id = pr.categoria_id
JOIN itens_pedido ip ON pr.id = ip.produto_id
GROUP BY cat.nome
ORDER BY total_vendas DESC, cat.nome;


--6 Quais clientes já gastaram mais de R$ 1000? (usar HAVING)
SELECT c.nome AS cliente, SUM(p.valor_total) AS total_gasto
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.nome
HAVING SUM(p.valor_total) > 1000
ORDER BY total_gasto DESC, c.nome;


-- Conferência: o valor_total de cada pedido deve ser igual à soma dos seus itens (a coluna "diferenca" deve ser 0 em todas as linhas)
SELECT p.id AS pedido, p.valor_total, COALESCE(SUM(i.valor_total), 0) AS soma_dos_itens,
       p.valor_total - COALESCE(SUM(i.valor_total), 0) AS diferenca,
       COUNT(i.id) AS qtd_itens
FROM pedidos p
LEFT JOIN itens_pedido i ON i.pedido_id = p.id
GROUP BY p.id, p.valor_total
ORDER BY p.id;

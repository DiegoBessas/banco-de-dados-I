create table clientes(
	id serial primary key,
	nome varchar (100) not null,
	email varchar (100) not null,
	endereco varchar (100) not null
)

create table categorias (
	id serial primary key,
	nome varchar (100) not null
)

create table produtos (
	id serial primary key,
	nome varchar (100) not null,
	categorias_id integer not null references categorias (id),
	quantidade integer not null,
	preco numeric (10,2) not null
)

create table pedidos (
	id serial primary key,
	data date not null,
	cliente_id integer not null references clientes (id),
	valor_total numeric (10,2) not null
)

create table itens_pedido (
	id serial primary key,
	pedido_id integer not null references pedidos (id),
	produto_id integer not null references produtos (id),
	quantidade integer not null,
	valor_unitario numeric (10,2) not null,
	valor_total numeric (10,2) not null
)

INSERT INTO clientes (id, nome, email, endereco) VALUES
(1, 'João Silva', 'joao.silva@email.com', 'Rua A, 123'),
(2, 'Maria Oliveira', 'maria.oliveira@email.com', 'Avenida B, 456'),
(3, 'Carlos Pereira', 'carlos.pereira@email.com', 'Rua C, 789'),
(4, 'Ana Souza', 'ana.souza@email.com', 'Praça D, 101'),
(5, 'Felipe Lima', 'felipe.lima@email.com', 'Rua E, 202')

INSERT INTO categorias (id, nome) VALUES
(1, 'Tênis Esportivos'),
(2, 'Sapatos Sociais'),
(3, 'Botas'),
(4, 'Chinelos e Sandálias'),
(5, 'Calçados Casuais')

INSERT INTO produtos (id, nome, categorias_id, quantidade, preco) VALUES
(1, 'Nike Air Max 270', 1, 50, 750.00),
(2, 'Adidas Ultraboost', 1, 30, 850.00),
(3, 'Mizuno Wave Rider 24', 1, 40, 600.00),
(4, 'Oxford Clássico', 2, 60, 350.00),
(5, 'Sapato Derby', 2, 50, 400.00),
(6, 'Bota Timberland', 3, 35, 800.00),
(7, 'Bota de Couro Dr. Martens', 3, 25, 950.00),
(8, 'Chinelos Havaianas', 4, 100, 30.00),
(9, 'Sandália Anabela', 4, 80, 120.00),
(10, 'Tênis Casual Vans Old Skool', 5, 60, 220.00)

INSERT INTO pedidos (id, data, cliente_id, valor_total) VALUES
(6, '2025-09-05', 5, 1100.00)
(1, '2025-09-01', 1, 2200.00),
(2, '2025-09-02', 2, 1600.00),
(3, '2025-09-03', 3, 800.00),
(4, '2025-09-04', 4, 1300.00),
(5, '2025-09-05', 5, 1100.00)

INSERT INTO itens_pedido (id, pedido_id, produto_id, quantidade, valor_unitario, valor_total) VALUES
(11, 5, 9, 1, 120.00, 120.00)
(1, 1, 1, 1, 750.00, 750.00),  -- Nike Air Max 270
(2, 1, 4, 1, 350.00, 350.00),  -- Oxford Clássico
(3, 2, 2, 1, 850.00, 850.00),  -- Adidas Ultraboost
(4, 2, 5, 1, 400.00, 400.00),  -- Sapato Derby
(5, 3, 6, 1, 800.00, 800.00),  -- Bota Timberland
(6, 3, 8, 1, 30.00, 30.00),    -- Chinelos Havaianas
(7, 4, 7, 1, 950.00, 950.00),  -- Bota de Couro Dr. Martens
(8, 4, 9, 1, 120.00, 120.00),  -- Sandália Anabela
(9, 5, 10, 1, 220.00, 220.00), -- Tênis Casual Vans Old Skool
(10, 5, 8, 1, 30.00, 30.00)   -- Chinelos Havaianas

--1 Quantos pedidos cada cliente já fez?
SELECT c.nome AS clientes, COUNT(p.id) AS total_pedidos
FROM clientes c
LEFT JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.nome
ORDER BY total_pedidos DESC


--2 Qual o valor total gasto por cada cliente?
SELECT c.nome AS cliente, SUM(p.valor_total) AS total_gasto
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.nome
ORDER BY total_gasto DESC


--3 Qual o produto mais vendido em quantidade?
SELECT pr.nome AS produto, SUM(ip.quantidade) AS total_vendido
FROM produtos pr
JOIN itens_pedido ip ON pr.id = ip.produto_id
GROUP BY pr.nome
ORDER BY total_vendido DESC
LIMIT 1


--4 Qual a média de valor dos pedidos por cliente?
SELECT  c.nome AS cliente,  ROUND(AVG(p.valor_total), 2) AS media_pedidos
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.nome
ORDER BY media_pedidos DESC


--5 Total de vendas por categoria de produto
SELECT cat.nome AS categoria, SUM(ip.valor_total) AS total_vendas
FROM categorias cat
JOIN produtos pr ON cat.id = pr.categorias_id
JOIN itens_pedido ip ON pr.id = ip.produto_id
GROUP BY cat.nome
ORDER BY total_vendas DESC
-- Aula 05 - Atividade prática: sistema de vendas online
-- Entrega 4: script com as consultas.
-- Banco: vendas_online   (execute depois de 02 e 03)
--
-- Mesmo conteúdo da seção "Entrega 4" de ../resolucao/sistema_vendas_online.sql.
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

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

-- Aula 05 - Funções agregadas: lista de exercícios com a tabela "vendas" (10 consultas).
-- Banco: aula_vendas   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- Mesma resolução de ../resolucao-original/exercicios_funcoes_agregadas.sql: o CREATE TABLE, os INSERTs e as 10
-- consultas são os do arquivo original, sem alteração. Acrescentados apenas o "drop table" do início (para poder
-- executar de novo) e o enunciado de cada exercício, em comentário. Os gráficos citados nos enunciados
-- são feitos à parte, a partir do resultado das consultas.
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

drop table if exists vendas;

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

-- Exercício 01: Calcule o total de vendas (quantidade * preço_unitario) realizadas no mês de Janeiro. (Gráfico: pizza com percentual de vendas de janeiro por categoria)
SELECT categoria, SUM(quantidade * preco_unitario) AS total_vendas
FROM vendas
WHERE EXTRACT(MONTH FROM data_venda) = 1 GROUP BY categoria;

-- Exercício 02: Descubra a média de preço dos produtos vendidos. (Gráfico: barras comparando departamentos)
SELECT categoria, AVG(preco_unitario) AS media_preco FROM vendas
GROUP BY categoria;

-- Exercício 03: Conte quantas vendas cada vendedor realizou. (Gráfico: mapa ou colunas por estado)
SELECT vendedor, COUNT(*) AS total_vendas FROM vendas
GROUP BY vendedor;

-- Exercício 04: Mostre a maior quantidade vendida em uma única venda. (Gráfico: destaque do top 1 produto mais vendido)
SELECT produto, quantidade FROM vendas ORDER BY quantidade
DESC LIMIT 1;

-- Exercício 05: Liste o total de vendas por categoria. (Gráfico: pizza ou barras)
SELECT categoria, SUM(quantidade * preco_unitario) AS total_vendas
FROM vendas GROUP BY categoria;

-- Exercício 06: Calcule a receita total de cada produto. (Gráfico: linha do tempo com evolução mensal)
SELECT produto, EXTRACT(MONTH FROM data_venda) AS mes, SUM(quantidade * preco_unitario) AS receita_total FROM vendas
GROUP BY produto, mes ORDER BY produto, mes;

-- Exercício 07: Descubra qual foi o menor preço unitário vendido. (Gráfico: barras agrupadas — min vs max por depto)
SELECT categoria, MIN(preco_unitario) AS menor_preco, MAX(preco_unitario)
AS maior_preco FROM vendas GROUP BY categoria;

-- Exercício 08: Mostre a soma das quantidades vendidas por vendedor. (Gráfico: barras horizontais mostrando clientes e valores médios)
SELECT vendedor, SUM(quantidade) AS total_quantidade FROM vendas
GROUP BY vendedor;

-- Exercício 09: Calcule a média de faturamento por venda. (Gráfico: pizza com % de participação de cada produto)
SELECT produto, AVG(quantidade * preco_unitario) AS media_faturamento
FROM vendas GROUP BY produto;

-- Exercício 10: Exiba o total de vendas por mês. (Gráfico: linha crescente mostrando evolução do acumulado)
SELECT EXTRACT(MONTH FROM data_venda) AS mes,
SUM(quantidade * preco_unitario) AS total_vendas FROM vendas
GROUP BY mes ORDER BY mes;

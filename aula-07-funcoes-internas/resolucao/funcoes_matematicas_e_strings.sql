----Funções Matemáticas----

-- Correções aplicadas a este arquivo: ver a seção "Correções aplicadas à resolução" do README da aula.
-- Execute em um banco de testes (por exemplo, aula_funcoes_internas): o arquivo recria a tabela produtos.

-- Tabela do enunciado (o CREATE TABLE está no slide e não constava neste arquivo)
DROP TABLE IF EXISTS produtos;
CREATE TABLE produtos (id SERIAL PRIMARY KEY, nome VARCHAR(100), preco DECIMAL(10,2), desconto DECIMAL(5,2));

----EXERCÍCIO 01----
INSERT INTO produtos (nome, preco, desconto)
VALUES ('Notebook Lenovo IdeaPad 3', 2999.90, 10.00);

INSERT INTO produtos (nome, preco, desconto)
VALUES ('Smartphone Motorola Edge 40', 2499.00, 5.00);

INSERT INTO produtos (nome, preco, desconto)
VALUES ('Monitor LG UltraWide 29"', 1599.50, 15.00);

INSERT INTO produtos (nome, preco, desconto)
VALUES ('Teclado Mecânico Redragon Kumara', 289.90, 8.00);

INSERT INTO produtos (nome, preco, desconto)
VALUES ('Cafeteira Expresso Philips', 799.00, 12.00);

-- Nos exercícios 02 a 04, "desconto" é tratado como valor em reais (preco - desconto), como na resolução original.
-- O enunciado não diz se é valor ou porcentagem; a leitura em porcentagem está em sql/02-exercicios-funcoes-matematicas.sql.

----EXERCÍCIO 02----
select nome, preco, desconto, (preco - desconto) as prec_desc, ceil (preco - desconto) as prec_ceil from produtos order by id;

----EXERCÍCIO 03----
select nome, preco, desconto, (preco - desconto) as prec_desc, floor (preco - desconto) as prec_floor from produtos order by id;

----EXERCÍCIO 04----
select nome, round (preco - desconto, 2) as prec_desc from produtos order by id;

----Funções de Manipulação de Strings----

----EXERCÍCIO 01----
select length ('Banco de Dados');

----EXERCÍCIO 02----
select upper ('exemplo');

----EXERCÍCIO 03----
select replace ('meu carro é velho', 'velho', 'novo');

----EXERCÍCIO 04----
select substring ('PostgreSQL', 1, 5);

----EXERCÍCIO 05----
select trim (' exemplo ');

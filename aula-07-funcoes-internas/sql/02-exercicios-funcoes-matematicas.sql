-- Aula 07 - Funções internas: exercícios de funções matemáticas (slide 1)
-- Banco: aula_funcoes_internas   (execute depois de 00-criar-bancos.sql)
--
-- Mesma resolução de ../resolucao-original/funcoes_matematicas_e_strings.sql: os 5 INSERTs e as 3 consultas
-- são os do arquivo original, sem alteração de conteúdo. Acrescentados apenas:
--   * o CREATE TABLE do enunciado (o arquivo original não o inclui e, sem ele, todos os comandos falham com
--     'relation "produtos" does not exist'), mais o schema e o "drop" para poder executar de novo;
--   * ponto e vírgula ao fim de cada comando;
--   * um COMPLEMENTO no final (consultas com o nome do produto e a leitura de "desconto" como porcentagem).
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

drop schema if exists matematicas cascade;
create schema matematicas;
set search_path to matematicas;

-- Enunciado
CREATE TABLE produtos (id SERIAL PRIMARY KEY, nome VARCHAR(100), preco DECIMAL(10,2), desconto DECIMAL(5,2));


----EXERCÍCIO 01----
-- Inserir 5 produtos (os dados foram gerados por IA, como o enunciado pede)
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

----EXERCÍCIO 02----
-- Preço original, preço com desconto e preço final arredondado para cima (CEIL)
select preco, (preco - desconto) as prec_desc, ceil (preco - desconto) from produtos;

----EXERCÍCIO 03----
-- Preço original, desconto aplicado e valor final arredondado para baixo (FLOOR)
select preco, (preco - desconto) as prec_desc, floor (preco - desconto) from produtos;

----EXERCÍCIO 04----
-- Preço com desconto arredondado para duas casas decimais
select round (preco - desconto, 2) as prec_desc from produtos;


-- =====================================================================================
-- COMPLEMENTO (não faz parte do arquivo original)
-- =====================================================================================

-- (a) As mesmas consultas, com o nome do produto (sem ele não dá para saber a qual produto cada linha se refere)
-- e com a coluna "desconto" que o exercício 3 pede para mostrar.
select nome, preco, desconto, (preco - desconto) as prec_desc, ceil(preco - desconto) as prec_ceil
from produtos order by id;

select nome, preco, desconto, (preco - desconto) as prec_desc, floor(preco - desconto) as prec_floor
from produtos order by id;

select nome, round(preco - desconto, 2) as prec_desc from produtos order by id;

-- (b) O enunciado não diz se "desconto" é um valor em reais ou uma porcentagem. As consultas acima o tratam como
-- valor em reais (preco - desconto). Com os dados do exercício (5, 8, 10, 12 e 15), a leitura como porcentagem
-- também é natural: preço final = preco * (1 - desconto / 100). Nela, o ROUND de duas casas passa a fazer diferença,
-- porque a multiplicação gera mais de duas casas decimais (com "preco - desconto" o resultado já tem 2 casas).
select nome, preco, desconto,
       preco * (1 - desconto / 100)             as prec_desc,
       ceil(preco * (1 - desconto / 100))       as prec_ceil,
       floor(preco * (1 - desconto / 100))      as prec_floor,
       round(preco * (1 - desconto / 100), 2)   as prec_round
from produtos order by id;

reset search_path;

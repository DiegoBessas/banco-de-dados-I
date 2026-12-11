-- Aula 02 - DML
-- Exemplos dos slides: INSERT, SELECT, WHERE (comparações e LIKE) e ORDER BY.
-- Banco: aula_dml   (execute depois de 02-inserir-dados.sql)
--
-- Nos slides os exemplos aparecem com aspas tipográficas (‘ ’), com a tabela "clients"
-- e com "funcionários". Aqui estão com aspas simples retas e com os nomes das tabelas
-- que existem neste banco (clientes e funcionarios).

-- ---------------------------------------------------------------
-- INSERT: as duas formas dos slides, em uma tabela de demonstração
-- (os slides usam o id 1 nas duas; aqui 1 e 2, pois o id é chave primária)
-- ---------------------------------------------------------------
create table clientes_demo (id integer primary key, nome varchar(100), idade integer);

insert into clientes_demo (id, nome, idade) values (1, 'João', 28);   -- com lista de colunas
insert into clientes_demo values (2, 'João', 28);                      -- sem lista de colunas

select * from clientes_demo;
drop table clientes_demo;

-- ---------------------------------------------------------------
-- SELECT
-- ---------------------------------------------------------------
select * from clientes;
select nome, idade from clientes;

-- ---------------------------------------------------------------
-- SELECT ... WHERE
-- ---------------------------------------------------------------
select * from clientes where cidade = 'Nova Serrana';       -- igualdade (=)
select nome, idade from clientes where idade >= 20;           -- comparação numérica
select * from produtos where preco != 1000.00;                -- diferente (!=; o padrão SQL é <>)
select nome, cargo, salario from funcionarios where salario > 3000;

-- ---------------------------------------------------------------
-- LIKE (padrão de busca; % representa "qualquer sequência de caracteres")
-- ---------------------------------------------------------------
select * from clientes where nome like 'M%';        -- começa com M
select * from clientes where nome like '%a';        -- termina com a
select * from clientes where nome like '%Morais%';  -- contém Morais (nenhum cliente deste banco)

-- ---------------------------------------------------------------
-- ORDER BY
-- ---------------------------------------------------------------
select * from clientes order by nome asc;           -- exemplo 1
select * from clientes order by nome, idade asc;    -- exemplo 2
select * from produtos order by quantidade desc;    -- exemplo 3

-- Extra (não está nos slides): ASC/DESC vale para a coluna logo antes dele.
-- Aqui: nome em ordem decrescente e, em caso de empate, idade em ordem crescente.
select * from clientes order by nome desc, idade asc;

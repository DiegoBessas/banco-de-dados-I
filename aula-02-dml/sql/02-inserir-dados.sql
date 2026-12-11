-- Aula 02 - DML
-- Exercícios 4 a 8: inserir dados (INSERT).
-- Banco: aula_dml   (execute depois de 01-criar-tabelas.sql)
--
-- Os dados são os da resolução original (../resolucao-original/aula_dml.sql).
-- Única diferença de comportamento: o CEP vai entre aspas simples. Sem as aspas,
-- 35517-000 é lido como a subtração 35517 - 0 e o banco grava apenas "35517"
-- (e 01000-001 vira 1000 - 1 = 999). CEP é texto, não número.

-- Exercício 4: inserir 3 clientes
insert into clientes values (1, 'Diego',  21, 'Rua 1', 'Bairro A', 'Nova Serrana', 'MG', '35517-000');
insert into clientes values (2, 'Bessas', 22, 'Rua 2', 'Bairro B', 'Nova Serrana', 'MG', '35517-000');
insert into clientes values (3, 'Silva',  23, 'Rua 3', 'Bairro C', 'Nova Serrana', 'MG', '35517-000');

-- Exercício 5: cadastrar 2 produtos
insert into produtos values (1, 'Xbox',    10, 4000.00, 'Videogames');
insert into produtos values (2, 'Monitor', 20,  800.00, 'Peiféricos');

-- Exercício 6: 2 funcionários, informando cargo e salário.
-- A tabela do modelo é "fornecedores" (id, nome, cargo); o salário é acrescentado com ALTER TABLE.
alter table fornecedores add column salario numeric(10,2);
insert into fornecedores values (1, 'Diego',  'Engenheiro', 5000.00);
insert into fornecedores values (2, 'Bessas', 'Estagiário', 1500.00);

-- Exercício 7: cliente "Maria Souza", de São Paulo, com os demais dados fictícios
insert into clientes values (4, 'Maria Souza', 30, 'Rua 4', 'Bairro D', 'São Paulo', 'SP', '01000-001');

-- Exercício 8: produto "Notebook Dell", R$ 3.500,00, estoque 10, grupo de notebooks
insert into produtos values (3, 'Notebook Dell', 10, 3500.00, 'Notebooks');

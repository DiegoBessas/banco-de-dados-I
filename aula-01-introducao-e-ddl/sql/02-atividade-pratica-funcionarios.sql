-- Aula 01 - Introdução e DDL
-- Atividade prática dos slides:
--   "Criar um modelo utilizando o Draw para uma tabela de funcionários com os campos:
--    id, nome, salário. Utilizar o pgAdmin para criar o banco com o nome de aula01.
--    Criar a tabela de funcionários utilizando a linguagem SQL."
--
-- Banco: aula01   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
-- O modelo (diagrama) está no README da aula.
--
-- Observação: o slide "Padrões de nomes" pede letras minúsculas e sem acentos,
-- por isso o campo "salário" vira "salario".

create table funcionarios (
    id integer primary key,
    nome varchar(100) not null,
    salario numeric(10,2)
);

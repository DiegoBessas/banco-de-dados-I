-- Aula 02 - DML
-- Exercício 3: criar as tabelas com comandos DDL (modelo em ../diagrama/modelo-er-aula-dml.png).
-- Banco: aula_dml   (crie com 00-criar-banco.sql e conecte-se a ele antes de executar)
--
-- Pode ser executado inteiro. Para repetir, apague as tabelas antes:
--   drop table clientes; drop table produtos; drop table fornecedores;

create table clientes (
    id integer primary key,
    nome varchar(100),
    idade integer,
    endereco varchar(100),
    bairro varchar(100),
    cidade varchar(50),
    estado varchar(2),
    cep character(9)
);

create table produtos (
    id integer primary key,
    descricao varchar(100),
    quantidade integer,
    preco numeric(10,2),
    grupo varchar(20)
);

create table fornecedores (
    id integer primary key,
    nome varchar(100),
    cargo varchar(50)
);

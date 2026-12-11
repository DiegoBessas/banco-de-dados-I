-- Aula 01 - Introdução e DDL
-- Resolução da "Lista de Exercícios - DDL (PostgreSQL)" (exercicios 1 a 8).
-- Banco: aula_ddl   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- O script pode ser executado inteiro e quantas vezes quiser: as três primeiras
-- linhas apagam o que uma execução anterior tenha deixado (drop table if exists).

drop table if exists produtos;
drop table if exists clientes;
drop table if exists pedidos;

-- ---------------------------------------------------------------
-- Exercício 1 - Criar uma tabela simples (produtos)
-- id (inteiro, chave primária), nome (texto, obrigatório),
-- preco (decimal com 2 casas), estoque (inteiro)
-- ---------------------------------------------------------------
create table produtos (
    id integer primary key,
    nome varchar not null,
    preco numeric(10,2),
    estoque integer
);

-- ---------------------------------------------------------------
-- Exercício 2 - Criar a tabela clientes
-- id (inteiro, chave primária), nome (até 100, obrigatório),
-- email (até 150), data_cadastro (data)
-- ---------------------------------------------------------------
create table clientes (
    id integer primary key,
    nome varchar(100) not null,
    email varchar(150),
    data_cadastro date
);

-- ---------------------------------------------------------------
-- Exercício 3 - Criar a tabela pedidos
-- id (inteiro, chave primária), cliente (texto até 100, obrigatório),
-- data_pedido (data, obrigatório)
-- ---------------------------------------------------------------
create table pedidos (
    id integer primary key,
    cliente varchar(100) not null,
    data_pedido date not null
);

-- ---------------------------------------------------------------
-- Exercício 4 - Alterar tabela: adicionar coluna
-- Em produtos, adicionar categoria (texto de até 50 caracteres)
-- ---------------------------------------------------------------
alter table produtos add column categoria varchar(50);

-- ---------------------------------------------------------------
-- Exercício 5 - Alterar tabela: modificar tipo de dado
-- Em clientes, o campo email passa a aceitar até 200 caracteres.
-- (Esta forma, "alter column ... type", não aparece nos slides.)
-- ---------------------------------------------------------------
alter table clientes alter column email type varchar(200);

-- ---------------------------------------------------------------
-- Exercício 6 - Alterar tabela: renomear coluna
-- Em produtos, renomear preco para preco_unitario
-- ---------------------------------------------------------------
alter table produtos rename column preco to preco_unitario;

-- ---------------------------------------------------------------
-- Exercício 7 - Alterar tabela: remover coluna
-- Em produtos, remover a coluna categoria
-- ---------------------------------------------------------------
alter table produtos drop column categoria;

-- ---------------------------------------------------------------
-- Exercício 8 - Excluir uma tabela
-- Excluir a tabela pedidos
-- ---------------------------------------------------------------
drop table pedidos;

-- ---------------------------------------------------------------
-- Conferência: estrutura final das tabelas que sobraram
-- Esperado: produtos (id, nome, preco_unitario, estoque) e
--           clientes (id, nome, email com 200, data_cadastro); sem "pedidos".
-- ---------------------------------------------------------------
select table_name, ordinal_position as pos, column_name, data_type,
       character_maximum_length as tamanho, numeric_precision as precisao,
       numeric_scale as escala, is_nullable as aceita_nulo
from information_schema.columns
where table_schema = 'public'
order by table_name, ordinal_position;

-- Aula 01 - Introdução e DDL
-- Exemplos dos slides (CREATE / ALTER / DROP), reunidos em uma sequência executável.
-- Banco: aula01   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- Pode ser executado inteiro (F5 no pgAdmin) ou comando a comando.

-- ---------------------------------------------------------------
-- Slide "Criar tabela"
-- ---------------------------------------------------------------
create table clientes (
    id integer primary key,
    nome varchar(100),
    email varchar(50)
);

-- Apaga a tabela para recriá-la com NOT NULL (próximo slide)
drop table clientes;

-- ---------------------------------------------------------------
-- Slide "Criar tabela com NOT NULL"
-- (primary key já implica not null; o slide repete por clareza)
-- ---------------------------------------------------------------
create table clientes (
    id integer primary key not null,
    nome varchar not null,
    email varchar not null
);

-- ---------------------------------------------------------------
-- Slide "Alterar tabela" - adicionar coluna
-- ---------------------------------------------------------------
-- Exemplo 1 (uma coluna)
alter table clientes add column telefone varchar;

-- Exemplo 2 (duas colunas): no PostgreSQL cada coluna precisa do seu próprio
-- "add column". Escrito como no slide ("add column telefone varchar, cidade varchar")
-- o comando dá erro de sintaxe. A forma que funciona é:
alter table clientes drop column telefone;   -- desfaz o exemplo 1 para repetir o nome
alter table clientes add column telefone varchar, add column cidade varchar;

-- ---------------------------------------------------------------
-- Slide "Alterar tabela" - remover coluna
-- ---------------------------------------------------------------
-- Exemplo 1
alter table clientes drop column telefone;
-- Exemplo 2 (dois comandos separados por ponto e vírgula)
alter table clientes drop column cidade;

-- ---------------------------------------------------------------
-- Slide "Alterar tabela" - renomear coluna
-- Sintaxe: alter table <tabela> rename column <nome_atual> to <novo_nome>
-- ---------------------------------------------------------------
alter table clientes rename column email to emails;

-- ---------------------------------------------------------------
-- Slide "Apagar tabela"
-- ---------------------------------------------------------------
create table cidades (
    id integer primary key,
    nome varchar(100) not null
);

-- Exemplo 1
drop table clientes;
-- Exemplo 2 (dois comandos)
drop table cidades;

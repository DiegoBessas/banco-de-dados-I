-- Aula 01 - Introdução e DDL
-- Cria os dois bancos de dados usados nesta aula.
--
-- COMO EXECUTAR (pgAdmin): conecte-se ao banco "postgres", abra a Query Tool,
-- selecione UM comando por vez e execute (F5). O PostgreSQL não permite
-- CREATE DATABASE dentro de um bloco de vários comandos enviados de uma vez.
--
-- COMO EXECUTAR (psql): psql -U postgres -f 00-criar-bancos.sql

-- Banco da atividade prática dos slides (slide "Atividade prática": aula01)
create database aula01;

-- Banco de testes pedido no cabeçalho da lista de exercícios
create database aula_ddl;

-- Para refazer tudo do zero (conectado a outro banco, nunca ao que será apagado):
-- drop database aula01;
-- drop database aula_ddl;

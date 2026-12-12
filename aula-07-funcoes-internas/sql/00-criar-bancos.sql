-- Aula 07 - Funções internas (matemáticas, strings, data e hora, condicionais)
-- Cria o banco de dados usado nesta aula.
--
-- Um banco só, com um schema por parte da aula, porque a tabela "clientes" aparece duas vezes
-- com colunas diferentes (exercícios de strings e de data) e "produtos"/"funcionarios" também se repetem:
--   exemplos      : exemplos dos slides (01)
--   matematicas   : exercícios de funções matemáticas (02)
--   strings       : exercícios de funções de strings (03)
--   datas         : exercícios de data e hora (04)
--   condicionais  : exercícios de funções condicionais (05)
--
-- COMO EXECUTAR (pgAdmin): conecte-se ao banco "postgres", abra a Query Tool,
-- selecione UM comando por vez e execute (F5). O PostgreSQL não permite
-- CREATE DATABASE dentro de um bloco com vários comandos enviados de uma vez.
-- COMO EXECUTAR (psql):    psql -U postgres -f 00-criar-bancos.sql

create database aula_funcoes_internas;

-- Para refazer tudo do zero (conectado a outro banco, nunca ao que será apagado):
-- drop database aula_funcoes_internas;

-- Aula 06 - Normalização (1FN, 2FN e 3FN)
-- Cria os bancos de dados usados nesta aula.
--
-- aula_normalizacao : exemplos dos slides (01) e exercícios dos slides (02). Cada exemplo e cada exercício
--                     fica em um schema próprio, porque os nomes das tabelas se repetem (por exemplo,
--                     "pedidos" e "clientes" aparecem em vários exemplos).
-- prova_etapa02     : exercícios 6, 7 e 9 da prova da 2ª etapa (03).
--
-- COMO EXECUTAR (pgAdmin): conecte-se ao banco "postgres", abra a Query Tool,
-- selecione UM comando por vez e execute (F5). O PostgreSQL não permite
-- CREATE DATABASE dentro de um bloco com vários comandos enviados de uma vez.
-- COMO EXECUTAR (psql):    psql -U postgres -f 00-criar-bancos.sql

create database aula_normalizacao;
create database prova_etapa02;

-- Para refazer tudo do zero (conectado a outro banco, nunca ao que será apagado):
-- drop database aula_normalizacao;
-- drop database prova_etapa02;

-- Aula 05 - Funções agregadas (COUNT, SUM, AVG, MIN, MAX), GROUP BY e HAVING
-- Cria os bancos de dados usados nesta aula.
--
-- Por que três bancos? A tabela "vendas" aparece duas vezes com estruturas diferentes
-- (a dos slides e a dos exercícios), então cada parte da aula fica em um banco próprio.
--
-- COMO EXECUTAR (pgAdmin): conecte-se ao banco "postgres", abra a Query Tool,
-- selecione UM comando por vez e execute (F5). O PostgreSQL não permite
-- CREATE DATABASE dentro de um bloco com vários comandos enviados de uma vez.
-- COMO EXECUTAR (psql):    psql -U postgres -f 00-criar-bancos.sql

-- Exemplos dos slides (SERIAL, funções agregadas, GROUP BY e HAVING)
create database aula_agregadas;

-- Atividade prática: sistema de vendas online
create database vendas_online;

-- Lista de exercícios com a tabela "vendas" (10 consultas)
create database aula_vendas;

-- Para refazer tudo do zero (conectado a outro banco, nunca ao que será apagado):
-- drop database aula_agregadas;
-- drop database vendas_online;
-- drop database aula_vendas;

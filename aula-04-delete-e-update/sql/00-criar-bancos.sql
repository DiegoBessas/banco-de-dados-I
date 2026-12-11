-- Aula 04 - DELETE e UPDATE
-- Cria os bancos de dados usados nesta aula.
--
-- COMO EXECUTAR (pgAdmin): conecte-se ao banco "postgres", abra a Query Tool,
-- selecione UM comando por vez e execute (F5). O PostgreSQL não permite
-- CREATE DATABASE dentro de um bloco com vários comandos enviados de uma vez.
-- COMO EXECUTAR (psql):    psql -U postgres -f 00-criar-bancos.sql

-- Exemplos dos slides e atividades de DELETE e UPDATE
create database aula_delete_update;

-- Respostas das questões 6 a 10 da prova da 1ª etapa
create database prova_etapa01;

-- Para refazer tudo do zero (conectado a outro banco, nunca ao que será apagado):
-- drop database aula_delete_update;
-- drop database prova_etapa01;

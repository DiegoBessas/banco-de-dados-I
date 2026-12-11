-- Aula 03 - Chave estrangeira (FK) e INNER JOIN
-- Cria os bancos de dados usados nesta aula.
--
-- Por que vários bancos? A lista de exercícios reutiliza nomes de tabelas
-- (por exemplo, "pedidos" aparece nas partes 1:N e N:N, e "professores" também).
-- Nos scripts desta pasta, cada parte da lista fica em um banco próprio e os nomes não colidem.
-- O arquivo ../resolucao/exercicios_banco_de_dados_join.sql, por sua vez, usa um único banco
-- (aula_join) e separa as partes em schemas.
--
-- COMO EXECUTAR (pgAdmin): conecte-se ao banco "postgres", abra a Query Tool,
-- selecione UM comando por vez e execute (F5). O PostgreSQL não permite
-- CREATE DATABASE dentro de um bloco com vários comandos enviados de uma vez.
-- COMO EXECUTAR (psql):    psql -U postgres -f 00-criar-bancos.sql

-- Exemplos dos slides e exercícios 1 a 4 dos slides
create database aula_fk;

-- Lista de exercícios de relacionamentos
create database aula_join_1n;   -- Parte 1: relacionamento 1:N
create database aula_join_11;   -- Parte 2: relacionamento 1:1
create database aula_join_nn;   -- Parte 3: relacionamento N:N

-- Lista de exercícios completa, em um banco só (../resolucao/exercicios_banco_de_dados_join.sql)
create database aula_join;

-- Para refazer tudo do zero (conectado a outro banco, nunca ao que será apagado):
-- drop database aula_fk;
-- drop database aula_join_1n;
-- drop database aula_join_11;
-- drop database aula_join_nn;
-- drop database aula_join;

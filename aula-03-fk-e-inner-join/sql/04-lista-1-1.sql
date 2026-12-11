-- Aula 03 - Chave estrangeira (FK) e INNER JOIN
-- Lista de exercícios, Parte 2: relacionamento 1:1 (um para um).
-- Banco: aula_join_11   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- Mesma resolução de ../resolucao/exercicios_banco_de_dados_join.sql (Parte 2), em um banco só para ela.
-- Em todas as tabelas dependentes a chave estrangeira é UNIQUE, o que garante um único
-- registro relacionado (1:1). Pode ser executado inteiro e repetido.

drop table if exists passaportes, pessoas;
drop table if exists perfis, usuarios;
drop table if exists enderecos_sede, empresas;
drop table if exists boletins, alunos;
drop table if exists carteiras_trabalho, funcionarios;

-- ---------------- EXERCÍCIO 01: pessoa e passaporte ----------------
create table pessoas (id integer primary key, nome varchar(100) not null);
create table passaportes (
    id integer primary key,
    num_pass varchar(50) not null,
    pessoas_id integer not null unique references pessoas(id)
);

insert into pessoas values (1, 'Diego');
insert into pessoas values (2, 'Saulo');
insert into passaportes values (1, 'DI251003', 1);
insert into passaportes values (2, 'SA123456', 2);

select passaportes.num_pass, pessoas.nome from passaportes
inner join pessoas on pessoas.id = passaportes.pessoas_id;

-- ---------------- EXERCÍCIO 02: usuário e perfil ----------------
create table usuarios (id integer primary key, username varchar(100) not null);
create table perfis (
    id integer primary key,
    perfil varchar(100) not null,
    usuarios_id integer not null unique references usuarios(id)
);

insert into usuarios values (1, 'Diego');
insert into usuarios values (2, 'Saulo');
insert into perfis values (1, 'Perfil 01', 1);
insert into perfis values (2, 'Perfil 02', 2);

select perfis.perfil, usuarios.username from perfis
inner join usuarios on usuarios.id = perfis.usuarios_id;

-- ---------------- EXERCÍCIO 03: empresa e endereço da sede ----------------
create table empresas (id integer primary key, empresa varchar(100) not null);
create table enderecos_sede (
    id integer primary key,
    endereco varchar(100) not null,
    empresas_id integer not null unique references empresas(id)
);

insert into empresas values (1, 'Microsoft');
insert into empresas values (2, 'Sony');
insert into enderecos_sede values (1, 'Rua XSX', 1);
insert into enderecos_sede values (2, 'Rua PS5', 2);

select enderecos_sede.endereco, empresas.empresa from enderecos_sede
inner join empresas on empresas.id = enderecos_sede.empresas_id;

-- ---------------- EXERCÍCIO 04: aluno e boletim ----------------
create table alunos (id integer primary key, nome varchar(100) not null);
create table boletins (
    id integer primary key,
    media numeric(10,2) not null,
    alunos_id integer not null unique references alunos(id)
);

insert into alunos values (1, 'Diego');
insert into alunos values (2, 'Silva');
insert into boletins values (1, 25.00, 1);
insert into boletins values (2, 24.50, 2);

select boletins.media, alunos.nome from boletins
inner join alunos on alunos.id = boletins.alunos_id;

-- ---------------- EXERCÍCIO 05: funcionário e carteira de trabalho ----------------
create table funcionarios (id integer primary key, funcionario varchar(100) not null);
create table carteiras_trabalho (
    id integer primary key,
    num_carteira varchar(50) not null,
    funcionarios_id integer not null unique references funcionarios(id)
);

insert into funcionarios values (1, 'Diego');
insert into funcionarios values (2, 'Saulo');
insert into carteiras_trabalho values (1, '12345678910', 1);
insert into carteiras_trabalho values (2, '10987654321', 2);

select carteiras_trabalho.num_carteira, funcionarios.funcionario from carteiras_trabalho
inner join funcionarios on funcionarios.id = carteiras_trabalho.funcionarios_id;

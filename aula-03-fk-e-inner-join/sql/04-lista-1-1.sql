-- Aula 03 - Chave estrangeira (FK) e INNER JOIN
-- Lista de exercícios, Parte 2: relacionamento 1:1 (um para um).
-- Banco: aula_join_11   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- Mesma resolução de ../resolucao-original/exercicios_banco_de_dados_join.sql (Parte 2),
-- com ponto e vírgula ao fim de cada comando. Em todas as tabelas dependentes a chave
-- estrangeira é UNIQUE, o que garante um único registro relacionado (1:1).
-- Pode ser executado inteiro e repetido.

drop table if exists passaporte, pessoas;
drop table if exists perfis, usuarios;
drop table if exists endereco_sede, empresas;
drop table if exists boletins, alunos;
drop table if exists carteira_trabalho, func;

-- ---------------- EXERCÍCIO 01: pessoa e passaporte ----------------
create table pessoas (id integer primary key, nome varchar(100) not null);
create table passaporte (
    id integer primary key,
    num_pass varchar(50) not null,
    pessoas_id integer not null unique references pessoas(id)
);

insert into pessoas values (1, 'Diego');
insert into pessoas values (2, 'Saulo');
insert into passaporte values (1, 'DI251003', 1);
insert into passaporte values (2, 'SA123456', 2);

select passaporte.num_pass, pessoas.nome from passaporte
inner join pessoas on pessoas.id = passaporte.pessoas_id;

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
create table endereco_sede (
    id integer primary key,
    endereco varchar(100) not null,
    empresas_id integer not null unique references empresas(id)
);

insert into empresas values (1, 'Microsoft');
insert into empresas values (2, 'Sony');
insert into endereco_sede values (1, 'Rua XSX', 1);
insert into endereco_sede values (2, 'Rua PS5', 2);

select endereco_sede.endereco, empresas.empresa from endereco_sede
inner join empresas on empresas.id = endereco_sede.empresas_id;

-- ---------------- EXERCÍCIO 04: aluno e boletim ----------------
create table alunos (id integer primary key, nomes varchar(100) not null);
-- Atenção: a chave estrangeira aponta para ALUNOS (na resolução original apontava para "empresas").
create table boletins (
    id integer primary key,
    media numeric(10,2) not null,
    alunos_id integer not null unique references alunos(id)
);

insert into alunos values (1, 'Diego');
insert into alunos values (2, 'Silva');
insert into boletins values (1, 25.00, 1);
insert into boletins values (2, 24.50, 2);

select boletins.media, alunos.nomes from boletins
inner join alunos on alunos.id = boletins.alunos_id;

-- ---------------- EXERCÍCIO 05: funcionário e carteira de trabalho ----------------
create table func (id integer primary key, funcionario varchar(100) not null);
create table carteira_trabalho (
    id integer primary key,
    num_carteira varchar(50) not null,
    func_id integer not null unique references func(id)
);

insert into func values (1, 'Diego');
insert into func values (2, 'Saulo');
insert into carteira_trabalho values (1, '12345678910', 1);
insert into carteira_trabalho values (2, '10987654321', 2);

select carteira_trabalho.num_carteira, func.funcionario from carteira_trabalho
inner join func on func.id = carteira_trabalho.func_id;

--AULA--
create table clientes (
	id integer primary key,
	nome varchar (100) not null
)

create table pedidos (
	id integer primary key,
	data date not null,
	cliente_id integer not null references clientes(id)
)

insert into clientes values (1, 'Saulo')
insert into clientes values (2, 'Marcela')

insert into pedidos values (1, '2025-08-01', 1)
insert into pedidos values (2, '2025-08-02', 1)
insert into pedidos values(3, '2025-08-03', 3)

create table documentos (id integer PRIMARY KEY,
	rg varchar not null,
	cpf varchar not null,
	cliente_id integer not null UNIQUE REFERENCES clientes(id)
)

insert into documentos values(1, 'MG12345678', '044.557.989-99', 1)
insert into documentos values(2, 'MG44345677', '988.578.545-01', 2)
insert into documentos values(3, 'MG44345677', '988.578.545-01', 1)
--------

--EXERCÍCIOS--

--1--
create table departamento (
	id integer primary key,
	nome varchar not null
)

create table funcionarios (
	id integer primary key,
	nome varchar not null,
	departamento_id integer not null references departamento (id)
)

insert into departamento values (1, 'Financeiro')
insert into departamento values (2, 'Fiscal')

insert into funcionarios values (1, 'Diego', 1)
insert into funcionarios values (2, 'Saulo', 2)

select funcionarios.nome, departamento.nome
from funcionarios inner join departamento
on departamento.id = funcionarios.departamento_id
-----

--2--
create table categorias (
	id integer primary key,
	descricao varchar not null
)

create table produtos (
	id integer primary key,
	nome varchar not null,
	preco numeric (10,2) not null,
	categoria_id integer not null unique references categorias (id)
)

insert into categorias values (1, 'consoles')
insert into categorias values (2, 'moveis')
insert into produtos values (1, 'xbox', 4000.00, 1)
insert into produtos values (2, 'sofa', 1000.00, 2)

select produtos.nome, categorias.descricao, produtos.preco
from produtos inner join categorias
on categorias.id = produtos.categoria_id
order by preco desc
--------------
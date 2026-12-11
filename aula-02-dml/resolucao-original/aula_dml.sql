--2--
create database aula_dml
-----

--3--
create table clientes (
	id integer primary key,
	nome varchar (100),
	idade integer,
	endereco varchar (100),
	bairro varchar (100),
	cidade varchar (50),
	estado varchar (2),
	cep character (9)
)

create table produtos (
	id integer primary key,
	descricao varchar (100),
	quantidade integer,
	preco numeric (10,2),
	grupo varchar (20)
)

create table fornecedores (
	id integer primary key,
	nome varchar (100),
	cargo varchar (50)
)
-----

--4--
insert into clientes values(1, 'Diego', 21, 'Rua 1', 'Bairro A', 'Nova Serrana', 'MG', 35517-000)
insert into clientes values(2, 'Bessas', 22, 'Rua 2', 'Bairro B', 'Nova Serrana', 'MG', 35517-000)
insert into clientes values(3, 'Silva', 23, 'Rua 3', 'Bairro C', 'Nova Serrana', 'MG', 35517-000)
-----

--5--
insert into produtos values(1, 'Xbox', 10, 4000.00, 'Videogames')
insert into produtos values(2, 'Monitor', 20, 800.00, 'Peiféricos')
-----

--6--
alter table fornecedores add column salario numeric (10,2)
insert into fornecedores values(1, 'Diego', 'Engenheiro', 5000.00)
insert into fornecedores values(2, 'Bessas', 'Estagiário', 1500.00)
-----

--7--
insert into clientes values(4, 'Maria Souza', 30, 'Rua 4', 'Bairro D', 'São Paulo', 'SP', 01000-001)
-----

--8--
insert into produtos values(3, 'Notebook Dell', 10, 3500.00, 'Notebooks')
-----

--9--
select * from clientes
-----

--10--
select nome, salario from fornecedores
------

--11--
select * from produtos where preco > 1000.00
------

--12--
select * from clientes where cidade = 'São Paulo'
------

--13--
select * from produtos where quantidade > 0
------
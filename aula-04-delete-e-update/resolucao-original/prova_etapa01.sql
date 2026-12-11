----------QUESTÃO 6----------
create table clientes(
	id integer primary key,
	nome varchar (100) not null,
	cidade varchar (50)
)
------------------------------

----------QUESTÃO 7-----------
insert into clientes values (1, 'Diego', 'Nova Serrana')
insert into clientes values (2, 'Saulo', 'Pará de Minas')
insert into clientes values (3, 'Rafael', 'Belo Horizonte')
------------------------------

----------QUESTÃO 8----------
insert into clientes values (4, 'Bruno', 'Belo Horizonte')
select * from clientes where cidade = 'Belo Horizonte' order by nome ASC
select nome, cidade from clientes where cidade = 'Belo Horizonte' order by nome ASC
-----------------------------

----------QUESTÃO 9----------
create table pedidos (
	id integer primary key,
	data date not null,
	valor numeric (10,2) not null,
	cliente_id integer not null unique references clientes (id)
)
------------------------------

----------QUESTÃO 10----------
insert into pedidos values (1, '2025-09-01', 1500.00, 1)

select pedidos.id, pedidos.data, clientes.nome from pedidos
inner join clientes on clientes.id = pedidos.cliente_id

select pedidos.data, clientes.nome from pedidos
inner join clientes on clientes.id = pedidos.cliente_id
------------------------------
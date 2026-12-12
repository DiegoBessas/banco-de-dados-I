----------EXERCÍCIO 07----------
create table departamentos (
	id integer primary key,
	nome varchar (100) not null
)
--------------------------------

----------EXERCÍCIO 08----------
create table funcionarios (
	id integer primary key,
	nome varchar,
	salario numeric (10,2),
	departamento_id integer not null unique references departamentos (id)
)
--------------------------------

----------EXERCÍCIO 09----------
create table clientes (
	id integer primary key,
	nome varchar,
	email varchar
)

create table pedidos (
	id integer primary key,
	cliente_id integer not null references clientes (id),
	valor_total numeric (10,2),
	data_pedido date
)

insert into clientes values (3, 'Diego', 'diego@gmail.com')
insert into pedidos values (3, 3, 250.00, '2025-12-02')
--------------------------------

----------EXERCÍCIO 10----------
insert into pedidos values (10, 3, 250.00, '2025-12-02')

update pedidos set valor_total = 500.00 where id = 10 and cliente_id = 3
--------------------------------

----------EXERCÍCIO 11----------
select sum (valor_total) from pedidos
--------------------------------

----------EXERCÍCIO 12----------
select cliente_id, count (id) from pedidos group by cliente_id
--------------------------------

----------EXERCÍCIO 13----------
insert into pedidos values (9999, 9999, 250.00, '2025-12-02')
'ERROR:  inserção ou atualização em tabela "pedidos" viola restrição de chave estrangeira "pedidos_cliente_id_fkey"
Chave (cliente_id)=(9999) não está presente na tabela "clientes".'
--------------------------------

----------EXERCÍCIO 14----------
insert into clientes values (9998, 'Diego', 'diego@gmail.com')
insert into pedidos values (9998, 9998, 250.00, '2025-01-01')
insert into pedidos values (9997, 9998, 250.00, '2025-01-02')

select round(avg(valor_total), 2) AS media_pedidos_janeiro_2025 from pedidos
where extract (month from data_pedido) = 1 and extract(year from data_pedido) = 2025
--------------------------------

----------EXERCÍCIO 15----------
select nome, substring (email from position('@' in email) + 1) as dominio_email
from clientes
--------------------------------
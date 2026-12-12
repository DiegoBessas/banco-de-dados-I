-- Prova da 3ª etapa: respostas dos exercícios 7 a 15
-- Execute em um banco de testes (por exemplo, aula_code_review): o arquivo recria as tabelas departamentos,
-- funcionarios, clientes e pedidos (se já existirem, são apagadas).
-- Correções aplicadas a este arquivo: ver "Correções aplicadas à resolução" no README da aula.

DROP TABLE IF EXISTS pedidos CASCADE;
DROP TABLE IF EXISTS clientes CASCADE;
DROP TABLE IF EXISTS funcionarios CASCADE;
DROP TABLE IF EXISTS departamentos CASCADE;

----------EXERCÍCIO 07----------
create table departamentos (
	id integer primary key,
	nome varchar (100) not null
);
--------------------------------

----------EXERCÍCIO 08----------
create table funcionarios (
	id integer primary key,
	nome varchar,
	salario numeric (10,2),
	departamento_id integer not null unique references departamentos (id)
);
--------------------------------

----------EXERCÍCIO 09----------
create table clientes (
	id integer primary key,
	nome varchar,
	email varchar
);

create table pedidos (
	id integer primary key,
	cliente_id integer not null references clientes (id),
	valor_total numeric (10,2),
	data_pedido date
);

insert into clientes values (3, 'Diego', 'diego@exemplo.com');
insert into pedidos values (3, 3, 250.00, '2025-12-02');
--------------------------------

----------EXERCÍCIO 10----------
insert into pedidos values (10, 3, 250.00, '2025-12-02');

update pedidos set valor_total = 500.00 where id = 10 and cliente_id = 3;
--------------------------------

----------EXERCÍCIO 11----------
select sum (valor_total) from pedidos;
--------------------------------

----------EXERCÍCIO 12----------
select cliente_id, count (id) from pedidos group by cliente_id;
--------------------------------

----------EXERCÍCIO 13----------
-- O comando abaixo viola a chave estrangeira (o cliente 9999 não existe) e é recusado. Ele está em comentário
-- para o arquivo poder ser executado inteiro; para ver o erro, remova os dois traços da frente e execute-o sozinho.
-- insert into pedidos values (9999, 9999, 250.00, '2025-12-02');
-- ERROR:  inserção ou atualização em tabela "pedidos" viola restrição de chave estrangeira "pedidos_cliente_id_fkey"
-- Chave (cliente_id)=(9999) não está presente na tabela "clientes".
--------------------------------

----------EXERCÍCIO 14----------
insert into clientes values (9998, 'Diego', 'diego@exemplo.com');
insert into pedidos values (9998, 9998, 250.00, '2025-01-01');
insert into pedidos values (9997, 9998, 250.00, '2025-01-02');

select round(avg(valor_total), 2) AS media_pedidos_janeiro_2025 from pedidos
where extract (month from data_pedido) = 1 and extract(year from data_pedido) = 2025;
--------------------------------

----------EXERCÍCIO 15----------
select nome, substring (email from position('@' in email) + 1) as dominio_email
from clientes;
--------------------------------

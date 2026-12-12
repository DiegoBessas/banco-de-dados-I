-- Aula 05 - Atividade prática: sistema de vendas online
-- Entrega 2: script com a criação das tabelas.
-- Banco: vendas_online   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- Mesmas tabelas de ../resolucao-original/sistema_vendas_online.sql, com ponto e vírgula ao fim
-- de cada comando. O "drop table" do início permite executar de novo. O modelo está em ../diagrama/.

drop table if exists itens_pedido, pedidos, produtos, categorias, clientes;

create table clientes(
	id serial primary key,
	nome varchar (100) not null,
	email varchar (100) not null,
	endereco varchar (100) not null
);

create table categorias (
	id serial primary key,
	nome varchar (100) not null
);

create table produtos (
	id serial primary key,
	nome varchar (100) not null,
	categorias_id integer not null references categorias (id),
	quantidade integer not null,
	preco numeric (10,2) not null
);

create table pedidos (
	id serial primary key,
	data date not null,
	cliente_id integer not null references clientes (id),
	valor_total numeric (10,2) not null
);

create table itens_pedido (
	id serial primary key,
	pedido_id integer not null references pedidos (id),
	produto_id integer not null references produtos (id),
	quantidade integer not null,
	valor_unitario numeric (10,2) not null,
	valor_total numeric (10,2) not null
);

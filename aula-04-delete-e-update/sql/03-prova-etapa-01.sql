-- Aula 04 - Prova da 1ª etapa (questões 6 a 10): tabelas clientes e pedidos, INSERT, SELECT e INNER JOIN.
-- Banco: prova_etapa01   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- Mesma resolução de ../resolucao/prova_etapa01.sql, com ponto e vírgula ao fim de cada comando.
-- O enunciado da prova não faz parte dos arquivos enviados. Pode ser executado inteiro e repetido.

drop table if exists pedidos, clientes;

----------QUESTÃO 6----------
create table clientes (
    id integer primary key,
    nome varchar (100) not null,
    cidade varchar (50)
);

----------QUESTÃO 7----------
insert into clientes values (1, 'Diego', 'Nova Serrana');
insert into clientes values (2, 'Saulo', 'Pará de Minas');
insert into clientes values (3, 'Rafael', 'Belo Horizonte');

----------QUESTÃO 8----------
insert into clientes values (4, 'Bruno', 'Belo Horizonte');
select * from clientes where cidade = 'Belo Horizonte' order by nome ASC;
select nome, cidade from clientes where cidade = 'Belo Horizonte' order by nome ASC;

----------QUESTÃO 9----------
create table pedidos (
    id integer primary key,
    data date not null,
    valor numeric (10,2) not null,
    cliente_id integer not null references clientes (id)   -- sem "unique": um cliente pode ter vários pedidos (1:N)
);

----------QUESTÃO 10----------
insert into pedidos values (1, '2025-09-01', 1500.00, 1);

select pedidos.id, pedidos.data, clientes.nome from pedidos
inner join clientes on clientes.id = pedidos.cliente_id;

select pedidos.data, clientes.nome from pedidos
inner join clientes on clientes.id = pedidos.cliente_id;

----------COMPLEMENTO (não faz parte da prova)----------
-- Como a coluna cliente_id não é "unique", o mesmo cliente pode ter vários pedidos (1:N):
insert into pedidos values (2, '2025-09-02', 300.00, 1);

select pedidos.id, pedidos.data, pedidos.valor, clientes.nome from pedidos
inner join clientes on clientes.id = pedidos.cliente_id
order by pedidos.id;

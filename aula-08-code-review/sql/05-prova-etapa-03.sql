-- Aula 08 - Prova da 3ª etapa: respostas dos exercícios 7 a 15, em script executável
-- Banco: aula_code_review   (execute depois de 00-criar-bancos.sql)
--
-- Fonte: ../resolucao-original/prova_etapa03.sql. Os enunciados da prova não vieram junto com o arquivo de respostas;
-- as descrições abaixo dizem o que cada resposta faz.
-- Diferenças em relação ao arquivo original (somente de execução):
--   * ";" ao fim de cada comando;
--   * o schema "prova_etapa03" é recriado no início, para o script poder ser executado de novo;
--   * o endereço de e-mail do cliente dos exercícios 9 e 14 é fictício (o do arquivo original parece ser um endereço pessoal);
--   * a mensagem de erro do exercício 13 está em comentário e o comando que a provoca também (senão o script pararia);
--   * as consultas marcadas com "(conferência)" foram acrescentadas para mostrar o estado das tabelas.
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

drop schema if exists prova_etapa03 cascade;
create schema prova_etapa03;
set search_path to prova_etapa03;

----------EXERCÍCIO 07---------- tabela de departamentos
create table departamentos (
	id integer primary key,
	nome varchar (100) not null
);
--------------------------------

----------EXERCÍCIO 08---------- tabela de funcionários, ligada a departamentos por chave estrangeira
create table funcionarios (
	id integer primary key,
	nome varchar,
	salario numeric (10,2),
	departamento_id integer not null unique references departamentos (id)
);
--------------------------------

----------EXERCÍCIO 09---------- tabelas de clientes e pedidos, e um cliente com um pedido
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

----------EXERCÍCIO 10---------- novo pedido do cliente 3 e alteração do seu valor
insert into pedidos values (10, 3, 250.00, '2025-12-02');

update pedidos set valor_total = 500.00 where id = 10 and cliente_id = 3;

-- (conferência)
select * from pedidos order by id;
--------------------------------

----------EXERCÍCIO 11---------- soma dos valores dos pedidos
select sum (valor_total) from pedidos;
--------------------------------

----------EXERCÍCIO 12---------- quantidade de pedidos por cliente
select cliente_id, count (id) from pedidos group by cliente_id;
--------------------------------

----------EXERCÍCIO 13---------- pedido de um cliente que não existe
-- O comando abaixo viola a chave estrangeira e é recusado (por isso está em comentário):
--     insert into pedidos values (9999, 9999, 250.00, '2025-12-02');
-- Resposta do PostgreSQL (nas versões em inglês: insert or update on table "pedidos" violates foreign key
-- constraint "pedidos_cliente_id_fkey" - Key (cliente_id)=(9999) is not present in table "clientes"):
--     ERROR:  inserção ou atualização em tabela "pedidos" viola restrição de chave estrangeira "pedidos_cliente_id_fkey"
--     Chave (cliente_id)=(9999) não está presente na tabela "clientes".
--------------------------------

----------EXERCÍCIO 14---------- média dos pedidos de janeiro de 2025
insert into clientes values (9998, 'Diego', 'diego@exemplo.com');
insert into pedidos values (9998, 9998, 250.00, '2025-01-01');
insert into pedidos values (9997, 9998, 250.00, '2025-01-02');

select round(avg(valor_total), 2) AS media_pedidos_janeiro_2025 from pedidos
where extract (month from data_pedido) = 1 and extract(year from data_pedido) = 2025;
--------------------------------

----------EXERCÍCIO 15---------- domínio do e-mail de cada cliente
select nome, substring (email from position('@' in email) + 1) as dominio_email
from clientes;
--------------------------------

reset search_path;

-- Aula 04 - DELETE e UPDATE
-- Exemplos dos slides: sintaxe do DELETE e do UPDATE, boas práticas e DELETE com chave estrangeira.
-- Banco: aula_delete_update   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- Os slides citam as tabelas clientes, produtos e funcionarios sem mostrar a estrutura;
-- aqui elas são criadas com as colunas que os exemplos usam. O script roda inteiro e pode
-- ser repetido (o "drop table" do início apaga o que ficou de antes).
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.
-- Os comandos que dão erro estão COMENTADOS: um erro interrompe tudo o que foi enviado junto.

drop table if exists pedidos, clientes, produtos, funcionarios;

create table clientes (
    id integer primary key,
    nome varchar(100) not null,
    cidade varchar(50),
    telefone varchar(20)
);

create table produtos (
    id integer primary key,
    nome varchar(100) not null,
    quantidade integer not null,
    preco_vista numeric(10,2),
    preco_prazo numeric(10,2)
);

create table funcionarios (
    id integer primary key,
    nome varchar(100) not null,
    setor varchar(30) not null,
    salario numeric(10,2) not null
);

insert into clientes values (1, 'Ana',    'Belo Horizonte', '(31) 97777-1111');
insert into clientes values (2, 'Bruno',  'Nova Serrana',   '(37) 97777-2222');
insert into clientes values (3, 'Carla',  'Belo Horizonte', '(31) 97777-3333');
insert into clientes values (4, 'Diego',  'Pará de Minas',  '(37) 97777-4444');
insert into clientes values (5, 'Elisa',  'Divinópolis',    '(37) 97777-5555');

insert into produtos values (100, 'Teclado', 10, 80.00, 95.00);
insert into produtos values (101, 'Mouse',    0, 40.00, 48.00);
insert into produtos values (102, 'Monitor',  4, 700.00, 820.00);
insert into produtos values (103, 'Webcam',   0, 150.00, 170.00);

insert into funcionarios values (1, 'Fernanda', 'TI',         5000.00);
insert into funcionarios values (2, 'Gustavo',  'TI',         4200.00);
insert into funcionarios values (3, 'Helena',   'Financeiro', 3800.00);

-- ===============================================================
-- 1) UPDATE: alterar valores de registros existentes
--    UPDATE tabela SET coluna1 = valor, coluna2 = valor WHERE condição;
-- ===============================================================

-- Boa prática: antes, um SELECT com a MESMA condição para conferir os registros afetados
select * from clientes where id = 5;
update clientes set telefone = '(37) 98888-7777' where id = 5;
select * from clientes where id = 5;

-- Cálculo sobre o valor atual: aumento de 10% para o setor de TI
select * from funcionarios where setor = 'TI';
update funcionarios set salario = salario * 1.10 where setor = 'TI';
select * from funcionarios order by id;        -- Fernanda 5500.00, Gustavo 4620.00, Helena (Financeiro) intacta

-- Várias colunas no mesmo UPDATE: UM SÓ "set", com as atribuições separadas por vírgula.
-- (O slide escreve "set preco_vista = 50.00, set preco_prazo = 60.90", que dá erro de sintaxe.)
update produtos set preco_vista = 50.00, preco_prazo = 60.90 where id = 100;
select * from produtos where id = 100;

-- ===============================================================
-- 2) DELETE: remover registros
--    DELETE FROM tabela WHERE condição;
-- ===============================================================
select * from clientes where cidade = 'Belo Horizonte';
delete from clientes where cidade = 'Belo Horizonte';
select * from clientes order by id;            -- Ana e Carla saíram

select * from produtos where quantidade = 0;
delete from produtos where quantidade = 0;
select * from produtos order by id;            -- Mouse e Webcam saíram

-- ===============================================================
-- 3) Sem WHERE: atinge TODAS as linhas ("CUIDADO AO UTILIZAR O DELETE SEM UMA CONDIÇÃO")
--    Para demonstrar sem perder os dados, o teste fica dentro de uma transação que é desfeita (rollback).
-- ===============================================================
begin;
update funcionarios set salario = 0;           -- sem where: zera o salário de todos
select * from funcionarios order by id;
rollback;                                      -- desfaz: nada foi gravado
select * from funcionarios order by id;       -- os salários continuam como estavam

begin;
delete from clientes;                          -- sem where: apaga todos os clientes
select count(*) as clientes_restantes from clientes;
rollback;
select count(*) as clientes_restantes from clientes;   -- continuam os 3 clientes

-- ===============================================================
-- 4) DELETE e chave estrangeira (ligação com a Aula 03)
-- ===============================================================
create table pedidos (
    id integer primary key,
    data date not null,
    valor numeric(10,2) not null,
    cliente_id integer not null references clientes(id)
);

insert into pedidos values (1, '2025-09-01', 1500.00, 2);
insert into pedidos values (2, '2025-09-02',  300.00, 2);
insert into pedidos values (3, '2025-09-03',  900.00, 4);

-- O cliente 2 (Bruno) tem pedidos: o banco IMPEDE apagá-lo.
-- ERRO esperado:
-- delete from clientes where id = 2;
--   ERROR: update or delete on table "clientes" violates foreign key constraint
--   "pedidos_cliente_id_fkey" on table "pedidos"
--   DETAIL: Key (id)=(2) is still referenced from table "pedidos".

-- Caminho 1: apagar primeiro os registros que dependem dele (os "filhos") e depois o cliente.
delete from pedidos where cliente_id = 2;
delete from clientes where id = 2;
select * from pedidos order by id;             -- sobra só o pedido do Diego

-- Caminho 2 (visto na Aula 03): declarar a FK com "on delete cascade" para o banco apagar os pedidos junto.

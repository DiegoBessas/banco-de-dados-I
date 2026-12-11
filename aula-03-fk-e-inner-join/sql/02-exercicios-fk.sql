-- Aula 03 - Chave estrangeira (FK) e INNER JOIN
-- Exercícios 1 a 4 dos slides (departamentos/funcionários e categorias/produtos).
-- Banco: aula_fk   (execute depois de 00-criar-bancos.sql; o modelo está em ../diagrama/)
--
-- Pode ser executado inteiro e repetido (as duas primeiras linhas apagam o que ficou de antes).

drop table if exists funcionarios, departamentos;
drop table if exists produtos, categorias;

-- ---------------------------------------------------------------
-- Exercício 1: cada funcionário pertence a um único departamento (1:N)
-- ---------------------------------------------------------------
create table departamentos (
    id integer primary key,
    nome varchar not null
);

create table funcionarios (
    id integer primary key,
    nome varchar not null,
    departamento_id integer not null references departamentos (id)
);

insert into departamentos values (1, 'Financeiro');
insert into departamentos values (2, 'Fiscal');

insert into funcionarios values (1, 'Diego', 1);
insert into funcionarios values (2, 'Saulo', 2);

-- Exercício 2: nome do funcionário e nome do departamento
select funcionarios.nome, departamentos.nome
from funcionarios inner join departamentos
on departamentos.id = funcionarios.departamento_id;

-- ---------------------------------------------------------------
-- Exercício 3: cada produto está ligado a uma única categoria (1:N)
-- Uma categoria pode ter VÁRIOS produtos; por isso a coluna categoria_id
-- NÃO leva "unique" (com "unique" a relação viraria 1:1).
-- ---------------------------------------------------------------
create table categorias (
    id integer primary key,
    descricao varchar not null
);

create table produtos (
    id integer primary key,
    nome varchar not null,
    preco numeric (10,2) not null,
    categoria_id integer not null references categorias (id)
);

insert into categorias values (1, 'consoles');
insert into categorias values (2, 'moveis');

insert into produtos values (1, 'xbox', 4000.00, 1);
insert into produtos values (2, 'sofa', 1000.00, 2);
-- Acrescentados para mostrar duas linhas na mesma categoria (o que o 1:N permite):
insert into produtos values (3, 'playstation', 3500.00, 1);
insert into produtos values (4, 'mesa', 800.00, 2);

-- Exercício 4: todos os produtos com o nome da categoria, do mais caro para o mais barato
select produtos.nome, categorias.descricao, produtos.preco
from produtos inner join categorias
on categorias.id = produtos.categoria_id
order by preco desc;

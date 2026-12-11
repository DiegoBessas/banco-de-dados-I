-- Aula 04 - DELETE e UPDATE
-- Atividades propostas nos slides (páginas 2 e 4).
-- Banco: aula_delete_update   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- ATENÇÃO: os arquivos enviados da aula não trazem a resolução destas duas atividades.
-- Este script é uma resolução de referência, escrita com dados fictícios (os slides sugerem
-- gerar os inserts com o ChatGPT). Pode ser executado inteiro e repetido.

drop table if exists clientes_atividade, funcionarios_atividade;

-- ---------------------------------------------------------------
-- Atividade DELETE
--  - criar a tabela de clientes (id, nome, cidade)
--  - inserir 5 clientes, 2 deles de Belo Horizonte
--  - apagar todos os clientes de Belo Horizonte
-- ---------------------------------------------------------------
create table clientes_atividade (
    id integer primary key,
    nome varchar(100) not null,
    cidade varchar(50)
);

insert into clientes_atividade values (1, 'Mariana Costa',  'Belo Horizonte');
insert into clientes_atividade values (2, 'Pedro Almeida',  'Nova Serrana');
insert into clientes_atividade values (3, 'Juliana Rocha',  'Belo Horizonte');
insert into clientes_atividade values (4, 'Rafael Lima',    'Divinópolis');
insert into clientes_atividade values (5, 'Camila Duarte',  'Pará de Minas');

-- conferir antes de apagar
select * from clientes_atividade where cidade = 'Belo Horizonte';

delete from clientes_atividade where cidade = 'Belo Horizonte';

select * from clientes_atividade order by id;   -- restam 3 clientes

-- ---------------------------------------------------------------
-- Atividade UPDATE
--  - criar a tabela de funcionários (id, nome, setor, salário)
--  - inserir 3 funcionários: 2 do setor de TI e 1 do Financeiro
--  - aumentar em 10% o salário de todos os funcionários de TI
-- ---------------------------------------------------------------
create table funcionarios_atividade (
    id integer primary key,
    nome varchar(100) not null,
    setor varchar(30) not null,
    salario numeric(10,2) not null
);

insert into funcionarios_atividade values (1, 'Lucas Martins',  'TI',         6000.00);
insert into funcionarios_atividade values (2, 'Beatriz Souza',  'TI',         4500.00);
insert into funcionarios_atividade values (3, 'Carlos Pereira', 'Financeiro', 5200.00);

-- conferir antes de alterar
select * from funcionarios_atividade where setor = 'TI';

update funcionarios_atividade set salario = salario * 1.10 where setor = 'TI';

select * from funcionarios_atividade order by id;   -- TI: 6600.00 e 4950.00; Financeiro: 5200.00 (intacto)

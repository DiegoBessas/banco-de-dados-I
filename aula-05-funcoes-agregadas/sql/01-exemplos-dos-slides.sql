-- Aula 05 - Funções agregadas
-- Exemplos dos slides: tipo SERIAL, COUNT, SUM, AVG, MIN, MAX, GROUP BY e HAVING.
-- Banco: aula_agregadas   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- Os slides citam as tabelas alunos, funcionarios e vendas; os dados abaixo seguem o que
-- os slides pedem (5 alunos, 2 de Engenharia de Software; 5 funcionários com um DBA, um de
-- Nova Serrana e um de Belo Horizonte). O script roda inteiro e pode ser repetido.
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

drop table if exists alunos, funcionarios, vendas;

-- ===============================================================
-- 1) Tipo SERIAL: o id é gerado sozinho (inteiro + sequência + valor padrão)
-- ===============================================================
create table alunos (
    id serial primary key,
    nome varchar(100) not null,
    email varchar(100),
    curso varchar(50) not null
);

-- Não se informa o id: o PostgreSQL pega o próximo valor da sequência.
-- (No slide o INSERT cita uma coluna "idade" que não existe na tabela; aqui as colunas são nome, email e curso.)
insert into alunos (nome, email, curso) values ('Maria', 'maria@email.com', 'Engenharia de Software');
insert into alunos (nome, email, curso) values ('João',  'joao@email.com',  'Engenharia de Software');
insert into alunos (nome, email, curso) values ('Ana',   null,              'Contabilidade');
insert into alunos (nome, email, curso) values ('Pedro', 'pedro@email.com', 'Contabilidade');
insert into alunos (nome, email, curso) values ('Lucas', 'lucas@email.com', 'Sistemas de Informação');

select * from alunos order by id;   -- ids 1 a 5, gerados automaticamente

create table funcionarios (
    id serial primary key,
    nome varchar(100) not null,
    cidade varchar(100) not null,
    salario numeric(10,2) not null,
    setor varchar(50) not null
);

insert into funcionarios (nome, cidade, salario, setor) values ('Fernanda', 'Nova Serrana',   5000.00, 'DBA');
insert into funcionarios (nome, cidade, salario, setor) values ('Gustavo',  'Belo Horizonte', 4200.00, 'Desenvolvimento');
insert into funcionarios (nome, cidade, salario, setor) values ('Helena',   'Nova Serrana',   3800.00, 'Financeiro');
insert into funcionarios (nome, cidade, salario, setor) values ('Igor',     'Belo Horizonte', 6500.00, 'DBA');
insert into funcionarios (nome, cidade, salario, setor) values ('Joana',    'Pará de Minas',  3000.00, 'Suporte');

-- ===============================================================
-- 2) COUNT(): conta registros
-- ===============================================================
select count(*) from alunos;                 -- todas as linhas
select count(email) from alunos;             -- só as linhas com e-mail preenchido (NULL não conta)
select count(*) from alunos where curso = 'Engenharia de Software';

-- O slide escreve "SELECT COUNT() FROM tabela": é só a forma geral. Com parênteses vazios o
-- PostgreSQL recusa ("count(*) must be used to call a parameterless aggregate function").

-- ===============================================================
-- 3) SUM(), AVG(), MIN() e MAX()
-- ===============================================================
select sum(salario) from funcionarios;
select sum(salario) from funcionarios where setor = 'DBA';

select avg(salario) from funcionarios;
select avg(salario) from funcionarios where setor = 'DBA';
select round(avg(salario), 2) as media_salarial from funcionarios;   -- complemento: arredondando

select min(salario) from funcionarios;
select min(salario) from funcionarios where cidade = 'Nova Serrana';

select max(salario) from funcionarios;
select max(salario) from funcionarios where cidade = 'Belo Horizonte';

-- ===============================================================
-- 4) GROUP BY: uma linha por grupo
-- ===============================================================
-- Quantos alunos em cada curso
select curso, count(*) quantidade from alunos group by curso order by curso;

-- Complemento: uma função agregada por grupo, para cada setor
select setor, count(*) as funcionarios, sum(salario) as folha, round(avg(salario), 2) as media
from funcionarios group by setor order by setor;

-- Total de vendas por vendedor em janeiro de 2025 (a tabela vendas dos slides)
create table vendas (
    id serial primary key,
    vendedor varchar(50) not null,
    valor numeric(10,2) not null,
    data date not null
);

insert into vendas (vendedor, valor, data) values ('Sílvio Santos', 600.00,  '2025-01-05');
insert into vendas (vendedor, valor, data) values ('Sílvio Santos', 500.00,  '2025-01-20');
insert into vendas (vendedor, valor, data) values ('Louro José',    900.00,  '2025-01-10');
insert into vendas (vendedor, valor, data) values ('Louro José',     50.00,  '2025-02-03');
insert into vendas (vendedor, valor, data) values ('Maria José',   1200.00,  '2025-01-12');
insert into vendas (vendedor, valor, data) values ('Maria José',    800.00,  '2025-01-25');

select vendedor, sum(valor) valor
from vendas
where data >= '2025-01-01' and data <= '2025-01-31'
group by vendedor
order by vendedor;

-- ===============================================================
-- 5) HAVING: filtro aplicado DEPOIS da agregação (o WHERE filtra ANTES, linha a linha)
-- ===============================================================
-- Total de vendas por vendedor que venderam acima de R$ 1.000,00
select vendedor, sum(valor) valor
from vendas
group by vendedor
having sum(valor) > 1000
order by vendedor;

-- Erro comum: usar a função agregada no WHERE.
-- ERRO esperado:
-- select vendedor, sum(valor) from vendas where sum(valor) > 1000 group by vendedor;
--   ERROR: aggregate functions are not allowed in WHERE

-- Outra regra do GROUP BY: toda coluna do SELECT que não é função agregada precisa estar no GROUP BY.
-- ERRO esperado:
-- select vendedor, valor from vendas group by vendedor;
--   ERROR: column "vendas.valor" must appear in the GROUP BY clause or be used in an aggregate function

-- Aula 07 - Funções internas: exercícios de funções de data e hora (slide 3)
-- Banco: aula_funcoes_internas   (execute depois de 00-criar-bancos.sql)
--
-- ATENÇÃO: o arquivo de respostas entregue não tem esta parte. Esta é uma RESOLUÇÃO DE REFERÊNCIA, escrita para
-- este repositório, com clientes fictícios.
-- Os resultados de CURRENT_DATE e AGE mudam conforme o dia em que o script é executado.
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

drop schema if exists datas cascade;
create schema datas;
set search_path to datas;

----EXERCÍCIO 01---- tabela de clientes e 10 clientes (5 nascidos antes de 2000)
-- O enunciado escreve "vharchar(50)": o tipo correto é varchar(50).
create table clientes (
    id              serial primary key,
    nome            varchar(50),
    data_nascimento date
);

insert into clientes (nome, data_nascimento) values
('Maria da Silva',   '1985-03-14'),   -- antes de 2000
('João Pereira',     '1992-11-02'),   -- antes de 2000
('Ana Costa',        '1978-07-30'),   -- antes de 2000
('Carlos Souza',     '1999-12-31'),   -- antes de 2000 (último dia de 1999)
('Fernanda Lima',    '1969-01-09'),   -- antes de 2000
('Lucas Martins',    '2000-01-01'),   -- primeiro dia de 2000: NÃO é "antes de 2000"
('Beatriz Rocha',    '2003-05-21'),
('Pedro Almeida',    '2007-09-08'),
('Juliana Ramos',    '2011-02-27'),
('Rafael Teixeira',  '2015-12-05');

----EXERCÍCIO 02---- nome do cliente e a data atual do sistema
select nome, current_date as data_atual from clientes order by id;

----EXERCÍCIO 03---- nome do cliente e sua idade
-- age(data) calcula a diferença entre hoje e a data (em anos, meses e dias); extract(year from ...) fica só com os anos.
select nome, data_nascimento, age(data_nascimento) as diferenca, extract(year from age(data_nascimento)) as idade
from clientes order by id;

-- age(a, b) com duas datas calcula a idade em outra data de referência (resultado fixo, não muda com o tempo):
select nome, extract(year from age(date '2025-10-28', data_nascimento)) as idade_em_28_10_2025
from clientes order by id;

----EXERCÍCIO 04---- clientes que nasceram antes de 2000
select nome from clientes where data_nascimento < '2000-01-01' order by id;

-- Outra forma, com extract (mas a comparação direta de datas pode usar índice; o extract, em geral, não):
select nome from clientes where extract(year from data_nascimento) < 2000 order by id;

reset search_path;

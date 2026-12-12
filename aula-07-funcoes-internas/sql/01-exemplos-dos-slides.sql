-- Aula 07 - Funções internas: exemplos dos slides
-- Banco: aula_funcoes_internas   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- Todos os exemplos dos slides, com as aspas corrigidas (os slides usam aspas curvas em dois exemplos; ver ../material/errata-slides.md)
-- e com um "AS" em cada coluna, para o resultado ter um nome legível.
-- Nada aqui depende de tabela, exceto o exemplo do CASE, que usa uma tabela "funcionarios" de exemplo.
-- Pode ser executado inteiro e repetido. No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

drop schema if exists exemplos cascade;
create schema exemplos;
set search_path to exemplos;


-- =====================================================================================
-- Funções matemáticas (slide 1)
-- =====================================================================================
select ceil(4.3)           as ceil;       -- menor inteiro maior ou igual: 5
select floor(4.9)          as floor;      -- maior inteiro menor ou igual: 4
select round(3.14159, 2)   as round;      -- arredonda para 2 casas: 3.14
select power(2, 3)         as power;      -- 2 elevado a 3: 8
select sqrt(16)            as sqrt;       -- raiz quadrada: 4

-- Os três "arredondamentos" lado a lado, com um valor negativo (onde eles mais diferem):
select ceil(-4.3) as ceil, floor(-4.3) as floor, round(-4.3) as round, trunc(-4.3) as trunc;
select ceil(4.5) as ceil, floor(4.5) as floor, round(4.5) as round, round(-4.5) as round_negativo;


-- =====================================================================================
-- Funções de strings (slides 1 e 2)
-- =====================================================================================
select length('PostgreSQL')                              as length;      -- 10
select upper('postgresql')                               as upper;       -- POSTGRESQL
select lower('POSTGRESQL')                               as lower;       -- postgresql
select substring('PostgreSQL', 1, 4)                     as substring;   -- Post (começa na posição 1)
select concat('José', ' ', 'Maria')                      as concat;      -- José Maria
select replace('Hello World', 'World', 'PostgreSQL')     as replace;     -- Hello PostgreSQL
select trim(' PostgreSQL ')                              as trim;        -- PostgreSQL (sem os espaços das pontas)
select position('@' in 'maria@exemplo.com.br')           as position;    -- 6

-- O slide usa um e-mail real de exemplo; aqui está um fictício, e o que acontece quando o texto não existe:
select position('@' in 'sem-arroba') as position_nao_encontrado;        -- 0

-- Diferença entre length (caracteres) e o que o TRIM faz:
select length(' PostgreSQL ') as com_espacos, length(trim(' PostgreSQL ')) as sem_espacos;

-- concat trata NULL como texto vazio; o operador || devolve NULL
select concat('Cliente: ', null, 'Maria') as concat, 'Cliente: ' || null || 'Maria' as barras;


-- =====================================================================================
-- Funções de data e hora (slides 2 e 3)
-- =====================================================================================
select current_date  as current_date;     -- data atual
select current_time  as current_time;     -- hora atual (com fuso)
select now()         as now;              -- data e hora atuais

select age('2025-02-01', '2024-01-01') as age;     -- 1 year 1 mon (o primeiro argumento é a data mais recente)
select age('2024-01-01', '2025-02-01') as age_invertido;   -- com os argumentos trocados, o resultado é negativo

select extract(year  from now()) as ano;
select extract(month from now()) as mes;
select extract(day   from now()) as dia;

-- extract também funciona com uma data fixa, e dá para pedir outras partes:
select extract(year from date '2025-10-28') as ano,
       extract(month from date '2025-10-28') as mes,
       extract(day from date '2025-10-28') as dia,
       extract(dow from date '2025-10-28') as dia_da_semana;      -- 0 = domingo ... 6 = sábado


-- =====================================================================================
-- Funções condicionais (slide 3)
-- =====================================================================================
-- O slide usa uma tabela "funcionarios" sem mostrar os dados; aqui está uma de exemplo.
create table funcionarios (
    id      serial primary key,
    nome    varchar(50),
    salario numeric(10,2)
);

insert into funcionarios (nome, salario) values
('Ana',    3500.00),
('Bruno',  5000.00),
('Carla',  7200.00),
('Daniel', 4200.50);

select nome, salario,
       case when salario > 5000 then 'Alto' else 'Baixo' end as categoria
from funcionarios
order by id;
-- Repare: Bruno ganha exatamente 5000 e cai em "Baixo", porque a condição é "maior que" (>), e não "maior ou igual" (>=).

select coalesce(null, 'Valor Padrao', 'Outro Valor') as coalesce;    -- primeiro valor que não é NULL
select nullif(10, 10) as nullif_iguais, nullif(10, 20) as nullif_diferentes;   -- NULL e 10

-- Uso típico do NULLIF: evitar divisão por zero (10 / NULLIF(0, 0) vira NULL, em vez de erro)
select 10 / nullif(0, 0) as divisao_segura;

reset search_path;

-- Aula 07 - Funções internas: exercícios de funções condicionais (slides 3 e 4)
-- Banco: aula_funcoes_internas   (execute depois de 00-criar-bancos.sql)
--
-- ATENÇÃO: o arquivo de respostas entregue não tem esta parte. Esta é uma RESOLUÇÃO DE REFERÊNCIA, escrita para
-- este repositório, com funcionários fictícios.
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

drop schema if exists condicionais cascade;
create schema condicionais;
set search_path to condicionais;

----EXERCÍCIO 01---- tabela de funcionários e 10 funcionários com o endereço nulo
-- O enunciado escreve os nomes com acento (funcionários, endereço); o PostgreSQL aceita, mas obriga a repetir
-- o acento em toda consulta. Aqui: funcionarios e endereco, como no padrão de nomes do curso (Aula 01).
-- O enunciado também usa aspas curvas no exemplo do INSERT; elas dão erro, o certo é a aspa simples reta '.
create table funcionarios (
    id       serial primary key,
    nome     varchar(50),
    endereco varchar(50),
    salario  decimal(10,2)
);

insert into funcionarios (nome, salario) values
('Saulo',    1000),
('Ana',      1500.50),
('Bruno',    1999.99),
('Carla',    2000),
('Daniel',   2350),
('Eduarda',  3100.75),
('Felipe',   4200),
('Gabriela', 5000),
('Henrique', 6800),
('Isabela',  9500);

select * from funcionarios order by id;

----EXERCÍCIO 02---- "Alto" para quem recebe 2.000 ou mais e "Baixo" para quem recebe menos de 2.000
-- Carla recebe exatamente 2000 e Bruno, 1999.99: mostram onde está a fronteira (>=).
select nome, salario,
       case when salario >= 2000 then 'Alto' else 'Baixo' end as categoria
from funcionarios
order by id;

----EXERCÍCIO 03---- endereço de cada funcionário; sem endereço, mostrar "não possui endereço cadastrado"
select nome, coalesce(endereco, 'não possui endereço cadastrado') as endereco
from funcionarios
order by id;

-- Complemento: com todos os endereços nulos (como pede o exercício 1), o COALESCE sempre cai no valor padrão.
-- Cadastrando o endereço de dois funcionários, dá para ver as duas situações na mesma consulta:
update funcionarios set endereco = 'Rua das Flores, 100' where nome = 'Saulo';
update funcionarios set endereco = 'Avenida Central, 250' where nome = 'Carla';

select nome, coalesce(endereco, 'não possui endereço cadastrado') as endereco
from funcionarios
order by id;

-- Um endereço em branco ('') não é NULL, então o COALESCE o mantém; NULLIF('', '') transforma o texto vazio em NULL:
update funcionarios set endereco = '' where nome = 'Ana';
select nome, coalesce(endereco, 'não possui endereço cadastrado') as com_coalesce,
             coalesce(nullif(trim(endereco), ''), 'não possui endereço cadastrado') as com_nullif
from funcionarios where nome in ('Saulo', 'Ana', 'Bruno')
order by id;

reset search_path;

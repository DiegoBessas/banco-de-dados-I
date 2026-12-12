-- Aula 06 - Normalização: exemplos dos slides
-- Banco: aula_normalizacao   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- Cada exemplo dos slides vira um schema, com a tabela "antes" (não normalizada) e as tabelas "depois".
-- Convenções: nomes em minúsculas com "_" (AlunoID do slide vira aluno_id; o PostgreSQL já converteria
-- AlunoID para alunoid, que é ruim de ler). Os ids dos slides (101, 102...) são informados à mão para
-- reproduzir as tabelas do slide; por isso as colunas são "integer primary key" e não "serial".
-- O script inteiro pode ser executado e repetido (cada schema é apagado e recriado).
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.


-- =====================================================================================
-- Exemplo 1 (slides 5 e 6) - 1FN: coluna com lista de valores  =>  relacionamento N:N
-- =====================================================================================
drop schema if exists ex1_1fn_nn cascade;
create schema ex1_1fn_nn;
set search_path to ex1_1fn_nn;

-- ANTES: a coluna curso guarda uma lista (viola a 1FN: o valor não é atômico)
create table alunos_nao_normalizada (
    aluno_id integer primary key,
    nome     varchar(100) not null,
    curso    varchar(200) not null
);

insert into alunos_nao_normalizada (aluno_id, nome, curso) values
(1, 'João',  'Engenharia, Matemática'),
(2, 'Maria', 'Administração'),
(3, 'Pedro', 'Direito, Economia, Contabilidade');

-- O problema na prática: procurar quem faz Matemática com "=" não encontra o João
select * from alunos_nao_normalizada where curso = 'Matemática';
-- só com LIKE (e ele também acharia "Matemática Aplicada", se existisse):
select * from alunos_nao_normalizada where curso like '%Matemática%';

-- DEPOIS: três tabelas (alunos, cursos e a tabela de junção alunos_cursos, como na Aula 03)
create table alunos (
    aluno_id integer primary key,
    nome     varchar(100) not null
);

create table cursos (
    curso_id   integer primary key,
    nome_curso varchar(100) not null
);

create table alunos_cursos (
    aluno_id integer not null references alunos (aluno_id),
    curso_id integer not null references cursos (curso_id),
    primary key (aluno_id, curso_id)
);

insert into alunos (aluno_id, nome) values (1, 'João'), (2, 'Maria'), (3, 'Pedro');

insert into cursos (curso_id, nome_curso) values
(101, 'Engenharia'), (102, 'Matemática'), (103, 'Administração'),
(104, 'Direito'), (105, 'Economia'), (106, 'Contabilidade');

insert into alunos_cursos (aluno_id, curso_id) values
(1, 101), (1, 102), (2, 103), (3, 104), (3, 105), (3, 106);

-- Agora a busca é exata:
select a.nome
from alunos a
join alunos_cursos ac on ac.aluno_id = a.aluno_id
join cursos c on c.curso_id = ac.curso_id
where c.nome_curso = 'Matemática';

-- E a tabela original pode ser remontada com um JOIN (string_agg junta os cursos em uma lista):
select a.aluno_id, a.nome, string_agg(c.nome_curso, ', ' order by c.curso_id) as curso
from alunos a
join alunos_cursos ac on ac.aluno_id = a.aluno_id
join cursos c on c.curso_id = ac.curso_id
group by a.aluno_id, a.nome
order by a.aluno_id;


-- =====================================================================================
-- Exemplo 2 (slides 7 e 8) - 1FN: telefones em uma coluna  =>  relacionamento 1:N
-- =====================================================================================
drop schema if exists ex2_1fn_1n cascade;
create schema ex2_1fn_1n;
set search_path to ex2_1fn_1n;

-- ANTES
create table pedidos_nao_normalizada (
    pedido_id integer primary key,
    cliente   varchar(100) not null,
    telefones varchar(200)
);

insert into pedidos_nao_normalizada (pedido_id, cliente, telefones) values
(1, 'João',  '1111-1111, 2222-2222'),
(2, 'Maria', '3333-3333');

-- DEPOIS, exatamente como no slide 8: pedidos(pedido_id, cliente) e telefones(cliente, telefone).
-- A ligação entre as duas tabelas é o NOME do cliente. Não dá para criar uma chave estrangeira
-- (cliente não é único em pedidos: o mesmo cliente pode fazer vários pedidos) e dois clientes
-- chamados "João" teriam os telefones misturados.
create table pedidos_slide (
    pedido_id integer primary key,
    cliente   varchar(100) not null
);

create table telefones_slide (
    cliente  varchar(100) not null,
    telefone varchar(20)  not null
);

insert into pedidos_slide (pedido_id, cliente) values (1, 'João'), (2, 'Maria');
insert into telefones_slide (cliente, telefone) values
('João', '1111-1111'), ('João', '2222-2222'), ('Maria', '3333-3333');

-- VERSÃO RECOMENDADA: o cliente vira uma tabela com id; telefones (1:N) e pedidos referenciam o id.
create table clientes (
    cliente_id serial primary key,
    nome       varchar(100) not null
);

create table telefones (
    telefone_id serial primary key,
    cliente_id  integer     not null references clientes (cliente_id),
    telefone    varchar(20) not null
);

create table pedidos (
    pedido_id  serial primary key,
    cliente_id integer not null references clientes (cliente_id)
);

insert into clientes (nome) values ('João'), ('Maria');                       -- ids 1 e 2
insert into telefones (cliente_id, telefone) values
(1, '1111-1111'), (1, '2222-2222'), (2, '3333-3333');
insert into pedidos (cliente_id) values (1), (2);                             -- pedidos 1 e 2

-- Remontando a tabela original (cada cliente com a lista dos seus telefones):
select p.pedido_id, c.nome as cliente, string_agg(t.telefone, ', ' order by t.telefone_id) as telefones
from pedidos p
join clientes c on c.cliente_id = p.cliente_id
left join telefones t on t.cliente_id = c.cliente_id
group by p.pedido_id, c.nome
order by p.pedido_id;


-- =====================================================================================
-- Exemplo 3 (slides 10 e 11) - 2FN: dependência parcial da chave composta
-- =====================================================================================
drop schema if exists ex3_2fn cascade;
create schema ex3_2fn;
set search_path to ex3_2fn;

-- ANTES: chave composta (pedido_id, produto_id).
-- nome_produto e preco dependem só de produto_id, e cliente depende só de pedido_id.
create table itens_nao_normalizada (
    pedido_id    integer       not null,
    produto_id   integer       not null,
    cliente      varchar(100)  not null,
    nome_produto varchar(100)  not null,
    preco        numeric(10,2) not null,
    primary key (pedido_id, produto_id)
);

insert into itens_nao_normalizada (pedido_id, produto_id, cliente, nome_produto, preco) values
(1, 101, 'João',  'Mouse',    50),
(1, 102, 'João',  'Teclado', 100),
(2, 103, 'Maria', 'Monitor', 500);

-- A anomalia de atualização: o Mouse também foi vendido em outro pedido (3) e o preço dele muda para 60.
insert into itens_nao_normalizada (pedido_id, produto_id, cliente, nome_produto, preco) values
(3, 101, 'Maria', 'Mouse', 50);

-- Se o UPDATE alcançar só uma das linhas do Mouse, o banco fica com dois preços para o mesmo produto:
update itens_nao_normalizada set preco = 60 where pedido_id = 1 and produto_id = 101;
select produto_id, nome_produto, preco from itens_nao_normalizada where produto_id = 101 order by pedido_id;

-- DEPOIS: três tabelas (pedidos, produtos e itens_pedido, com chave composta e duas chaves estrangeiras)
create table pedidos (
    pedido_id integer primary key,
    cliente   varchar(100) not null
);

create table produtos (
    produto_id   integer primary key,
    nome_produto varchar(100) not null,
    preco        numeric(10,2) not null
);

create table itens_pedido (
    pedido_id  integer not null references pedidos (pedido_id),
    produto_id integer not null references produtos (produto_id),
    primary key (pedido_id, produto_id)
);

insert into pedidos (pedido_id, cliente) values (1, 'João'), (2, 'Maria'), (3, 'Maria');
insert into produtos (produto_id, nome_produto, preco) values (101, 'Mouse', 50), (102, 'Teclado', 100), (103, 'Monitor', 500);
insert into itens_pedido (pedido_id, produto_id) values (1, 101), (1, 102), (2, 103), (3, 101);

-- Agora o preço do Mouse existe em um único lugar: um UPDATE de uma linha resolve para todos os pedidos
update produtos set preco = 60 where produto_id = 101;

select i.pedido_id, i.produto_id, p.cliente, pr.nome_produto, pr.preco
from itens_pedido i
join pedidos p   on p.pedido_id = i.pedido_id
join produtos pr on pr.produto_id = i.produto_id
order by i.pedido_id, i.produto_id;


-- =====================================================================================
-- Exemplo 4 (slides 13 e 14) - 3FN: dependência transitiva (cidade depende do CEP)
-- =====================================================================================
drop schema if exists ex4_3fn cascade;
create schema ex4_3fn;
set search_path to ex4_3fn;

-- ANTES: está na 2FN (chave simples), mas cidade depende de cep, e cep depende de cliente_id
create table clientes_nao_normalizada (
    cliente_id   integer primary key,
    nome_cliente varchar(100) not null,
    cidade       varchar(100) not null,
    cep          varchar(9)   not null
);

insert into clientes_nao_normalizada (cliente_id, nome_cliente, cidade, cep) values
(1, 'João',  'São Paulo',      '01000-000'),
(2, 'Maria', 'Rio de Janeiro', '20000-000');

-- A anomalia de inserção: o mesmo CEP pode ser cadastrado com cidades diferentes, e o banco aceita
insert into clientes_nao_normalizada (cliente_id, nome_cliente, cidade, cep) values
(3, 'Pedro', 'Sao Paulo', '01000-000');
select cep, cidade, count(*) as clientes from clientes_nao_normalizada group by cep, cidade order by cep, cidade;

-- DEPOIS: a cidade passa para uma tabela de CEPs
create table ceps (
    cep    varchar(9)   primary key,
    cidade varchar(100) not null
);

create table clientes (
    cliente_id   integer primary key,
    nome_cliente varchar(100) not null,
    cep          varchar(9)   not null references ceps (cep)
);

insert into ceps (cep, cidade) values ('01000-000', 'São Paulo'), ('20000-000', 'Rio de Janeiro');
insert into clientes (cliente_id, nome_cliente, cep) values
(1, 'João', '01000-000'), (2, 'Maria', '20000-000'), (3, 'Pedro', '01000-000');

-- Agora cada CEP tem uma única cidade, e corrigir o nome da cidade é um UPDATE de uma linha:
select c.cliente_id, c.nome_cliente, e.cidade, c.cep
from clientes c
join ceps e on e.cep = c.cep
order by c.cliente_id;

-- Tentar cadastrar o mesmo CEP duas vezes (com outra grafia de cidade) é recusado pela chave primária.
-- ERRO esperado (descomente e execute sozinho para ver):
-- insert into ceps (cep, cidade) values ('01000-000', 'Sao Paulo');
--   ERROR: duplicate key value violates unique constraint "ceps_pkey"

reset search_path;

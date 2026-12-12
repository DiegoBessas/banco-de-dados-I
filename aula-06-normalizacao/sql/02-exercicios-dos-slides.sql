-- Aula 06 - Normalização: exercícios dos slides (páginas 16 a 18)
-- Banco: aula_normalizacao   (execute depois de 00-criar-bancos.sql)
--
-- ATENÇÃO: os slides só trazem os enunciados. Esta é uma resolução de REFERÊNCIA, escrita para este
-- repositório; não é a resolução entregue em aula. Cada exercício fica em um schema próprio.
-- Os nomes seguem o padrão do curso (minúsculas e "_"), e os dados são os das tabelas dos slides.
-- Pode ser executado inteiro e repetido. No pgAdmin, execute cada SELECT sozinho para ver o resultado.


-- =====================================================================================
-- Exercício 1 (slide 16): matricula | aluno | disciplinas
--   Está em qual forma normal?  Como ficaria em 1FN?
-- =====================================================================================
-- Resposta: não está nem na 1FN, porque a coluna "disciplinas" guarda uma lista ("Matemática, História").
-- Em 1FN, a lista vira linhas de uma tabela de junção (relacionamento N:N entre alunos e disciplinas).
drop schema if exists exercicio_1 cascade;
create schema exercicio_1;
set search_path to exercicio_1;

create table matriculas_nao_normalizada (
    matricula   integer primary key,
    aluno       varchar(100) not null,
    disciplinas varchar(200) not null
);
insert into matriculas_nao_normalizada (matricula, aluno, disciplinas) values
(1, 'João',  'Matemática, História'),
(2, 'Maria', 'Física');

create table alunos (
    matricula integer primary key,
    aluno     varchar(100) not null
);

create table disciplinas (
    disciplina_id   integer primary key,
    nome_disciplina varchar(100) not null
);

create table alunos_disciplinas (
    matricula     integer not null references alunos (matricula),
    disciplina_id integer not null references disciplinas (disciplina_id),
    primary key (matricula, disciplina_id)
);

insert into alunos (matricula, aluno) values (1, 'João'), (2, 'Maria');
insert into disciplinas (disciplina_id, nome_disciplina) values (1, 'Matemática'), (2, 'História'), (3, 'Física');
insert into alunos_disciplinas (matricula, disciplina_id) values (1, 1), (1, 2), (2, 3);

-- Conferência: reconstrói a tabela original
select a.matricula, a.aluno, string_agg(d.nome_disciplina, ', ' order by d.disciplina_id) as disciplinas
from alunos a
join alunos_disciplinas ad on ad.matricula = a.matricula
join disciplinas d on d.disciplina_id = ad.disciplina_id
group by a.matricula, a.aluno
order by a.matricula;


-- =====================================================================================
-- Exercício 2 (slide 17): (pedido_id, produto_id) | cliente | produto | preco | endereco_cliente
--   Em qual forma normal está?  Como ficaria normalizada até a 3FN?
-- =====================================================================================
-- Resposta: está na 1FN (todos os valores são atômicos), mas NÃO está na 2FN. A chave é composta
-- (pedido_id, produto_id) e há dependências parciais:
--   cliente e endereco_cliente dependem só de pedido_id;  produto e preco dependem só de produto_id.
-- Na 3FN ainda há uma dependência transitiva: endereco_cliente depende de cliente (um atributo não-chave).
-- Resultado: 4 tabelas (clientes, pedidos, produtos, itens_pedido).
drop schema if exists exercicio_2 cascade;
create schema exercicio_2;
set search_path to exercicio_2;

create table pedidos_nao_normalizada (
    pedido_id        integer       not null,
    produto_id       integer       not null,
    cliente          varchar(100)  not null,
    produto          varchar(100)  not null,
    preco            numeric(10,2) not null,
    endereco_cliente varchar(200)  not null,
    primary key (pedido_id, produto_id)
);
insert into pedidos_nao_normalizada (pedido_id, produto_id, cliente, produto, preco, endereco_cliente) values
(1, 101, 'João',  'Mouse',    50,  'Rua A, 123'),
(1, 102, 'João',  'Teclado', 100,  'Rua A, 123'),
(2, 103, 'Maria', 'Monitor', 500,  'Rua B, 456');

create table clientes (
    cliente_id serial primary key,
    nome       varchar(100) not null,
    endereco   varchar(200) not null
);

create table pedidos (
    pedido_id  integer primary key,
    cliente_id integer not null references clientes (cliente_id)
);

create table produtos (
    produto_id integer primary key,
    nome       varchar(100)  not null,
    preco      numeric(10,2) not null
);

create table itens_pedido (
    pedido_id  integer not null references pedidos (pedido_id),
    produto_id integer not null references produtos (produto_id),
    primary key (pedido_id, produto_id)
);

insert into clientes (nome, endereco) values ('João', 'Rua A, 123'), ('Maria', 'Rua B, 456');   -- ids 1 e 2
insert into pedidos (pedido_id, cliente_id) values (1, 1), (2, 2);
insert into produtos (produto_id, nome, preco) values (101, 'Mouse', 50), (102, 'Teclado', 100), (103, 'Monitor', 500);
insert into itens_pedido (pedido_id, produto_id) values (1, 101), (1, 102), (2, 103);

-- Conferência: reconstrói a tabela original
select i.pedido_id, i.produto_id, c.nome as cliente, pr.nome as produto, pr.preco, c.endereco as endereco_cliente
from itens_pedido i
join pedidos p   on p.pedido_id = i.pedido_id
join clientes c  on c.cliente_id = p.cliente_id
join produtos pr on pr.produto_id = i.produto_id
order by i.pedido_id, i.produto_id;


-- =====================================================================================
-- Exercício 3 (slide 18): fornecedor_id | nome_fornecedor | produto | categoria
--   Em qual forma normal está?  Existe dependência transitiva?  Como ficaria em 3FN?
-- =====================================================================================
-- Resposta: está na 2FN (a chave fornecedor_id é simples, então não há dependência parcial) e não está na 3FN:
-- existe dependência transitiva  fornecedor_id -> produto -> categoria  (a categoria é do produto, não do fornecedor).
-- Em 3FN, a categoria vai para uma tabela própria e o produto passa a apontar para ela.
drop schema if exists exercicio_3 cascade;
create schema exercicio_3;
set search_path to exercicio_3;

create table fornecedores_nao_normalizada (
    fornecedor_id   integer primary key,
    nome_fornecedor varchar(100) not null,
    produto         varchar(100) not null,
    categoria       varchar(100) not null
);
insert into fornecedores_nao_normalizada (fornecedor_id, nome_fornecedor, produto, categoria) values
(1, 'TecnoShop', 'Notebook',   'Eletrônicos'),
(2, 'Casa Útil', 'Sofá',       'Móveis'),
(3, 'TecnoShop', 'Smartphone', 'Eletrônicos'),
(4, 'EstiloLar', 'Mesa',       'Móveis');

create table categorias (
    categoria_id serial primary key,
    nome         varchar(100) not null
);

create table produtos (
    produto_id   serial primary key,
    nome         varchar(100) not null,
    categoria_id integer not null references categorias (categoria_id)
);

create table fornecedores (
    fornecedor_id   integer primary key,
    nome_fornecedor varchar(100) not null,
    produto_id      integer not null references produtos (produto_id)
);

insert into categorias (nome) values ('Eletrônicos'), ('Móveis');                                  -- ids 1 e 2
insert into produtos (nome, categoria_id) values
('Notebook', 1), ('Sofá', 2), ('Smartphone', 1), ('Mesa', 2);                                      -- ids 1 a 4
insert into fornecedores (fornecedor_id, nome_fornecedor, produto_id) values
(1, 'TecnoShop', 1), (2, 'Casa Útil', 2), (3, 'TecnoShop', 3), (4, 'EstiloLar', 4);

-- Conferência: reconstrói a tabela original
select f.fornecedor_id, f.nome_fornecedor, p.nome as produto, c.nome as categoria
from fornecedores f
join produtos p   on p.produto_id = f.produto_id
join categorias c on c.categoria_id = p.categoria_id
order by f.fornecedor_id;

-- Variante (schema exercicio_3_variante)
-- Na tabela do slide, "TecnoShop" aparece com dois fornecedor_id diferentes (1 e 3), ou seja, a coluna
-- identifica a linha (fornecedor + produto) e não o fornecedor. Se cada fornecedor deve existir uma única vez
-- e vender vários produtos, o modelo mais fiel é uma tabela de junção (relacionamento N:N, como na Aula 03):
drop schema if exists exercicio_3_variante cascade;
create schema exercicio_3_variante;
set search_path to exercicio_3_variante;

create table categorias (
    categoria_id serial primary key,
    nome         varchar(100) not null
);

create table produtos (
    produto_id   serial primary key,
    nome         varchar(100) not null,
    categoria_id integer not null references categorias (categoria_id)
);

create table fornecedores (
    fornecedor_id   serial primary key,
    nome_fornecedor varchar(100) not null unique
);

create table fornecimentos (
    fornecedor_id integer not null references fornecedores (fornecedor_id),
    produto_id    integer not null references produtos (produto_id),
    primary key (fornecedor_id, produto_id)
);

insert into categorias (nome) values ('Eletrônicos'), ('Móveis');                                  -- ids 1 e 2
insert into produtos (nome, categoria_id) values
('Notebook', 1), ('Sofá', 2), ('Smartphone', 1), ('Mesa', 2);                                      -- ids 1 a 4
insert into fornecedores (nome_fornecedor) values ('TecnoShop'), ('Casa Útil'), ('EstiloLar');    -- ids 1, 2 e 3
insert into fornecimentos (fornecedor_id, produto_id) values (1, 1), (2, 2), (1, 3), (3, 4);

select f.nome_fornecedor, p.nome as produto, c.nome as categoria
from fornecimentos fo
join fornecedores f on f.fornecedor_id = fo.fornecedor_id
join produtos p     on p.produto_id = fo.produto_id
join categorias c   on c.categoria_id = p.categoria_id
order by f.nome_fornecedor, p.nome;

reset search_path;

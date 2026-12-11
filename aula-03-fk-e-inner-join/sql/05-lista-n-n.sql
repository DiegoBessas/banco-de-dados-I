-- Aula 03 - Chave estrangeira (FK) e INNER JOIN
-- Lista de exercícios, Parte 3: relacionamento N:N (muitos para muitos).
-- Banco: aula_join_nn   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- Mesma resolução de ../resolucao-original/exercicios_banco_de_dados_join.sql (Parte 3).
-- Mudanças: ponto e vírgula ao fim dos comandos e, nos exercícios 4 e 5, o "id" de cada
-- registro passa a ser informado (a coluna id é "integer primary key", sem valor automático;
-- os inserts originais não a preenchiam e eram recusados com "null value in column id").
-- Pode ser executado inteiro e repetido.

drop table if exists matriculas, alun0s, disciplin4s;
drop table if exists consultas, medicos, pacientes;
drop table if exists elenco, filmes, atores;
drop table if exists itens_pedido, pedidos, produtos;
drop table if exists participacoes, professores, projetos;

-- ---------------- EXERCÍCIO 01: alunos e disciplinas ----------------
create table alun0s (id integer primary key, aluno varchar(100) not null);
create table disciplin4s (id integer primary key, disciplina varchar(50) not null);
create table matriculas (
    data date,
    alun0s_id integer not null references alun0s(id),
    disciplin4s_id integer not null references disciplin4s(id),
    primary key (alun0s_id, disciplin4s_id)
);

insert into alun0s values (1, 'Diego');
insert into alun0s values (2, 'Silva');
insert into disciplin4s values (1, 'Banco de Dados');
insert into disciplin4s values (2, 'Sistemas Operacionais');
insert into matriculas values ('2025-08-01', 1, 1);
insert into matriculas values ('2025-08-01', 1, 2);
insert into matriculas values ('2025-08-01', 2, 1);
insert into matriculas values ('2025-08-01', 2, 2);

select alun0s.aluno, disciplin4s.disciplina, matriculas.data from matriculas
inner join alun0s on matriculas.alun0s_id = alun0s.id
inner join disciplin4s on matriculas.disciplin4s_id = disciplin4s.id;

-- ---------------- EXERCÍCIO 02: médicos e pacientes ----------------
create table medicos (id integer primary key, medico varchar(100) not null);
create table pacientes (id integer primary key, paciente varchar(100) not null);
create table consultas (
    data date,
    medicos_id integer not null references medicos(id),
    pacientes_id integer not null references pacientes(id),
    primary key (medicos_id, pacientes_id)
);

insert into medicos values (1, 'Rafael');
insert into medicos values (2, 'Renata');
insert into pacientes values (1, 'Diego');
insert into pacientes values (2, 'Saulo');
insert into consultas values ('2025-08-01', 1, 1);
insert into consultas values ('2025-08-01', 1, 2);
insert into consultas values ('2025-08-01', 2, 1);
insert into consultas values ('2025-08-01', 2, 2);

select medicos.medico, pacientes.paciente, consultas.data from consultas
inner join medicos on consultas.medicos_id = medicos.id
inner join pacientes on consultas.pacientes_id = pacientes.id;

-- ---------------- EXERCÍCIO 03: filmes e atores ----------------
create table filmes (id integer primary key, filme varchar(100) not null);
create table atores (id integer primary key, atores varchar(100) not null);
create table elenco (
    id integer primary key,
    num_atores numeric(10,2),
    filmes_id integer not null references filmes(id),
    atores_id integer not null references atores(id)
);

insert into filmes values (1, 'Uma Nova Esperança');
insert into filmes values (2, 'O Império Contra Ataca');
insert into atores values (1, 'Mark Hamill');
insert into atores values (2, 'Harrison Ford');
insert into elenco values (1, 19.00, 1, 1);
insert into elenco values (2, 19.00, 1, 2);
insert into elenco values (3, 30.00, 2, 1);
insert into elenco values (4, 30.00, 2, 2);

select filmes.filme, atores.atores, elenco.num_atores from elenco
inner join filmes on elenco.filmes_id = filmes.id
inner join atores on elenco.atores_id = atores.id;

-- ---------------- EXERCÍCIO 04: produtos e pedidos ----------------
create table produtos (
    id integer primary key,
    nome varchar(100) not null,
    preco numeric(10,2)
);

create table pedidos (
    id integer primary key,
    data date not null,
    cliente_id integer
);

create table itens_pedido (
    pedido_id integer references pedidos(id),
    produto_id integer references produtos(id),
    quantidade integer not null,
    primary key (pedido_id, produto_id)
);

insert into produtos (id, nome, preco) values (1, 'Teclado', 50.00), (2, 'Mouse', 30.00), (3, 'Monitor', 300.00);
insert into pedidos (id, data) values (1, '2023-01-15'), (2, '2023-01-16');
insert into itens_pedido (pedido_id, produto_id, quantidade) values (1, 1, 2), (1, 2, 1), (2, 1, 1), (2, 3, 2);

select p.id as numero_pedido, prod.nome as produto, ip.quantidade from pedidos p
inner join itens_pedido ip on p.id = ip.pedido_id
inner join produtos prod on ip.produto_id = prod.id
order by p.id, prod.nome;

-- ---------------- EXERCÍCIO 05: professores e projetos de pesquisa ----------------
create table professores (
    id integer primary key,
    nome varchar(100) not null
);

create table projetos (
    id integer primary key,
    titulo varchar(100) not null
);

create table participacoes (
    professor_id integer references professores(id),
    projeto_id integer references projetos(id),
    primary key (professor_id, projeto_id)
);

insert into professores (id, nome) values (1, 'Professor A'), (2, 'Professor B'), (3, 'Professor C');
insert into projetos (id, titulo) values (1, 'Projeto Alpha'), (2, 'Projeto Beta'), (3, 'Projeto Gamma');
insert into participacoes (professor_id, projeto_id) values (1, 1), (1, 2), (2, 1), (3, 2), (3, 3);

select prof.nome as professor, proj.titulo as projeto from professores prof
inner join participacoes part on prof.id = part.professor_id
inner join projetos proj on part.projeto_id = proj.id
order by prof.nome, proj.titulo;

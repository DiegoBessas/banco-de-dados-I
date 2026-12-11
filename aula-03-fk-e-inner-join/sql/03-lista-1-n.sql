-- Aula 03 - Chave estrangeira (FK) e INNER JOIN
-- Lista de exercícios, Parte 1: relacionamento 1:N (um para muitos).
-- Banco: aula_join_1n   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- Mesma resolução de ../resolucao/exercicios_banco_de_dados_join.sql (Parte 1), em um banco só para ela.
-- Pode ser executado inteiro e repetido.
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

drop table if exists pedidos, clientes;
drop table if exists livros, autores;
drop table if exists disciplinas, professores;
drop table if exists funcionarios, departamentos;
drop table if exists postagens, blogs;

-- ---------------- EXERCÍCIO 01: clientes e pedidos ----------------
create table clientes (id integer primary key, nome varchar(100) not null);

create table pedidos (
    id integer primary key,
    data date not null,
    cliente_id integer not null references clientes(id)
);

insert into clientes values (1, 'Diego');
insert into clientes values (2, 'Saulo');

insert into pedidos values (1, '2025-08-01', 1);
insert into pedidos values (2, '2025-08-02', 1);
insert into pedidos values (3, '2025-08-02', 2);
insert into pedidos values (4, '2025-08-02', 2);

select pedidos.id, pedidos.data, clientes.nome from pedidos
inner join clientes on clientes.id = pedidos.cliente_id;

-- ---------------- EXERCÍCIO 02: autores e livros ----------------
create table autores (id integer primary key, nome varchar(100) not null);

create table livros (
    id integer primary key,
    nome varchar(100) not null,
    data date not null,
    autor_id integer not null references autores(id)
);

insert into autores values (1, 'Machado de Assis');
insert into autores values (2, 'H. P. Lovecraft');
insert into autores values (3, 'Frank Herbert');

insert into livros values (1, 'Dom Casmurro', '1899-01-01', 1);
insert into livros values (2, 'Memórias Póstumas de Brás Cubas', '1881-01-01', 1);
insert into livros values (3, 'Nas Montanhas da Loucura', '1931-01-01', 2);
insert into livros values (4, 'O Chamado de Cthulhu', '1928-02-01', 2);
insert into livros values (5, 'Duna', '1965-05-02', 3);
insert into livros values (6, 'O Messias de Duna', '1970-05-03', 3);

select livros.nome, autores.nome from livros
inner join autores on autores.id = livros.autor_id;

-- ---------------- EXERCÍCIO 03: professores e disciplinas ----------------
create table professores (id integer primary key, nome_professor varchar(100) not null);

create table disciplinas (
    id integer primary key,
    nome_disciplina varchar(50) not null,
    professores_id integer not null references professores(id)
);

insert into professores values (1, 'Saulo');
insert into professores values (2, 'Rafael');
insert into professores values (3, 'Bruno');

insert into disciplinas values (1, 'Banco de Dados I', 1);
insert into disciplinas values (2, 'Banco de Dados II', 1);
insert into disciplinas values (3, 'Gestão de Conteúdos na Web', 2);
insert into disciplinas values (4, 'Sistemas Operacionais', 2);
insert into disciplinas values (5, 'AEDS I', 3);
insert into disciplinas values (6, 'AEDS II', 3);

select disciplinas.nome_disciplina, professores.nome_professor from disciplinas
inner join professores on professores.id = disciplinas.professores_id;

-- ---------------- EXERCÍCIO 04: departamentos e funcionários ----------------
create table departamentos (id integer primary key, nome_dep varchar(50) not null);

create table funcionarios (
    id integer primary key,
    nome_func varchar(100) not null,
    salario numeric(10,2) not null,
    departamento_id integer not null references departamentos(id)
);

insert into departamentos values (1, 'Financeiro');
insert into departamentos values (2, 'Fiscal');
insert into departamentos values (3, 'Vendas');

insert into funcionarios values (1, 'Diego', 2000.00, 1);
insert into funcionarios values (2, 'Magno', 3000.00, 1);
insert into funcionarios values (3, 'Cilézia', 3200.00, 2);
insert into funcionarios values (4, 'Denner', 3200.00, 2);
insert into funcionarios values (5, 'Clayton', 4200.00, 3);
insert into funcionarios values (6, 'Nirlanda', 4200.00, 3);

select funcionarios.nome_func, departamentos.nome_dep from funcionarios
inner join departamentos on departamentos.id = funcionarios.departamento_id;

-- ---------------- EXERCÍCIO 05: blogs e postagens ----------------
create table blogs (id integer primary key, nome_blog varchar(50) not null);

create table postagens (
    id integer primary key,
    nome_post varchar(100) not null,
    blog_id integer not null references blogs(id)
);

insert into blogs values (1, 'Esportes');
insert into blogs values (2, 'Ciências');
insert into blogs values (3, 'Tecnologia');

insert into postagens values (1, 'Verstappen vence GP da Itália', 1);
insert into postagens values (2, 'Cruzeiro elimina Atlético-MG', 1);
insert into postagens values (3, 'Medicamento para tetraplégicos é criado', 2);
insert into postagens values (4, 'Cientistas descobrem novo planeta habitável', 2);
insert into postagens values (5, 'Linguagem de programação ganha nova versão', 3);
insert into postagens values (6, 'Como escolher um notebook para estudar', 3);

select postagens.nome_post, blogs.nome_blog from postagens
inner join blogs on blogs.id = postagens.blog_id;

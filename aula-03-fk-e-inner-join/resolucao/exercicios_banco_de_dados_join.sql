-- Aula 03 - Lista de exercícios de relacionamentos (15 exercícios, 1:N, 1:1 e N:N).
-- Banco: aula_join (um só). Pode ser executado inteiro e repetido.
--
-- Cada parte fica em um SCHEMA próprio (parte_1_1n, parte_2_11 e parte_3_nn). Assim os nomes de
-- tabela que se repetem entre as partes (pedidos, professores, alunos, disciplinas) não colidem.
-- "set search_path" faz os comandos seguintes usarem o schema da parte. Para consultar depois,
-- repita o "set search_path" ou escreva schema.tabela (ex.: parte_3_nn.pedidos).
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.
-- As mesmas respostas, uma parte por banco, estão em ../sql/03, 04 e 05.

----------Parte 1 – Relacionamento 1:N (um para muitos)----------
drop schema if exists parte_1_1n cascade;
create schema parte_1_1n;
set search_path to parte_1_1n;

----------EXERCÍCIO 01: clientes e pedidos----------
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

----------EXERCÍCIO 02: autores e livros----------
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

----------EXERCÍCIO 03: professores e disciplinas----------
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

----------EXERCÍCIO 04: departamentos e funcionários----------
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

----------EXERCÍCIO 05: blogs e postagens----------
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

----------Parte 2 – Relacionamento 1:1 (um para um)----------
drop schema if exists parte_2_11 cascade;
create schema parte_2_11;
set search_path to parte_2_11;

----------EXERCÍCIO 01: pessoa e passaporte----------
create table pessoas (id integer primary key, nome varchar(100) not null);
create table passaportes (
    id integer primary key,
    num_pass varchar(50) not null,
    pessoas_id integer not null unique references pessoas(id)
);

insert into pessoas values (1, 'Diego');
insert into pessoas values (2, 'Saulo');
insert into passaportes values (1, 'DI251003', 1);
insert into passaportes values (2, 'SA123456', 2);

select passaportes.num_pass, pessoas.nome from passaportes
inner join pessoas on pessoas.id = passaportes.pessoas_id;

----------EXERCÍCIO 02: usuário e perfil----------
create table usuarios (id integer primary key, username varchar(100) not null);
create table perfis (
    id integer primary key,
    perfil varchar(100) not null,
    usuarios_id integer not null unique references usuarios(id)
);

insert into usuarios values (1, 'Diego');
insert into usuarios values (2, 'Saulo');
insert into perfis values (1, 'Perfil 01', 1);
insert into perfis values (2, 'Perfil 02', 2);

select perfis.perfil, usuarios.username from perfis
inner join usuarios on usuarios.id = perfis.usuarios_id;

----------EXERCÍCIO 03: empresa e endereço da sede----------
create table empresas (id integer primary key, empresa varchar(100) not null);
create table enderecos_sede (
    id integer primary key,
    endereco varchar(100) not null,
    empresas_id integer not null unique references empresas(id)
);

insert into empresas values (1, 'Microsoft');
insert into empresas values (2, 'Sony');
insert into enderecos_sede values (1, 'Rua XSX', 1);
insert into enderecos_sede values (2, 'Rua PS5', 2);

select enderecos_sede.endereco, empresas.empresa from enderecos_sede
inner join empresas on empresas.id = enderecos_sede.empresas_id;

----------EXERCÍCIO 04: aluno e boletim----------
create table alunos (id integer primary key, nome varchar(100) not null);
create table boletins (
    id integer primary key,
    media numeric(10,2) not null,
    alunos_id integer not null unique references alunos(id)
);

insert into alunos values (1, 'Diego');
insert into alunos values (2, 'Silva');
insert into boletins values (1, 25.00, 1);
insert into boletins values (2, 24.50, 2);

select boletins.media, alunos.nome from boletins
inner join alunos on alunos.id = boletins.alunos_id;

----------EXERCÍCIO 05: funcionário e carteira de trabalho----------
create table funcionarios (id integer primary key, funcionario varchar(100) not null);
create table carteiras_trabalho (
    id integer primary key,
    num_carteira varchar(50) not null,
    funcionarios_id integer not null unique references funcionarios(id)
);

insert into funcionarios values (1, 'Diego');
insert into funcionarios values (2, 'Saulo');
insert into carteiras_trabalho values (1, '12345678910', 1);
insert into carteiras_trabalho values (2, '10987654321', 2);

select carteiras_trabalho.num_carteira, funcionarios.funcionario from carteiras_trabalho
inner join funcionarios on funcionarios.id = carteiras_trabalho.funcionarios_id;

----------Parte 3 – Relacionamento N:N (muitos para muitos)----------
drop schema if exists parte_3_nn cascade;
create schema parte_3_nn;
set search_path to parte_3_nn;

----------EXERCÍCIO 01: alunos e disciplinas----------
create table alunos (id integer primary key, aluno varchar(100) not null);
create table disciplinas (id integer primary key, disciplina varchar(50) not null);
create table matriculas (
    data date,
    alunos_id integer not null references alunos(id),
    disciplinas_id integer not null references disciplinas(id),
    primary key (alunos_id, disciplinas_id)
);

insert into alunos values (1, 'Diego');
insert into alunos values (2, 'Silva');
insert into disciplinas values (1, 'Banco de Dados');
insert into disciplinas values (2, 'Sistemas Operacionais');
insert into matriculas values ('2025-08-01', 1, 1);
insert into matriculas values ('2025-08-01', 1, 2);
insert into matriculas values ('2025-08-01', 2, 1);
insert into matriculas values ('2025-08-01', 2, 2);

select alunos.aluno, disciplinas.disciplina, matriculas.data from matriculas
inner join alunos on matriculas.alunos_id = alunos.id
inner join disciplinas on matriculas.disciplinas_id = disciplinas.id;

----------EXERCÍCIO 02: médicos e pacientes----------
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

----------EXERCÍCIO 03: filmes e atores----------
create table filmes (id integer primary key, filme varchar(100) not null);
create table atores (id integer primary key, ator varchar(100) not null);
create table elenco (
    filmes_id integer not null references filmes(id),
    atores_id integer not null references atores(id),
    primary key (filmes_id, atores_id)
);

insert into filmes values (1, 'Uma Nova Esperança');
insert into filmes values (2, 'O Império Contra Ataca');
insert into atores values (1, 'Mark Hamill');
insert into atores values (2, 'Harrison Ford');
insert into elenco values (1, 1);
insert into elenco values (1, 2);
insert into elenco values (2, 1);
insert into elenco values (2, 2);

select filmes.filme, atores.ator from elenco
inner join filmes on elenco.filmes_id = filmes.id
inner join atores on elenco.atores_id = atores.id;

----------EXERCÍCIO 04: produtos e pedidos----------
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

----------EXERCÍCIO 05: professores e projetos de pesquisa----------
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

set search_path to public;

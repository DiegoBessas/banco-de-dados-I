----------Parte 1 – Relacionamento 1:N (um para muitos)----------

----------EXERCÍCIO 01----------
create table clientes (id integer PRIMARY KEY,nome varchar(100) not null)

create table pedidos (
	id integer primary key,
	data date not null,
	cliente_id integer not null references clientes(id)
)

insert into clientes values (1, 'Diego')
insert into clientes values (2, 'Saulo')

insert into pedidos values (1, '2025-08-01', 1)
insert into pedidos values (2,'2025-08-02', 1)
insert into pedidos values (3, '2025-08-02', 2)
insert into pedidos values (4, '2025-08-02', 2)

select pedidos.id, pedidos.data, clientes.nome from pedidos 
inner join clientes on clientes.id = pedidos.cliente_id
--------------------------------

----------EXERCÍCIO 02----------
create table autores (id integer primary key, nome varchar (100) not null)

create table livros (
	id integer primary key,
	nome varchar (100) not null,
	data date not null,
	autor_id integer not null references autores (id)
)

insert into autores values (1, 'Machado de Assis')
insert into autores values (2, 'H.P Lovecraft')
insert into autores values (3, 'Frank Hebert')

insert into livros values (1, 'Dom Casmurro', '1899-01-01', 1)
insert into livros values (2, 'Memórias Póstumas de Brás Cubas', '1881-01-01', 1)
insert into livros values (3, 'Nas Montanhas da Loucura', '1931-01-01', 2)
insert into livros values (4, 'O Chamado de Cthulhu', '1928-02-01', 2)
insert into livros values (5, 'Duna', '1965-05-02', 3)
insert into livros values (6, 'O Messias de Duna', '1970-05-03', 3)

select livros.nome, autores.nome from livros
inner join autores on autores.id = livros.autor_id
--------------------------------

----------EXERCÍCIO 03----------
create table professores (id integer primary key, nome_professor varchar (100) not null)

create table disciplinas (
	id integer primary key,
	nome_disciplina varchar (50) not null,
	professores_id integer not null references professores (id)
)

insert into professores values (1, 'Saulo')
insert into professores values (2, 'Rafael')
insert into professores values (3, 'Bruno')

insert into disciplinas values (1, 'Banco de Dados I', 1)
insert into disciplinas values (2, 'Banco de Dados II', 1)
insert into disciplinas values (3, 'Gestão de Conteúdos na Web', 2)
insert into disciplinas values (4, 'Sistemas Operacionais', 2)
insert into disciplinas values (5, 'AEDS I', 3)
insert into disciplinas values (6, 'AEDS II', 3)

select disciplinas.nome_disciplina, professores.nome_professor from disciplinas
inner join professores on professores.id = disciplinas.professores_id
--------------------------------

----------EXERCÍCIO 04----------
create table departamentos (id integer primary key, nome_dep varchar (50) not null)

create table funcionarios (
	id integer primary key,
	nome_func varchar (100) not null,
	salario numeric (10,2) not null,
	departamento_id integer not null references departamentos (id)
)

insert into departamentos values (1, 'Financeiro')
insert into departamentos values (2, 'Fiscal')
insert into departamentos values (3, 'Vendas')

insert into funcionarios values (1, 'Diego', 2000.00, 1)
insert into funcionarios values (2, 'Magno', 3000.00, 1)
insert into funcionarios values (3, 'Cilézia', 3200.00, 2)
insert into funcionarios values (4, 'Denner', 3200.00, 2)
insert into funcionarios values (5, 'Clayton', 4200.00, 3)
insert into funcionarios values (6, 'Nirlanda', 4200.00, 3)

select funcionarios.nome_func, departamentos.nome_dep from funcionarios
inner join departamentos on departamentos.id = funcionarios.departamento_id
--------------------------------

----------EXERCÍCIO 05----------
create table blogs (id integer primary key, nome_blog varchar (50) not null)

create table posts (
	id integer primary key,
	nome_post varchar (100) not null,
	blog_id integer not null references blogs (id)
)

insert into blogs values (1, 'Esportes')
insert into blogs values (2, 'Ciências')
insert into blogs values (3, 'Política')

insert into posts values (1, 'Verstappen vence GP da Itália', 1)
insert into posts values (2, 'Cruzeiro elimina Atlético-MG', 1)
insert into posts values (3, 'Medicamento para tetraplégicos é criado', 2)
insert into posts values (4, 'Cientistas descobrem novo planeta habitável', 2)
insert into posts values (5, 'Bolsonaro é condenado', 3)
insert into posts values (6, 'Charlie Kirk é morto nos EUA', 3)

select posts.nome_post, blogs.nome_blog from posts
inner join blogs on blogs.id = posts.blog_id
--------------------------------

----------Parte 2 – Relacionamento 1:1 (um para um)----------

----------EXERCÍCIO 01----------
create table pessoas (id integer primary key, nome varchar (100) not null)
create table passaporte (
	id integer primary key,
	num_pass varchar (50) not null,
	pessoas_id integer not null unique references pessoas(id)
)

insert into pessoas values (1, 'Diego')
insert into pessoas values (2, 'Saulo')
insert into passaporte values (1, 'DI251003', 1)
insert into passaporte values (2, 'SA123456', 2)

select passaporte.num_pass, pessoas.nome from passaporte
inner join pessoas on pessoas.id = passaporte.pessoas_id
--------------------------------

----------EXERCÍCIO 02----------
create table usuarios (id integer primary key, username varchar (100) not null)
create table perfis (
	id integer primary key,
	perfil varchar (100) not null,
	usuarios_id integer not null unique references usuarios (id)
)

insert into usuarios values (1, 'Diego')
insert into usuarios values (2, 'Saulo')
insert into perfis values (1, 'Perfil 01', 1)
insert into perfis values (2, 'Perfil 02', 2)

select perfis.perfil, usuarios.username from perfis
inner join usuarios on usuarios.id = perfis.usuarios_id
--------------------------------

----------EXERCÍCIO 03----------
create table empresas (id integer primary key, empresa varchar (100) not null)
create table endereco_sede(
	id integer primary key,
	endereco varchar (100) not null,
	empresas_id integer not null unique references empresas (id)
)

insert into empresas values (1, 'Microsoft')
insert into empresas values (2, 'Sony')
insert into endereco_sede values (1, 'Rua XSX', 1)
insert into endereco_sede values (2, 'Rua PS5', 2)

select endereco_sede.endereco, empresas.empresa from endereco_sede
inner join empresas on empresas.id = endereco_sede.empresas_id
--------------------------------

----------EXERCÍCIO 04----------
create table alunos (id integer primary key, nomes varchar (100) not null)
create table boletins(
	id integer primary key,
	media numeric (10,2) not null,
	alunos_id integer not null unique references empresas (id)
)

insert into alunos values (1, 'Diego')
insert into alunos values (2, 'Silva')
insert into boletins values (1, 25.00, 1)
insert into boletins values (2, 24.50, 2)

select boletins.media, alunos.nomes from boletins
inner join alunos on alunos.id = boletins.alunos_id
--------------------------------

----------EXERCÍCIO 05----------
create table func (id integer primary key, funcionario varchar (100) not null)
create table carteira_trabalho (
	id integer primary key,
	num_carteira varchar (50) not null,
	func_id integer not null unique references func (id)
)

insert into func values (1, 'Diego')
insert into func values (2, 'Saulo')
insert into carteira_trabalho values (1, '12345678910', 1)
insert into carteira_trabalho values (2, '10987654321', 2)

select carteira_trabalho.num_carteira, func.funcionario from carteira_trabalho
inner join func on func.id = carteira_trabalho.func_id
--------------------------------

----------Parte 3 – Relacionamento N:N (muitos para muitos)----------

----------EXERCÍCIO 01----------
create table alun0s (id integer primary key, aluno varchar (100) not null)
create table disciplin4s (id integer primary key, disciplina varchar (50) not null)
create table matriculas (
	data date,
	alun0s_id integer not null references alun0s (id),
	disciplin4s_id integer not null references disciplin4s (id),
	primary key (alun0s_id, disciplin4s_id)
)

insert into alun0s values (1, 'Diego')
insert into alun0s values (2, 'Silva')
insert into disciplin4s values (1, 'Banco de Dados')
insert into disciplin4s values (2, 'Sistemas Operacionais')
insert into matriculas values ('2025-08-01', 1, 1)
insert into matriculas values ('2025-08-01', 1, 2)
insert into matriculas values ('2025-08-01', 2, 1)
insert into matriculas values ('2025-08-01', 2, 2)

select alun0s.aluno, disciplin4s.disciplina, matriculas.data FROM matriculas
inner join alun0s ON matriculas.alun0s_id = alun0s.id
inner join disciplin4s ON matriculas.disciplin4s_id = disciplin4s.id
--------------------------------

----------EXERCÍCIO 02----------
create table medicos (id integer primary key, medico varchar (100) not null)
create table pacientes (id integer primary key, paciente varchar (100) not null)
create table consultas (
	data date,
	medicos_id integer not null references medicos (id),
	pacientes_id integer not null references pacientes (id),
	primary key (medicos_id, pacientes_id)
)

insert into medicos values (1, 'Rafael')
insert into medicos values (2, 'Renata')
insert into pacientes values (1, 'Diego')
insert into pacientes values (2, 'Saulo')
insert into consultas values ('2025-08-01', 1, 1)
insert into consultas values ('2025-08-01', 1, 2)
insert into consultas values ('2025-08-01', 2, 1)
insert into consultas values ('2025-08-01', 2, 2)

select medicos.medico, pacientes.paciente, consultas.data from consultas
inner join medicos on consultas.medicos_id = medicos.id
inner join pacientes on consultas.pacientes_id = pacientes.id
--------------------------------

----------EXERCÍCIO 03----------
create table filmes (id integer primary key, filme varchar (100) not null)
create table atores (id integer primary key, atores varchar (100) not null)
create table elenco (
	id integer primary key,
	num_atores numeric (10,2),
	filmes_id integer not null references filmes (id),
	atores_id integer not null references atores (id)
)

insert into filmes values (1, 'Uma Nova Esperança')
insert into filmes values (2, 'O Império Contra Ataca')
insert into atores values (1, 'Mark Hamill')
insert into atores values (2, 'Harrison Ford')
insert into elenco values (1, 19.00, 1, 1)
insert into elenco values (2, 19.00, 1, 2)
insert into elenco values (3, 30.00, 2, 1)
insert into elenco values (4, 30.00, 2, 2)

select filmes.filme, atores.atores, elenco.num_atores from elenco
inner join filmes on elenco.filmes_id = filmes.id
inner join atores on elenco.atores_id = atores.id
--------------------------------

----------EXERCÍCIO 04----------
CREATE TABLE produtos (
    id integer PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco NUMERIC(10,2)
)

CREATE TABLE pedidos (
    id integer PRIMARY KEY,
    data DATE NOT NULL,
    cliente_id INTEGER);

CREATE TABLE itens_pedido (
    pedido_id INTEGER REFERENCES pedidos(id),
    produto_id INTEGER REFERENCES produtos(id),
    quantidade INTEGER NOT NULL,
    PRIMARY KEY (pedido_id, produto_id))

INSERT INTO produtos (nome, preco) VALUES ('Teclado', 50.00),('Mouse', 30.00),('Monitor', 300.00)

INSERT INTO pedidos (data) VALUES ('2023-01-15'),('2023-01-16')

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade) VALUES (1, 1, 2),(1, 2, 1),(2, 1, 1),(2, 3, 2)

SELECT p.id AS numero_pedido, prod.nome AS produto, ip.quantidade FROM pedidos p
INNER JOIN itens_pedido ip ON p.id = ip.pedido_id
INNER JOIN produtos prod ON ip.produto_id = prod.id
ORDER BY p.id, prod.nome
--------------------------------

----------EXERCÍCIO 05----------
CREATE TABLE professores (
    id integer PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
)

CREATE TABLE projetos (
    id integer PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL
)

CREATE TABLE participacoes (
    professor_id INTEGER REFERENCES professores(id),
    projeto_id INTEGER REFERENCES projetos(id),
    PRIMARY KEY (professor_id, projeto_id)
)

INSERT INTO professores (nome) VALUES ('Professor A'),('Professor B'),('Professor C')

INSERT INTO projetos (titulo) VALUES ('Projeto Alpha'),('Projeto Beta'),('Projeto Gamma')

INSERT INTO participacoes (professor_id, projeto_id) VALUES (1, 1),(1, 2),(2, 1),(3, 2),(3, 3)

SELECT prof.nome AS professor, proj.titulo AS projeto FROM professores prof
INNER JOIN participacoes part ON prof.id = part.professor_id
INNER JOIN projetos proj ON part.projeto_id = proj.id
ORDER BY prof.nome, proj.titulo
--------------------------------
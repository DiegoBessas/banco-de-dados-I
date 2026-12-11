-- Aula 03 - Chave estrangeira (FK) e INNER JOIN
-- Exemplos dos slides: relacionamentos 1:N, 1:1 e N:N, chave primária composta e alias.
-- Banco: aula_fk   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- O script roda inteiro e pode ser repetido (as 3 linhas abaixo apagam o que ficou de antes).
-- Os comandos que os slides marcam como "Erro" estão COMENTADOS: um comando com erro
-- interrompe tudo o que foi enviado junto. Para ver o erro, copie o comando e execute-o sozinho.

drop table if exists matriculas, alunos, disciplinas;
drop table if exists documentos, pedidos, clientes;
drop table if exists pedidos_cascade, clientes_cascade;

-- ===============================================================
-- 1) Um para muitos (1:N): um cliente faz vários pedidos
-- ===============================================================
create table clientes (
    id integer primary key,
    nome varchar(100) not null
);

create table pedidos (
    id integer primary key,
    data date not null,
    cliente_id integer not null references clientes(id)   -- chave estrangeira
);

insert into clientes values (1, 'Saulo');
insert into clientes values (2, 'Marcela');

insert into pedidos values (1, '2025-08-01', 1);   -- sucesso
insert into pedidos values (2, '2025-08-02', 1);   -- sucesso (o mesmo cliente pode ter vários pedidos)

-- ERRO esperado: o cliente 3 não existe (violação da chave estrangeira):
-- insert into pedidos values (3, '2025-08-03', 3);
--   ERROR: insert or update on table "pedidos" violates foreign key constraint "pedidos_cliente_id_fkey"
--   DETAIL: Key (cliente_id)=(3) is not present in table "clientes".

-- ===============================================================
-- INNER JOIN: número do pedido, data e nome do cliente
-- (as duas versões dos slides são equivalentes: a ordem dentro do ON não importa)
-- ===============================================================
select pedidos.id, pedidos.data, clientes.nome
from pedidos
inner join clientes on clientes.id = pedidos.cliente_id;

select pedidos.id, pedidos.data, clientes.nome
from pedidos
inner join clientes on pedidos.cliente_id = clientes.id;
-- A Marcela não aparece: o INNER JOIN só devolve registros com correspondência nas duas tabelas.

-- ===============================================================
-- 2) Um para um (1:1): UNIQUE na chave estrangeira
-- ===============================================================
create table documentos (
    id integer primary key,
    rg varchar not null,
    cpf varchar not null,
    cliente_id integer not null unique references clientes(id)
);

insert into documentos values (1, 'MG12345678', '044.557.989-99', 1);   -- sucesso
insert into documentos values (2, 'MG44345677', '988.578.545-01', 2);   -- sucesso

-- ERRO esperado: o cliente 1 já tem documentos (violação do UNIQUE):
-- insert into documentos values (3, 'MG44345677', '988.578.545-01', 1);
--   ERROR: duplicate key value violates unique constraint "documentos_cliente_id_key"

select clientes.nome, documentos.rg, documentos.cpf
from documentos
inner join clientes on clientes.id = documentos.cliente_id;

-- ===============================================================
-- 3) Ações em cascata (complemento: os slides descrevem, aqui estão em prática)
-- ===============================================================
-- Padrão (sem ação definida): o banco IMPEDE apagar um cliente que tem pedidos.
-- ERRO esperado:
-- delete from clientes where id = 1;
--   ERROR: update or delete on table "clientes" violates foreign key constraint
--   "pedidos_cliente_id_fkey" on table "pedidos"
--   DETAIL: Key (id)=(1) is still referenced from table "pedidos".

-- Com ON DELETE CASCADE / ON UPDATE CASCADE o banco acompanha a alteração:
create table clientes_cascade (
    id integer primary key,
    nome varchar(100) not null
);
create table pedidos_cascade (
    id integer primary key,
    data date not null,
    cliente_id integer not null references clientes_cascade(id)
        on delete cascade
        on update cascade
);

insert into clientes_cascade values (1, 'Saulo'), (2, 'Marcela');
insert into pedidos_cascade values (1, '2025-08-01', 1), (2, '2025-08-02', 1), (3, '2025-08-03', 2);

update clientes_cascade set id = 10 where id = 1;     -- ON UPDATE CASCADE: os pedidos passam a apontar para 10
select * from pedidos_cascade order by id;

delete from clientes_cascade where id = 10;            -- ON DELETE CASCADE: os pedidos do cliente 10 são apagados
select * from pedidos_cascade order by id;             -- sobra só o pedido 3 (da Marcela)

-- ===============================================================
-- 4) Muitos para muitos (N:N): tabela de junção (matriculas)
-- ===============================================================
create table alunos (
    id integer primary key,
    nome varchar
);

create table disciplinas (
    id integer primary key,
    nome varchar
);

-- Versão 1: a matrícula tem id próprio; nada impede matricular o mesmo aluno duas vezes na mesma disciplina.
-- (Nos slides a coluna aparece como "clientes_id" no CREATE TABLE e como "alunos_id" na consulta;
--  aqui é "alunos_id" nos dois lugares.)
create table matriculas (
    id integer primary key,
    data date,
    alunos_id integer not null references alunos(id),
    disciplinas_id integer not null references disciplinas(id)
);

insert into alunos values (1, 'Saulo');
insert into alunos values (2, 'Marcela');
insert into disciplinas values (1, 'Banco de Dados I');
insert into disciplinas values (2, 'IHC');

insert into matriculas values (1, '2025-08-01', 1, 1);
insert into matriculas values (2, '2025-08-01', 1, 1);   -- repetida: o banco aceita (este é o problema)
insert into matriculas values (3, '2025-08-01', 2, 1);
insert into matriculas values (4, '2025-08-01', 2, 2);

-- Todos os alunos matriculados com suas disciplinas
select alunos.nome, disciplinas.nome, matriculas.data
from matriculas
inner join alunos on matriculas.alunos_id = alunos.id
inner join disciplinas on matriculas.disciplinas_id = disciplinas.id;

-- ===============================================================
-- 5) Chave primária composta: impede a matrícula repetida
-- ===============================================================
drop table matriculas;

create table matriculas (
    data date,
    alunos_id integer not null references alunos(id),
    disciplinas_id integer not null references disciplinas(id),
    primary key (alunos_id, disciplinas_id)
);

insert into matriculas values ('2025-08-01', 1, 1);
-- ERRO esperado: o par (aluno 1, disciplina 1) já existe:
-- insert into matriculas values ('2025-08-01', 1, 1);
--   ERROR: duplicate key value violates unique constraint "matriculas_pkey"
insert into matriculas values ('2025-08-01', 2, 1);
insert into matriculas values ('2025-08-01', 2, 2);

-- ===============================================================
-- 6) Alias: apelidos curtos para tabelas e colunas
-- ===============================================================
select a.nome, d.nome, m.data
from matriculas as m
inner join alunos as a on m.alunos_id = a.id
inner join disciplinas d on m.disciplinas_id = d.id;   -- o "as" é opcional

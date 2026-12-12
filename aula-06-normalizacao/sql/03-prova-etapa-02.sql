-- Aula 06 - Prova da 2ª etapa: exercícios 6, 7 e 9
-- Banco: prova_etapa02   (crie com 00-criar-bancos.sql e conecte-se a ele antes de executar)
--
-- Os enunciados da prova não vieram com o arquivo; os comentários abaixo descrevem o que cada consulta faz.
-- Mesmos comandos de ../resolucao-original/prova_etapa02.sql, sem alteração de conteúdo. Acrescentados apenas:
--   * ponto e vírgula ao fim de cada comando (sem ele, o "psql -f" e a execução do script inteiro no pgAdmin falham);
--   * os rótulos "a)", "b)" e "c)", que não são SQL, passam a comentário (-- a));
--   * "drop table if exists" no início de cada exercício, para poder executar de novo;
--   * no exercício 9, cada UPDATE roda dentro de begin ... rollback (ver o comentário lá).
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

-- ===== EXERCÍCIO 06: livros e autores (relacionamento 1:N, JOIN) =====

drop table if exists livro, autor;
create table autor(
	id serial primary key,
	nome varchar (100)
);
create table livro (
	id serial primary key,
	titulo varchar (150),
	autor_id integer references autor (id)
);
insert into autor (nome) values
('Machado de Assis'),
('Clarice Lispector'),
('Jorge Amado'),
('Graciliano Ramos'),
('Cecília Meireles');
insert into livro (titulo, autor_id) values
('Dom Casmurro', 1),
('Memórias Póstumas de Brás Cubas', 1),
('A Hora da Estrela', 2),
('Capitães da Areia', 3),
('Vidas Secas', 4),
('Romanceiro da Inconfidência', 5);
-- a)
select l.titulo as titulo_livro,a.nome as nome_autor from livro l
left join autor a on l.autor_id = a.id where a.id = 1;
-- b)
select livro.titulo, autor.nome from livro inner join autor on autor.id = livro.autor_id;

-- ===== EXERCÍCIO 07: produtos e categorias (funções agregadas com LEFT JOIN e GROUP BY) =====

drop table if exists produto, categoria;
create table produto(
	id serial primary key,
	nome varchar (100),
	preco numeric (10,2),
	categoria_id integer
);
create table categoria (
	id serial primary key,
	nome_categoria varchar (50)
);
insert into categoria (nome_categoria) values
('Eletrônicos'),
('Roupas'),
('Alimentos'),
('Livros'),
('Móveis');
insert into produto (nome, preco, categoria_id) values
('Smartphone', 2500.00, 1),
('Notebook', 4500.00, 1),
('Camiseta Algodão', 59.90, 2),
('Calça Jeans', 120.00, 2),
('Arroz 5kg', 25.50, 3),
('Chocolate 100g', 6.90, 3),
('Romance Clássico', 39.90, 4),
('Livro Técnico SQL', 89.90, 4),
('Sofá 3 Lugares', 1800.00, 5),
('Mesa de Jantar', 950.00, 5);
-- a)
select c.nome_categoria, count(p.id) as qtd
from categoria c
left join produto p on c.id = p.categoria_id
group by c.nome_categoria;
-- b)
select c.nome_categoria, avg(p.preco) as preco_medio
from categoria c
left join produto p on c.id = p.categoria_id
group by c.nome_categoria;
-- c)
select c.nome_categoria, sum(p.preco) as preco_total
from categoria c
left join produto p on c.id = p.categoria_id
group by c.nome_categoria;

-- ===== EXERCÍCIO 09: reajuste de salários (UPDATE) =====
--
-- Os dois UPDATEs são exercícios independentes. Se forem executados um depois do outro na mesma tabela,
-- os funcionários do departamento 3 recebem os DOIS reajustes (eles têm salário menor que 5000 depois do
-- primeiro). Por isso cada UPDATE aqui roda dentro de uma transação que é desfeita (rollback) no final:
-- o select mostra o efeito daquele UPDATE sozinho, e a tabela volta ao estado inicial.

drop table if exists funcionarios;
create table funcionarios(
	id serial primary key,
	nome varchar (100),
	salario numeric (12,2),
	departamento_id integer
);
insert into funcionarios (nome, salario, departamento_id) values
('Ana Souza', 3500.00, 1),
('Carlos Pereira', 4200.50, 2),
('Mariana Lima', 5100.00, 1),
('João Oliveira', 2800.75, 3),
('Fernanda Costa', 6000.00, 2),
('Ricardo Mendes', 7500.00, 4),
('Beatriz Santos', 3200.00, 3),
('Paulo Henrique', 4500.00, 1),
('Juliana Alves', 3900.00, 2),
('Mateus Ferreira', 5200.00, 4);

begin;
-- a)
update funcionarios set salario = salario * 1.10 where departamento_id = 3;
select * from funcionarios order by id;
rollback;

begin;
-- b)
update funcionarios set salario = salario * 1.10 where salario < 5000.00;
select * from funcionarios order by id;
rollback;

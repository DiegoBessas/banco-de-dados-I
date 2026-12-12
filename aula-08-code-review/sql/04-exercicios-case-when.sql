-- Aula 08 - Exercícios de CASE WHEN no PostgreSQL (10 exercícios: 5 fáceis e 5 intermediários)
-- Banco: aula_code_review   (execute depois de 00-criar-bancos.sql)
--
-- PARTE 1 (exercícios 1 a 5): as consultas do arquivo ../resolucao-original/exercicios_case_when_parte_1.sql, com ";"
--   ao fim. Onde o texto usado difere do enunciado, a versão exatamente como no enunciado vem logo abaixo.
-- PARTE 2 (exercícios 6 a 10): o arquivo da aula não tem esta parte. É uma RESOLUÇÃO DE REFERÊNCIA escrita para este
--   repositório, com as tabelas e os dados do enunciado.
-- Tudo fica no schema "case_when". O script pode ser executado de novo: ele recria o schema.
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

drop schema if exists case_when cascade;
create schema case_when;
set search_path to case_when;


-- =====================================================================================
-- PARTE 1 - exercícios fáceis (respostas da aula)
-- =====================================================================================

----EXERCÍCIO 01---- classificação de preço: Barato (< 50), Normal (50 a 200), Caro (> 200)
CREATE TABLE produtos (nome TEXT, preco NUMERIC);

INSERT INTO produtos VALUES
('Mouse', 45), ('Teclado', 120), ('Monitor', 850);

select nome, preco,
case when preco < 50 then 'Barato'
when preco >= 50 and preco <= 200 then 'Normal'
else 'Caro'
end categoria_preco from produtos;

-- Complemento: o mesmo CASE nos limites das faixas (49,99 / 50 / 200 / 200,01)
select preco,
case when preco < 50 then 'Barato'
when preco >= 50 and preco <= 200 then 'Normal'
else 'Caro'
end categoria_preco from (values (49.99), (50), (200), (200.01)) as v(preco);

----EXERCÍCIO 02---- clientes com e sem e-mail
CREATE TABLE clientes (nome TEXT, email TEXT);
INSERT INTO clientes VALUES
('Ana', 'ana@email.com'), ('Carlos', NULL), ('João', 'joao@email.com');

select nome, email,
case when email is not null then 'Possui email'
else 'Não possui email'
end status_email from clientes;

-- Como no enunciado: 'Possui e-mail' e 'Sem e-mail'
select nome, email,
case when email is not null then 'Possui e-mail'
else 'Sem e-mail'
end status_email from clientes;

----EXERCÍCIO 03---- maioridade
CREATE TABLE pessoas (nome TEXT, idade INT);
INSERT INTO pessoas VALUES
('Bruno', 16), ('Daniela', 34), ('Marcos', 70);

select nome, idade,
case when idade < 18 then 'Menor de idade'
else 'Adulto'
end faixa_etaria from pessoas;

----EXERCÍCIO 04---- status de usuários
CREATE TABLE usuarios (nome TEXT, ativo BOOLEAN);
INSERT INTO usuarios VALUES
('Sofia', TRUE), ('Pedro', FALSE), ('Larissa', TRUE);

select nome, ativo,
case when ativo = true then 'Ativo'
else 'Inativo'
end status from usuarios;

----EXERCÍCIO 05---- desconto de 10% quando o valor é maior que 100
CREATE TABLE vendas (produto TEXT, valor NUMERIC);
INSERT INTO vendas VALUES
('Cadeira', 350), ('Copo', 20), ('Notebook', 3500);

select produto, valor,
case when valor > 100 then valor - ((valor * 1.1) - valor)
else valor
end valor_com_desconto from vendas;

-- Complemento: a mesma conta escrita de forma direta (10% de desconto = pagar 90%), com o mesmo resultado
select produto, valor,
case when valor > 100 then valor * 0.9
else valor
end valor_com_desconto from vendas;


-- =====================================================================================
-- PARTE 2 - exercícios intermediários (RESOLUÇÃO DE REFERÊNCIA, não é do arquivo da aula)
-- =====================================================================================

----EXERCÍCIO 06---- desempenho de alunos: Excelente (>= 9), Bom (>= 7), Regular (>= 5), Ruim (< 5)
CREATE TABLE alunos (nome TEXT, nota NUMERIC);
INSERT INTO alunos VALUES
('Tiago', 9.2), ('Fernanda', 7.8), ('Lucia', 5.5);

-- O CASE avalia os WHEN de cima para baixo e para no primeiro verdadeiro: por isso basta escrever >= 9, depois >= 7...
select nome, nota,
case when nota >= 9 then 'Excelente'
when nota >= 7 then 'Bom'
when nota >= 5 then 'Regular'
else 'Ruim'
end desempenho from alunos;

-- Nos limites das faixas (a tabela do enunciado não tem ninguém na faixa "Ruim")
select nota,
case when nota >= 9 then 'Excelente'
when nota >= 7 then 'Bom'
when nota >= 5 then 'Regular'
else 'Ruim'
end desempenho from (values (10), (9), (8.99), (7), (5), (4.99), (0)) as v(nota);

----EXERCÍCIO 07---- situação de pagamento: Pago (>= total), Parcial (> 0 e < total), Não pago (= 0)
CREATE TABLE pedidos (pedido_id INT, valor_total NUMERIC, valor_pago NUMERIC);
INSERT INTO pedidos VALUES
(1, 500, 500), (2, 300, 150), (3, 200, 0);

select pedido_id, valor_total, valor_pago,
case when valor_pago >= valor_total then 'Pago'
when valor_pago > 0 and valor_pago < valor_total then 'Parcial'
when valor_pago = 0 then 'Não pago'
end status_pagamento from pedidos;

----EXERCÍCIO 08---- aprovação por disciplina: Aprovado (>= 7) e Reprovado (< 7)
CREATE TABLE notas (aluno TEXT, disciplina TEXT, nota NUMERIC);
INSERT INTO notas VALUES
('Tiago', 'Matemática', 8), ('Tiago', 'História', 6),
('Fernanda', 'Matemática', 7), ('Fernanda', 'História', 9);

select aluno, disciplina, nota,
case when nota >= 7 then 'Aprovado'
else 'Reprovado'
end situacao from notas;

----EXERCÍCIO 09---- chamados ordenados por prioridade, com CASE no ORDER BY: Alta = 1, Média = 2, Baixa = 3
CREATE TABLE chamados (titulo TEXT, prioridade TEXT);
INSERT INTO chamados VALUES
('Erro no sistema', 'Alta'), ('Ajuste visual', 'Baixa'), ('Falha de login', 'Média');

-- Sem o CASE, o ORDER BY prioridade ordenaria os textos em ordem alfabética (Alta, Baixa, Média).
select titulo, prioridade from chamados
order by case prioridade
when 'Alta' then 1
when 'Média' then 2
when 'Baixa' then 3
end;

-- O mesmo, mostrando o número que o CASE atribui a cada chamado
select titulo, prioridade,
case prioridade when 'Alta' then 1 when 'Média' then 2 when 'Baixa' then 3 end as ordem
from chamados
order by ordem;

----EXERCÍCIO 10---- situação do estoque: Esgotado (= 0), Baixo estoque (1 a 10), OK (> 10), nessa ordem
CREATE TABLE estoque (produto TEXT, quantidade INT);
INSERT INTO estoque VALUES
('Água', 0), ('Biscoito', 5), ('Arroz', 30);

-- A ordem pedida é a das faixas (Esgotado, Baixo estoque, OK), e o ORDER BY com CASE a garante mesmo que a tabela mude.
select produto, quantidade,
case when quantidade = 0 then 'Esgotado'
when quantidade between 1 and 10 then 'Baixo estoque'
else 'OK'
end situacao from estoque
order by case when quantidade = 0 then 1
when quantidade between 1 and 10 then 2
else 3
end;

reset search_path;

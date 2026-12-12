-----PARTE 01-----
-- Correções aplicadas a este arquivo: ver "Correções aplicadas à resolução" no README da aula.
-- Execute em um banco de testes (por exemplo, aula_code_review): o arquivo recria as tabelas produtos, clientes,
-- pessoas, usuarios e vendas (se já existirem, são apagadas).

-- Exercício 1
DROP TABLE IF EXISTS produtos CASCADE;
CREATE TABLE produtos (nome TEXT, preco NUMERIC);

INSERT INTO produtos VALUES
('Mouse', 45), ('Teclado', 120), ('Monitor', 850);

select nome, preco,
case when preco < 50 then 'Barato'
when preco >= 50 and preco <= 200 then 'Normal'
else 'Caro'
end categoria_preco from produtos;
-------------------

-- Exercício 2
DROP TABLE IF EXISTS clientes CASCADE;
CREATE TABLE clientes (nome TEXT, email TEXT);
INSERT INTO clientes VALUES
('Ana', 'ana@email.com'), ('Carlos', NULL), ('João', 'joao@email.com');

select nome, email,
case when email is not null then 'Possui e-mail'
else 'Sem e-mail'
end status_email from clientes;
------------------

-- Exercício 3
DROP TABLE IF EXISTS pessoas CASCADE;
CREATE TABLE pessoas (nome TEXT, idade INT);
INSERT INTO pessoas VALUES
('Bruno', 16), ('Daniela', 34), ('Marcos', 70);

select nome, idade,
case when idade < 18 then 'Menor de idade'
else 'Adulto'
end faixa_etaria from pessoas;
------------------

-- Exercício 4
DROP TABLE IF EXISTS usuarios CASCADE;
CREATE TABLE usuarios (nome TEXT, ativo BOOLEAN);
INSERT INTO usuarios VALUES
('Sofia', TRUE), ('Pedro', FALSE), ('Larissa', TRUE);

select nome, ativo,
case when ativo = true then 'Ativo'
else 'Inativo'
end status from usuarios;
-------------------

-- Exercício 5
DROP TABLE IF EXISTS vendas CASCADE;
CREATE TABLE vendas (produto TEXT, valor NUMERIC);
INSERT INTO vendas VALUES
('Cadeira', 350), ('Copo', 20), ('Notebook', 3500);

select produto, valor,
case when valor > 100 then valor - ((valor * 1.1) - valor) 
else valor
end valor_com_desconto from vendas;
---------------------------------------------------

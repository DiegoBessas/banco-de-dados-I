-----PARTE 01-----

#1. CREATE TABLE produtos (nome TEXT, preco NUMERIC);

INSERT INTO produtos VALUES
('Mouse', 45), ('Teclado', 120), ('Monitor', 850);

select nome, preco,
case when preco < 50 then 'Barato'
when preco >= 50 and preco <= 200 then 'Normal'
else 'Caro'
end categoria_preco from produtos
-------------------

#2. CREATE TABLE clientes (nome TEXT, email TEXT);
INSERT INTO clientes VALUES
('Ana', 'ana@email.com'), ('Carlos', NULL), ('João', 'joao@email.com');

select nome, email,
case when email is not null then 'Possui email'
else 'Não possui email'
end status_email from clientes
------------------

#3. CREATE TABLE pessoas (nome TEXT, idade INT);
INSERT INTO pessoas VALUES
('Bruno', 16), ('Daniela', 34), ('Marcos', 70);

select nome, idade,
case when idade < 18 then 'Menor de idade'
else 'Adulto'
end faixa_etaria from pessoas
------------------

#4. CREATE TABLE usuarios (nome TEXT, ativo BOOLEAN);
INSERT INTO usuarios VALUES
('Sofia', TRUE), ('Pedro', FALSE), ('Larissa', TRUE);

select nome, ativo,
case when ativo = true then 'Ativo'
else 'Inativo'
end status from usuarios
-------------------

#5. CREATE TABLE vendas (produto TEXT, valor NUMERIC);
INSERT INTO vendas VALUES
('Cadeira', 350), ('Copo', 20), ('Notebook', 3500);

select produto, valor,
case when valor > 100 then valor - ((valor * 1.1) - valor) 
else valor
end valor_com_desconto from vendas
---------------------------------------------------

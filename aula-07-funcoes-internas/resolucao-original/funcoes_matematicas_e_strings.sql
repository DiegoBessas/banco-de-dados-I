----Funções Matemáticas----

----EXERCÍCIO 01----
INSERT INTO produtos (nome, preco, desconto)
VALUES ('Notebook Lenovo IdeaPad 3', 2999.90, 10.00);

INSERT INTO produtos (nome, preco, desconto)
VALUES ('Smartphone Motorola Edge 40', 2499.00, 5.00);

INSERT INTO produtos (nome, preco, desconto)
VALUES ('Monitor LG UltraWide 29"', 1599.50, 15.00);

INSERT INTO produtos (nome, preco, desconto)
VALUES ('Teclado Mecânico Redragon Kumara', 289.90, 8.00);

INSERT INTO produtos (nome, preco, desconto)
VALUES ('Cafeteira Expresso Philips', 799.00, 12.00);

----EXERCÍCIO 02----
select preco, (preco - desconto) as prec_desc, ceil (preco - desconto) from produtos

----EXERCÍCIO 03----
select preco, (preco - desconto) as prec_desc, floor (preco - desconto) from produtos

----EXERCÍCIO 04----
select round (preco - desconto, 2) as prec_desc from produtos

----Funções de Manipulação de Strings----

----EXERCÍCIO 01----
select length ('Banco de Dados')

----EXERCÍCIO 02----
select upper ('exemplos')

----EXERCÍCIO 03----
select replace ('Meu carro é velho', 'velho', 'novo')

----EXERCÍCIO 04----
select substring ('PostgreSQL', 1, 5)

----EXERCÍCIO 05----
select trim (' exemplos ')
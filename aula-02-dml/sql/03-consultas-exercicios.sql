-- Aula 02 - DML
-- Exercícios 9 a 13: consultas (SELECT ... WHERE).
-- Banco: aula_dml   (execute depois de 02-inserir-dados.sql)
--
-- No pgAdmin, execute uma consulta por vez (selecione e F5) para ver cada resultado.

-- Exercício 9: todos os registros da tabela clientes
select * from clientes;

-- Exercício 10: apenas o nome e o salário dos funcionários
select nome, salario from fornecedores;

-- Exercício 11: produtos com preço maior que 1000,00
select * from produtos where preco > 1000.00;

-- Exercício 12: clientes que moram em São Paulo
select * from clientes where cidade = 'São Paulo';

-- Exercício 13: produtos que ainda têm estoque (quantidade maior que 0)
select * from produtos where quantidade > 0;

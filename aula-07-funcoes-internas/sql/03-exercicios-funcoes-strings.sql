-- Aula 07 - Funções internas: exercícios de funções de strings (slides 2)
-- Banco: aula_funcoes_internas   (execute depois de 00-criar-bancos.sql)
--
-- PARTE A (exercícios 1 a 5, strings soltas): consultas do arquivo original
--   ../resolucao-original/funcoes_matematicas_e_strings.sql, sem alteração de conteúdo, só com ponto e vírgula.
--   Em três delas o texto difere do enunciado ("exemplos" em vez de "exemplo" e "Meu" em vez de "meu"); a versão
--   exatamente como no enunciado vem logo abaixo de cada uma.
-- PARTE B (exercícios 1 a 6, tabela clientes): o arquivo original não tem esta parte. É uma RESOLUÇÃO DE REFERÊNCIA
--   escrita para este repositório, com clientes fictícios.
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

drop schema if exists strings cascade;
create schema strings;
set search_path to strings;


-- =====================================================================================
-- PARTE A - strings soltas
-- =====================================================================================

----EXERCÍCIO 01---- comprimento de "Banco de Dados"
select length ('Banco de Dados');

----EXERCÍCIO 02---- "exemplo" em maiúsculas
select upper ('exemplos');
select upper ('exemplo');                                  -- como no enunciado

----EXERCÍCIO 03---- trocar "velho" por "novo" em "meu carro é velho"
select replace ('Meu carro é velho', 'velho', 'novo');
select replace ('meu carro é velho', 'velho', 'novo');      -- como no enunciado

----EXERCÍCIO 04---- primeiros 5 caracteres de "PostgreSQL"
select substring ('PostgreSQL', 1, 5);

----EXERCÍCIO 05---- remover os espaços extras de " exemplo "
select trim (' exemplos ');
select trim (' exemplo ');                                  -- como no enunciado


-- =====================================================================================
-- PARTE B - tabela clientes (RESOLUÇÃO DE REFERÊNCIA, não é do arquivo original)
-- =====================================================================================

-- Enunciado
CREATE TABLE clientes (id SERIAL PRIMARY KEY, nome VARCHAR(100), email VARCHAR(100), telefone VARCHAR(20));

----EXERCÍCIO 01---- inserir 5 clientes (dados fictícios)
insert into clientes (nome, email, telefone) values
('Maria da Silva',   'Maria.Silva@Exemplo.com.br',  '(37) 99999-0001'),
('João Pereira',     'joao.pereira@EXEMPLO.com',    '(37) 3225-0002'),
('Ana Costa',        'ANA.COSTA@dominio.org',       '(31) 98888-0003'),
('Carlos Souza',     'carlos@mail.exemplo.net',     '37 99777-0004'),
('Fernanda Lima',    'fernanda.lima@exemplo.com.br','(31) 3333-0005');

----EXERCÍCIO 02---- nome em letras maiúsculas
select id, upper(nome) as nome_maiusculo from clientes order by id;

----EXERCÍCIO 03---- e-mails em letras minúsculas
select id, lower(email) as email_minusculo from clientes order by id;

----EXERCÍCIO 04---- "Cliente: " antes do nome
select id, concat('Cliente: ', nome) as nome_com_rotulo from clientes order by id;

----EXERCÍCIO 05---- quantidade de caracteres do telefone (inclui espaços, parênteses e hífen)
select id, nome, telefone, length(telefone) as qtd_caracteres from clientes order by id;

----EXERCÍCIO 06---- domínio do e-mail (parte depois do @)
-- position acha onde está o "@"; substring ... from <posição + 1> devolve o resto do texto.
select id, email, substring(email from position('@' in email) + 1) as dominio from clientes order by id;

-- Outras formas de chegar ao mesmo resultado:
select id, split_part(email, '@', 2) as dominio from clientes order by id;
select id, substring(email, position('@' in email) + 1) as dominio from clientes order by id;

reset search_path;

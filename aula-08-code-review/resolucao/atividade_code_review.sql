-- Aula 08 - Atividade Code Review: resolução
-- Execute em um banco de testes (por exemplo, aula_code_review): o arquivo recria as tabelas planos, alunos e treinos.
-- Cada item traz o comando do enunciado, se ele está correto ou com erro, a justificativa e, quando há erro, o comando corrigido.
-- Correções aplicadas a este arquivo: ver "Correções aplicadas à resolução" no README da aula.

DROP TABLE IF EXISTS treinos CASCADE;
DROP TABLE IF EXISTS alunos CASCADE;
DROP TABLE IF EXISTS planos CASCADE;

CREATE TABLE planos (
	id SERIAL PRIMARY KEY,
	nome VARCHAR(50),
	valor_mensal DECIMAL(10,2));

CREATE TABLE alunos (
	id SERIAL PRIMARY KEY,
	nome VARCHAR(100),
	peso DECIMAL(5,2),
	altura DECIMAL(5,2),
	data_matricula DATE,
	plano_id INT REFERENCES planos(id));

CREATE TABLE treinos (
	id SERIAL PRIMARY KEY,
	aluno_id INT REFERENCES alunos(id),
	tipo VARCHAR(50),
	duracao_minutos INT,
	calorias_gastas DECIMAL(6,2));

INSERT INTO planos (nome, valor_mensal)VALUES
('Básico', 89.90),
('Intermediário', 129.90),
('Premium', 179.90);

INSERT INTO alunos (nome, peso, altura, data_matricula, plano_id)VALUES
('João Silva', 80, 1.80, '2024-01-10', 1),
('Maria Souza', 65, 1.65, '2023-11-05', 2),
('Pedro Lima', 90, 1.75, '2022-07-15', 3);

INSERT INTO treinos (aluno_id, tipo, duracao_minutos, calorias_gastas)VALUES
(1, 'Musculação', 60, 450),
(1, 'Cardio', 40, 380),
(2, 'Cardio', 30, 250),
(3, 'Crossfit', 50, 500);

----#1----
-- Comando do enunciado: SELECT nome, ROUND(peso / altura * altura, 2) AS imc FROM alunos;
-- Está errado, pois a multiplicação e a divisão têm a mesma precedência e são feitas da esquerda para a direita:
-- peso / altura * altura é o mesmo que peso, e a consulta devolve o próprio peso em vez do IMC.
-- O correto é:
SELECT nome, ROUND(peso / (altura * altura), 2) AS imc FROM alunos;

----#2----
-- Comando do enunciado: SELECT UPPER(a.nome), p.nome FROM alunos a JOIN alunos p ON a.id = p.id;
-- Está errado, pois o JOIN está puxando a tabela de alunos ao invés da de planos, e a ligação entre as tabelas
-- deve ser feita pela chave estrangeira (a.plano_id = p.id), e não pelo id do aluno.
-- O correto é:
SELECT UPPER(a.nome), p.nome FROM alunos a JOIN planos p ON a.plano_id = p.id;

----#3----
-- Comando do enunciado: SELECT ROUND(AVG(duracao_minutos), 2) AS media_treinos FROM treinos;
-- Está correto.
SELECT ROUND(AVG(duracao_minutos), 2) AS media_treinos FROM treinos;

----#4----
-- Comando do enunciado: SELECT a.nome, COUNT(t.duracao_minutos) AS total_treino FROM alunos a JOIN treinos t ON a.id = t.aluno_id GROUP BY a.nome;
-- Está errado, pois COUNT conta quantos treinos o aluno tem, e o enunciado pede a soma dos minutos (SUM).
-- O correto é:
SELECT a.nome, SUM(t.duracao_minutos) AS total_treino
FROM alunos a JOIN treinos t ON a.id = t.aluno_id GROUP BY a.nome;

----#5----
-- Comando do enunciado: SELECT nome, data_matricula AS mes_matricula FROM alunos;
-- Está errado, pois está puxando toda a data da matrícula ao invés do mês.
-- O correto é:
SELECT nome, extract (month from data_matricula) AS mes_matricula FROM alunos;

----#6----
-- Comando do enunciado: SELECT nome, LENGTH(nome) AS tamanho_nome FROM alunos;
-- Está correto (LENGTH conta também o espaço entre o nome e o sobrenome).
SELECT nome, LENGTH(nome) AS tamanho_nome FROM alunos;

----#7----
-- Comando do enunciado: SELECT nome, SPLIT_PART(nome, ' ', 2) AS primeiro_nome FROM alunos;
-- Está errado, pois o select está puxando o sobrenome dos alunos ao invés do primeiro nome.
-- O correto é:
SELECT nome, SPLIT_PART(nome, ' ', 1) AS primeiro_nome FROM alunos;

----#8----
-- Comando do enunciado: SELECT a.nome, SUM(p.valor_mensal * 12) AS total_anual FROM alunos a JOIN planos p ON a.plano_id = p.id GROUP BY a.nome
-- Está correto (o SUM é desnecessário, porque cada aluno tem um único plano, mas o resultado está certo).
SELECT a.nome, SUM(p.valor_mensal * 12) AS total_anual
FROM alunos a JOIN planos p ON a.plano_id = p.id GROUP BY a.nome;

----#9----
-- Comando do enunciado: SELECT LOWER(tipo), ROUND(AVG(duracao_minutos), 1) FROM treinos GROUP BY tipo;
-- Está correto: ele executa e atende ao pedido. O enunciado informa que as tabelas e os campos estão nomeados
-- corretamente, então não há erro de nomes. Só faltam apelidos nas colunas, que a versão abaixo acrescenta
-- para melhorar a leitura:
SELECT LOWER(tipo) AS tipo_minusculo, ROUND(AVG(duracao_minutos), 1)
AS media_minutos FROM treinos GROUP BY tipo;

----#10----
-- Comando do enunciado: SELECT nome, AGE(CURRENT_DATE, data_matricula) AS dias_desde_matricula FROM alunos;
-- Está errado, pois AGE devolve um intervalo em anos, meses e dias, e não somente os dias.
-- O correto é subtrair as datas, que devolve o número de dias:
SELECT nome, (CURRENT_DATE - data_matricula)
AS dias_desde_matricula FROM alunos;

----#11----
-- Comando do enunciado: SELECT nome, SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome)) AS primeiro_nome FROM alunos;
-- Está errado, pois POSITION devolve a posição do espaço, e o FOR conta caracteres a partir do primeiro,
-- então o espaço entra no resultado ('João ', com espaço no final).
-- O correto é parar um caractere antes:
SELECT nome, SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome) - 1) AS primeiro_nome FROM alunos;

----#12----
-- Comando do enunciado: SELECT SPLIT_PART(nome, ' ', 2), SPLIT_PART(nome, ' ', 1) AS nome_formatado FROM alunos;
-- Está errada, pois só separa nome e sobrenome em colunas, ao invés de montar o texto na ordem desejada.
-- O correto é:
SELECT nome, CONCAT(
UPPER(SUBSTRING(nome, POSITION(' ' IN nome) + 1, LENGTH(nome) - POSITION(' ' IN nome))),
', ',
UPPER(SUBSTRING(nome, 1, POSITION(' ' IN nome) - 1)))
AS nome_formatado FROM alunos WHERE POSITION(' ' IN nome) > 0;

----#13----
-- Comando do enunciado: SELECT CONCAT('Plano ', nome) AS nome_plano FROM planos;
-- Está correto.
SELECT CONCAT('Plano ', nome) AS nome_plano FROM planos;

----#14----
-- Comando do enunciado: SELECT REPLACE (nome, ' ', '') AS nome_limpo FROM alunos;
-- Está errado, pois remove todos os espaços, incluindo o espaço entre os nomes.
-- O correto é:
SELECT TRIM(nome) AS nome_limpo FROM alunos;

----#15----
-- Comando do enunciado: SELECT REPLACE(nome, 'a', '@') AS nome_modificado FROM alunos;
-- Está correto (a troca diferencia maiúsculas de minúsculas: um 'A' maiúsculo não seria trocado).
SELECT REPLACE(nome, 'a', '@') AS nome_modificado FROM alunos;

----#16----
-- Comando do enunciado: SELECT SUBSTRING(nome, POSITION(' ' IN nome) + 1) AS primeiro_nome FROM alunos;
-- Está errado, pois ele retorna o sobrenome ao invés do nome.
-- O correto é pegar do primeiro caractere até o anterior ao espaço (sem o espaço no final):
SELECT SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome) - 1)
AS primeiro_nome FROM alunos;

----#17----
-- Comando do enunciado: SELECT nome, POSITION('o' IN nome) AS posicao_o FROM alunos;
-- Está correto (a busca diferencia maiúsculas de minúsculas e devolve 0 quando não há 'o').
SELECT nome, POSITION('o' IN nome) AS posicao_o FROM alunos;

----#18----
-- Comando do enunciado: SELECT CONCAT(nome ' - Academia') AS nome_completo FROM alunos;
-- Está errado, pois falta a vírgula entre os argumentos do CONCAT (o PostgreSQL responde: type "nome" does not exist)
-- e os nomes puxados são da tabela alunos ao invés da tabela planos.
-- O correto é:
SELECT CONCAT(nome, ' - Academia') AS nome_completo FROM planos;

----#19----
-- Comando do enunciado: SELECT SUBSTRING(nome FROM POSITION(' ' IN nome)) AS sobrenome FROM alunos;
-- Está errado, pois o pedaço começa na posição do espaço, então o espaço vem junto (' Silva').
-- O correto é começar um caractere depois:
SELECT SUBSTRING(nome FROM POSITION(' ' IN nome) + 1) AS sobrenome FROM alunos;

----#20----
-- Comando do enunciado: SELECT REPLACE(tipo, 'Cardio', 'Aeróbico') AS tipo_atualizado FROM treinos;
-- Está correto (o SELECT só muda o que é exibido; para alterar a tabela seria preciso um UPDATE).
SELECT REPLACE(tipo, 'Cardio', 'Aeróbico') AS tipo_atualizado FROM treinos;

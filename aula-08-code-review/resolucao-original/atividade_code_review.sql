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

#1. SELECT nome, ROUND(peso / altura * altura, 2) AS imc FROM alunos;

'Está correto.'

#2. SELECT UPPER(a.nome), p.nome FROM alunos a JOIN alunos p ON a.id = p.id;

'Está errado, pois o JOIN está puxando a tabela de alunos ao invés da de planos'
'O correto seria:' SELECT UPPER(a.nome), p.nome FROM alunos a JOIN planos p ON a.id = p.id;

#3. SELECT ROUND(AVG(duracao_minutos), 2) AS media_treinos FROM treinos

'Está correto.'

#4. SELECT a.nome, COUNT(t.duracao_minutos) AS total_treino
FROM alunos a JOIN treinos t ON a.id = t.aluno_id GROUP BY a.nome;

'Está correta'

#5. SELECT nome, data_matricula AS mes_matricula FROM alunos;

'Está errado, pois está puxando toda a data da matrícula ao invés do mês'
'O correto é:' SELECT nome, extract (month from data_matricula) AS mes_matricula FROM alunos;

#6. SELECT nome, LENGTH(nome) AS tamanho_nome FROM alunos;

'Está correto'

#7. SELECT nome, SPLIT_PART(nome, ' ', 2) AS primeiro_nome FROM alunos;

'Está errado, pois o select está puxando o sobrenome dos alunos ao invés do primeiro nome'
'O correto é:' SELECT nome, SPLIT_PART(nome, ' ', 1) AS primeiro_nome FROM alunos;

#8. SELECT a.nome, SUM(p.valor_mensal * 12) AS total_anual
FROM alunos a JOIN planos p ON a.plano_id = p.id GROUP BY a.nome

'Está correto'

#9. SELECT LOWER(tipo), ROUND(AVG(duracao_minutos), 1) FROM treinos GROUP BY tipo;

'Está errado, pois as tabelas não estão nomeadas corretamente'
'O correto é:' SELECT LOWER(tipo) AS tipo_minusculo, ROUND(AVG(duracao_minutos), 1)
AS media_minutos FROM treinos GROUP BY tipo;

#10. SELECT nome, AGE(CURRENT_DATE, data_matricula) AS dias_desde_matricula FROM alunos;

'Está errado, pois o termo AGE aliado da vírgula após CURRENT_DATE
faz retornar a data completa ao invés dos dias somente'

'O correto é:' SELECT nome, (CURRENT_DATE - data_matricula)
AS dias_desde_matricula FROM alunos;

#11. SELECT nome, SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome)) AS primeiro_nome FROM alunos;

'Está correto'

#12. SELECT SPLIT_PART(nome, ' ', 2), SPLIT_PART(nome, ' ', 1) AS nome_formatado FROM alunos;

'Está errada pois a tabela apenas separa nome e sobrenome de colunas,
ao invés de separar os caracteres na ordem desejada'

'O correto é:' SELECT nome, CONCAT(
UPPER(SUBSTRING(nome, POSITION(' ' IN nome) + 1, LENGTH(nome) - POSITION(' ' IN nome))),
', ',
UPPER(SUBSTRING(nome, 1, POSITION(' ' IN nome) - 1)))
AS nome_formatado FROM alunos WHERE POSITION(' ' IN nome) > 0;

#13. SELECT CONCAT('Plano ', nome) AS nome_plano FROM planos;

'Está correto'

#14. SELECT REPLACE (nome, ' ', '') AS nome_limpo FROM alunos;

'Está errado pois remove todos os espaços, incluindo entre os nomes'
'O correto é:' SELECT TRIM(nome) AS nome_limpo FROM alunos;

#15. SELECT REPLACE(nome, 'a', '@') AS nome_modificado FROM alunos;

'Está correto'

#16. SELECT SUBSTRING(nome, POSITION(' ' IN nome) + 1) AS primeiro_nome FROM alunos;

'Está errado, pois ele retorna o sobrenome ao invés do nome'

'O correto é:' SELECT SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome))
AS primeiro_nome FROM alunos;

#17. SELECT nome, POSITION('o' IN nome) AS posicao_o FROM alunos;

'Está correto'

#18. SELECT CONCAT(nome ' - Academia') AS nome_completo FROM alunos;

'Está errado pois os nomes puxados são da tabela ALUNOS ao invés da tabela planos'

'O correto é:' SELECT CONCAT(nome, ' - Academia') AS nome_completo FROM planos;

#19. SELECT SUBSTRING(nome FROM POSITION(' ' IN nome)) AS sobrenome FROM alunos;

'Está correto'

#20. SELECT REPLACE(tipo, 'Cardio', 'Aeróbico') AS tipo_atualizado FROM treinos;

'Está correto'
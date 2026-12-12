-- Aula 08 - Atividade Code Review: os 20 comandos EXATAMENTE como estão no enunciado (slides), com ";" ao fim.
-- Banco: aula_code_review   (execute depois de 01-code-review-tabelas-e-dados.sql)
--
-- Os comandos do enunciado são para ser revisados: alguns estão certos e outros têm erro de propósito. Este script
-- só os executa, para ver o que cada um de fato devolve. O que está certo ou errado em cada um, e a correção, está
-- em 03-code-review-resolucao-e-revisao.sql e no README da aula.
-- O comando 18 não executa (erro de sintaxe) e por isso está comentado.
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

set search_path to code_review;

----#1---- Calcular o IMC de cada aluno com duas casas decimais. O IMC é dado por peso / (altura * altura)
SELECT nome, ROUND(peso / altura * altura, 2) AS imc FROM alunos;

----#2---- Exibir o nome dos alunos em letras maiúsculas e o nome do plano que possuem
SELECT UPPER(a.nome), p.nome FROM alunos a JOIN alunos p ON a.id = p.id;

----#3---- Tempo médio de duração dos treinos (em minutos), com duas casas decimais
SELECT ROUND(AVG(duracao_minutos), 2) AS media_treinos FROM treinos;

----#4---- Tempo total de treino por aluno, somando todos os minutos registrados
SELECT a.nome, COUNT(t.duracao_minutos) AS total_treino FROM alunos a JOIN treinos t ON a.id = t.aluno_id GROUP BY a.nome;

----#5---- Nome e mês da matrícula de cada aluno (como número de 1 a 12)
SELECT nome, data_matricula AS mes_matricula FROM alunos;

----#6---- Nome do aluno e a quantidade de letras no nome completo
SELECT nome, LENGTH(nome) AS tamanho_nome FROM alunos;

----#7---- Apenas o primeiro nome de cada aluno (parte antes do espaço)
SELECT nome, SPLIT_PART(nome, ' ', 2) AS primeiro_nome FROM alunos;

----#8---- Valor total anual do plano de cada aluno (mensalidade x 12)
SELECT a.nome, SUM(p.valor_mensal * 12) AS total_anual FROM alunos a JOIN planos p ON a.plano_id = p.id GROUP BY a.nome;

----#9---- Tempo médio de treino por tipo de exercício, com o tipo em letras minúsculas
SELECT LOWER(tipo), ROUND(AVG(duracao_minutos), 1) FROM treinos GROUP BY tipo;

----#10---- Tempo decorrido desde a matrícula, em dias (o resultado depende do dia em que o comando é executado)
SELECT nome, AGE(CURRENT_DATE, data_matricula) AS dias_desde_matricula FROM alunos;

----#11---- Primeiro nome de cada aluno (texto antes do primeiro espaço)
SELECT nome, SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome)) AS primeiro_nome FROM alunos;

----#12---- Nome completo em formato "SOBRENOME, PRIMEIRO"
SELECT SPLIT_PART(nome, ' ', 2), SPLIT_PART(nome, ' ', 1) AS nome_formatado FROM alunos;

----#13---- Nome dos planos com o texto 'Plano ' adicionado no início
SELECT CONCAT('Plano ', nome) AS nome_plano FROM planos;

----#14---- Nome dos alunos sem espaços extras no início e no fim (caso existam)
SELECT REPLACE (nome, ' ', '') AS nome_limpo FROM alunos;

----#15---- Nome dos alunos, substituindo todas as ocorrências de 'a' por '@'
SELECT REPLACE(nome, 'a', '@') AS nome_modificado FROM alunos;

----#16---- Primeiro nome dos alunos (o enunciado avisa que o comando tem um erro lógico)
SELECT SUBSTRING(nome, POSITION(' ' IN nome) + 1) AS primeiro_nome FROM alunos;

----#17---- Nome dos alunos e a posição em que aparece a letra 'o' pela primeira vez
SELECT nome, POSITION('o' IN nome) AS posicao_o FROM alunos;

----#18---- Nome dos planos com o texto ' - Academia' no final
-- NÃO EXECUTA: o comando do enunciado é
--     SELECT CONCAT(nome ' - Academia') AS nome_completo FROM alunos;
-- e o PostgreSQL responde: ERROR:  type "nome" does not exist (falta a vírgula entre os argumentos do CONCAT).
-- Além disso, ele consulta a tabela alunos, e o enunciado fala dos planos.

----#19---- Nome do aluno sem o primeiro nome, exibindo apenas o sobrenome
SELECT SUBSTRING(nome FROM POSITION(' ' IN nome)) AS sobrenome FROM alunos;

----#20---- Substituir a palavra 'Cardio' por 'Aeróbico' no nome dos tipos de treino
SELECT REPLACE(tipo, 'Cardio', 'Aeróbico') AS tipo_atualizado FROM treinos;

reset search_path;

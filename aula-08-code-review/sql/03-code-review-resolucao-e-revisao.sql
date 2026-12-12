-- Aula 08 - Atividade Code Review: resolução corrigida
-- Banco: aula_code_review   (execute depois de 01-code-review-tabelas-e-dados.sql)
--
-- Os mesmos 20 itens de ../resolucao/atividade_code_review.sql (arquivo já corrigido), executados no schema
-- "code_review". Para cada item: se o comando do enunciado está correto ou com erro, a justificativa e o comando
-- correto. Onde ajuda a entender o erro, há consultas de demonstração logo abaixo (marcadas como tal).
-- Para ver o que cada comando ORIGINAL do enunciado devolve, use 02-code-review-comandos-do-enunciado.sql.
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

set search_path to code_review;

----#1---- IMC com duas casas decimais: peso / (altura * altura)
-- Enunciado: errado. A multiplicação e a divisão têm a mesma precedência e são avaliadas da esquerda para a direita,
-- então peso / altura * altura = (peso / altura) * altura = peso, e a consulta devolve o próprio peso.
SELECT nome, ROUND(peso / (altura * altura), 2) AS imc FROM alunos;

----#2---- Nome do aluno em maiúsculas e nome do plano
-- Enunciado: errado. O JOIN usa a tabela alunos duas vezes (o certo é planos), e a ligação entre as tabelas deve ser
-- feita pela chave estrangeira alunos.plano_id, não pelo id do aluno.
SELECT UPPER(a.nome), p.nome FROM alunos a JOIN planos p ON a.plano_id = p.id;
-- Demonstração: com a condição a.id = p.id o resultado sai igual aos 3 alunos do enunciado só por coincidência (os ids
-- 1, 2 e 3 dos alunos coincidem com os plano_id 1, 2 e 3). Com um 4º aluno (Ana Costa, plano 1) em uma cópia da tabela,
-- ela some do resultado com a.id = p.id (não existe plano de id 4) e aparece com o plano certo com a.plano_id = p.id.
drop table if exists alunos_demo;
create table alunos_demo as select * from alunos;
insert into alunos_demo values (4, 'Ana Costa', 60, 1.60, '2024-03-01', 1);
SELECT UPPER(a.nome), p.nome FROM alunos_demo a JOIN planos p ON a.id = p.id ORDER BY a.id;
SELECT UPPER(a.nome), p.nome FROM alunos_demo a JOIN planos p ON a.plano_id = p.id ORDER BY a.id;

----#3---- Tempo médio de duração dos treinos, com duas casas decimais
-- Enunciado: correto.
SELECT ROUND(AVG(duracao_minutos), 2) AS media_treinos FROM treinos;

----#4---- Tempo total de treino por aluno, somando todos os minutos
-- Enunciado: errado. COUNT conta quantos treinos o aluno tem (2, 1 e 1); o pedido é a soma dos minutos, que é SUM.
SELECT a.nome, SUM(t.duracao_minutos) AS total_treino FROM alunos a JOIN treinos t ON a.id = t.aluno_id GROUP BY a.nome;

----#5---- Nome e mês da matrícula (número de 1 a 12)
-- Enunciado: errado. Mostra a data inteira em vez do mês.
SELECT nome, extract (month from data_matricula) AS mes_matricula FROM alunos;

----#6---- Nome e quantidade de letras do nome completo
-- Enunciado: correto (LENGTH conta também o espaço entre o nome e o sobrenome).
SELECT nome, LENGTH(nome) AS tamanho_nome FROM alunos;

----#7---- Apenas o primeiro nome (parte antes do espaço)
-- Enunciado: errado. A posição 2 do SPLIT_PART é o sobrenome; o primeiro nome é a posição 1.
SELECT nome, SPLIT_PART(nome, ' ', 1) AS primeiro_nome FROM alunos;

----#8---- Valor total anual do plano de cada aluno (mensalidade x 12)
-- Enunciado: correto (o SUM é desnecessário, já que cada aluno tem um único plano, mas o resultado está certo).
SELECT a.nome, SUM(p.valor_mensal * 12) AS total_anual FROM alunos a JOIN planos p ON a.plano_id = p.id GROUP BY a.nome;

----#9---- Tempo médio de treino por tipo, com o tipo em minúsculas
-- Enunciado: correto. O comando executa e atende ao pedido; o enunciado informa que as tabelas e os campos estão
-- nomeados corretamente. Só faltam apelidos nas colunas (saem como lower e round), acrescentados abaixo.
SELECT LOWER(tipo) AS tipo_minusculo, ROUND(AVG(duracao_minutos), 1) AS media_minutos FROM treinos GROUP BY tipo;
-- Demonstração: GROUP BY tipo separa 'Cardio' e 'cardio' em dois grupos (os dados do enunciado não têm essa situação)
-- e GROUP BY LOWER(tipo) os junta.
SELECT LOWER(tipo) AS tipo_minusculo, ROUND(AVG(minutos), 1) AS media_minutos FROM (VALUES ('Cardio', 40), ('cardio', 30)) AS v(tipo, minutos) GROUP BY tipo;
SELECT LOWER(tipo) AS tipo_minusculo, ROUND(AVG(minutos), 1) AS media_minutos FROM (VALUES ('Cardio', 40), ('cardio', 30)) AS v(tipo, minutos) GROUP BY LOWER(tipo);

----#10---- Tempo decorrido desde a matrícula, em dias (o resultado depende do dia da execução)
-- Enunciado: errado. AGE devolve um intervalo em anos, meses e dias; subtrair as datas devolve o número de dias.
SELECT nome, (CURRENT_DATE - data_matricula) AS dias_desde_matricula FROM alunos;
-- Para comparar, o AGE do enunciado:
SELECT nome, AGE(CURRENT_DATE, data_matricula) AS tempo_desde_matricula FROM alunos;

----#11---- Primeiro nome (texto antes do primeiro espaço)
-- Enunciado: errado. POSITION devolve a posição do espaço, e o FOR conta caracteres a partir do 1, então o espaço entra
-- no pedaço extraído ('João ', com 5 caracteres). O certo é parar um caractere antes (POSITION - 1).
SELECT nome, SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome) - 1) AS primeiro_nome FROM alunos;
-- Demonstração: os colchetes mostram o espaço que vem junto no comando do enunciado.
SELECT nome, '[' || SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome)) || ']' AS enunciado, '[' || SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome) - 1) || ']' AS correto FROM alunos;
-- SPLIT_PART também resolve e ainda funciona para nomes sem espaço, em que a versão com SUBSTRING dá erro
-- (comprimento negativo):
SELECT nome, SPLIT_PART(nome, ' ', 1) AS primeiro_nome FROM alunos;

----#12---- Nome completo no formato "SOBRENOME, PRIMEIRO"
-- Enunciado: errado. Só separa nome e sobrenome em colunas; o certo é montar o texto na ordem pedida, com CONCAT.
-- O WHERE deixa de fora quem tem um nome só.
SELECT nome, CONCAT(
UPPER(SUBSTRING(nome, POSITION(' ' IN nome) + 1, LENGTH(nome) - POSITION(' ' IN nome))),
', ',
UPPER(SUBSTRING(nome, 1, POSITION(' ' IN nome) - 1)))
AS nome_formatado FROM alunos WHERE POSITION(' ' IN nome) > 0;
-- Uma forma mais curta, com o mesmo resultado para estes dados:
SELECT nome, UPPER(SPLIT_PART(nome, ' ', 2) || ', ' || SPLIT_PART(nome, ' ', 1)) AS nome_formatado FROM alunos;

----#13---- Nome dos planos com 'Plano ' no início
-- Enunciado: correto.
SELECT CONCAT('Plano ', nome) AS nome_plano FROM planos;

----#14---- Nome dos alunos sem espaços extras no início e no fim
-- Enunciado: errado. REPLACE tira todos os espaços, inclusive o espaço entre o nome e o sobrenome. O certo é TRIM.
SELECT TRIM(nome) AS nome_limpo FROM alunos;
-- Demonstração: com os dados do enunciado o TRIM não muda nada (nenhum nome tem espaço extra). Com espaços sobrando,
-- os colchetes mostram o efeito:
SELECT '[' || nome || ']' AS antes, '[' || TRIM(nome) || ']' AS depois_do_trim, '[' || REPLACE(nome, ' ', '') || ']' AS depois_do_replace FROM (VALUES ('  João Silva '), ('Maria Souza')) AS v(nome);

----#15---- Nome dos alunos com todas as ocorrências de 'a' trocadas por '@'
-- Enunciado: correto (a troca diferencia maiúsculas de minúsculas: um 'A' maiúsculo não seria trocado).
SELECT REPLACE(nome, 'a', '@') AS nome_modificado FROM alunos;

----#16---- Primeiro nome dos alunos (o comando do enunciado tem um erro lógico)
-- Enunciado: errado. Devolve o sobrenome. O certo é pegar do primeiro caractere até o anterior ao espaço (como no item 11).
SELECT nome, SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome) - 1) AS primeiro_nome FROM alunos;

----#17---- Nome dos alunos e a posição da primeira letra 'o'
-- Enunciado: correto (a busca diferencia maiúsculas de minúsculas e devolve 0 quando não há 'o').
SELECT nome, POSITION('o' IN nome) AS posicao_o FROM alunos;

----#18---- Nome dos planos com ' - Academia' no final
-- Enunciado: errado. Falta a vírgula entre os argumentos do CONCAT (o PostgreSQL responde: type "nome" does not exist)
-- e os nomes vêm da tabela alunos em vez de planos.
SELECT CONCAT(nome, ' - Academia') AS nome_completo FROM planos;

----#19---- Nome do aluno sem o primeiro nome, exibindo apenas o sobrenome
-- Enunciado: errado. O pedaço começa na posição do espaço, então o espaço vem junto (' Silva'). O certo é começar um
-- caractere depois.
SELECT nome, SUBSTRING(nome FROM POSITION(' ' IN nome) + 1) AS sobrenome FROM alunos;
-- Demonstração: os colchetes mostram o espaço que vem junto no comando do enunciado.
SELECT nome, '[' || SUBSTRING(nome FROM POSITION(' ' IN nome)) || ']' AS enunciado, '[' || SUBSTRING(nome FROM POSITION(' ' IN nome) + 1) || ']' AS correto FROM alunos;

----#20---- Trocar 'Cardio' por 'Aeróbico' nos tipos de treino
-- Enunciado: correto (o SELECT só muda o que é exibido; para alterar a tabela seria preciso um UPDATE).
SELECT REPLACE(tipo, 'Cardio', 'Aeróbico') AS tipo_atualizado FROM treinos;

reset search_path;

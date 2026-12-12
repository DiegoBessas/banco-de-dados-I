-- Aula 08 - Atividade Code Review: resolução do aluno + revisão
-- Banco: aula_code_review   (execute depois de 01-code-review-tabelas-e-dados.sql)
--
-- Para cada um dos 20 comandos:
--   * "Veredito do aluno": o que está em ../resolucao-original/atividade_code_review.sql (certo ou errado, e por quê);
--   * o comando que o aluno apresentou como resposta (o do enunciado, quando ele disse que estava certo, ou a sua
--     correção, quando disse que estava errado), com ";" ao fim;
--   * "REVISÃO": quando o resultado da execução no PostgreSQL 16 não bate com o veredito ou com a correção, a
--     explicação e o comando revisado. A REVISÃO é uma conferência escrita para este repositório (não é do aluno).
-- No pgAdmin, execute cada SELECT sozinho para ver o seu resultado.

set search_path to code_review;

----#1---- IMC com duas casas decimais: peso / (altura * altura)
-- Veredito do aluno: "Está correto."
SELECT nome, ROUND(peso / altura * altura, 2) AS imc FROM alunos;
-- REVISÃO: não está correto. A multiplicação e a divisão têm a mesma precedência e são avaliadas da esquerda
-- para a direita, então peso / altura * altura = (peso / altura) * altura = peso, e a consulta devolve o próprio
-- peso. O denominador precisa de parênteses:
SELECT nome, ROUND(peso / (altura * altura), 2) AS imc FROM alunos;

----#2---- Nome do aluno em maiúsculas e nome do plano
-- Veredito do aluno: errado, "o JOIN está puxando a tabela de alunos ao invés da de planos".
SELECT UPPER(a.nome), p.nome FROM alunos a JOIN planos p ON a.id = p.id;
-- REVISÃO: a troca da tabela está certa, mas a condição do JOIN também precisa mudar. Quem liga o aluno ao plano
-- é a chave estrangeira alunos.plano_id, não o id do aluno. Com os 3 alunos do enunciado o resultado é o mesmo
-- por coincidência (os ids 1, 2 e 3 dos alunos coincidem com os plano_id 1, 2 e 3):
SELECT UPPER(a.nome), p.nome FROM alunos a JOIN planos p ON a.plano_id = p.id;
-- Demonstração com um 4º aluno (Ana Costa, plano 1) em uma cópia da tabela: com a.id = p.id ela some do resultado
-- (não existe plano de id 4), e com a.plano_id = p.id ela aparece com o plano certo.
drop table if exists alunos_demo;
create table alunos_demo as select * from alunos;
insert into alunos_demo values (4, 'Ana Costa', 60, 1.60, '2024-03-01', 1);
SELECT UPPER(a.nome), p.nome FROM alunos_demo a JOIN planos p ON a.id = p.id ORDER BY a.id;
SELECT UPPER(a.nome), p.nome FROM alunos_demo a JOIN planos p ON a.plano_id = p.id ORDER BY a.id;

----#3---- Tempo médio de duração dos treinos, com duas casas decimais
-- Veredito do aluno: "Está correto."
SELECT ROUND(AVG(duracao_minutos), 2) AS media_treinos FROM treinos;

----#4---- Tempo total de treino por aluno, somando todos os minutos
-- Veredito do aluno: "Está correta."
SELECT a.nome, COUNT(t.duracao_minutos) AS total_treino FROM alunos a JOIN treinos t ON a.id = t.aluno_id GROUP BY a.nome;
-- REVISÃO: não está correta. COUNT conta quantos treinos o aluno tem (2, 1 e 1); o enunciado pede a soma dos
-- minutos, que é SUM:
SELECT a.nome, SUM(t.duracao_minutos) AS total_treino FROM alunos a JOIN treinos t ON a.id = t.aluno_id GROUP BY a.nome;

----#5---- Nome e mês da matrícula (número de 1 a 12)
-- Veredito do aluno: errado, "está puxando toda a data da matrícula ao invés do mês".
SELECT nome, extract (month from data_matricula) AS mes_matricula FROM alunos;

----#6---- Nome e quantidade de letras do nome completo
-- Veredito do aluno: "Está correto." (LENGTH conta também o espaço entre o nome e o sobrenome)
SELECT nome, LENGTH(nome) AS tamanho_nome FROM alunos;

----#7---- Apenas o primeiro nome (parte antes do espaço)
-- Veredito do aluno: errado, "está puxando o sobrenome": a correção troca a posição 2 pela 1.
SELECT nome, SPLIT_PART(nome, ' ', 1) AS primeiro_nome FROM alunos;

----#8---- Valor total anual do plano de cada aluno (mensalidade x 12)
-- Veredito do aluno: "Está correto." (o SUM é desnecessário, já que cada aluno tem um único plano, mas o resultado está certo)
SELECT a.nome, SUM(p.valor_mensal * 12) AS total_anual FROM alunos a JOIN planos p ON a.plano_id = p.id GROUP BY a.nome;

----#9---- Tempo médio de treino por tipo, com o tipo em minúsculas
-- Veredito do aluno: errado, "as tabelas não estão nomeadas corretamente": a correção só acrescenta apelidos às colunas.
SELECT LOWER(tipo) AS tipo_minusculo, ROUND(AVG(duracao_minutos), 1) AS media_minutos FROM treinos GROUP BY tipo;
-- REVISÃO: o comando do enunciado já executa e já atende ao pedido (as colunas só saem sem apelido: lower e round).
-- O enunciado informa que as tabelas e os campos estão nomeados corretamente, então não há erro de nomes. Os apelidos
-- são uma melhoria de leitura. Um detalhe que os dados do enunciado não mostram: GROUP BY tipo separa 'Cardio' e
-- 'cardio' em dois grupos; GROUP BY LOWER(tipo) os junta:
SELECT LOWER(tipo) AS tipo_minusculo, ROUND(AVG(minutos), 1) AS media_minutos FROM (VALUES ('Cardio', 40), ('cardio', 30)) AS v(tipo, minutos) GROUP BY tipo;
SELECT LOWER(tipo) AS tipo_minusculo, ROUND(AVG(minutos), 1) AS media_minutos FROM (VALUES ('Cardio', 40), ('cardio', 30)) AS v(tipo, minutos) GROUP BY LOWER(tipo);

----#10---- Tempo decorrido desde a matrícula, em dias (o resultado depende do dia da execução)
-- Veredito do aluno: errado, AGE devolve "a data completa" em vez dos dias: a correção subtrai as datas.
SELECT nome, (CURRENT_DATE - data_matricula) AS dias_desde_matricula FROM alunos;
-- Para comparar: AGE devolve um intervalo em anos, meses e dias.
SELECT nome, AGE(CURRENT_DATE, data_matricula) AS tempo_desde_matricula FROM alunos;

----#11---- Primeiro nome (texto antes do primeiro espaço)
-- Veredito do aluno: "Está correto."
SELECT nome, SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome)) AS primeiro_nome FROM alunos;
-- REVISÃO: não está correto. POSITION devolve a posição do espaço, e o FOR conta caracteres a partir do 1, então o
-- espaço entra no pedaço extraído ('João ', com 5 caracteres). Os colchetes mostram a diferença. O certo é parar um
-- caractere antes (POSITION - 1). SPLIT_PART também resolve e ainda funciona para nomes sem espaço, em que a versão
-- com SUBSTRING dá erro (comprimento negativo).
SELECT nome, '[' || SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome)) || ']' AS enunciado, '[' || SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome) - 1) || ']' AS revisado FROM alunos;
SELECT nome, SPLIT_PART(nome, ' ', 1) AS primeiro_nome FROM alunos;

----#12---- Nome completo no formato "SOBRENOME, PRIMEIRO"
-- Veredito do aluno: errada, "só separa nome e sobrenome em colunas": a correção monta o texto com CONCAT.
SELECT nome, CONCAT(
UPPER(SUBSTRING(nome, POSITION(' ' IN nome) + 1, LENGTH(nome) - POSITION(' ' IN nome))),
', ',
UPPER(SUBSTRING(nome, 1, POSITION(' ' IN nome) - 1)))
AS nome_formatado FROM alunos WHERE POSITION(' ' IN nome) > 0;
-- Observação: o WHERE deixa de fora quem tem um nome só. Uma forma mais curta, com o mesmo resultado para estes dados:
SELECT nome, UPPER(SPLIT_PART(nome, ' ', 2) || ', ' || SPLIT_PART(nome, ' ', 1)) AS nome_formatado FROM alunos;

----#13---- Nome dos planos com 'Plano ' no início
-- Veredito do aluno: "Está correto."
SELECT CONCAT('Plano ', nome) AS nome_plano FROM planos;

----#14---- Nome dos alunos sem espaços extras no início e no fim
-- Veredito do aluno: errado, "remove todos os espaços, incluindo entre os nomes": a correção usa TRIM.
SELECT TRIM(nome) AS nome_limpo FROM alunos;
-- Com os dados do enunciado o TRIM não muda nada (nenhum nome tem espaço extra). Com espaços sobrando, os colchetes mostram o efeito:
SELECT '[' || nome || ']' AS antes, '[' || TRIM(nome) || ']' AS depois_do_trim, '[' || REPLACE(nome, ' ', '') || ']' AS depois_do_replace FROM (VALUES ('  João Silva '), ('Maria Souza')) AS v(nome);

----#15---- Nome dos alunos com todas as ocorrências de 'a' trocadas por '@'
-- Veredito do aluno: "Está correto." (a troca diferencia maiúsculas de minúsculas: um 'A' maiúsculo não seria trocado)
SELECT REPLACE(nome, 'a', '@') AS nome_modificado FROM alunos;

----#16---- Primeiro nome dos alunos (o comando do enunciado tem um erro lógico)
-- Veredito do aluno: errado, "retorna o sobrenome": a correção usa SUBSTRING com FOR.
SELECT SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome)) AS primeiro_nome FROM alunos;
-- REVISÃO: a correção encontra o problema (o comando devolvia o sobrenome), mas traz o espaço junto, como no item 11
-- ('João ' em vez de 'João'). Corrigido:
SELECT nome, SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome) - 1) AS primeiro_nome FROM alunos;

----#17---- Nome dos alunos e a posição da primeira letra 'o'
-- Veredito do aluno: "Está correto." (a busca diferencia maiúsculas de minúsculas e devolve 0 quando não há 'o')
SELECT nome, POSITION('o' IN nome) AS posicao_o FROM alunos;

----#18---- Nome dos planos com ' - Academia' no final
-- Veredito do aluno: errado, "os nomes puxados são da tabela alunos ao invés de planos": a correção troca a tabela
-- e também a vírgula que faltava entre os argumentos do CONCAT (o comentário do aluno não cita a vírgula, mas é ela
-- que causa o erro de execução).
SELECT CONCAT(nome, ' - Academia') AS nome_completo FROM planos;

----#19---- Nome do aluno sem o primeiro nome, exibindo apenas o sobrenome
-- Veredito do aluno: "Está correto."
SELECT SUBSTRING(nome FROM POSITION(' ' IN nome)) AS sobrenome FROM alunos;
-- REVISÃO: não está correto. O pedaço começa na posição do espaço, então o espaço vem junto (' Silva'). Basta
-- começar um caractere depois:
SELECT nome, '[' || SUBSTRING(nome FROM POSITION(' ' IN nome)) || ']' AS enunciado, '[' || SUBSTRING(nome FROM POSITION(' ' IN nome) + 1) || ']' AS revisado FROM alunos;

----#20---- Trocar 'Cardio' por 'Aeróbico' nos tipos de treino
-- Veredito do aluno: "Está correto." (o SELECT só muda o que é exibido; para alterar a tabela seria preciso um UPDATE)
SELECT REPLACE(tipo, 'Cardio', 'Aeróbico') AS tipo_atualizado FROM treinos;

reset search_path;

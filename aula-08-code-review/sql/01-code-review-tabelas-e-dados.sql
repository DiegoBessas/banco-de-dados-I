-- Aula 08 - Atividade Code Review: tabelas e dados do enunciado (sistema de uma academia)
-- Banco: aula_code_review   (execute depois de 00-criar-bancos.sql)
-- Tudo fica no schema "code_review". O script pode ser executado de novo: ele recria o schema.

drop schema if exists code_review cascade;
create schema code_review;
set search_path to code_review;

CREATE TABLE planos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(50),
    valor_mensal DECIMAL(10,2)
);

CREATE TABLE alunos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    peso DECIMAL(5,2),
    altura DECIMAL(5,2),
    data_matricula DATE,
    plano_id INT REFERENCES planos(id)
);

CREATE TABLE treinos (
    id SERIAL PRIMARY KEY,
    aluno_id INT REFERENCES alunos(id),
    tipo VARCHAR(50),
    duracao_minutos INT,
    calorias_gastas DECIMAL(6,2)
);

INSERT INTO planos (nome, valor_mensal)
VALUES
('Básico', 89.90), ('Intermediário', 129.90), ('Premium', 179.90);

INSERT INTO alunos (nome, peso, altura, data_matricula, plano_id)
VALUES
('João Silva', 80, 1.80, '2024-01-10', 1),
('Maria Souza', 65, 1.65, '2023-11-05', 2),
('Pedro Lima', 90, 1.75, '2022-07-15', 3);

INSERT INTO treinos (aluno_id, tipo, duracao_minutos, calorias_gastas)
VALUES
(1, 'Musculação', 60, 450),
(1, 'Cardio', 40, 380),
(2, 'Cardio', 30, 250),
(3, 'Crossfit', 50, 500);

reset search_path;

# Errata dos slides — Aula 05 (Funções agregadas)

Os slides do professor (`slides-aula-05-funcoes-agregadas.pdf`) foram mantidos **sem alterações**. Este arquivo lista os exemplos que não executam como estão no PostgreSQL 16 e traz a versão corrigida. Os scripts de [`../sql/`](../sql/) já usam o código corrigido. Os números são as páginas do PDF.

| Página | Exemplo no slide | Problema | Correção |
|---|---|---|---|
| 2 | `INSERT INTO alunos (nome, idade) VALUES (‘Maria’, ‘maria@email.com’);` (e o mesmo para João) | A tabela criada no próprio slide tem as colunas `nome`, `email` e `curso`, e não `idade`: `ERROR: column "idade" of relation "alunos" does not exist`. Mesmo trocando por `email`, a coluna `curso` é `not null` e fica sem valor: `null value in column "curso" ... violates not-null constraint`. Além disso, as aspas são curvas (ver abaixo) | Informar as colunas que existem, incluindo `curso` (bloco 1) |
| 2, 5 | `SERIAL` | O texto descreve o tipo como "um inteiro com contador automático"; falta dizer que, se o `INSERT` **informar o id à mão**, a sequência não avança e o próximo `INSERT` sem id pode repetir um valor (`duplicate key value violates unique constraint`) | Não informar o `id`; se informar, ajustar a sequência com `select setval(pg_get_serial_sequence('alunos', 'id'), (select max(id) from alunos));` |
| 6 | `SELECT COUNT() FROM tabela WHERE condição;` | É a forma geral, mas com os parênteses vazios o PostgreSQL recusa: `count(*) must be used to call a parameterless aggregate function` | `COUNT(*)` (todas as linhas) ou `COUNT(coluna)` (linhas em que a coluna não é `NULL`) |
| 6 | Exemplo 3: "estão cursando a disciplina de Banco de Dados I", mas o comando filtra `curso = ‘Engenharia de Software'` | O texto fala em disciplina e o comando em curso; a aspa de abertura é curva e a de fechamento é reta (`syntax error at or near "de"`); falta o `;` | `SELECT COUNT(*) FROM alunos WHERE curso = 'Engenharia de Software';` |
| 7 a 10 | Todos os exemplos com `‘DBA’`, `‘Nova Serrana’` e `‘Belo Horizonte’` | Aspas curvas (`‘ ’`), geradas pelo editor de slides. O PostgreSQL as lê como parte de um nome de coluna: `column "‘dba’" does not exist` | Aspa simples reta (`'`) |
| 13 | `WHERE data >= ‘2025-01-01’ and data <= ‘2025-01-31’` | Aspas curvas (`trailing junk after numeric literal at or near "01’"`) e a data `2025-01-01` quebrada em duas linhas dentro do texto | Aspas retas e a data em uma linha só |
| 13 | A tabela `vendas` | O slide usa `vendas` com as colunas `vendedor`, `valor` e `data` sem criá-la (e a lista de exercícios usa outra tabela `vendas`, com outras colunas) | Criada em `../sql/01-exemplos-dos-slides.sql`, em um banco separado dos exercícios |
| 12 | O resultado mostrado (`Engenharia de Software 100`, `Contabilidade 98`) | É ilustrativo: depende de uma tabela com 198 alunos que o slide não cria | Os scripts usam 5 alunos, e o resultado é outro |

## Versão corrigida

```sql
-- Página 2
INSERT INTO alunos (nome, email, curso) VALUES ('Maria', 'maria@email.com', 'Engenharia de Software');
INSERT INTO alunos (nome, email, curso) VALUES ('João',  'joao@email.com',  'Engenharia de Software');

-- Página 6
SELECT COUNT(*) FROM alunos;
SELECT COUNT(email) FROM alunos;
SELECT COUNT(*) FROM alunos WHERE curso = 'Engenharia de Software';

-- Página 7
SELECT SUM(salario) FROM funcionarios WHERE setor = 'DBA';

-- Página 13
SELECT vendedor, SUM(valor) valor FROM vendas
WHERE data >= '2025-01-01' AND data <= '2025-01-31' GROUP BY vendedor;
```

## Observação sobre as atividades

As páginas 15 a 18 pedem o projeto de um sistema de vendas online com quatro entregas: o diagrama ER, o script de criação das tabelas, o script com os dados e o script com as consultas. A consulta 6 usa `HAVING`. A resolução está em [`../resolucao/sistema_vendas_online.sql`](../resolucao/sistema_vendas_online.sql), e os scripts executáveis, em [`../sql/`](../sql/) (`02` a `04`).

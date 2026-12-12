# Errata do material — Aula 08 (Code Review e CASE WHEN)

Os dois PDFs desta aula (`atividade-code-review.pdf` e `exercicios-case-when.pdf`) foram mantidos **sem alterações**. Esta lista traz os pontos dos enunciados que podem confundir ou que dependem de interpretação. Os scripts de [`../sql/`](../sql/) seguem o enunciado e dizem, nos comentários, qual interpretação adotaram.

Na atividade de Code Review, **os comandos errados do enunciado são errados de propósito**: encontrá-los é o exercício. Por isso eles não aparecem aqui como erro do material; a conferência de cada um está no [README da aula](../README.md#atividade-code-review-os-20-comandos).

## Atividade Code Review (`atividade-code-review.pdf`)

| Item | O que está no enunciado | Ponto de atenção | Como os scripts tratam |
|---|---|---|---|
| 6 | "a quantidade de **letras** no nome completo" | `LENGTH` conta **caracteres**, e o espaço entre o nome e o sobrenome também é um caractere: `João Silva` tem 9 letras e `LENGTH` devolve 10 | `LENGTH(nome)` (conta o espaço), com este aviso |
| 7, 11 e 16 | Os três pedem o primeiro nome do aluno (o 7 e o 11 têm quase o mesmo texto) | Não é erro, mas os três itens testam a mesma ideia com comandos diferentes (`SPLIT_PART` e `SUBSTRING` + `POSITION`) | Cada item tem a sua resolução |
| 12 | Formato "SOBRENOME, PRIMEIRO" | Não diz se só o sobrenome vai em maiúsculas ou os dois nomes; o texto do enunciado, todo em maiúsculas, sugere os dois | Os dois nomes em maiúsculas |
| 14 | "sem espaços extras no início e fim (caso existam)" | Nenhum dos 3 alunos dos dados do enunciado tem espaço sobrando; com esses dados, `TRIM` e o comando sem tratamento devolvem o mesmo resultado, e o efeito só aparece com dados "sujos" | Demonstração com `('  João Silva ')` no script `03` |
| 10 | "tempo decorrido desde a matrícula, em dias" | O resultado depende do dia em que o comando é executado (`CURRENT_DATE`) | Os números do README são de 12/12/2026 |
| 1 a 20 | Os dados têm só 3 alunos, todos com nome e um sobrenome, e nenhum nome tem espaço no início ou no fim | Nomes sem sobrenome (ou com mais de um sobrenome) fariam alguns comandos se comportarem de outra forma: `SUBSTRING(... FOR POSITION(' ' IN nome) - 1)` dá erro em um nome sem espaço (comprimento negativo), e `SPLIT_PART(nome, ' ', 2)` devolve só o segundo nome, não o resto | `SPLIT_PART(nome, ' ', 1)` é a forma que funciona também para nomes sem espaço |

## Exercícios de CASE WHEN (`exercicios-case-when.pdf`)

| Exercício | O que está no enunciado | Ponto de atenção | Como os scripts tratam |
|---|---|---|---|
| 1 | `'Normal' (50–200)`, `'Caro' (>200)` | Não diz se 50 e 200 entram em "Normal"; o texto sugere que sim (só o que passa de 200 é "Caro", e só o que é menor que 50 é "Barato") | `>= 50 AND <= 200`, com demonstração nos limites |
| 2 | `'Possui e-mail'` e `'Sem e-mail'` | Os textos das duas categorias fazem parte do enunciado, e o arquivo de respostas usou outros (`'Possui email'` e `'Não possui email'`) | As duas versões estão no script `04` |
| 5 | "aplicando 10% de desconto quando valor > 100" | O desconto é só para valores **maiores** que 100 (não para 100 exatamente), e a coluna é `valor_com_desconto` | `valor > 100` |
| 7 | `'Não pago' (=0)` | A tabela não prevê `valor_pago` nulo; um pagamento nulo não seria "Pago", "Parcial" nem "Não pago" (o `CASE` devolveria `NULL`) | Os três `WHEN` seguem o enunciado, sem `ELSE` |
| 10 | `'Baixo estoque' (1–10)` e "Ordene nessa mesma ordem" | "Nessa mesma ordem" quer dizer na ordem das faixas (Esgotado, Baixo estoque, OK) | `ORDER BY` com `CASE` |

# Errata dos slides — Aula 07 (Funções internas)

Os slides do professor (`slides-aula-07-funcoes-internas.pdf`) foram mantidos **sem alterações**. Esta lista traz os exemplos e enunciados que não executam como estão no PostgreSQL 16, com a correção. Os scripts de [`../sql/`](../sql/) já usam o código corrigido. Os números são as páginas do PDF.

| Página | O que está no slide | Problema | Correção |
|---|---|---|---|
| 2 | `SELECT TRIM(‘ PostgreSQL ’)` | Aspas curvas (`‘ ’`), geradas pelo editor de slides: `syntax error at or near "PostgreSQL"` | `SELECT TRIM(' PostgreSQL ')` (aspas simples retas) |
| 2 | `SELECT POSITION(‘@’ in '<e-mail de exemplo>')` | Aspas curvas no primeiro texto (e retas no segundo, no mesmo comando): `column "‘" does not exist`. O exemplo ainda traz um endereço de e-mail real | `SELECT POSITION('@' in 'maria@exemplo.com.br')`, que devolve 6 (nos scripts, com um e-mail fictício) |
| 3 | Exercício 1 de data: "nome **vharchar**(50)" | Erro de digitação: `type "vharchar" does not exist` | `varchar(50)` |
| 3 | `CASE WHEN salario > 5000 ...  FROM funcionarios` | A tabela `funcionarios` não é criada nem preenchida em nenhum slide (a tabela de funcionários só aparece no exercício da página 4, com outras colunas) | Criada em `../sql/01-exemplos-dos-slides.sql` com 4 funcionários de exemplo |
| 3 | Exemplo do `CASE`: `salario > 5000` | Quem ganha exatamente 5000 cai em "Baixo". No exercício da página 4, a fronteira é "2.000 **ou mais**", ou seja, `>=` | Atenção à diferença entre `>` e `>=` em cada caso |
| 4 | Exercício 1 de condicionais: `insert into funcionários (nome, salario) values (‘Saulo’, 1000)` | Aspas curvas (`‘Saulo’`): o comando falha. Os nomes `funcionários` e `endereço` (com acento) funcionam no PostgreSQL, mas obrigam a escrever o acento em toda consulta e fogem do padrão de nomes do curso (Aula 01) | `insert into funcionarios (nome, salario) values ('Saulo', 1000);` e colunas `funcionarios` e `endereco` |
| 1 | Exercício de produtos: coluna `desconto DECIMAL(5,2)` | Não está dito se `desconto` é um valor em reais ou uma porcentagem. Com 10.00, 5.00 ou 15.00 a leitura como porcentagem é natural, mas o enunciado pede "o preço com desconto aplicado" sem explicar | Os dois jeitos estão em `../sql/02-exercicios-funcoes-matematicas.sql` (`preco - desconto` e `preco * (1 - desconto / 100)`) |
| 1 | Exercício de produtos, item 4: "arredonde o preço com desconto para duas casas decimais" | Com `preco - desconto`, o resultado já tem duas casas (as duas colunas são `decimal(...,2)`), então o `ROUND(..., 2)` não muda nada. Com a leitura em porcentagem, o `ROUND` passa a ser necessário (por exemplo, 1359.575 vira 1359.58) | Ver a observação acima |
| 1 e 2 | Os exercícios pedem "Peça para o ChatGPT ou a IA de sua preferência inserir 5 produtos / 5 clientes / 10 clientes" | Os dados dependem do que a IA gerar, e por isso os resultados variam de pessoa para pessoa | Os scripts usam dados fixos, fictícios |
| 3 | `SELECT EXTRACT(YEAR FROM NOW())` | Não é erro: a partir do PostgreSQL 14, `EXTRACT` devolve `numeric` (antes, `double precision`), então o resultado aparece como `2026` e não como `2026.0` em versões antigas | Nenhuma |

## Observações sobre o conteúdo

- **`AGE(a, b)`**: o primeiro argumento deve ser a data **mais recente**. `AGE('2025-02-01', '2024-01-01')` dá `1 year 1 mon`; com os argumentos trocados, o resultado é negativo (`-1 years -1 mons`). Com um argumento só, `AGE(data)` calcula a diferença até hoje.
- **`SUBSTRING(texto, início, tamanho)`**: a contagem começa em **1**, e não em 0.
- **`ROUND`, `CEIL` e `FLOOR` com valores negativos**: `CEIL(-4.3)` é -4 e `FLOOR(-4.3)` é -5 (o "menor inteiro maior ou igual" e o "maior inteiro menor ou igual" não são simplesmente "para cima" e "para baixo" em relação a zero).

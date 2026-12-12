# Aula 04 — DELETE e UPDATE

Quarta aula da disciplina de **Banco de Dados I**. A Aula 02 apresentou o `INSERT` e o `SELECT` e a Aula 03 ligou as tabelas com chaves estrangeiras. Aqui a DML fica completa: o **`DELETE`** remove registros e o **`UPDATE`** altera valores de registros que já existem. A aula é curta (6 slides) e termina com duas atividades e as boas práticas para usar os dois comandos sem estragar os dados.

## Contexto

| Item | Detalhe |
|---|---|
| Disciplina | Banco de Dados I |
| Instituição | FANS — Faculdade de Nova Serrana |
| Período | 2º período |
| Professor | Saulo Morais |
| SGBD | PostgreSQL (testado na versão 16.15) |
| Ferramentas | pgAdmin |
| Material de origem | Slides (6 slides, com duas atividades) e o arquivo `prova_etapa01.sql`, com as respostas das questões 6 a 10 da prova da 1ª etapa |

## Conteúdo desta pasta

```
aula-04-delete-e-update/
├── README.md
├── material/
│   ├── slides-aula-04-delete-e-update.pdf      # slides da aula (original, sem alterações)
│   └── errata-slides.md                        # exemplos dos slides que não executam, com a correção
├── resolucao/
│   └── prova_etapa01.sql                       # respostas da prova (com a questão 9 corrigida)
├── resolucao-original/                         # arquivos como foram feitos na aula, antes das correções
│   └── prova_etapa01.sql
└── sql/                                        # scripts executáveis, numerados na ordem de execução
    ├── 00-criar-bancos.sql                     # cria os bancos aula_delete_update e prova_etapa01
    ├── 01-exemplos-dos-slides.sql              # UPDATE, DELETE, boas práticas e DELETE com FK
    ├── 02-atividades-dos-slides.sql            # as duas atividades dos slides (resolução de referência)
    └── 03-prova-etapa-01.sql                   # questões 6 a 10 da prova, prontas para executar
```

A pasta `resolucao-original/` guarda, **sem alterações**, os arquivos exatamente como foram feitos na aula, e `resolucao/` guarda a versão **já corrigida**. O que mudou de uma para a outra está em [Correção aplicada à prova](#correção-aplicada-à-prova); para comparar, basta abrir o mesmo arquivo nas duas pastas.

Os arquivos enviados da aula são os slides e a resolução da prova. **A resolução das duas atividades dos slides não estava entre eles**, então `02-atividades-dos-slides.sql` é uma resolução de referência, com dados fictícios, escrita para este repositório. O `01-exemplos-dos-slides.sql` também é complementar: executa todos os exemplos de sintaxe dos slides, que citam tabelas sem mostrar a estrutura. Já `resolucao/prova_etapa01.sql` é o arquivo da prova, com a questão 9 corrigida (veja [Correção aplicada à prova](#correção-aplicada-à-prova)); `03-prova-etapa-01.sql` traz as mesmas respostas, só com ponto e vírgula ao fim dos comandos e um complemento ao final.

## Conceitos

### `DELETE` — remover registros

```sql
DELETE FROM nome_da_tabela WHERE condição;
```

| Forma | Efeito |
|---|---|
| `DELETE FROM clientes WHERE cidade = 'Belo Horizonte';` | Remove apenas as linhas que satisfazem a condição |
| `DELETE FROM clientes;` | Remove **todas** as linhas da tabela (a tabela continua existindo, vazia). O slide destaca: "cuidado ao utilizar o DELETE sem uma condição" |

O `DELETE` apaga **linhas**, não a tabela: para remover a própria tabela é o `DROP TABLE` (DDL, Aula 01).

### `UPDATE` — alterar valores

```sql
UPDATE nome_da_tabela SET coluna1 = novo_valor, coluna2 = novo_valor WHERE condição;
```

- Um **único** `SET`, com as atribuições separadas por **vírgula**, altera várias colunas de uma vez.
- O novo valor pode ser calculado a partir do valor atual: `SET salario = salario * 1.10` aumenta o salário em 10%.
- Sem `WHERE`, **todos** os registros da tabela são modificados.

### `WHERE` é a trava de segurança

`DELETE` e `UPDATE` sem `WHERE` atingem a tabela inteira. Por isso os slides recomendam duas práticas:

1. **Sempre usar `WHERE`**, para evitar alterações ou exclusões indesejadas.
2. **Antes de rodar o `DELETE` ou o `UPDATE`, fazer um `SELECT` com a mesma condição** para conferir quais registros serão afetados:

```sql
select * from funcionarios where setor = 'TI';                      -- confere
update funcionarios set salario = salario * 1.10 where setor = 'TI';  -- altera
```

Como complemento, o script `01` mostra o efeito do comando **sem** `WHERE` sem perder os dados: o teste é feito dentro de uma **transação** (`begin; ... rollback;`), que desfaz tudo ao final. Enquanto não há `commit`, nada é gravado em definitivo.

### `DELETE` e chave estrangeira (ligação com a Aula 03)

Se outra tabela referencia o registro, o banco **impede** a exclusão:

```
ERROR:  update or delete on table "clientes" violates foreign key constraint "pedidos_cliente_id_fkey" on table "pedidos"
DETAIL:  Key (id)=(2) is still referenced from table "pedidos".
```

Há dois caminhos: apagar antes os registros dependentes (`delete from pedidos where cliente_id = 2;`) e só depois o cliente, ou declarar a FK com `on delete cascade`, que a Aula 03 apresenta.

### Comandos vistos até aqui

| Grupo | Comandos |
|---|---|
| DDL (estrutura) | `create database`, `create table`, `alter table`, `drop table` |
| DML (dados) | `select`, `insert`, `delete`, `update` |

## Atividades práticas

Os resultados abaixo foram gerados executando os scripts da pasta `sql/` em um PostgreSQL 16.15.

### Exemplos dos slides (`sql/01-exemplos-dos-slides.sql`, banco `aula_delete_update`)

**UPDATE com uma condição** — telefone da cliente de id 5, antes e depois:

| id | nome | cidade | telefone |
|---|---|---|---|
| 5 | Elisa | Divinópolis | (37) 97777-5555 |

| id | nome | cidade | telefone |
|---|---|---|---|
| 5 | Elisa | Divinópolis | (37) 98888-7777 |

**UPDATE com cálculo** — aumento de 10% no setor de TI (antes e depois; a Helena, do Financeiro, não muda):

| id | nome | setor | salario |
|---|---|---|---|
| 1 | Fernanda | TI | 5000.00 |
| 2 | Gustavo | TI | 4200.00 |

| id | nome | setor | salario |
|---|---|---|---|
| 1 | Fernanda | TI | 5500.00 |
| 2 | Gustavo | TI | 4620.00 |
| 3 | Helena | Financeiro | 3800.00 |

**UPDATE de várias colunas** — preços do produto 100 (um só `SET`):

| id | nome | quantidade | preco_vista | preco_prazo |
|---|---|---|---|---|
| 100 | Teclado | 10 | 50.00 | 60.90 |

**DELETE com condição** — clientes de Belo Horizonte (conferência antes, tabela depois):

| id | nome | cidade | telefone |
|---|---|---|---|
| 1 | Ana | Belo Horizonte | (31) 97777-1111 |
| 3 | Carla | Belo Horizonte | (31) 97777-3333 |

| id | nome | cidade | telefone |
|---|---|---|---|
| 2 | Bruno | Nova Serrana | (37) 97777-2222 |
| 4 | Diego | Pará de Minas | (37) 97777-4444 |
| 5 | Elisa | Divinópolis | (37) 98888-7777 |

**DELETE com condição numérica** — produtos sem estoque (conferência antes, tabela depois):

| id | nome | quantidade | preco_vista | preco_prazo |
|---|---|---|---|---|
| 101 | Mouse | 0 | 40.00 | 48.00 |
| 103 | Webcam | 0 | 150.00 | 170.00 |

| id | nome | quantidade | preco_vista | preco_prazo |
|---|---|---|---|---|
| 100 | Teclado | 10 | 50.00 | 60.90 |
| 102 | Monitor | 4 | 700.00 | 820.00 |

**Sem `WHERE`, dentro de uma transação desfeita** — o `update ... set salario = 0` atinge as três linhas; depois do `rollback`, os salários voltam:

| id | nome | setor | salario |
|---|---|---|---|
| 1 | Fernanda | TI | 0.00 |
| 2 | Gustavo | TI | 0.00 |
| 3 | Helena | Financeiro | 0.00 |

| id | nome | setor | salario |
|---|---|---|---|
| 1 | Fernanda | TI | 5500.00 |
| 2 | Gustavo | TI | 4620.00 |
| 3 | Helena | Financeiro | 3800.00 |

O mesmo vale para `delete from clientes;`: dentro da transação restam 0 clientes; depois do `rollback`, os 3 continuam lá (resultados `clientes_restantes` = 0 e 3).

**DELETE e chave estrangeira** — depois de apagar os pedidos do cliente 2 e, em seguida, o próprio cliente, resta apenas o pedido do Diego:

| id | data | valor | cliente_id |
|---|---|---|---|
| 3 | 2025-09-03 | 900.00 | 4 |

### Atividades dos slides (`sql/02-atividades-dos-slides.sql`)

**Atividade do `DELETE`** — criar `clientes` (id, nome, cidade), inserir 5 clientes (2 de Belo Horizonte) e apagar os de Belo Horizonte. Os dois clientes de BH antes e os três que restam depois:

| id | nome | cidade |
|---|---|---|
| 1 | Mariana Costa | Belo Horizonte |
| 3 | Juliana Rocha | Belo Horizonte |

| id | nome | cidade |
|---|---|---|
| 2 | Pedro Almeida | Nova Serrana |
| 4 | Rafael Lima | Divinópolis |
| 5 | Camila Duarte | Pará de Minas |

**Atividade do `UPDATE`** — criar `funcionarios` (id, nome, setor, salário), inserir 3 (2 de TI e 1 do Financeiro) e aumentar em 10% o salário de TI. Antes e depois:

| id | nome | setor | salario |
|---|---|---|---|
| 1 | Lucas Martins | TI | 6000.00 |
| 2 | Beatriz Souza | TI | 4500.00 |

| id | nome | setor | salario |
|---|---|---|---|
| 1 | Lucas Martins | TI | 6600.00 |
| 2 | Beatriz Souza | TI | 4950.00 |
| 3 | Carlos Pereira | Financeiro | 5200.00 |

### Prova da 1ª etapa, questões 6 a 10 (`sql/03-prova-etapa-01.sql`, banco `prova_etapa01`)

O enunciado da prova não está nos arquivos enviados; pelo código, as questões pedem, nesta ordem: criar `clientes` (6), inserir três clientes (7), inserir mais um e consultar os de Belo Horizonte em ordem alfabética, com todas as colunas e só com nome e cidade (8), criar `pedidos` ligada a `clientes` (9) e inserir um pedido e consultar com `INNER JOIN` (10). Resultados:

**Questão 8** — clientes de Belo Horizonte, por nome (`select *` e `select nome, cidade` devolvem as mesmas linhas, a segunda sem a coluna `id`):

| id | nome | cidade |
|---|---|---|
| 4 | Bruno | Belo Horizonte |
| 3 | Rafael | Belo Horizonte |

**Questão 10** — pedido com o nome do cliente (a primeira consulta mostra `id`, `data` e `nome`; a segunda, só `data` e `nome`):

| id | data | nome |
|---|---|---|
| 1 | 2025-09-01 | Diego |

**Complemento (não faz parte da prova)** — com a questão 9 corrigida, o mesmo cliente aceita um segundo pedido:

| id | data | valor | nome |
|---|---|---|---|
| 1 | 2025-09-01 | 1500.00 | Diego |
| 2 | 2025-09-02 | 300.00 | Diego |

## Correção aplicada à prova

Ao executar o arquivo da prova no PostgreSQL 16, os pontos abaixo apareceram.

| # | Onde | O que foi encontrado | Situação |
|---|---|---|---|
| 1 | Questão 9 | `cliente_id` foi criada com `unique`, o que fazia de clientes e pedidos uma relação **1:1**: o cliente 1, que já tem um pedido, não podia ter um segundo (`duplicate key ... pedidos_cliente_id_key`). Em pedidos o usual é 1:N (um cliente com vários pedidos), como no primeiro exercício da Aula 03 | **Corrigido** em `resolucao/prova_etapa01.sql` e em `sql/03-prova-etapa-01.sql`: `unique` retirado. O enunciado da prova não faz parte dos arquivos enviados; a correção assume que um cliente pode ter vários pedidos |
| 2 | Todo o arquivo | Os comandos não terminam com `;`. Executados um a um, rodam sem erro (11 comandos); enviados juntos, como em `psql -f`, o PostgreSQL lê tudo como um comando só e acusa erro de sintaxe no segundo | Corrigido apenas em `sql/03-prova-etapa-01.sql`; `resolucao/prova_etapa01.sql` segue no formato da prova |
| 3 | Questões 6 a 10 | A prova só usa `create`, `insert` e `select`; o arquivo não tem nenhum `delete` ou `update` | — |

## Observações sobre os slides

Os slides foram mantidos como estão. Dois exemplos não executam no PostgreSQL, e os scripts de `sql/` já trazem a versão corrigida de cada um (detalhes na [errata](material/errata-slides.md)):

- **Slide 3, `UPDATE funcionarios ... WHERE setor = 'TI’`:** o apóstrofo final é o curvo (`’`), gerado pelo editor de slides, e o PostgreSQL acusa `unterminated quoted string`. Usar a aspa simples reta (`'`).
- **Slide 3, `UPDATE produtos SET preco_vista = 50.00, SET preco_prazo = 60.90 ...`:** o segundo `SET` é um erro de sintaxe. O correto é um único `SET` com as atribuições separadas por vírgula, como na sintaxe mostrada no próprio slide: `SET preco_vista = 50.00, preco_prazo = 60.90`.

## Como executar

### pgAdmin

1. Conecte-se ao servidor e abra a **Query Tool** no banco `postgres`.
2. Execute **um comando por vez** de `00-criar-bancos.sql` (selecione a linha e pressione F5). O `CREATE DATABASE` não pode ser enviado junto com outros comandos.
3. Abra a Query Tool no banco indicado no cabeçalho de cada script (`aula_delete_update` para os scripts `01` e `02`; `prova_etapa01` para o `03`), cole o conteúdo e execute tudo (F5). O pgAdmin mostra no painel de resultados apenas a **última** consulta; para ver as outras, selecione cada `select` e execute-o sozinho.

### psql

```bash
psql -U postgres -f sql/00-criar-bancos.sql
psql -U postgres -d aula_delete_update -f sql/01-exemplos-dos-slides.sql
psql -U postgres -d aula_delete_update -f sql/02-atividades-dos-slides.sql
psql -U postgres -d prova_etapa01      -f sql/03-prova-etapa-01.sql
```

Os scripts `01` a `03` começam com `drop table if exists`, então podem ser executados de novo sem erro. O comando que o script `01` mostra como erro (apagar um cliente que ainda tem pedidos) está **comentado**, porque um erro interrompe tudo o que foi enviado junto; para vê-lo, copie o comando e execute-o sozinho.

## Referências

- Material da aula: slides do professor Saulo Morais (pasta [`material/`](material/)).
- PostgreSQL Documentation — [`DELETE`](https://www.postgresql.org/docs/16/sql-delete.html).
- PostgreSQL Documentation — [`UPDATE`](https://www.postgresql.org/docs/16/sql-update.html).
- PostgreSQL Documentation — [Transações (`BEGIN`, `COMMIT`, `ROLLBACK`)](https://www.postgresql.org/docs/16/tutorial-transactions.html).

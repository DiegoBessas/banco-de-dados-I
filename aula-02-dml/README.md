# Aula 02 — DML: inserindo e consultando dados

Segunda aula da disciplina de **Banco de Dados I**. Na Aula 01 (DDL) foi criada a **estrutura** do banco; aqui começa a **DML** (*Data Manipulation Language*), o subconjunto do SQL que trabalha com os **dados** dentro das tabelas. A aula apresenta o `INSERT` (inserir registros) e o `SELECT` (consultar), com os filtros `WHERE` e `LIKE` e a ordenação `ORDER BY`, e fecha com uma lista de 13 exercícios.

## Contexto

| Item | Detalhe |
|---|---|
| Disciplina | Banco de Dados I |
| Instituição | FANS — Faculdade de Nova Serrana |
| Período | 2º período |
| Professor | Saulo Morais |
| SGBD | PostgreSQL (testado na versão 16.15) |
| Ferramentas | pgAdmin e draw.io |
| Material de origem | Slides (12 slides) e lista de 13 exercícios, que inclui criar o diagrama ER, o banco e as tabelas |

## Conteúdo desta pasta

```
aula-02-dml/
├── README.md
├── material/
│   └── slides-aula-02-dml.pdf               # slides da aula
├── diagrama/
│   └── modelo-er-aula-dml.png               # exercício 1: diagrama ER feito no draw.io
├── resolucao-original/                      # respostas entregues, sem alterações
│   ├── aula_dml.sql                         # script com as respostas dos exercícios 2 a 13
│   └── exercicios-ddl-e-dml.docx            # documento com enunciados e respostas
└── sql/                                     # a mesma resolução, pronta para executar
    ├── 00-criar-banco.sql                   # exercício 2
    ├── 01-criar-tabelas.sql                 # exercício 3
    ├── 02-inserir-dados.sql                 # exercícios 4 a 8
    ├── 03-consultas-exercicios.sql          # exercícios 9 a 13
    └── 04-exemplos-dos-slides.sql           # INSERT, SELECT, WHERE, LIKE e ORDER BY dos slides
```

A pasta `resolucao-original/` guarda as respostas exatamente como foram feitas. A pasta `sql/` traz a mesma resolução em scripts numerados que podem ser executados do início ao fim; as diferenças entre as duas estão em [Observações sobre a resolução](#observações-sobre-a-resolução).

## Conceitos

### DML × DDL

| | DDL | DML |
|---|---|---|
| Nome | *Data Definition Language* | *Data Manipulation Language* |
| Atua sobre | A **estrutura** do banco (tabelas, colunas) | Os **dados** dentro das tabelas |
| Comandos | `CREATE`, `ALTER`, `DROP` | `INSERT`, `SELECT` (e, nas próximas aulas, atualizar e excluir) |

Os slides descrevem a DML como a parte usada "no dia a dia": inserir, consultar, atualizar e excluir informações. Esta aula cobre **`INSERT`** e **`SELECT`**.

### `INSERT` — adicionar registros

```sql
INSERT INTO nome_da_tabela (coluna1, coluna2, ...) VALUES (valor1, valor2, ...);
INSERT INTO nome_da_tabela VALUES (valor1, valor2, ...);
```

| Forma | Quando usar |
|---|---|
| **Com lista de colunas** | Informa só as colunas desejadas, em qualquer ordem; as não citadas ficam `NULL` |
| **Sem lista de colunas** | Exige um valor para **todas** as colunas, na ordem em que foram criadas na tabela |

Regras de escrita dos valores:

- **texto** e **datas** vão entre **aspas simples** retas: `'Nova Serrana'`;
- **números** vão sem aspas, com ponto como separador decimal: `4000.00`;
- um valor que parece número mas é identificador de texto, como o **CEP** `35517-000`, **também precisa de aspas** (sem elas, vira uma conta de subtração).

### `SELECT` — consultar dados

```sql
SELECT coluna1, coluna2, ... FROM nome_da_tabela;
SELECT * FROM nome_da_tabela;
```

`*` seleciona todas as colunas; listar as colunas seleciona só as escolhidas, na ordem em que forem escritas.

### `WHERE` — filtrar registros

```sql
SELECT coluna1, coluna2 FROM nome_da_tabela WHERE condição;
```

| Operador | Significado | Exemplo dos slides |
|---|---|---|
| `=` | igual | `WHERE cidade = 'Nova Serrana'` |
| `!=` | diferente (o padrão SQL escreve `<>`; o PostgreSQL aceita os dois) | `WHERE preco != 1000.00` |
| `>` `<` `>=` `<=` | comparação numérica | `WHERE idade >= 20` · `WHERE salario > 3000` |

### `LIKE` — busca por padrão em texto

O caractere `%` representa "qualquer sequência de caracteres (inclusive nenhuma)".

| Padrão | Seleciona nomes que… | Resultado neste banco |
|---|---|---|
| `LIKE 'M%'` | começam com `M` | Maria Souza |
| `LIKE '%a'` | terminam com `a` | Silva, Maria Souza |
| `LIKE '%Morais%'` | contêm `Morais` | nenhum |

Dois detalhes que não aparecem nos slides: no PostgreSQL o `LIKE` **diferencia maiúsculas de minúsculas** (`ILIKE` ignora a diferença) e o caractere `_` representa exatamente **um** caractere qualquer.

### `ORDER BY` — ordenar o resultado

```sql
SELECT coluna1, coluna2 FROM nome_da_tabela ORDER BY coluna1, coluna2 [ASC | DESC];
```

Sem `ORDER BY`, uma tabela **não tem ordem definida**. `ASC` (crescente) é o padrão; `DESC` é decrescente. Quando há várias colunas, a segunda só desempata registros iguais na primeira, e o `ASC`/`DESC` vale **para a coluna logo antes dele**:

| Consulta | Efeito |
|---|---|
| `ORDER BY nome ASC` | nomes de A a Z |
| `ORDER BY nome, idade ASC` | nomes de A a Z; para nomes iguais, menor idade primeiro |
| `ORDER BY quantidade DESC` | maior quantidade primeiro |
| `ORDER BY nome DESC, idade ASC` *(extra)* | nomes de Z a A; para nomes iguais, menor idade primeiro |

## Atividades práticas — lista de exercícios

### Modelo (exercício 1)

Diagrama ER feito no draw.io, com as três tabelas da lista:

![Diagrama ER do banco aula_dml](diagrama/modelo-er-aula-dml.png)

### Exercícios 1 a 13

| Nº | Enunciado resumido | Onde está |
|---|---|---|
| 1 | Criar o ER no draw.io | [`diagrama/modelo-er-aula-dml.png`](diagrama/modelo-er-aula-dml.png) |
| 2 | Criar o banco `aula_dml` | [`sql/00-criar-banco.sql`](sql/00-criar-banco.sql) |
| 3 | Criar as tabelas com DDL (`clientes`, `produtos`, `fornecedores`) | [`sql/01-criar-tabelas.sql`](sql/01-criar-tabelas.sql) |
| 4 | Inserir 3 clientes | [`sql/02-inserir-dados.sql`](sql/02-inserir-dados.sql) |
| 5 | Cadastrar 2 produtos | `sql/02-inserir-dados.sql` |
| 6 | Adicionar 2 funcionários, informando cargo e salário | `sql/02-inserir-dados.sql` |
| 7 | Inserir o cliente "Maria Souza", de São Paulo | `sql/02-inserir-dados.sql` |
| 8 | Adicionar o produto "Notebook Dell" (R$ 3.500,00, estoque 10) | `sql/02-inserir-dados.sql` |
| 9 | Listar todos os registros de `clientes` | [`sql/03-consultas-exercicios.sql`](sql/03-consultas-exercicios.sql) |
| 10 | Exibir só o nome e o salário dos funcionários | `sql/03-consultas-exercicios.sql` |
| 11 | Produtos com preço maior que 1000,00 | `sql/03-consultas-exercicios.sql` |
| 12 | Clientes que moram em São Paulo | `sql/03-consultas-exercicios.sql` |
| 13 | Produtos com estoque (quantidade maior que 0) | `sql/03-consultas-exercicios.sql` |

### Estrutura criada (exercício 3)

```sql
create table clientes (
    id integer primary key,
    nome varchar(100),
    idade integer,
    endereco varchar(100),
    bairro varchar(100),
    cidade varchar(50),
    estado varchar(2),
    cep character(9)
);

create table produtos (
    id integer primary key,
    descricao varchar(100),
    quantidade integer,
    preco numeric(10,2),
    grupo varchar(20)
);

create table fornecedores (
    id integer primary key,
    nome varchar(100),
    cargo varchar(50)
);
```

### Dados inseridos (exercícios 4 a 8)

```sql
-- 4: clientes
insert into clientes values (1, 'Diego',  21, 'Rua 1', 'Bairro A', 'Nova Serrana', 'MG', '35517-000');
insert into clientes values (2, 'Bessas', 22, 'Rua 2', 'Bairro B', 'Nova Serrana', 'MG', '35517-000');
insert into clientes values (3, 'Silva',  23, 'Rua 3', 'Bairro C', 'Nova Serrana', 'MG', '35517-000');

-- 5: produtos
insert into produtos values (1, 'Xbox',    10, 4000.00, 'Videogames');
insert into produtos values (2, 'Monitor', 20,  800.00, 'Peiféricos');

-- 6: funcionários (o salário é acrescentado à tabela com ALTER TABLE)
alter table fornecedores add column salario numeric(10,2);
insert into fornecedores values (1, 'Diego',  'Engenheiro', 5000.00);
insert into fornecedores values (2, 'Bessas', 'Estagiário', 1500.00);

-- 7: cliente de São Paulo
insert into clientes values (4, 'Maria Souza', 30, 'Rua 4', 'Bairro D', 'São Paulo', 'SP', '01000-001');

-- 8: novo produto
insert into produtos values (3, 'Notebook Dell', 10, 3500.00, 'Notebooks');
```

### Consultas e resultados (exercícios 9 a 13)

Resultados conferidos no PostgreSQL 16.15, executando os scripts de `sql/` em um banco novo.

**9.** `select * from clientes;` — 4 linhas:

| id | nome | idade | endereco | bairro | cidade | estado | cep |
|---|---|---|---|---|---|---|---|
| 1 | Diego | 21 | Rua 1 | Bairro A | Nova Serrana | MG | 35517-000 |
| 2 | Bessas | 22 | Rua 2 | Bairro B | Nova Serrana | MG | 35517-000 |
| 3 | Silva | 23 | Rua 3 | Bairro C | Nova Serrana | MG | 35517-000 |
| 4 | Maria Souza | 30 | Rua 4 | Bairro D | São Paulo | SP | 01000-001 |

**10.** `select nome, salario from fornecedores;` — 2 linhas:

| nome | salario |
|---|---|
| Diego | 5000.00 |
| Bessas | 1500.00 |

**11.** `select * from produtos where preco > 1000.00;` — 2 linhas (Xbox, R$ 4.000,00; Notebook Dell, R$ 3.500,00).

**12.** `select * from clientes where cidade = 'São Paulo';` — 1 linha (Maria Souza).

**13.** `select * from produtos where quantidade > 0;` — 3 linhas (Xbox, Monitor e Notebook Dell; todos têm estoque).

## Observações sobre a resolução

A pasta `resolucao-original/` preserva as respostas como foram entregues. Ao executá-las em um PostgreSQL de verdade, estes foram os pontos encontrados (registrados de forma neutra):

1. **CEP sem aspas.** Nos `insert` dos clientes o CEP foi escrito como `35517-000` e `01000-001`, sem aspas. O PostgreSQL lê isso como uma subtração (`35517 - 0` e `1000 - 1`) e grava o resultado como texto: os três primeiros clientes ficam com CEP `35517` e Maria Souza com `999`. Em `sql/02-inserir-dados.sql` os CEPs estão entre aspas e ficam gravados como `35517-000` e `01000-001`.
2. **Execução do arquivo inteiro.** O `aula_dml.sql` não tem ponto e vírgula entre os comandos; por isso, executado de uma vez (por exemplo, com `psql -f`), o PostgreSQL o lê como um único comando e retorna erro de sintaxe. Ele funciona quando os comandos são executados um a um, como numa aula no pgAdmin. Os scripts de `sql/` terminam cada comando com `;`.
3. **Nome da tabela dos funcionários.** O enunciado fala em "tabela funcionários" (o slide de exemplo usa `funcionários`), mas o modelo ER e o script usam a tabela `fornecedores` (`id`, `nome`, `cargo`), à qual o `salario` é acrescentado por `ALTER TABLE`. Em `sql/` o nome `fornecedores` foi mantido.
4. **Dados de texto.** O grupo do Monitor ficou escrito `Peiféricos` e o do notebook, `Notebooks` (o enunciado do exercício 8 diz "Notebook"). Ambos foram mantidos como na resolução original.

## Observações sobre os slides

1. **Aspas tipográficas.** Os exemplos dos slides usam aspas curvas (`‘Nova Serrana’`). Copiadas para o pgAdmin, geram `syntax error`; o SQL exige aspas simples retas (`'Nova Serrana'`).
2. **Nomes de tabelas nos exemplos de `LIKE`.** Usam `clients` (em inglês) e, no exemplo de `WHERE`, `funcionários`. Nenhuma das duas existe no banco criado na aula (`clientes` e, no modelo da lista, `fornecedores`). Em `sql/04-exemplos-dos-slides.sql` os exemplos usam os nomes reais.
3. **Os dois exemplos de `INSERT`** usam o mesmo `id` (1). Executados em sequência na mesma tabela, o segundo falha por violar a chave primária (`duplicate key value`). No script, os ids são 1 e 2.

## Como executar

**Requisitos:** PostgreSQL (testado na 16.15) e, opcionalmente, o pgAdmin.

### Pelo pgAdmin

1. Conecte-se ao banco `postgres`, abra a **Query Tool** e execute `sql/00-criar-banco.sql`.
2. Abra a Query Tool do banco `aula_dml` e execute, na ordem, `01-criar-tabelas.sql` e `02-inserir-dados.sql`.
3. Execute as consultas de `03-consultas-exercicios.sql` **uma por vez** (selecione e pressione F5): a Query Tool mostra o resultado do último comando executado.
4. Opcionalmente, execute `04-exemplos-dos-slides.sql` (também comando a comando, para ver cada resultado).

### Pelo `psql`

```bash
cd aula-02-dml/sql

psql -U postgres -f 00-criar-banco.sql
psql -U postgres -d aula_dml -f 01-criar-tabelas.sql
psql -U postgres -d aula_dml -f 02-inserir-dados.sql
psql -U postgres -d aula_dml -f 03-consultas-exercicios.sql
psql -U postgres -d aula_dml -f 04-exemplos-dos-slides.sql
```

Para refazer do zero, apague o banco a partir de outro banco (como o `postgres`): `drop database aula_dml;`.

## Referências

- Slides da Aula 02 — DML (`material/slides-aula-02-dml.pdf`).
- PostgreSQL Documentation — [`INSERT`](https://www.postgresql.org/docs/current/sql-insert.html), [`SELECT`](https://www.postgresql.org/docs/current/sql-select.html) e [busca por padrões (`LIKE`)](https://www.postgresql.org/docs/current/functions-matching.html).
- PostgreSQL Documentation — [Constantes (literais de texto e numéricos)](https://www.postgresql.org/docs/current/sql-syntax-lexical.html#SQL-SYNTAX-CONSTANTS).

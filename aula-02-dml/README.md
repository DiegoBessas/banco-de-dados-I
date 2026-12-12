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
│   └── modelo-er-aula-dml.png               # exercício 1: diagrama ER das três tabelas
├── resolucao/                               # respostas dos exercícios, já corrigidas
│   ├── aula_dml.sql                         # script com as respostas dos exercícios 2 a 13
│   └── exercicios-ddl-e-dml.docx            # documento com enunciados e respostas
├── resolucao-original/                      # arquivos como foram feitos na aula, antes das correções
│   ├── aula_dml.sql
│   └── exercicios-ddl-e-dml.docx
└── sql/                                     # a mesma resolução dividida em scripts executáveis
    ├── 00-criar-banco.sql                   # exercício 2
    ├── 01-criar-tabelas.sql                 # exercício 3
    ├── 02-inserir-dados.sql                 # exercícios 4 a 8
    ├── 03-consultas-exercicios.sql          # exercícios 9 a 13
    └── 04-exemplos-dos-slides.sql           # INSERT, SELECT, WHERE, LIKE e ORDER BY dos slides
```

A pasta `resolucao-original/` guarda, **sem alterações**, os arquivos exatamente como foram feitos na aula, e `resolucao/` guarda a versão **já corrigida**. O que mudou de uma para a outra está em [Correções aplicadas à resolução](#correções-aplicadas-à-resolução); para comparar, basta abrir o mesmo arquivo nas duas pastas.

A pasta `resolucao/` guarda as respostas no formato em que foram feitas na aula (um arquivo `.sql` com os blocos numerados e o documento Word). A pasta `sql/` traz a **mesma resolução** dividida em scripts numerados, mais os exemplos dos slides. As duas versões foram executadas e geram bancos idênticos (estrutura e dados). As correções feitas em relação às respostas originais estão em [Correções aplicadas à resolução](#correções-aplicadas-à-resolução).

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

Diagrama ER com as três tabelas da lista. A tabela dos funcionários mostra a estrutura final, com o `salario` acrescentado no exercício 6:

![Diagrama ER do banco aula_dml](diagrama/modelo-er-aula-dml.png)

### Exercícios 1 a 13

| Nº | Enunciado resumido | Onde está |
|---|---|---|
| 1 | Criar o ER no draw.io | [`diagrama/modelo-er-aula-dml.png`](diagrama/modelo-er-aula-dml.png) |
| 2 | Criar o banco `aula_dml` | [`sql/00-criar-banco.sql`](sql/00-criar-banco.sql) |
| 3 | Criar as tabelas com DDL (`clientes`, `produtos`, `funcionarios`) | [`sql/01-criar-tabelas.sql`](sql/01-criar-tabelas.sql) |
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

create table funcionarios (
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
insert into produtos values (2, 'Monitor', 20,  800.00, 'Periféricos');

-- 6: funcionários (o salário é acrescentado à tabela com ALTER TABLE)
alter table funcionarios add column salario numeric(10,2);
insert into funcionarios values (1, 'Diego',  'Engenheiro', 5000.00);
insert into funcionarios values (2, 'Bessas', 'Estagiário', 1500.00);

-- 7: cliente de São Paulo
insert into clientes values (4, 'Maria Souza', 30, 'Rua 4', 'Bairro D', 'São Paulo', 'SP', '01000-001');

-- 8: novo produto
insert into produtos values (3, 'Notebook Dell', 10, 3500.00, 'Notebook');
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

**10.** `select nome, salario from funcionarios;` — 2 linhas:

| nome | salario |
|---|---|
| Diego | 5000.00 |
| Bessas | 1500.00 |

**11.** `select * from produtos where preco > 1000.00;` — 2 linhas (Xbox, R$ 4.000,00; Notebook Dell, R$ 3.500,00).

**12.** `select * from clientes where cidade = 'São Paulo';` — 1 linha (Maria Souza).

**13.** `select * from produtos where quantidade > 0;` — 3 linhas (Xbox, Monitor e Notebook Dell; todos têm estoque).

## Correções aplicadas à resolução

Ao executar as respostas feitas na aula em um PostgreSQL de verdade, foram encontrados quatro pontos, todos corrigidos em `resolucao/` e em `sql/`:

| # | Como estava | O que acontecia | Como ficou |
|---|---|---|---|
| 1 | CEP sem aspas: `35517-000` e `01000-001` | O PostgreSQL lê como subtração (`35517 - 0` e `1000 - 1`) e grava `35517` nos três primeiros clientes e `999` na Maria Souza | CEP entre aspas simples: gravado como `35517-000` e `01000-001` |
| 2 | Comandos sem ponto e vírgula | Executado de uma vez (por exemplo, com `psql -f`), o arquivo é lido como um único comando e retorna erro de sintaxe; só funcionava comando a comando | Cada comando termina com `;` e o arquivo roda do início ao fim |
| 3 | Tabela dos funcionários chamada `fornecedores` | O enunciado pede a "tabela funcionários" (e o slide de exemplo usa `funcionários`); o nome não correspondia ao conteúdo (nome, cargo e salário de funcionários) | Tabela `funcionarios` (sem acento, pelo padrão de nomes da Aula 01), no SQL, no `.docx` e no diagrama |
| 4 | Textos dos dados: `Peiféricos` e `Notebooks` | Erro de digitação no grupo do Monitor; o enunciado do exercício 8 pede o grupo "Notebook" | `Periféricos` e `Notebook` |

O **diagrama ER** foi redesenhado para refletir a tabela `funcionarios` (incluindo o `salario`) e para que os nomes coincidam com as colunas do SQL (`endereco` e `descricao`, que apareciam como `endereço` e `descricao-`). O `.docx` recebeu o novo diagrama.

## Observações sobre os slides

1. **Aspas tipográficas.** Os exemplos dos slides usam aspas curvas (`‘Nova Serrana’`). Copiadas para o pgAdmin, geram `syntax error`; o SQL exige aspas simples retas (`'Nova Serrana'`).
2. **Nomes de tabelas nos exemplos de `LIKE`.** Usam `clients` (em inglês) e, no exemplo de `WHERE`, `funcionários`. No banco criado na aula as tabelas se chamam `clientes` e `funcionarios` (sem acento, pelo padrão de nomes da Aula 01), então esses exemplos, copiados como estão, retornam `relation does not exist`. Em `sql/04-exemplos-dos-slides.sql` os exemplos usam os nomes reais.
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

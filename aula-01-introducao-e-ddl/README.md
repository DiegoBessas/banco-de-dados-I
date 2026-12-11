# Aula 01 — Introdução a Banco de Dados e DDL

Primeira aula da disciplina de **Banco de Dados I** (Engenharia de Software, FANS). A aula apresenta o que é um banco de dados, o modelo relacional, o SGBD **PostgreSQL** e a primeira parte da linguagem SQL: a **DDL** (*Data Definition Language*), usada para criar, alterar e apagar a estrutura do banco.

## Contexto

| Item | Detalhe |
|---|---|
| Disciplina | Banco de Dados I |
| Instituição | FANS — Faculdade de Nova Serrana |
| Período | 2º período |
| Professor | Saulo Morais |
| SGBD | PostgreSQL (testado na versão 16.15) |
| Ferramenta gráfica | pgAdmin |
| Diagramas | draw.io (ERD) |
| Material de origem | Slides do professor (32 slides) e lista de exercícios de DDL (2 páginas) |

## Conteúdo desta pasta

```
aula-01-introducao-e-ddl/
├── README.md
├── material/
│   ├── slides-aula-01-introducao-e-ddl.pdf     # slides da aula
│   └── lista-exercicios-ddl-postgresql.pdf     # enunciado dos 8 exercícios
└── sql/
    ├── 00-criar-bancos.sql                     # cria os bancos aula01 e aula_ddl
    ├── 01-exemplos-dos-slides.sql              # exemplos de CREATE / ALTER / DROP dos slides
    ├── 02-atividade-pratica-funcionarios.sql   # atividade prática: tabela funcionarios
    └── 03-exercicios-ddl.sql                   # resolução da lista de exercícios (1 a 8)
```

Os arquivos de `sql/` são numerados na ordem em que devem ser executados.

## Conceitos

### O que é um banco de dados

Um **banco de dados** é um conjunto organizado de informações, armazenadas de forma estruturada para facilitar o acesso, a manipulação e a atualização. Os slides usam a analogia de uma **biblioteca**: os dados são como livros, organizados para serem encontrados rapidamente. Pode guardar desde informações simples (uma lista de contatos) até as transações de um banco ou os dados de uma rede social.

Modelos de banco de dados citados na aula:

- **Relacional** (foco da disciplina);
- **NoSQL**;
- **Orientado a objetos**.

### Modelo relacional

O modelo relacional é a forma mais usada de organizar dados. Representa a informação em **tabelas** (também chamadas de *relações*), formadas por **linhas** (tuplas) e **colunas** (atributos). Cada tabela guarda dados de uma entidade, e as tabelas podem se relacionar por meio de **chaves**.

A analogia dos slides é a de um arquivo de escritório:

| Arquivo de escritório | Banco de dados |
|---|---|
| Armário | Banco de dados |
| Gavetas | Tabelas |
| Documentos | Registros |

Vantagens apontadas: **simplicidade** (dados em tabelas), **independência lógica** (mudar a estrutura não afeta o acesso aos dados) e uma **linguagem padrão** de consulta, o SQL.

### Um pouco de história (conforme os slides)

| Ano | Marco |
|---|---|
| 1970 | Edgar Frank Codd, pesquisador da IBM, apresenta o modelo relacional no artigo *"A Relational Model of Data for Large Shared Data Banks"* |
| Anos 1970 | A IBM cria o SQL, inicialmente chamado **SEQUEL**; depois é padronizado pela ANSI e pela ISO |
| 1979 | Oracle |
| 1983 | IBM DB2 |
| 1986 | PostgreSQL — origem no projeto **POSTGRES**, da Universidade da Califórnia em Berkeley, sob o professor Michael Stonebraker |
| 1989 | Microsoft SQL Server |
| 1994 | O POSTGRES ganha suporte a SQL e passa a se chamar **Postgres95** |
| 1995 | MySQL |
| 1996 | O nome muda para **PostgreSQL** ("Postgres" + "SQL") |

### PostgreSQL e pgAdmin

O **PostgreSQL** é um SGBD (Sistema de Gerenciamento de Banco de Dados) relacional e objeto-relacional de código aberto. Suporta SQL padrão e recursos avançados como JSON, índices complexos, funções personalizadas e extensões. Características destacadas: gratuito e *open source*, suporte a dados relacionais e não relacionais (JSON, XML), alta extensibilidade, confiabilidade e segurança.

O **pgAdmin** é a ferramenta gráfica de administração e desenvolvimento para PostgreSQL: cria e edita objetos do banco, executa consultas SQL (*Query Tool*), gerencia usuários e permissões, faz backups e restaurações.

### SQL e seus grupos de comandos

**SQL** (*Structured Query Language*) é a linguagem padrão para gerenciar e manipular bancos relacionais: criar estruturas, inserir, consultar, atualizar e excluir dados e controlar permissões de acesso.

| Grupo | Nome | Para que serve | Nesta aula |
|---|---|---|---|
| **DDL** | *Data Definition Language* | Criar e modificar a **estrutura** (bancos, tabelas, colunas, índices) | ✅ |
| **DML** | *Data Manipulation Language* | Inserir, atualizar, excluir e consultar os **dados** das tabelas | ainda não |

Comandos DDL vistos: `CREATE` (cria), `ALTER` (modifica uma estrutura existente) e `DROP` (remove).

### ERD — Diagrama Entidade-Relacionamento

O **ERD** (*Entity-Relationship Diagram*) representa tabelas, campos e relacionamentos **antes** de implementar o banco. Cada tabela é desenhada com o nome no topo, a chave primária e os campos com seus tipos.

- **PK (*Primary Key*, chave primária):** campo que identifica de forma única cada registro. Não admite duas linhas com o mesmo valor e, em geral, não admite valores nulos.
- **Campos:** atributos da entidade (em `clientes`: nome, endereço, telefone). Cada campo tem um tipo de dado.

A ferramenta indicada para desenhar os diagramas é o **draw.io** (<https://www.drawio.com>).

### Tipos de dados

| Tipo | Descrição | Exemplo de uso |
|---|---|---|
| `integer` | Números inteiros | Chaves primárias |
| `numeric(10,2)` | Números inteiros e decimais (10 dígitos no total, 2 após a vírgula) | Valores, altura |
| `boolean` | `true` (verdadeiro) ou `false` (falso) | Fumante? |
| `varchar(50)` | Texto de tamanho variável (até 50 caracteres) | Nome, endereço |
| `character(9)` | Texto de tamanho fixo | CEP |
| `text` | Texto longo, sem limite definido | Observação |
| `date` | Data no formato AAAA-MM-DD | Nascimento |
| `time` | Hora no formato HH:MM:SS | Hora de chegada |

### Padrões de nomes

- somente letras **minúsculas**;
- **sem acentos**;
- **underline** (`_`) em nomes compostos: `data_nascimento`;
- nomes de tabelas geralmente no **plural**: `clientes`, `vendas`.

### `NOT NULL`

`NULL` significa "sem valor" ou "desconhecido". Ao declarar uma coluna como `NOT NULL`, o banco passa a exigir que **todo registro tenha valor** nesse campo.

### Comandos DDL

Nos slides, cada sintaxe separa a parte **fixa** (palavras do comando) da parte **variável** (nomes escolhidos por quem escreve).

| Operação | Sintaxe | Exemplo |
|---|---|---|
| Criar banco | `create database nome_do_banco` | `create database aula` |
| Apagar banco | `drop database nome_do_banco` | `drop database aula` |
| Criar tabela | `create table nome_da_tabela ( campos )` | `create table clientes ( id integer primary key, nome varchar(100), email varchar(50) )` |
| Criar tabela com `NOT NULL` | igual, com `not null` após o tipo | `create table clientes ( id integer primary key not null, nome varchar not null, email varchar not null )` |
| Adicionar coluna | `alter table tabela add column campo tipo` | `alter table clientes add column telefone varchar` |
| Remover coluna | `alter table tabela drop column campo` | `alter table clientes drop column telefone` |
| Renomear coluna | `alter table tabela rename column nome_atual to novo_nome` | `alter table clientes rename column email to emails` |
| Apagar tabela | `drop table nome_da_tabela` | `drop table clientes` |

Para **modificar o tipo** de uma coluna (necessário no exercício 5) a sintaxe é `alter table tabela alter column campo type novo_tipo`; ela não aparece nos slides.

## Atividades práticas

### 1. Exemplos dos slides — [`sql/01-exemplos-dos-slides.sql`](sql/01-exemplos-dos-slides.sql)

Reúne, em uma sequência que roda do início ao fim, os exemplos de criar tabela (com e sem `NOT NULL`), adicionar, remover e renomear colunas e apagar tabelas. Banco: `aula01`. Ao final, o banco fica sem tabelas.

### 2. Atividade prática: tabela de funcionários — [`sql/02-atividade-pratica-funcionarios.sql`](sql/02-atividade-pratica-funcionarios.sql)

**Enunciado (slides):** criar um modelo no draw.io para uma tabela de funcionários com os campos `id`, `nome` e `salário`; criar no pgAdmin o banco `aula01`; criar a tabela em SQL.

**Modelo (ERD):**

```mermaid
erDiagram
    funcionarios {
        integer id PK "chave primária"
        varchar nome "obrigatório"
        numeric salario "numeric(10,2)"
    }
```

**Implementação:**

```sql
create table funcionarios (
    id integer primary key,
    nome varchar(100) not null,
    salario numeric(10,2)
);
```

Observação: o campo se chama `salario` (sem acento) por causa do padrão de nomes visto na própria aula.

### 3. Lista de exercícios de DDL — [`sql/03-exercicios-ddl.sql`](sql/03-exercicios-ddl.sql)

A lista pede que se crie antes o banco de testes `aula_ddl` e que se conecte a ele (`sql/00-criar-bancos.sql` cria esse banco e o `aula01`). Os oito exercícios formam uma sequência: criar três tabelas, alterá-las de quatro formas diferentes e apagar uma.

| Nº | Enunciado resumido | Comando usado |
|---|---|---|
| 1 | Criar `produtos`: `id` (PK), `nome` (texto, obrigatório), `preco` (decimal, 2 casas), `estoque` (inteiro) | `create table produtos (id integer primary key, nome varchar not null, preco numeric(10,2), estoque integer)` |
| 2 | Criar `clientes`: `id` (PK), `nome` (até 100, obrigatório), `email` (até 150), `data_cadastro` (data) | `create table clientes (id integer primary key, nome varchar(100) not null, email varchar(150), data_cadastro date)` |
| 3 | Criar `pedidos`: `id` (PK), `cliente` (até 100, obrigatório), `data_pedido` (data, obrigatório) | `create table pedidos (id integer primary key, cliente varchar(100) not null, data_pedido date not null)` |
| 4 | Adicionar a `produtos` a coluna `categoria` (até 50) | `alter table produtos add column categoria varchar(50)` |
| 5 | Em `clientes`, `email` passa a aceitar até 200 caracteres | `alter table clientes alter column email type varchar(200)` |
| 6 | Em `produtos`, renomear `preco` para `preco_unitario` | `alter table produtos rename column preco to preco_unitario` |
| 7 | Em `produtos`, remover `categoria` | `alter table produtos drop column categoria` |
| 8 | Excluir a tabela `pedidos` | `drop table pedidos` |

**Resultado esperado** (conferido no PostgreSQL 16.15 pela consulta ao `information_schema` que fecha o script):

| Tabela | Coluna | Tipo | Aceita nulo |
|---|---|---|---|
| `clientes` | `id` | `integer` (PK) | não |
| `clientes` | `nome` | `varchar(100)` | não |
| `clientes` | `email` | `varchar(200)` | sim |
| `clientes` | `data_cadastro` | `date` | sim |
| `produtos` | `id` | `integer` (PK) | não |
| `produtos` | `nome` | `varchar` | não |
| `produtos` | `preco_unitario` | `numeric(10,2)` | sim |
| `produtos` | `estoque` | `integer` | sim |

A tabela `pedidos` não existe mais e `produtos` voltou a ter só as quatro colunas originais (a `categoria` foi criada no exercício 4 e removida no 7).

O script começa com `drop table if exists`, o que permite executá-lo várias vezes (a repetição foi testada). Esse `if exists` não faz parte dos slides.

> A resolução foi escrita para este repositório a partir do enunciado; o material enviado não trazia gabarito.

## Observações sobre o material

Pontos encontrados ao executar os exemplos dos slides, registrados de forma neutra:

1. **Slide "Alterar tabela — adicionar coluna", exemplo 2.** O comando `alter table clientes add column telefone varchar, cidade varchar` retorna `ERROR: syntax error at or near "cidade"` no PostgreSQL, porque cada coluna exige o seu próprio `add column`. A forma aceita é `alter table clientes add column telefone varchar, add column cidade varchar`; ela é a usada em `01-exemplos-dos-slides.sql`.
2. **Slide "Alterar tabela — renomear coluna".** O modelo de sintaxe escreve `rename column nome_atual to novo_novo`. O trecho após `to` é o **novo nome** da coluna (no exemplo, `email to emails`).
3. **Slide "Apagar banco de dados".** O PostgreSQL não permite apagar o banco ao qual a sessão está conectada; o `drop database` deve ser executado a partir de outro banco (por exemplo, `postgres`).
4. **Slide "Criar tabela com NOT NULL".** `primary key` já implica `not null`; escrever os dois é redundante, mas válido.
5. **Exercício 5.** Pede para mudar o tipo de uma coluna, comando que não foi apresentado nos slides (`alter column ... type`).
6. **Exercício 3.** O enunciado guarda o cliente do pedido como texto; a ligação entre `pedidos` e `clientes` por **chave estrangeira** não faz parte desta aula.

## Como executar

**Requisitos:** PostgreSQL (testado na 16.15) e, opcionalmente, o pgAdmin.

### Pelo pgAdmin

1. Conecte-se ao servidor e abra a **Query Tool** no banco `postgres`.
2. Abra `sql/00-criar-bancos.sql` e execute **um comando por vez** (selecione a linha e pressione F5): o PostgreSQL não aceita `CREATE DATABASE` dentro de um bloco com vários comandos.
3. Abra a Query Tool do banco `aula01` e execute `01-exemplos-dos-slides.sql` e `02-atividade-pratica-funcionarios.sql`.
4. Abra a Query Tool do banco `aula_ddl` e execute `03-exercicios-ddl.sql`.

### Pelo `psql`

```bash
cd aula-01-introducao-e-ddl/sql

psql -U postgres -f 00-criar-bancos.sql
psql -U postgres -d aula01   -f 01-exemplos-dos-slides.sql
psql -U postgres -d aula01   -f 02-atividade-pratica-funcionarios.sql
psql -U postgres -d aula_ddl -f 03-exercicios-ddl.sql
```

Para refazer do zero, apague os bancos (a partir de outro banco, como o `postgres`): `drop database aula01;` e `drop database aula_ddl;`.

## Referências

- Slides da Aula 01 — Introdução e DDL (`material/slides-aula-01-introducao-e-ddl.pdf`).
- Lista de Exercícios — DDL (PostgreSQL) (`material/lista-exercicios-ddl-postgresql.pdf`).
- PostgreSQL Documentation — [`CREATE TABLE`](https://www.postgresql.org/docs/current/sql-createtable.html), [`ALTER TABLE`](https://www.postgresql.org/docs/current/sql-altertable.html), [`DROP TABLE`](https://www.postgresql.org/docs/current/sql-droptable.html) e [tipos de dados](https://www.postgresql.org/docs/current/datatype.html).
- CODD, E. F. *A Relational Model of Data for Large Shared Data Banks*. Communications of the ACM, 1970.

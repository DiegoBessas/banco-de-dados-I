# Aula 03 — Chave estrangeira (FK) e INNER JOIN

Terceira aula da disciplina de **Banco de Dados I**. Até aqui cada tabela era criada isoladamente (Aula 01, DDL) e populada e consultada separadamente (Aula 02, DML). Nesta aula as tabelas passam a **se relacionar**: a **chave estrangeira** (*foreign key*, FK) liga uma coluna a uma chave primária de outra tabela e o **`INNER JOIN`** reúne, em uma só consulta, os dados espalhados por elas. A aula apresenta os três tipos de relacionamento (**1:N**, **1:1** e **N:N**), a chave primária composta e os apelidos (*alias*), e fecha com uma lista de 15 exercícios de modelagem e consulta.

## Contexto

| Item | Detalhe |
|---|---|
| Disciplina | Banco de Dados I |
| Instituição | FANS — Faculdade de Nova Serrana |
| Período | 2º período |
| Professor | Saulo Morais |
| SGBD | PostgreSQL (testado na versão 16.15) |
| Ferramentas | pgAdmin e draw.io |
| Material de origem | Slides (29 páginas), 4 exercícios dos slides (modelar no draw.io e criar no banco) e lista de 15 exercícios de relacionamentos |

## Conteúdo desta pasta

```
aula-03-fk-e-inner-join/
├── README.md
├── material/
│   ├── slides-aula-03-foreign-key.pdf          # slides da aula (original, sem alterações)
│   ├── errata-slides.md                        # trechos dos slides que não executam, com a correção
│   └── lista-exercicios-relacionamentos.pdf    # lista de 15 exercícios (1:N, 1:1 e N:N)
├── diagrama/
│   ├── modelo-er-exercicios-fk.png             # diagrama ER dos exercícios dos slides
│   └── modelo-er-exercicios-fk.drawio          # arquivo editável (draw.io)
├── resolucao/                                  # respostas da aula, já corrigidas
│   ├── aula_fk.sql                             # exemplos dos slides e exercícios 1 a 4
│   ├── exercicios-fk-e-inner-join.docx         # documento com os exercícios dos slides
│   └── exercicios_banco_de_dados_join.sql      # lista de 15 exercícios, em um único banco
├── resolucao-original/                         # arquivos como foram feitos na aula, antes das correções
│   ├── aula_fk.sql
│   ├── exercicios_banco_de_dados_join.sql
│   └── exercicios-fk-e-inner-join.docx
└── sql/                                        # a mesma resolução em scripts por parte
    ├── 00-criar-bancos.sql                     # cria os bancos da aula
    ├── 01-exemplos-dos-slides.sql              # 1:N, 1:1, N:N, chave composta, alias e cascata
    ├── 02-exercicios-fk.sql                    # exercícios dos slides (departamentos e produtos)
    ├── 03-lista-1-n.sql                        # lista, Parte 1: 1:N (5 exercícios)
    ├── 04-lista-1-1.sql                        # lista, Parte 2: 1:1 (5 exercícios)
    └── 05-lista-n-n.sql                        # lista, Parte 3: N:N (5 exercícios)
```

A pasta `resolucao-original/` guarda, **sem alterações**, os arquivos exatamente como foram feitos na aula, e `resolucao/` guarda a versão **já corrigida**. O que mudou de uma para a outra está em [Correções aplicadas à resolução](#correções-aplicadas-à-resolução); para comparar, basta abrir o mesmo arquivo nas duas pastas.

A pasta `resolucao/` guarda as respostas no formato em que foram feitas na aula (um `.sql` com os exemplos e exercícios dos slides, outro com a lista de 15 exercícios e o documento Word), já corrigidas. A pasta `sql/` traz a **mesma resolução** dividida em scripts numerados, mais os exemplos dos slides. Todos rodam do começo ao fim e podem ser repetidos; as duas versões foram executadas e geram os mesmos dados. O que foi corrigido em relação às respostas originais está em [Correções aplicadas à resolução](#correções-aplicadas-à-resolução), e o que há de errado nos slides, em [`material/errata-slides.md`](material/errata-slides.md).

## Conceitos

### Chave estrangeira (FK)

Uma **chave estrangeira** é uma restrição de integridade que liga uma coluna de uma tabela à **chave primária** de outra. O banco passa a recusar valores que não existam na tabela de origem, o que garante a **integridade referencial**.

```sql
create table clientes (
    id integer primary key,
    nome varchar(100) not null
);

create table pedidos (
    id integer primary key,
    data date not null,
    cliente_id integer not null references clientes(id)   -- chave estrangeira
);
```

Com a FK, um pedido só pode apontar para um cliente que existe. Inserir o pedido do cliente 3, que não está cadastrado, é recusado:

```
ERROR:  insert or update on table "pedidos" violates foreign key constraint "pedidos_cliente_id_fkey"
DETAIL:  Key (cliente_id)=(3) is not present in table "clientes".
```

Benefícios apresentados nos slides: sem registros "órfãos", exclusões protegidas, ações em cascata, consistência e documentação do modelo (as ligações entre as tabelas ficam explícitas).

### Tipos de relacionamento

| Tipo | Significado | Como se implementa | Exemplo da aula |
|---|---|---|---|
| **1:N** (um para muitos) | Um registro de A se liga a vários de B; cada registro de B pertence a um só de A | FK na tabela do lado "N" | cliente → pedidos; departamento → funcionários |
| **1:1** (um para um) | Cada registro de A se liga a, no máximo, um de B e vice-versa | FK com **`UNIQUE`** | cliente → documentos; pessoa → passaporte |
| **N:N** (muitos para muitos) | Vários de A se ligam a vários de B | **Tabela de junção** com duas FKs | alunos ↔ disciplinas (tabela `matriculas`) |

A diferença entre 1:N e 1:1 é uma única palavra: o `unique` na coluna da FK. Sem ele, o mesmo cliente pode aparecer em vários pedidos; com ele, o banco recusa a segunda linha para o mesmo cliente:

```
ERROR:  duplicate key value violates unique constraint "documentos_cliente_id_key"
DETAIL:  Key (cliente_id)=(1) already exists.
```

### Muitos para muitos e chave primária composta

Um aluno cursa várias disciplinas e uma disciplina tem vários alunos. Não existe FK que resolva isso entre as duas tabelas, então cria-se uma terceira, a **tabela de junção** (`matriculas`), que guarda uma FK para cada lado:

```sql
create table matriculas (
    data date,
    alunos_id integer not null references alunos(id),
    disciplinas_id integer not null references disciplinas(id),
    primary key (alunos_id, disciplinas_id)    -- chave primária composta
);
```

Na primeira versão dos slides a tabela tem um `id` próprio, e nada impede **matricular o mesmo aluno duas vezes na mesma disciplina**. Na **chave primária composta**, o par `(alunos_id, disciplinas_id)` é que identifica a linha, então a repetição é recusada:

```
ERROR:  duplicate key value violates unique constraint "matriculas_pkey"
DETAIL:  Key (alunos_id, disciplinas_id)=(1, 1) already exists.
```

### `INNER JOIN`

O `JOIN` combina registros de duas ou mais tabelas a partir de uma condição de relacionamento, normalmente "FK = PK". O **`INNER JOIN`** devolve apenas os registros que têm correspondência em **ambas** as tabelas.

```sql
select pedidos.id, pedidos.data, clientes.nome
from pedidos
inner join clientes on clientes.id = pedidos.cliente_id;
```

- A **ordem dos dois lados do `ON`** não importa: `clientes.id = pedidos.cliente_id` e `pedidos.cliente_id = clientes.id` dão o mesmo resultado.
- Quem não tem correspondência não aparece: no exemplo, a cliente Marcela não tem pedidos e, por isso, fica fora do resultado.
- Vários `INNER JOIN` podem ser encadeados, como no N:N (`matriculas` → `alunos` e `matriculas` → `disciplinas`).

### Alias (apelidos)

O *alias* dá um nome curto e temporário a tabelas e colunas dentro da consulta. O `as` é opcional:

```sql
select a.nome, d.nome, m.data
from matriculas as m
inner join alunos as a on m.alunos_id = a.id
inner join disciplinas d on m.disciplinas_id = d.id;
```

### Ações em cascata

Por padrão, o banco **impede** excluir um cliente que ainda tem pedidos. Os slides citam as alternativas `CASCADE`, `SET NULL` e `RESTRICT`. O script `01-exemplos-dos-slides.sql` demonstra, como complemento, o `ON DELETE CASCADE` e o `ON UPDATE CASCADE`: ao mudar o id do cliente 1 para 10, os pedidos acompanham; ao excluir o cliente 10, os pedidos dele são excluídos junto. Resultado final de `pedidos_cascade` (sobra só o pedido da Marcela):

| id | data | cliente_id |
|---|---|---|
| 3 | 2025-08-03 | 2 |

## Atividades práticas

Os resultados abaixo foram gerados executando os scripts da pasta `sql/` em um PostgreSQL 16.15.

### Exemplos dos slides (`sql/01-exemplos-dos-slides.sql`, banco `aula_fk`)

**1:N — pedidos com o nome do cliente** (a Marcela, sem pedidos, não aparece):

| id | data | nome |
|---|---|---|
| 1 | 2025-08-01 | Saulo |
| 2 | 2025-08-02 | Saulo |

**1:1 — documentos de cada cliente:**

| nome | rg | cpf |
|---|---|---|
| Saulo | MG12345678 | 044.557.989-99 |
| Marcela | MG44345677 | 988.578.545-01 |

**N:N — alunos, disciplinas e datas de matrícula** (com a chave primária composta e o alias):

| aluno | disciplina | data |
|---|---|---|
| Marcela | Banco de Dados I | 2025-08-01 |
| Marcela | IHC | 2025-08-01 |
| Saulo | Banco de Dados I | 2025-08-01 |

### Exercícios dos slides (`sql/02-exercicios-fk.sql`, banco `aula_fk`)

Os quatro exercícios pedem para modelar no draw.io (o resultado está em [`diagrama/`](diagrama/)), criar as tabelas e consultá-las.

**Exercícios 1 e 2 — departamentos e funcionários (1:N).** Cada funcionário pertence a um único departamento; a consulta exibe o nome do funcionário e o do departamento:

| nome | departamento |
|---|---|
| Diego | Financeiro |
| Saulo | Fiscal |

**Exercícios 3 e 4 — categorias e produtos (1:N).** Cada produto está ligado a uma única categoria; a consulta lista os produtos com a categoria, do mais caro para o mais barato. O script acrescenta os produtos `playstation` e `mesa` aos dois originais (`xbox` e `sofa`) para que cada categoria tenha mais de um produto, o que mostra o 1:N em ação:

| nome | descricao | preco |
|---|---|---|
| xbox | consoles | 4000.00 |
| playstation | consoles | 3500.00 |
| sofa | moveis | 1000.00 |
| mesa | moveis | 800.00 |

### Lista de exercícios de relacionamentos

A lista tem 15 exercícios, cinco por tipo de relacionamento. Nos scripts de `sql/`, cada parte roda em um banco próprio; no arquivo de `resolucao/`, as três partes ficam no banco `aula_join`, cada uma em um *schema* (`parte_1_1n`, `parte_2_11` e `parte_3_nn`). Nos dois casos, os nomes de tabela repetidos entre as partes (como `pedidos` e `professores`) não colidem.

#### Parte 1 — 1:N (`sql/03-lista-1-n.sql`, banco `aula_join_1n`)

**1. Clientes e pedidos** — cada cliente tem vários pedidos; mostrar o cliente e seus pedidos.

| cliente | pedido | data |
|---|---|---|
| Diego | 1 | 2025-08-01 |
| Diego | 2 | 2025-08-02 |
| Saulo | 3 | 2025-08-02 |
| Saulo | 4 | 2025-08-02 |


**2. Autores e livros** — cada livro tem um só autor; listar os livros com o autor.

| livro | autor |
|---|---|
| Dom Casmurro | Machado de Assis |
| Memórias Póstumas de Brás Cubas | Machado de Assis |
| Nas Montanhas da Loucura | H. P. Lovecraft |
| O Chamado de Cthulhu | H. P. Lovecraft |
| Duna | Frank Herbert |
| O Messias de Duna | Frank Herbert |


**3. Professores e disciplinas** — cada professor leciona várias disciplinas.

| professor | disciplina |
|---|---|
| Saulo | Banco de Dados I |
| Saulo | Banco de Dados II |
| Rafael | Gestão de Conteúdos na Web |
| Rafael | Sistemas Operacionais |
| Bruno | AEDS I |
| Bruno | AEDS II |


**4. Departamentos e funcionários** — listar os funcionários com o nome do departamento.

| funcionario | departamento |
|---|---|
| Diego | Financeiro |
| Magno | Financeiro |
| Cilézia | Fiscal |
| Denner | Fiscal |
| Clayton | Vendas |
| Nirlanda | Vendas |


**5. Blogs e postagens** — mostrar o blog e os títulos das postagens.

| blog | postagem |
|---|---|
| Esportes | Verstappen vence GP da Itália |
| Esportes | Cruzeiro elimina Atlético-MG |
| Ciências | Medicamento para tetraplégicos é criado |
| Ciências | Cientistas descobrem novo planeta habitável |
| Tecnologia | Linguagem de programação ganha nova versão |
| Tecnologia | Como escolher um notebook para estudar |


#### Parte 2 — 1:1 (`sql/04-lista-1-1.sql`, banco `aula_join_11`)

Em todas as tabelas dependentes, a FK é `unique`.

**1. Pessoa e passaporte** — cada pessoa tem um único passaporte.

| nome | passaporte |
|---|---|
| Diego | DI251003 |
| Saulo | SA123456 |


**2. Usuário e perfil** — cada usuário tem um só perfil.

| usuario | perfil |
|---|---|
| Diego | Perfil 01 |
| Saulo | Perfil 02 |


**3. Empresa e endereço da sede** — cada empresa tem uma única sede.

| empresa | endereco |
|---|---|
| Microsoft | Rua XSX |
| Sony | Rua PS5 |


**4. Aluno e boletim** — cada aluno tem um boletim.

| aluno | media |
|---|---|
| Diego | 25.00 |
| Silva | 24.50 |


**5. Funcionário e carteira de trabalho** — cada funcionário tem uma carteira.

| funcionario | carteira |
|---|---|
| Diego | 12345678910 |
| Saulo | 10987654321 |


#### Parte 3 — N:N (`sql/05-lista-n-n.sql`, banco `aula_join_nn`)

Cada exercício tem uma tabela de junção com duas FKs e chave primária composta, que impede o mesmo par de aparecer duas vezes.

**1. Alunos e disciplinas** — tabela de junção `matriculas`.

| aluno | disciplina | data |
|---|---|---|
| Diego | Banco de Dados | 2025-08-01 |
| Diego | Sistemas Operacionais | 2025-08-01 |
| Silva | Banco de Dados | 2025-08-01 |
| Silva | Sistemas Operacionais | 2025-08-01 |


**2. Médicos e pacientes** — tabela de junção `consultas`.

| medico | paciente | data |
|---|---|---|
| Rafael | Diego | 2025-08-01 |
| Rafael | Saulo | 2025-08-01 |
| Renata | Diego | 2025-08-01 |
| Renata | Saulo | 2025-08-01 |


**3. Filmes e atores** — tabela de junção `elenco`.

| filme | ator |
|---|---|
| O Império Contra Ataca | Harrison Ford |
| O Império Contra Ataca | Mark Hamill |
| Uma Nova Esperança | Harrison Ford |
| Uma Nova Esperança | Mark Hamill |


**4. Produtos e pedidos** — tabela de junção `itens_pedido`, com a quantidade de cada item.

| numero_pedido | produto | quantidade |
|---|---|---|
| 1 | Mouse | 1 |
| 1 | Teclado | 2 |
| 2 | Monitor | 2 |
| 2 | Teclado | 1 |


**5. Professores e projetos de pesquisa** — tabela de junção `participacoes`.

| professor | projeto |
|---|---|
| Professor A | Projeto Alpha |
| Professor A | Projeto Beta |
| Professor B | Projeto Alpha |
| Professor C | Projeto Beta |
| Professor C | Projeto Gamma |


## Correções aplicadas à resolução

Ao executar os arquivos originais comando a comando no PostgreSQL 16, os pontos abaixo apareceram. Todos foram corrigidos em `resolucao/` e em `sql/`.

| # | Onde | Problema | Correção |
|---|---|---|---|
| 1 | Todos os arquivos | Os comandos não terminavam com `;`. Em um `.sql` com vários comandos executado de uma só vez, o PostgreSQL precisa do ponto e vírgula para separá-los | `;` ao fim de cada comando |
| 2 | Exemplos da aula | Os dois comandos que mostram erros (pedido do cliente 3 e segundo documento do cliente 1) interrompiam o restante do script | Mantidos, **comentados**, com a mensagem de erro esperada |
| 3 | Exercício 3 dos slides (categorias e produtos) | `categoria_id` foi criada com `unique`, o que tornava a relação **1:1**: a segunda linha com a mesma categoria era recusada (`produtos_categoria_id_key`). O enunciado ("cada produto está ligado a uma única categoria") descreve um **1:N**, como no exercício 1 | `unique` retirado; os produtos `playstation` e `mesa` foram acrescentados para mostrar duas linhas por categoria. No diagrama, a ponta de `produtos` passou do 1:1 (`‖`) para o 1:N (pé de galinha) |
| 4 | Exercício 1 dos slides | A tabela se chamava `departamento` (singular), mas o enunciado e o diagrama usam `departamentos` | `departamentos`, também no `.docx` |
| 5 | Lista, Parte 2, exercício 4 (aluno e boletim) | A FK `boletins.alunos_id` foi declarada como `references empresas (id)` em vez de `alunos (id)`. A consulta funcionava porque `empresas` tinha, por coincidência, os ids 1 e 2; ao cadastrar o aluno 3 e o boletim dele, o banco recusava (`Key (alunos_id)=(3) is not present in table "empresas"`) | `references alunos (id)` |
| 6 | Lista, Parte 3, exercícios 4 e 5 | Os `INSERT` não informavam o `id`, mas a coluna é `integer primary key` (sem geração automática), então o banco recusava (`null value in column "id"`). Para gerar ids automaticamente, bastaria declarar a coluna como `serial` ou `generated always as identity` | `id` informado em cada `INSERT` |
| 7 | Lista, Partes 1 e 3 | Tabelas com o mesmo nome em partes diferentes (`pedidos`, `professores`) impediam rodar o arquivo inteiro em um só banco (`relation "pedidos" already exists`). Por isso as tabelas do exercício 1 da Parte 3 tinham sido chamadas `alun0s` e `disciplin4s` (com zero e quatro no lugar das letras) | Cada parte em seu próprio *schema* (um banco só) ou em seu próprio banco (`sql/`); as tabelas voltaram a se chamar `alunos` e `disciplinas`, como no enunciado e nos slides |
| 8 | Lista, nomes de tabelas | Divergências em relação ao enunciado: `passaporte`, `endereco_sede`, `func`, `carteira_trabalho` e `posts` | `passaportes`, `enderecos_sede`, `funcionarios`, `carteiras_trabalho` e `postagens`; as colunas de FK acompanharam (`funcionarios_id`). A coluna `alunos.nomes` virou `nome` e `atores.atores` virou `ator` |
| 9 | Lista, Parte 3, exercício 3 (filmes e atores) | `elenco` tinha `id` próprio, o que permitia ligar o mesmo ator duas vezes ao mesmo filme, e uma coluna `num_atores` que não faz parte do enunciado e repetia o mesmo valor em todas as linhas do filme | Chave primária composta `(filmes_id, atores_id)` e coluna `num_atores` removida |
| 10 | Lista, Parte 1 | Nos dados de exemplo, `Frank Hebert` e `H.P Lovecraft` | `Frank Herbert` e `H. P. Lovecraft` |
| 11 | Lista, Parte 1, exercício 5 (blogs) | O blog "Política" tinha manchetes reais e controversas sobre pessoas públicas, o que não combina com um repositório público de estudos | Blog "Tecnologia", com as postagens `Linguagem de programação ganha nova versão` e `Como escolher um notebook para estudar` |

## Slides: onde o código não executa

Os slides do professor foram mantidos como estão; os trechos que não executam no PostgreSQL (falta de `values`, aspas curvas, `nomefrom`, `clientes_id` no lugar de `alunos_id` e a observação sobre índices em FKs) estão na [errata](material/errata-slides.md), com a correção de cada um. Um ponto merece destaque: o slide 14 diz que "alguns SGBDs usam índices automáticos em FKs", e o **PostgreSQL não faz isso**. A consulta a `pg_indexes` mostra apenas o índice da chave primária de `pedidos`; quem cria índice para a coluna da FK é o `unique` (como no 1:1) ou um `create index` explícito.

Nos scripts de `sql/` os trechos dos slides já aparecem corrigidos. Em `01-exemplos-dos-slides.sql` há também um documento válido para a Marcela, para que o resultado do 1:1 mostre os dois clientes.

## Como executar

### pgAdmin

1. Conecte-se ao servidor e abra a **Query Tool** no banco `postgres`.
2. Execute **um comando por vez** de `00-criar-bancos.sql` (selecione a linha e pressione F5). O `CREATE DATABASE` não pode ser enviado junto com outros comandos.
3. Abra a Query Tool no banco indicado no cabeçalho de cada script (`aula_fk` para os scripts `01` e `02` e para `resolucao/aula_fk.sql`, `aula_join_1n` para o `03`, `aula_join_11` para o `04`, `aula_join_nn` para o `05` e `aula_join` para `resolucao/exercicios_banco_de_dados_join.sql`), cole o conteúdo do script e execute tudo (F5). O pgAdmin mostra no painel de resultados apenas a **última** consulta; para ver as outras, selecione cada `select` e execute-o sozinho.

### psql

```bash
psql -U postgres -f sql/00-criar-bancos.sql
psql -U postgres -d aula_fk       -f sql/01-exemplos-dos-slides.sql
psql -U postgres -d aula_fk       -f sql/02-exercicios-fk.sql
psql -U postgres -d aula_join_1n  -f sql/03-lista-1-n.sql
psql -U postgres -d aula_join_11  -f sql/04-lista-1-1.sql
psql -U postgres -d aula_join_nn  -f sql/05-lista-n-n.sql

# ou, como foram feitos na aula:
psql -U postgres -d aula_fk       -f resolucao/aula_fk.sql
psql -U postgres -d aula_join     -f resolucao/exercicios_banco_de_dados_join.sql
```

Os scripts de `sql/` e de `resolucao/` começam com `drop table if exists` (ou `drop schema`), então podem ser executados de novo sem erro. Os comandos que os slides marcam como erro (violação de FK, de `unique` e de chave composta) estão **comentados** nos scripts, porque um erro interrompe tudo o que foi enviado junto; para vê-los, copie o comando e execute-o sozinho.

## Referências

- Material da aula: slides e lista de exercícios do professor Saulo Morais (pasta [`material/`](material/)).
- PostgreSQL Documentation — [Constraints (chaves primárias, estrangeiras e `UNIQUE`)](https://www.postgresql.org/docs/16/ddl-constraints.html).
- PostgreSQL Documentation — [Joins entre tabelas](https://www.postgresql.org/docs/16/tutorial-join.html).
- PostgreSQL Documentation — [`CREATE TABLE`](https://www.postgresql.org/docs/16/sql-createtable.html) (cláusulas `REFERENCES`, `ON DELETE` e `ON UPDATE`).

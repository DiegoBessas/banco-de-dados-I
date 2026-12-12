# Aula 05 — Funções agregadas, GROUP BY e HAVING

Quinta aula da disciplina de **Banco de Dados I**. Até aqui os comandos devolviam linhas da tabela, uma a uma. Nesta aula as consultas passam a **resumir** os dados: contar, somar, tirar a média e achar o menor e o maior valor (**funções agregadas**), por tabela inteira ou **por grupo** (`GROUP BY`), e filtrar os grupos depois de calculados (`HAVING`). A aula começa pelo tipo `SERIAL`, que gera o `id` automaticamente, e fecha com um projeto de **sistema de vendas online** e uma lista de 10 exercícios.

## Contexto

| Item | Detalhe |
|---|---|
| Disciplina | Banco de Dados I |
| Instituição | FANS — Faculdade de Nova Serrana |
| Período | 2º período |
| Professor | Saulo Morais |
| SGBD | PostgreSQL (testado na versão 16.15) |
| Ferramentas | pgAdmin e draw.io |
| Material de origem | Slides (18 páginas), atividade prática (sistema de vendas online), lista de 10 exercícios com a tabela `vendas` (documento Word) e as resoluções em SQL |

## Conteúdo desta pasta

```
aula-05-funcoes-agregadas/
├── README.md
├── material/
│   ├── slides-aula-05-funcoes-agregadas.pdf    # slides da aula (original, sem alterações)
│   ├── errata-slides.md                        # exemplos dos slides que não executam, com a correção
│   └── exercicios-funcoes-agregadas.docx       # enunciado, dados e consultas dos 10 exercícios
├── diagrama/
│   ├── modelo-er-vendas-online.drawio          # diagrama ER da atividade (arquivo editável, como entregue)
│   └── modelo-er-vendas-online.png             # imagem gerada a partir do .drawio
├── resolucao-original/                         # arquivos exatamente como foram feitos na aula
│   ├── sistema_vendas_online.sql               # atividade: tabelas, dados e consultas
│   └── exercicios_funcoes_agregadas.sql        # lista de 10 exercícios
└── sql/                                        # a mesma resolução em scripts executáveis
    ├── 00-criar-bancos.sql                     # cria os 3 bancos da aula
    ├── 01-exemplos-dos-slides.sql              # SERIAL, COUNT, SUM, AVG, MIN, MAX, GROUP BY e HAVING
    ├── 02-vendas-online-tabelas.sql            # atividade, entrega 2: criação das tabelas
    ├── 03-vendas-online-dados.sql              # atividade, entrega 3: dados
    ├── 04-vendas-online-consultas.sql          # atividade, entrega 4: as 6 consultas
    └── 05-exercicios-funcoes-agregadas.sql     # lista de 10 exercícios
```

A pasta `resolucao-original/` guarda os arquivos **sem nenhuma alteração** (apenas com nomes sem acentos e em minúsculas). A pasta `sql/` traz a **mesma resolução** em scripts numerados que rodam do começo ao fim e podem ser repetidos; as poucas diferenças estão em [Observações sobre a resolução](#observações-sobre-a-resolução). O `01-exemplos-dos-slides.sql` é complementar: executa os exemplos dos slides, que citam tabelas sem mostrar os dados. O `docx` é o enunciado dos 10 exercícios, com os dados de exemplo e a consulta de cada um.

## Conceitos

### Tipo `SERIAL`

`SERIAL` não é um tipo "de verdade", e sim um atalho: ao declarar `id SERIAL PRIMARY KEY`, o PostgreSQL cria uma coluna **inteira**, uma **sequência** (um contador interno) e configura a coluna para receber o próximo valor da sequência sempre que um registro é inserido sem `id`.

```sql
create table alunos (
    id serial primary key,
    nome varchar(100) not null,
    email varchar(100),
    curso varchar(50) not null
);

insert into alunos (nome, email, curso) values ('Maria', 'maria@email.com', 'Engenharia de Software');   -- id 1, gerado
insert into alunos (nome, email, curso) values ('João',  'joao@email.com',  'Engenharia de Software');   -- id 2, gerado
```

**Cuidado:** se o `INSERT` informar o `id` à mão (como nos dados da atividade), a sequência **não é atualizada** e continua em 1. O próximo `INSERT` sem `id` tentaria usar o valor 1 e falharia com `duplicate key value violates unique constraint`. Para corrigir, ajusta-se a sequência ao maior id existente com `setval` (ver `sql/03-vendas-online-dados.sql`).

### Funções agregadas

Uma função agregada faz um cálculo sobre um **conjunto de linhas** e devolve **um único valor**.

| Função | O que faz | Observação |
|---|---|---|
| `COUNT(*)` | Conta todas as linhas | Conta linhas com `NULL` também |
| `COUNT(coluna)` | Conta as linhas em que a coluna **não** é `NULL` | Na tabela de alunos, `COUNT(email)` ignora quem não tem e-mail |
| `SUM(coluna)` | Soma os valores | Só para colunas numéricas |
| `AVG(coluna)` | Média aritmética | Ignora `NULL`; o resultado vem com muitas casas decimais (use `ROUND(..., 2)`) |
| `MIN(coluna)` | Menor valor | |
| `MAX(coluna)` | Maior valor | |

Sem `GROUP BY`, a função agregada calcula sobre a tabela inteira (ou sobre as linhas que passaram pelo `WHERE`).

### `GROUP BY`

Agrupa as linhas que têm o mesmo valor em uma ou mais colunas, e a função agregada é calculada **em cada grupo**:

```sql
select curso, count(*) quantidade from alunos group by curso;
```

Regra: toda coluna do `SELECT` que **não** é função agregada precisa estar no `GROUP BY`. Senão o banco recusa: `column "vendas.valor" must appear in the GROUP BY clause or be used in an aggregate function`.

### `HAVING` × `WHERE`

| | `WHERE` | `HAVING` |
|---|---|---|
| Quando atua | **Antes** de agrupar, linha a linha | **Depois** de agrupar, sobre o resultado da função agregada |
| Pode usar `SUM`, `COUNT`...? | Não (`aggregate functions are not allowed in WHERE`) | Sim |
| Exemplo | `where data >= '2025-01-01'` | `having sum(valor) > 1000` |

Os dois podem aparecer na mesma consulta: o `WHERE` descarta linhas, o `GROUP BY` forma os grupos e o `HAVING` descarta grupos.

## Atividades práticas

Os resultados abaixo foram gerados executando os scripts da pasta `sql/` em um PostgreSQL 16.15.

### Exemplos dos slides (`sql/01-exemplos-dos-slides.sql`, banco `aula_agregadas`)

**Funções agregadas** — tabelas `alunos` (5 alunos, 2 de Engenharia de Software, 1 sem e-mail) e `funcionarios` (5 funcionários, 2 DBAs):

| Função | Escopo | Resultado |
|---|---|---|
| `COUNT(*)` | todas as linhas de `alunos` | 5 |
| `COUNT(email)` | alunos com e-mail preenchido | 4 |
| `COUNT(*)` | `curso = 'Engenharia de Software'` | 2 |
| `SUM(salario)` | todos os funcionários | 22500.00 |
| `SUM(salario)` | `setor = 'DBA'` | 11500.00 |
| `AVG(salario)` | todos os funcionários | 4500.0000000000000000 |
| `AVG(salario)` | `setor = 'DBA'` | 5750.0000000000000000 |
| `MIN(salario)` | todos os funcionários | 3000.00 |
| `MIN(salario)` | `cidade = 'Nova Serrana'` | 3800.00 |
| `MAX(salario)` | todos os funcionários | 6500.00 |
| `MAX(salario)` | `cidade = 'Belo Horizonte'` | 6500.00 |

**`GROUP BY`** — quantidade de alunos por curso:

| curso | quantidade |
|---|---|
| Contabilidade | 2 |
| Engenharia de Software | 2 |
| Sistemas de Informação | 1 |

Uma função agregada por grupo, para cada setor de `funcionarios`:

| setor | funcionarios | folha | media |
|---|---|---|---|
| DBA | 2 | 11500.00 | 5750.00 |
| Desenvolvimento | 1 | 4200.00 | 4200.00 |
| Financeiro | 1 | 3800.00 | 3800.00 |
| Suporte | 1 | 3000.00 | 3000.00 |

**`GROUP BY` com `WHERE`** — total de vendas por vendedor em janeiro de 2025 (a venda de fevereiro do Louro José fica de fora):

| vendedor | valor |
|---|---|
| Louro José | 900.00 |
| Maria José | 2000.00 |
| Sílvio Santos | 1100.00 |

**`HAVING`** — vendedores com mais de R$ 1.000,00 em vendas (agora sem filtro de data; o Louro José, com R$ 950,00, não aparece):

| vendedor | valor |
|---|---|
| Maria José | 2000.00 |
| Sílvio Santos | 1100.00 |

### Atividade prática: sistema de vendas online

O projeto pede quatro entregas: o diagrama ER, o script de criação das tabelas, o script com os dados e o script com as consultas. Elas correspondem a `diagrama/` e aos scripts `02`, `03` e `04`.

**1. Diagrama ER** (imagem gerada a partir do `.drawio` entregue):

![Diagrama ER do sistema de vendas online](diagrama/modelo-er-vendas-online.png)

**2. Tabelas** (`sql/02-vendas-online-tabelas.sql`, banco `vendas_online`): `clientes`, `categorias`, `produtos`, `pedidos` e `itens_pedido`, todas com `id serial primary key`. `produtos` referencia `categorias`, `pedidos` referencia `clientes` e `itens_pedido` referencia `pedidos` e `produtos` (relações 1:N, como na Aula 03).

**3. Dados** (`sql/03-vendas-online-dados.sql`): 5 clientes, 5 categorias de calçados, 10 produtos, 6 pedidos e 11 itens de pedido.

**4. Consultas** (`sql/04-vendas-online-consultas.sql`). Quando a consulta não tem `ORDER BY`, a ordem das linhas não é garantida pelo banco e pode aparecer diferente da mostrada aqui.

**Consulta 1 — Quantos pedidos cada cliente já fez?** (`LEFT JOIN` + `COUNT(p.id)`: o `LEFT JOIN` mantém no resultado até um cliente sem pedidos, com contagem 0; aqui todos têm pelo menos um)

| clientes | total_pedidos |
|---|---|
| Felipe Lima | 2 |
| Ana Souza | 1 |
| Maria Oliveira | 1 |
| João Silva | 1 |
| Carlos Pereira | 1 |

**Consulta 2 — Qual o valor total gasto por cada cliente?** (`SUM(pedidos.valor_total)`)

| cliente | total_gasto |
|---|---|
| Felipe Lima | 2200.00 |
| João Silva | 2200.00 |
| Maria Oliveira | 1600.00 |
| Ana Souza | 1300.00 |
| Carlos Pereira | 800.00 |

**Consulta 3 — Qual o produto mais vendido em quantidade?** (`SUM(itens_pedido.quantidade)`, `ORDER BY ... DESC` e `LIMIT 1`). Dois produtos empatam com 2 unidades; o desempate por nome faz a resposta ser sempre a mesma:

| produto | total_vendido |
|---|---|
| Chinelos Havaianas | 2 |

Alternativa que mostra todos os empatados na primeira posição (`FETCH FIRST 1 ROWS WITH TIES`):

| produto | total_vendido |
|---|---|
| Chinelos Havaianas | 2 |
| Sandália Anabela | 2 |

**Consulta 4 — Qual a média de valor dos pedidos por cliente?** (`ROUND(AVG(...), 2)`)

| cliente | media_pedidos |
|---|---|
| João Silva | 2200.00 |
| Maria Oliveira | 1600.00 |
| Ana Souza | 1300.00 |
| Felipe Lima | 1100.00 |
| Carlos Pereira | 800.00 |

**Consulta 5 — Total de vendas por categoria de produto** (soma de `itens_pedido.valor_total`, ligando categorias, produtos e itens)

| categoria | total_vendas |
|---|---|
| Botas | 1750.00 |
| Tênis Esportivos | 1600.00 |
| Sapatos Sociais | 750.00 |
| Chinelos e Sandálias | 300.00 |
| Calçados Casuais | 220.00 |

**Consulta 6 — Quais clientes já gastaram mais de R$ 1000?** (`HAVING`; consulta acrescentada, ver observações)

| cliente | total_gasto |
|---|---|
| Felipe Lima | 2200.00 |
| João Silva | 2200.00 |
| Maria Oliveira | 1600.00 |
| Ana Souza | 1300.00 |

O Carlos Pereira, com R$ 800,00, fica de fora do `HAVING`.

### Lista de exercícios com a tabela `vendas` (`sql/05-exercicios-funcoes-agregadas.sql`, banco `aula_vendas`)

O documento `material/exercicios-funcoes-agregadas.docx` traz uma tabela `vendas` (id, produto, categoria, vendedor, quantidade, preço unitário e data da venda) com 10 registros de janeiro e fevereiro de 2025 e dez exercícios. Cada exercício sugere, entre parênteses, o gráfico que se pode montar com o resultado. Quando a consulta não tem `ORDER BY`, as linhas abaixo estão em ordem alfabética para facilitar a leitura.

**Exercício 01** — Calcule o total de vendas (quantidade × preço_unitario) realizadas no mês de janeiro, por categoria.

| categoria | total_vendas |
|---|---|
| Eletrodomésticos | 16800.00 |
| Eletrônicos | 35500.00 |

**Exercício 02** — Descubra a média de preço dos produtos vendidos, por categoria.

| categoria | media_preco |
|---|---|
| Eletrodomésticos | 2000.0000000000000000 |
| Eletrônicos | 2650.0000000000000000 |
| Móveis | 600.0000000000000000 |

**Exercício 03** — Conte quantas vendas cada vendedor realizou.

| vendedor | total_vendas |
|---|---|
| Ana | 2 |
| Carlos | 2 |
| João | 2 |
| Maria | 2 |
| Pedro | 2 |

**Exercício 04** — Mostre a maior quantidade vendida em uma única venda.

| produto | quantidade |
|---|---|
| Cadeira | 12 |

**Exercício 05** — Liste o total de vendas por categoria.

| categoria | total_vendas |
|---|---|
| Eletrodomésticos | 25600.00 |
| Eletrônicos | 53300.00 |
| Móveis | 7200.00 |

**Exercício 06** — Calcule a receita total de cada produto, mês a mês.

| produto | mes | receita_total |
|---|---|---|
| Cadeira | 2 | 3600.00 |
| Fogão | 1 | 8400.00 |
| Fogão | 2 | 6000.00 |
| Geladeira | 1 | 8400.00 |
| Geladeira | 2 | 2800.00 |
| Mesa | 2 | 3600.00 |
| Notebook | 1 | 17500.00 |
| Notebook | 2 | 7000.00 |
| Smartphone | 1 | 18000.00 |
| Smartphone | 2 | 10800.00 |

**Exercício 07** — Menor e maior preço unitário vendido, por categoria.

| categoria | menor_preco | maior_preco |
|---|---|---|
| Móveis | 300.00 | 900.00 |
| Eletrônicos | 1800.00 | 3500.00 |
| Eletrodomésticos | 1200.00 | 2800.00 |

**Exercício 08** — Mostre a soma das quantidades vendidas por vendedor.

| vendedor | total_quantidade |
|---|---|
| Ana | 22 |
| Carlos | 7 |
| João | 9 |
| Maria | 8 |
| Pedro | 9 |

**Exercício 09** — Calcule a média de faturamento por venda, para cada produto.

| produto | media_faturamento |
|---|---|
| Cadeira | 3600.0000000000000000 |
| Fogão | 7200.0000000000000000 |
| Geladeira | 5600.0000000000000000 |
| Mesa | 3600.0000000000000000 |
| Notebook | 12250.0000000000000000 |
| Smartphone | 14400.0000000000000000 |

**Exercício 10** — Exiba o total de vendas por mês.

| mes | total_vendas |
|---|---|
| 1 | 52300.00 |
| 2 | 33800.00 |

## Observações sobre a resolução

Os arquivos de `resolucao-original/` foram preservados como estavam. Ao executá-los no PostgreSQL 16, os pontos abaixo apareceram; a coluna da direita diz o que os scripts de `sql/` fazem a respeito.

| # | Onde | O que foi encontrado | Nos scripts de `sql/` |
|---|---|---|---|
| 1 | `sistema_vendas_online.sql`, dados | No `INSERT` de `pedidos` e no de `itens_pedido`, a primeira linha (pedido 6 e item 11) não termina com vírgula: `syntax error at or near "("`. Os dois comandos são recusados inteiros, e as tabelas `pedidos` e `itens_pedido` ficam **vazias** (as consultas 2 a 5 voltam sem linhas e a 1 mostra todos os clientes com 0 pedidos) | Vírgula acrescentada |
| 2 | Todo o arquivo | Os comandos não terminam com `;` | `;` ao fim de cada comando |
| 3 | `sistema_vendas_online.sql`, dados | Os ids foram informados à mão em tabelas `serial`, então as sequências ficam em 1: um `INSERT` sem `id` falharia com `duplicate key value violates unique constraint "clientes_pkey"` | `setval` ao final do script de dados |
| 4 | Dados de `pedidos` e `itens_pedido` | O `valor_total` de cada pedido **não confere com a soma dos seus itens**: pedido 1: R$ 2.200,00 × R$ 1.100,00; pedido 2: R$ 1.600,00 × R$ 1.250,00; pedido 3: R$ 800,00 × R$ 830,00; pedido 4: R$ 1.300,00 × R$ 1.070,00; pedido 5: R$ 1.100,00 × R$ 370,00. As consultas 2, 4 e 6 usam `pedidos.valor_total` (soma de todos os pedidos: R$ 8.100,00); a consulta 5 usa `itens_pedido.valor_total` (soma de todos os itens: R$ 4.620,00). Por isso o total gasto pelos clientes e o total por categoria não fecham entre si | Dados mantidos como estavam; consulta de conferência acrescentada ao final do `04` (resultado mostrado abaixo) |
| 5 | Dados de `pedidos` e `itens_pedido` | A atividade pede 5 pedidos com pelo menos 2 itens cada. Há 6 pedidos: o pedido 6 (cliente 5, R$ 1.100,00) não tem nenhum item, e o pedido 5 tem 3 itens | Mantidos como estavam |
| 6 | Consulta 3 | Dois produtos empatam com 2 unidades vendidas (Chinelos Havaianas e Sandália Anabela). Com `LIMIT 1` e sem critério de desempate, o banco devolve qualquer um dos dois | Desempate por nome no `ORDER BY`; alternativa com `WITH TIES` |
| 7 | Consultas | A consulta 6 (clientes que gastaram mais de R$ 1.000, com `HAVING`) pedida pela atividade não está no arquivo | Consulta 6 escrita no mesmo critério das consultas 2 e 4 |
| 8 | Diagrama ER × tabelas | Ver a tabela abaixo | Diagrama mantido como entregue |
| 9 | Lista de exercícios, exercício 7 | O enunciado pede "o menor preço unitário vendido", mas a consulta devolve o menor **e o maior** preço de cada categoria (o que combina com o gráfico sugerido, "min vs max por depto") | Mantido como estava |
| 10 | Lista de exercícios | As 10 consultas rodam sem erro e são as mesmas do documento do professor | Sem alteração; só o enunciado foi acrescentado, em comentário |

**Conferência do item 4** — `valor_total` do pedido × soma dos itens:

| pedido | valor_total | soma_dos_itens |
|---|---|---|
| 1 | 2200.00 | 1100.00 |
| 2 | 1600.00 | 1250.00 |
| 3 | 800.00 | 830.00 |
| 4 | 1300.00 | 1070.00 |
| 5 | 1100.00 | 370.00 |
| 6 | 1100.00 | 0 |

**Diagrama ER × tabelas criadas** (o diagrama em `diagrama/` foi mantido como entregue):

| Elemento | No diagrama | Nas tabelas |
|---|---|---|
| Tabela de clientes | `cliente` (singular) | `clientes` |
| Tabela de categorias | `categoria_produtos` | `categorias` |
| FK de `produtos` para categoria | `categoria_id` | `categorias_id` |
| Coluna extra | `pedidos` tem `nome varchar` | `pedidos` não tem essa coluna (nem a atividade a pede) |
| Nome de coluna | `valor total` (com espaço) | `valor_total` |
| Tipo | `preco numeic (10, 2)` (digitação) | `numeric (10,2)` |
| Cardinalidade | `categoria_produtos` → `produtos`, `produtos` → `itens_pedido` e `pedidos` → `itens_pedido` aparecem com o símbolo de "muitos" **nas duas pontas** (N:N) | As três são relações 1:N: uma categoria tem vários produtos, e um produto (ou pedido) aparece em vários itens. Só `cliente` → `pedidos` está desenhada como 1:N |

## Observações sobre os slides

Os slides foram mantidos como estão. Os pontos que impedem a execução do código copiado literalmente (colunas que não existem no `INSERT` do `SERIAL`, `COUNT()` sem argumento, aspas curvas, texto do exemplo de `COUNT` que fala em disciplina enquanto o comando filtra por curso) estão na [errata](material/errata-slides.md), com a correção de cada um. Nos scripts de `sql/` eles já aparecem corrigidos.

## Como executar

### pgAdmin

1. Conecte-se ao servidor e abra a **Query Tool** no banco `postgres`.
2. Execute **um comando por vez** de `00-criar-bancos.sql` (selecione a linha e pressione F5). O `CREATE DATABASE` não pode ser enviado junto com outros comandos.
3. Abra a Query Tool no banco indicado no cabeçalho de cada script (`aula_agregadas` para o `01`, `vendas_online` para o `02`, `03` e `04`, `aula_vendas` para o `05`), cole o conteúdo e execute tudo (F5). O pgAdmin mostra no painel de resultados apenas a **última** consulta; para ver as outras, selecione cada `select` e execute-o sozinho.

### psql

```bash
psql -U postgres -f sql/00-criar-bancos.sql
psql -U postgres -d aula_agregadas -f sql/01-exemplos-dos-slides.sql
psql -U postgres -d vendas_online  -f sql/02-vendas-online-tabelas.sql
psql -U postgres -d vendas_online  -f sql/03-vendas-online-dados.sql
psql -U postgres -d vendas_online  -f sql/04-vendas-online-consultas.sql
psql -U postgres -d aula_vendas    -f sql/05-exercicios-funcoes-agregadas.sql
```

Os scripts `01`, `02` e `05` começam com `drop table if exists`, e o `03` com `truncate ... restart identity`, então podem ser executados de novo sem erro. Os comandos que os scripts mostram como erro (função agregada no `WHERE` e coluna fora do `GROUP BY`) estão **comentados**, porque um erro interrompe tudo o que foi enviado junto; para vê-los, copie o comando e execute-o sozinho.

## Referências

- Material da aula: slides e lista de exercícios do professor Saulo Morais (pasta [`material/`](material/)).
- PostgreSQL Documentation — [Funções agregadas](https://www.postgresql.org/docs/16/functions-aggregate.html).
- PostgreSQL Documentation — [Tutorial: agregação, `GROUP BY` e `HAVING`](https://www.postgresql.org/docs/16/tutorial-agg.html).
- PostgreSQL Documentation — [Tipos seriais (`SERIAL`)](https://www.postgresql.org/docs/16/datatype-numeric.html#DATATYPE-SERIAL) e [funções de sequência (`setval`)](https://www.postgresql.org/docs/16/functions-sequence.html).

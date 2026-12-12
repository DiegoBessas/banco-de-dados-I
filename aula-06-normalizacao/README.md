# Aula 06 — Normalização (1FN, 2FN e 3FN)

Sexta aula da disciplina de **Banco de Dados I**. Depois de aprender a criar tabelas, relacioná-las e consultá-las, a pergunta agora é: **como organizar os dados em tabelas para que o banco não repita informação nem se contradiga?** A resposta é a **normalização**: um conjunto de regras (as formas normais) que levam uma tabela "tudo em um lugar só" a várias tabelas pequenas, ligadas por chaves estrangeiras. A aula percorre as três formas mais usadas (**1FN, 2FN e 3FN**), com quatro exemplos e três exercícios. Esta pasta também traz as respostas dos exercícios 6, 7 e 9 da prova da 2ª etapa.

## Contexto

| Item | Detalhe |
|---|---|
| Disciplina | Banco de Dados I |
| Instituição | FANS — Faculdade de Nova Serrana |
| Período | 2º período |
| Professor | Saulo Morais |
| SGBD | PostgreSQL (testado na versão 16.15) |
| Material de origem | Slides (18 páginas, com 4 exemplos e 3 exercícios) e o arquivo de respostas da prova da 2ª etapa (exercícios 6, 7 e 9) |

## Conteúdo desta pasta

```
aula-06-normalizacao/
├── README.md
├── material/
│   ├── slides-aula-06-normalizacao.pdf     # slides da aula (original, sem alterações)
│   └── errata-slides.md                    # erros de digitação e pontos de modelagem dos slides
├── resolucao/
│   └── prova_etapa02.sql                   # respostas da prova da 2ª etapa, com as correções listadas abaixo
├── resolucao-original/                     # arquivos como foram feitos na aula, antes das correções
└── sql/
    ├── 00-criar-bancos.sql                 # cria os 2 bancos da aula
    ├── 01-exemplos-dos-slides.sql          # os 4 exemplos dos slides: tabela "antes" e tabelas "depois"
    ├── 02-exercicios-dos-slides.sql        # resolução de referência dos 3 exercícios dos slides
    └── 03-prova-etapa-02.sql               # a prova, em script executável
```

A pasta `resolucao-original/` guarda, **sem alterações**, os arquivos exatamente como foram feitos na aula, e `resolucao/` guarda a versão **já corrigida**. O que mudou de uma para a outra está em [Correções aplicadas à prova](#correções-aplicadas-à-prova); para comparar, basta abrir o mesmo arquivo nas duas pastas.

Os slides desta aula não trazem código: as tabelas são imagens e a "resposta" de cada exemplo é um desenho de como as tabelas ficam. Por isso `01-exemplos-dos-slides.sql` transforma cada exemplo em tabelas reais, com os mesmos dados dos slides. **`02-exercicios-dos-slides.sql` é uma resolução de referência escrita para este repositório**, porque os slides só trazem os enunciados dos exercícios. A pasta `resolucao/` tem o arquivo da prova **já corrigido** (as correções estão em [Correções aplicadas à prova](#correções-aplicadas-à-prova)), e `03-prova-etapa-02.sql` é o mesmo conteúdo com `drop table if exists` no início de cada exercício, para poder executar de novo.

## Conceitos

### Por que normalizar?

Uma tabela que mistura vários assuntos (por exemplo, pedido, cliente e produto na mesma linha) sofre de **redundância** (o mesmo dado repetido em várias linhas) e, por causa dela, de três **anomalias**:

| Anomalia | O que acontece | Exemplo |
|---|---|---|
| **De atualização** | Mudar um dado exige mudar várias linhas; se uma for esquecida, o banco fica contraditório | O preço do Mouse aparece em cada item vendido; atualizar só uma linha deixa dois preços para o mesmo produto |
| **De inserção** | Não dá para cadastrar um dado sem cadastrar outro junto, ou o mesmo dado pode ser cadastrado de formas diferentes | Cadastrar o CEP `01000-000` com a cidade "São Paulo" em uma linha e "Sao Paulo" em outra |
| **De exclusão** | Apagar uma linha leva embora informação de outro assunto | Apagar o único pedido de um produto apaga também o nome e o preço desse produto |

Os exemplos 3 e 4 abaixo mostram as duas primeiras acontecendo de verdade no PostgreSQL.

### As três formas normais

Cada forma normal inclui a anterior: para estar na 2FN, a tabela precisa estar na 1FN, e assim por diante.

| Forma | Regra | O que viola a regra | Como se corrige |
|---|---|---|---|
| **1FN** | Todos os valores são **atômicos** (indivisíveis) e não há listas ou grupos repetidos em uma coluna | Uma coluna com vários valores, como `'Engenharia, Matemática'` | A lista vira linhas de outra tabela: relacionamento **N:N** (tabela de junção) ou **1:N** (Aula 03) |
| **2FN** | Está na 1FN e todo atributo que não é chave depende da chave primária **inteira**, e não de parte dela | **Dependência parcial**: só acontece com chave primária **composta** | Os atributos que dependem de parte da chave vão para uma tabela própria |
| **3FN** | Está na 2FN e nenhum atributo não-chave depende de **outro** atributo não-chave | **Dependência transitiva**: chave → A → B (B depende de A, e A depende da chave) | O par A → B vai para uma tabela própria; a tabela original guarda só uma chave estrangeira para A |

Resumo do slide: 1FN → dados atômicos; 2FN → sem dependências parciais; 3FN → sem dependências transitivas.

**Como testar uma tabela:** (1) existe alguma coluna com lista de valores? Se sim, não está na 1FN. (2) A chave primária é composta? Se for, algum atributo depende só de uma parte dela? Se sim, não está na 2FN. (3) Algum atributo não-chave determina outro atributo não-chave? Se sim, não está na 3FN. Uma tabela com chave primária **simples** e valores atômicos já está na 2FN automaticamente.

**Ligação com as aulas anteriores:** as tabelas que a normalização produz são as mesmas estruturas da Aula 03 (chave estrangeira, relacionamentos 1:N e N:N com tabela de junção e chave primária composta) e as consultas que as juntam de volta usam `JOIN`. Normalizar é, na prática, decidir **quais tabelas existem e como se ligam**.

**Uma observação sobre redundância desejada:** na Aula 05, a tabela `itens_pedido` guarda `valor_unitario`, mesmo havendo `preco` em `produtos`. Isso não é uma falha de normalização: o preço do produto muda com o tempo, e `itens_pedido.valor_unitario` registra o preço **no momento da venda**, que é um fato histórico daquele item.

## Exemplos dos slides (`sql/01-exemplos-dos-slides.sql`, banco `aula_normalizacao`)

Cada exemplo fica em um schema (`ex1_1fn_nn`, `ex2_1fn_1n`, `ex3_2fn` e `ex4_3fn`), porque os nomes das tabelas se repetem. A tabela "antes" tem o sufixo `_nao_normalizada`.

### Exemplo 1 (slides 5 e 6) — 1FN com lista de valores: N:N

**Antes** — a coluna `curso` guarda uma lista:

| aluno_id | nome | curso |
|---|---|---|
| 1 | João | Engenharia, Matemática |
| 2 | Maria | Administração |
| 3 | Pedro | Direito, Economia, Contabilidade |

**Problema:** o valor não é atômico, então a busca exata não funciona. Procurar quem faz Matemática com `=`:

```sql
select * from alunos_nao_normalizada where curso = 'Matemática';
```

| (nenhuma linha) |
|---|

só `LIKE '%Matemática%'` encontra o João (e também acharia um curso chamado "Matemática Aplicada"):

| aluno_id | nome | curso |
|---|---|---|
| 1 | João | Engenharia, Matemática |

**Depois** — três tabelas, com relacionamento N:N (um aluno faz vários cursos, e um curso tem vários alunos):

```mermaid
erDiagram
    alunos ||--o{ alunos_cursos : "faz"
    cursos ||--o{ alunos_cursos : "tem"
    alunos {
        integer aluno_id PK
        varchar nome
    }
    cursos {
        integer curso_id PK
        varchar nome_curso
    }
    alunos_cursos {
        integer aluno_id PK, FK
        integer curso_id PK, FK
    }
```

| alunos | | cursos | | alunos_cursos | |
|---|---|---|---|---|---|
| **aluno_id** | nome | **curso_id** | nome_curso | **aluno_id** | **curso_id** |
| 1 | João | 101 | Engenharia | 1 | 101 |
| 2 | Maria | 102 | Matemática | 1 | 102 |
| 3 | Pedro | 103 | Administração | 2 | 103 |
| | | 104 | Direito | 3 | 104 |
| | | 105 | Economia | 3 | 105 |
| | | 106 | Contabilidade | 3 | 106 |

Agora a busca é exata (`where c.nome_curso = 'Matemática'`, com `JOIN` nas três tabelas):

| nome |
|---|
| João |

E o `JOIN` com `string_agg` remonta a tabela original a partir das três tabelas, sem perder nada:

| aluno_id | nome | curso |
|---|---|---|
| 1 | João | Engenharia, Matemática |
| 2 | Maria | Administração |
| 3 | Pedro | Direito, Economia, Contabilidade |

### Exemplo 2 (slides 7 e 8) — 1FN com telefones: 1:N

**Antes** — a coluna `telefones` guarda dois números para o João:

| pedido_id | cliente | telefones |
|---|---|---|
| 1 | João | 1111-1111, 2222-2222 |
| 2 | Maria | 3333-3333 |

**Depois, como no slide 8:** `pedidos(pedido_id, cliente)` e `telefones(cliente, telefone)`, com relacionamento 1:N (um cliente tem vários telefones). O slide liga as duas tabelas pelo **nome** do cliente. Isso funciona para o exemplo, mas o nome não identifica ninguém e não permite chave estrangeira (ver a [errata](material/errata-slides.md)). A **versão recomendada** dá um `id` ao cliente:

```mermaid
erDiagram
    clientes ||--o{ telefones : "tem"
    clientes ||--o{ pedidos : "faz"
    clientes {
        serial cliente_id PK
        varchar nome
    }
    telefones {
        serial telefone_id PK
        integer cliente_id FK
        varchar telefone
    }
    pedidos {
        serial pedido_id PK
        integer cliente_id FK
    }
```

O `JOIN` remonta a tabela original (o `left join` mantém clientes sem telefone):

| pedido_id | cliente | telefones |
|---|---|---|
| 1 | João | 1111-1111, 2222-2222 |
| 2 | Maria | 3333-3333 |

### Exemplo 3 (slides 10 e 11) — 2FN: dependência parcial

**Antes** — a chave primária é composta, `(pedido_id, produto_id)`, e há atributos que dependem só de uma parte dela:

| pedido_id | produto_id | cliente | nome_produto | preco |
|---|---|---|---|---|
| 1 | 101 | João | Mouse | 50 |
| 1 | 102 | João | Teclado | 100 |
| 2 | 103 | Maria | Monitor | 500 |

| Atributo | Depende de | Situação |
|---|---|---|
| `cliente` | só de `pedido_id` | dependência **parcial** |
| `nome_produto` | só de `produto_id` | dependência **parcial** |
| `preco` | só de `produto_id` | dependência **parcial** |

**A anomalia de atualização, na prática:** o Mouse foi vendido também no pedido 3, e o preço dele muda para 60. Se o `UPDATE` alcançar só a linha do pedido 1 (`where pedido_id = 1 and produto_id = 101`), o mesmo produto fica com dois preços:

| produto_id | nome_produto | preco |
|---|---|---|
| 101 | Mouse | 60.00 |
| 101 | Mouse | 50.00 |

**Depois** — três tabelas; `itens_pedido` mantém a chave composta e ganha duas chaves estrangeiras:

```mermaid
erDiagram
    pedidos ||--o{ itens_pedido : "contém"
    produtos ||--o{ itens_pedido : "aparece em"
    pedidos {
        integer pedido_id PK
        varchar cliente
    }
    produtos {
        integer produto_id PK
        varchar nome_produto
        numeric preco
    }
    itens_pedido {
        integer pedido_id PK, FK
        integer produto_id PK, FK
    }
```

Agora o preço do Mouse existe em uma linha só: `update produtos set preco = 60 where produto_id = 101` vale para todos os pedidos. O `JOIN` mostra o resultado:

| pedido_id | produto_id | cliente | nome_produto | preco |
|---|---|---|---|---|
| 1 | 101 | João | Mouse | 60.00 |
| 1 | 102 | João | Teclado | 100.00 |
| 2 | 103 | Maria | Monitor | 500.00 |
| 3 | 101 | Maria | Mouse | 60.00 |

### Exemplo 4 (slides 13 e 14) — 3FN: dependência transitiva

**Antes** — a tabela está na 2FN (a chave `cliente_id` é simples), mas `cidade` depende de `cep`, e `cep` depende do cliente:

| cliente_id | nome_cliente | cidade | cep |
|---|---|---|---|
| 1 | João | São Paulo | 01000-000 |
| 2 | Maria | Rio de Janeiro | 20000-000 |

A dependência é transitiva: `cliente_id` → `cep` → `cidade`. **A anomalia de inserção, na prática:** cadastrando o Pedro com o mesmo CEP do João e a cidade escrita "Sao Paulo", o banco aceita, e o mesmo CEP passa a ter duas cidades:

| cep | cidade | clientes |
|---|---|---|
| 01000-000 | Sao Paulo | 1 |
| 01000-000 | São Paulo | 1 |
| 20000-000 | Rio de Janeiro | 1 |

**Depois** — a cidade passa para uma tabela de CEPs:

```mermaid
erDiagram
    ceps ||--o{ clientes : "localiza"
    ceps {
        varchar cep PK
        varchar cidade
    }
    clientes {
        integer cliente_id PK
        varchar nome_cliente
        varchar cep FK
    }
```

Agora cada CEP tem uma cidade só, e tentar cadastrar o mesmo CEP de novo é recusado pela chave primária (`duplicate key value violates unique constraint "ceps_pkey"`). O `JOIN` junta de novo:

| cliente_id | nome_cliente | cidade | cep |
|---|---|---|---|
| 1 | João | São Paulo | 01000-000 |
| 2 | Maria | Rio de Janeiro | 20000-000 |
| 3 | Pedro | São Paulo | 01000-000 |

## Exercícios dos slides (`sql/02-exercicios-dos-slides.sql`)

Os slides trazem só os enunciados. A resolução abaixo é de referência (escrita para este repositório) e cada exercício fica em um schema (`exercicio_1`, `exercicio_2` e `exercicio_3`). Em todos, o último comando do script remonta a tabela original com `JOIN`, para confirmar que nada se perdeu.

### Exercício 1 (slide 16)

| matricula | aluno | disciplinas |
|---|---|---|
| 1 | João | Matemática, História |
| 2 | Maria | Física |

- **Em qual forma normal está?** Em nenhuma: a coluna `disciplinas` guarda uma lista, então nem a 1FN é atendida.
- **Como ficaria em 1FN?** A lista vira linhas de uma tabela de junção (N:N), como no exemplo 1: `alunos(matricula, aluno)`, `disciplinas(disciplina_id, nome_disciplina)` e `alunos_disciplinas(matricula, disciplina_id)`, com chave primária composta.

Remontando a tabela original:

| matricula | aluno | disciplinas |
|---|---|---|
| 1 | João | Matemática, História |
| 2 | Maria | Física |

### Exercício 2 (slide 17)

| (pedido_id, produto_id) | cliente | produto | preco | endereco_cliente |
|---|---|---|---|---|
| 1, 101 | João | Mouse | 50 | Rua A, 123 |
| 1, 102 | João | Teclado | 100 | Rua A, 123 |
| 2, 103 | Maria | Monitor | 500 | Rua B, 456 |

- **Em qual forma normal está?** Na **1FN**: todos os valores são atômicos. **Não está na 2FN**, porque a chave é composta e há dependências parciais: `cliente` e `endereco_cliente` dependem só de `pedido_id`; `produto` e `preco` dependem só de `produto_id`.
- **Até a 3FN:** depois de separar pedido e produto, ainda sobra uma dependência transitiva: `endereco_cliente` depende de `cliente`, que é um atributo não-chave. O cliente vira uma tabela própria. O resultado são quatro tabelas:

```mermaid
erDiagram
    clientes ||--o{ pedidos : "faz"
    pedidos ||--o{ itens_pedido : "contém"
    produtos ||--o{ itens_pedido : "aparece em"
    clientes {
        serial cliente_id PK
        varchar nome
        varchar endereco
    }
    pedidos {
        integer pedido_id PK
        integer cliente_id FK
    }
    produtos {
        integer produto_id PK
        varchar nome
        numeric preco
    }
    itens_pedido {
        integer pedido_id PK, FK
        integer produto_id PK, FK
    }
```

Remontando a tabela original:

| pedido_id | produto_id | cliente | produto | preco | endereco_cliente |
|---|---|---|---|---|---|
| 1 | 101 | João | Mouse | 50.00 | Rua A, 123 |
| 1 | 102 | João | Teclado | 100.00 | Rua A, 123 |
| 2 | 103 | Maria | Monitor | 500.00 | Rua B, 456 |

### Exercício 3 (slide 18)

| fornecedor_id | nome_fornecedor | produto | categoria |
|---|---|---|---|
| 1 | TecnoShop | Notebook | Eletrônicos |
| 2 | Casa Útil | Sofá | Móveis |
| 3 | TecnoShop | Smartphone | Eletrônicos |
| 4 | EstiloLar | Mesa | Móveis |

- **Em qual forma normal está?** Na **2FN**. A chave `fornecedor_id` é simples, então não há como existir dependência parcial.
- **Existe dependência transitiva?** Sim: `fornecedor_id` → `produto` → `categoria`. A categoria é uma característica do produto (Notebook é Eletrônicos para qualquer fornecedor), e não do fornecedor.
- **Em 3FN:** a categoria e o produto ganham tabelas próprias, e a tabela de fornecedores passa a guardar uma chave estrangeira para o produto:

```mermaid
erDiagram
    categorias ||--o{ produtos : "classifica"
    produtos ||--o{ fornecedores : "é fornecido por"
    categorias {
        serial categoria_id PK
        varchar nome
    }
    produtos {
        serial produto_id PK
        varchar nome
        integer categoria_id FK
    }
    fornecedores {
        integer fornecedor_id PK
        varchar nome_fornecedor
        integer produto_id FK
    }
```

Remontando a tabela original:

| fornecedor_id | nome_fornecedor | produto | categoria |
|---|---|---|---|
| 1 | TecnoShop | Notebook | Eletrônicos |
| 2 | Casa Útil | Sofá | Móveis |
| 3 | TecnoShop | Smartphone | Eletrônicos |
| 4 | EstiloLar | Mesa | Móveis |

**Variante (schema `exercicio_3_variante`):** na tabela do slide, "TecnoShop" aparece com os ids 1 e 3, ou seja, `fornecedor_id` identifica a linha (fornecedor + produto) e não o fornecedor (ver a [errata](material/errata-slides.md)). Se cada fornecedor deve existir uma vez só e pode vender vários produtos, o modelo mais fiel usa uma tabela de junção `fornecimentos(fornecedor_id, produto_id)`, relacionamento N:N como na Aula 03:

| nome_fornecedor | produto | categoria |
|---|---|---|
| Casa Útil | Sofá | Móveis |
| EstiloLar | Mesa | Móveis |
| TecnoShop | Notebook | Eletrônicos |
| TecnoShop | Smartphone | Eletrônicos |

## Prova da 2ª etapa — exercícios 6, 7 e 9 (`sql/03-prova-etapa-02.sql`, banco `prova_etapa02`)

O arquivo de respostas não traz os enunciados; as descrições abaixo vêm do que cada consulta faz.

### Exercício 6 — livros e autores (relacionamento 1:N e `JOIN`)

Tabelas `autor` (5 autores) e `livro` (6 livros, com `autor_id` referenciando `autor`).

**a)** `INNER JOIN` filtrando `a.id = 1`: os livros do Machado de Assis.

| titulo_livro | nome_autor |
|---|---|
| Dom Casmurro | Machado de Assis |
| Memórias Póstumas de Brás Cubas | Machado de Assis |

**b)** `INNER JOIN`: todos os livros com o nome do autor.

| titulo | nome |
|---|---|
| Dom Casmurro | Machado de Assis |
| Memórias Póstumas de Brás Cubas | Machado de Assis |
| A Hora da Estrela | Clarice Lispector |
| Capitães da Areia | Jorge Amado |
| Vidas Secas | Graciliano Ramos |
| Romanceiro da Inconfidência | Cecília Meireles |

### Exercício 7 — produtos e categorias (funções agregadas)

Tabelas `categoria` (5 categorias) e `produto` (10 produtos, 2 por categoria, com `categoria_id` referenciando `categoria`). Como as consultas não têm `ORDER BY`, as linhas abaixo estão em ordem alfabética (o banco não garante a ordem).

**a)** Quantidade de produtos por categoria (`count(p.id)` com `LEFT JOIN`: uma categoria sem produtos apareceria com 0):

| nome_categoria | qtd |
|---|---|
| Alimentos | 2 |
| Eletrônicos | 2 |
| Livros | 2 |
| Móveis | 2 |
| Roupas | 2 |

**b)** Preço médio por categoria (`avg`, arredondado com `round(..., 2)`):

| nome_categoria | preco_medio |
|---|---|
| Alimentos | 16.20 |
| Eletrônicos | 3500.00 |
| Livros | 64.90 |
| Móveis | 1375.00 |
| Roupas | 89.95 |

**c)** Soma dos preços por categoria (`sum`):

| nome_categoria | preco_total |
|---|---|
| Alimentos | 32.40 |
| Eletrônicos | 7000.00 |
| Livros | 129.80 |
| Móveis | 2750.00 |
| Roupas | 179.90 |

### Exercício 9 — reajuste de salários (`UPDATE`)

Tabela `funcionarios` com 10 funcionários. Os dois `UPDATE` aumentam o salário em 10% (`salario * 1.10`). No arquivo, cada um roda dentro de `begin ... rollback`, para mostrar o efeito de cada um sozinho (ver as correções abaixo).

**a)** Funcionários do departamento 3 (`where departamento_id = 3`): João Oliveira e Beatriz Santos.

| id | nome | salario | departamento_id |
|---|---|---|---|
| 1 | Ana Souza | 3500.00 | 1 |
| 2 | Carlos Pereira | 4200.50 | 2 |
| 3 | Mariana Lima | 5100.00 | 1 |
| 4 | João Oliveira | 3080.83 | 3 |
| 5 | Fernanda Costa | 6000.00 | 2 |
| 6 | Ricardo Mendes | 7500.00 | 4 |
| 7 | Beatriz Santos | 3520.00 | 3 |
| 8 | Paulo Henrique | 4500.00 | 1 |
| 9 | Juliana Alves | 3900.00 | 2 |
| 10 | Mateus Ferreira | 5200.00 | 4 |

**b)** Funcionários com salário abaixo de 5000 (`where salario < 5000.00`): seis funcionários.

| id | nome | salario | departamento_id |
|---|---|---|---|
| 1 | Ana Souza | 3850.00 | 1 |
| 2 | Carlos Pereira | 4620.55 | 2 |
| 3 | Mariana Lima | 5100.00 | 1 |
| 4 | João Oliveira | 3080.83 | 3 |
| 5 | Fernanda Costa | 6000.00 | 2 |
| 6 | Ricardo Mendes | 7500.00 | 4 |
| 7 | Beatriz Santos | 3520.00 | 3 |
| 8 | Paulo Henrique | 4950.00 | 1 |
| 9 | Juliana Alves | 4290.00 | 2 |
| 10 | Mateus Ferreira | 5200.00 | 4 |

## Correções aplicadas à prova

Ao executar o arquivo original da prova no PostgreSQL 16, apareceram os pontos abaixo. Os que a tabela marca como corrigidos foram aplicados em `resolucao/prova_etapa02.sql` (e em `sql/03-prova-etapa-02.sql`).

| # | Onde | Problema encontrado | Correção |
|---|---|---|---|
| 1 | Todo o arquivo | Os comandos não terminavam com `;` e os rótulos `a)`, `b)` e `c)` ficavam na frente de comandos, mas não são SQL. Executado inteiro (`psql -f`, ou o script inteiro no pgAdmin), o arquivo falhava logo no segundo `create table`: `syntax error at or near "create"`. Só funcionava selecionando um comando de cada vez e sem os rótulos | `;` ao fim de cada comando e rótulos como comentário (`-- a)`) |
| 2 | Exercício 6 a) | O `where a.id = 1` filtra uma coluna da tabela do `LEFT JOIN`. Com isso, as linhas sem autor (que o `LEFT JOIN` mantém, com `NULL`) são descartadas, e a consulta passa a se comportar como um `INNER JOIN`. O resultado estava certo, porque todo livro tem autor, mas o comando dizia uma coisa e fazia outra | `LEFT JOIN` trocado por `INNER JOIN`, como na letra b. O resultado é o mesmo |
| 3 | Exercício 7, tabela `produto` | `categoria_id` era `integer` sem `references categoria (id)`, e `produto` era criada antes de `categoria`. Sem a chave estrangeira, o banco aceitava um produto de categoria inexistente (testado: `categoria_id = 99` foi inserido) | `categoria` passa a ser criada primeiro e `produto.categoria_id` ganha a chave estrangeira. Agora `categoria_id = 99` é recusado: `violates foreign key constraint "produto_categoria_id_fkey"` |
| 4 | Exercício 7 b) | A média saía com 16 casas decimais (por exemplo, `16.2000000000000000`) | `round(avg(p.preco), 2)` |
| 5 | Exercício 9 | Se o `UPDATE` **a)** e o **b)** fossem executados um depois do outro na mesma tabela, os funcionários do departamento 3 recebiam os dois reajustes (depois do primeiro, o salário deles continua abaixo de 5000): João Oliveira ia de 2800,75 para 3388,91 e Beatriz Santos de 3200,00 para 3872,00 (21% de aumento, em vez de 10%) | Cada `UPDATE` roda em `begin ... rollback`, então o efeito de cada um aparece sozinho e a tabela volta ao estado inicial. Um comentário no arquivo explica como aplicar de verdade (trocar `rollback` por `commit`) |

**Mantido como estava:**

- **Exercício 9, `funcionarios.departamento_id`:** é um `integer` sem tabela de departamentos, então não há chave estrangeira. Criar a tabela `departamentos` exigiria inventar nomes de departamento que a prova não traz; por isso não foi alterado.
- **Exercício 9, arredondamento:** o salário de João Oliveira, 2800,75 × 1,10, dá 3080,825, e a coluna `numeric(12,2)` guarda 3080,83.
- **Demais consultas:** o conteúdo dos exercícios 6 b), 7 a) e 7 c) e os dados de todas as tabelas são os do arquivo original.

## Como executar

### pgAdmin

1. Conecte-se ao servidor e abra a **Query Tool** no banco `postgres`.
2. Execute **um comando por vez** de `00-criar-bancos.sql` (selecione a linha e pressione F5). O `CREATE DATABASE` não pode ser enviado junto com outros comandos.
3. Abra a Query Tool no banco indicado no cabeçalho de cada script (`aula_normalizacao` para o `01` e o `02`, `prova_etapa02` para o `03`), cole o conteúdo e execute tudo (F5). O pgAdmin mostra no painel de resultados apenas a **última** consulta; para ver as outras, selecione cada `select` e execute-o sozinho.

### psql

```bash
psql -U postgres -f sql/00-criar-bancos.sql
psql -U postgres -d aula_normalizacao -f sql/01-exemplos-dos-slides.sql
psql -U postgres -d aula_normalizacao -f sql/02-exercicios-dos-slides.sql
psql -U postgres -d prova_etapa02     -f sql/03-prova-etapa-02.sql
```

Os scripts começam cada exemplo com `drop schema ... cascade` (ou `drop table if exists`), então podem ser executados de novo sem erro. Para ver as tabelas de um exemplo no pgAdmin, procure no schema correspondente (por exemplo, `ex3_2fn`), ou use `set search_path to ex3_2fn;` e depois `select * from itens_pedido;`.

## Referências

- Material da aula: slides do professor Saulo Morais (pasta [`material/`](material/)).
- PostgreSQL Documentation — [Chaves estrangeiras e restrições](https://www.postgresql.org/docs/16/ddl-constraints.html).
- PostgreSQL Documentation — [Schemas](https://www.postgresql.org/docs/16/ddl-schemas.html) e [`string_agg`](https://www.postgresql.org/docs/16/functions-aggregate.html).
- Para aprofundar: Elmasri, R.; Navathe, S. B. *Sistemas de Banco de Dados*, capítulos sobre dependências funcionais e formas normais; Silberschatz, A.; Korth, H. F.; Sudarshan, S. *Sistema de Banco de Dados*, capítulo sobre projeto de banco de dados relacional.

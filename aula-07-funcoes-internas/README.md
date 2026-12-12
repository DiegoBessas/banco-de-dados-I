# Aula 07 — Funções internas (matemáticas, strings, data e hora e condicionais)

Sétima aula da disciplina de **Banco de Dados I**. O PostgreSQL traz centenas de **funções internas** (embutidas), que fazem cálculos, transformam textos, trabalham com datas e tomam decisões **dentro da própria consulta**, sem precisar tratar o resultado em outra linguagem. A aula apresenta as principais em quatro grupos (matemáticas, strings, data e hora e condicionais), cada um com exemplos e exercícios.

## Contexto

| Item | Detalhe |
|---|---|
| Disciplina | Banco de Dados I |
| Instituição | FANS — Faculdade de Nova Serrana |
| Período | 2º período |
| Professor | Saulo Morais |
| SGBD | PostgreSQL (testado na versão 16.15) |
| Material de origem | Slides (4 páginas, com os exemplos e os exercícios de cada grupo) e um arquivo de respostas com as funções matemáticas e as cinco primeiras de strings |

## Conteúdo desta pasta

```
aula-07-funcoes-internas/
├── README.md
├── material/
│   ├── slides-aula-07-funcoes-internas.pdf     # slides da aula (original, sem alterações)
│   └── errata-slides.md                        # exemplos e enunciados dos slides que não executam, com a correção
├── resolucao/
│   └── funcoes_matematicas_e_strings.sql       # respostas dos exercícios de matemáticas e strings 1 a 5, corrigidas
├── resolucao-original/                         # arquivos como foram feitos na aula, antes das correções
│   └── funcoes_matematicas_e_strings.sql
└── sql/
    ├── 00-criar-bancos.sql                     # cria o banco da aula
    ├── 01-exemplos-dos-slides.sql              # todos os exemplos dos slides, executáveis
    ├── 02-exercicios-funcoes-matematicas.sql   # exercícios de funções matemáticas (resolução corrigida + complemento)
    ├── 03-exercicios-funcoes-strings.sql       # exercícios de strings (parte A: resolução corrigida; parte B: referência)
    ├── 04-exercicios-funcoes-data-hora.sql     # exercícios de data e hora (resolução de referência)
    └── 05-exercicios-funcoes-condicionais.sql  # exercícios de condicionais (resolução de referência)
```

A pasta `resolucao-original/` guarda, **sem alterações**, os arquivos exatamente como foram feitos na aula, e `resolucao/` guarda a versão **já corrigida**. O que mudou de uma para a outra está em [Correções aplicadas à resolução](#correções-aplicadas-à-resolução); para comparar, basta abrir o mesmo arquivo nas duas pastas.

O arquivo de respostas feito na aula cobre **os exercícios de funções matemáticas e os cinco primeiros exercícios de strings**. Os exercícios da tabela `clientes` (strings), de data e hora e de condicionais **não estavam nele**; para que a pasta cubra a aula inteira, os scripts `03` (parte B), `04` e `05` trazem uma **resolução de referência, escrita para este repositório**, com dados fictícios e marcada como tal no cabeçalho de cada arquivo. Os scripts `02` e `03` (parte A) trazem as mesmas consultas de `resolucao/`, que já está corrigida (ver [Correções aplicadas à resolução](#correções-aplicadas-à-resolução)). Tudo fica em um banco só (`aula_funcoes_internas`), com um schema para cada parte (`exemplos`, `matematicas`, `strings`, `datas` e `condicionais`), porque as tabelas `clientes`, `produtos` e `funcionarios` se repetem com colunas diferentes.

## Conceitos

Uma função recebe valores (argumentos) e devolve um valor. Pode aparecer em qualquer lugar onde um valor é aceito: no `SELECT`, no `WHERE`, no `ORDER BY`, e até dentro de outra função (por exemplo, `length(trim(texto))`). Diferente das funções **agregadas** da Aula 05 (que resumem várias linhas em uma), estas funções operam **linha a linha**: a consulta devolve uma linha para cada linha da tabela.

### Funções matemáticas

| Função | O que faz | Exemplo | Resultado |
|---|---|---|---|
| `CEIL(n)` | Menor inteiro **maior ou igual** a `n` (arredonda para cima) | `ceil(4.3)` | 5 |
| `FLOOR(n)` | Maior inteiro **menor ou igual** a `n` (arredonda para baixo) | `floor(4.9)` | 4 |
| `ROUND(n, casas)` | Arredonda para a quantidade de casas decimais | `round(3.14159, 2)` | 3.14 |
| `POWER(base, expoente)` | Potência | `power(2, 3)` | 8 |
| `SQRT(n)` | Raiz quadrada | `sqrt(16)` | 4 |

Resultados reais da execução de `sql/01-exemplos-dos-slides.sql`: `ceil(4.3)` = 5, `floor(4.9)` = 4, `round(3.14159, 2)` = 3.14, `power(2, 3)` = 8 e `sqrt(16)` = 4.

**Com números negativos e decimais exatos, os arredondamentos se separam:**

| ceil | floor | round | trunc |
|---|---|---|---|
| -4 | -5 | -4 | -4 |

`CEIL` e `FLOOR` dependem do **sentido** (para cima ou para baixo na reta numérica), e não da distância do zero. `ROUND` vai para o inteiro mais próximo; `TRUNC` (que não aparece nos slides) simplesmente corta as casas decimais. Em um empate exato (`x.5`), o `ROUND` do PostgreSQL para `numeric` se afasta do zero:

| ceil | floor | round | round_negativo |
|---|---|---|---|
| 5 | 4 | 5 | -5 |

**Tipos:** `POWER` e `SQRT` devolvem `double precision` (ponto flutuante); `CEIL`, `FLOOR` e `ROUND` aplicados a `numeric` devolvem `numeric`.

### Funções de strings

| Função | O que faz | Exemplo | Resultado |
|---|---|---|---|
| `LENGTH(s)` | Quantidade de caracteres | `length('PostgreSQL')` | 10 |
| `UPPER(s)` | Converte para maiúsculas | `upper('postgresql')` | POSTGRESQL |
| `LOWER(s)` | Converte para minúsculas | `lower('POSTGRESQL')` | postgresql |
| `SUBSTRING(s, início, tamanho)` | Extrai um pedaço do texto (a contagem **começa em 1**) | `substring('PostgreSQL', 1, 4)` | Post |
| `CONCAT(s1, s2, ...)` | Junta textos | `concat('José', ' ', 'Maria')` | José Maria |
| `REPLACE(s, antigo, novo)` | Troca todas as ocorrências | `replace('Hello World', 'World', 'PostgreSQL')` | Hello PostgreSQL |
| `TRIM(s)` | Remove os espaços do **início e do fim** | `trim(' PostgreSQL ')` | PostgreSQL |
| `POSITION(sub IN s)` | Posição da primeira ocorrência (1 é o primeiro caractere; **0 se não existir**) | `position('@' in 'maria@exemplo.com.br')` | 6 |

`TRIM` não mexe nos espaços do meio: `length(' PostgreSQL ')` é 12 e `length(trim(' PostgreSQL '))` é 10. `CONCAT` trata `NULL` como texto vazio, e o operador `||` devolve `NULL` se algum lado for `NULL`:

| concat | barras |
|---|---|
| Cliente: Maria | NULL |

### Funções de data e hora

| Função | O que faz |
|---|---|
| `CURRENT_DATE` | Data atual (tipo `date`) |
| `CURRENT_TIME` | Hora atual, com fuso horário |
| `NOW()` | Data e hora atuais (`timestamp with time zone`) |
| `AGE(a, b)` | Diferença entre duas datas, em anos, meses e dias (`a` é a mais recente); `AGE(data)` calcula até hoje |
| `EXTRACT(parte FROM data)` | Extrai uma parte: `year`, `month`, `day`, `dow` (dia da semana, 0 = domingo)... |

Os resultados abaixo são de **12/12/2026** (data em que o README foi gerado) e mudam a cada dia. Os que não dependem do dia estão em `sql/01-exemplos-dos-slides.sql`:

| age |
|---|
| 1 year 1 mon |

Com os argumentos trocados, o resultado é negativo:

| age_invertido |
|---|
| -1 years -1 mons |

`EXTRACT` com uma data fixa:

| ano | mes | dia | dia_da_semana |
|---|---|---|---|
| 2025 | 10 | 28 | 2 |

### Funções condicionais

| Função | O que faz |
|---|---|
| `CASE WHEN condição THEN resultado ... ELSE resultado END` | Escolhe um resultado conforme a condição (é o "se... senão" do SQL; aceita vários `WHEN`) |
| `COALESCE(v1, v2, ...)` | Devolve o **primeiro valor que não é NULL** |
| `NULLIF(v1, v2)` | Devolve `NULL` se os dois valores forem **iguais**; senão, devolve `v1` |

O `CASE` do slide aplicado a funcionários de exemplo (o salário de exatamente 5000 cai em "Baixo", porque a condição é `>` e não `>=`):

| nome | salario | categoria |
|---|---|---|
| Ana | 3500.00 | Baixo |
| Bruno | 5000.00 | Baixo |
| Carla | 7200.00 | Alto |
| Daniel | 4200.50 | Baixo |

`COALESCE` e `NULLIF`: `coalesce(null, 'Valor Padrao', 'Outro Valor')` devolve `Valor Padrao`, e `nullif(10, 10), nullif(10, 20)` devolvem:

| nullif_iguais | nullif_diferentes |
|---|---|
| NULL | 10 |

Um uso típico do `NULLIF` é evitar a divisão por zero: `10 / nullif(0, 0)` vira `NULL` em vez de dar erro `division by zero`:

| divisao_segura |
|---|
| NULL |

## Exercícios de funções matemáticas (`sql/02-exercicios-funcoes-matematicas.sql`)

Tabela do enunciado: `produtos(id, nome, preco, desconto)`, com 5 produtos (dados gerados por IA, como o exercício pede). Consultas de `resolucao/`, na versão corrigida (com `nome`, `desconto` e `order by id`).

**Exercício 2 — preço original, desconto, preço com desconto e preço final arredondado para cima (`CEIL`):**

| nome | preco | desconto | prec_desc | prec_ceil |
|---|---|---|---|---|
| Notebook Lenovo IdeaPad 3 | 2999.90 | 10.00 | 2989.90 | 2990 |
| Smartphone Motorola Edge 40 | 2499.00 | 5.00 | 2494.00 | 2494 |
| Monitor LG UltraWide 29" | 1599.50 | 15.00 | 1584.50 | 1585 |
| Teclado Mecânico Redragon Kumara | 289.90 | 8.00 | 281.90 | 282 |
| Cafeteira Expresso Philips | 799.00 | 12.00 | 787.00 | 787 |

**Exercício 3 — preço original, desconto aplicado e valor final arredondado para baixo (`FLOOR`):**

| nome | preco | desconto | prec_desc | prec_floor |
|---|---|---|---|---|
| Notebook Lenovo IdeaPad 3 | 2999.90 | 10.00 | 2989.90 | 2989 |
| Smartphone Motorola Edge 40 | 2499.00 | 5.00 | 2494.00 | 2494 |
| Monitor LG UltraWide 29" | 1599.50 | 15.00 | 1584.50 | 1584 |
| Teclado Mecânico Redragon Kumara | 289.90 | 8.00 | 281.90 | 281 |
| Cafeteira Expresso Philips | 799.00 | 12.00 | 787.00 | 787 |

**Exercício 4 — preço com desconto arredondado para duas casas decimais (`ROUND`):**

| nome | prec_desc |
|---|---|
| Notebook Lenovo IdeaPad 3 | 2989.90 |
| Smartphone Motorola Edge 40 | 2494.00 |
| Monitor LG UltraWide 29" | 1584.50 |
| Teclado Mecânico Redragon Kumara | 281.90 |
| Cafeteira Expresso Philips | 787.00 |

Nos exercícios 2 a 4, `desconto` é tratado como valor em reais (`preco - desconto`), como na resolução da aula; por isso o `ROUND(..., 2)` do exercício 4 não muda o resultado (o valor já tem 2 casas decimais).

**Complemento — se `desconto` for uma porcentagem** (`preco * (1 - desconto / 100)`):

| nome | preco | desconto | prec_desc | prec_ceil | prec_floor | prec_round |
|---|---|---|---|---|---|---|
| Notebook Lenovo IdeaPad 3 | 2999.90 | 10.00 | 2699.9100000000000000000000 | 2700 | 2699 | 2699.91 |
| Smartphone Motorola Edge 40 | 2499.00 | 5.00 | 2374.0500000000000000000000 | 2375 | 2374 | 2374.05 |
| Monitor LG UltraWide 29" | 1599.50 | 15.00 | 1359.5750000000000000000000 | 1360 | 1359 | 1359.58 |
| Teclado Mecânico Redragon Kumara | 289.90 | 8.00 | 266.7080000000000000000000 | 267 | 266 | 266.71 |
| Cafeteira Expresso Philips | 799.00 | 12.00 | 703.1200000000000000000000 | 704 | 703 | 703.12 |

Nessa leitura, `ROUND(..., 2)` é necessário: sem ele, o preço com desconto sai com muitas casas decimais (coluna `prec_desc`).

## Exercícios de funções de strings (`sql/03-exercicios-funcoes-strings.sql`)

### Parte A — strings soltas (resolução corrigida)

| Exercício | Enunciado | Consulta | Resultado |
|---|---|---|---|
| 1 | Comprimento de "Banco de Dados" | `select length ('Banco de Dados')` | 14 |
| 2 | "exemplo" em maiúsculas | `select upper ('exemplo')` | EXEMPLO |
| 3 | Trocar "velho" por "novo" em "meu carro é velho" | `select replace ('meu carro é velho', 'velho', 'novo')` | meu carro é novo |
| 4 | Primeiros 5 caracteres de "PostgreSQL" | `select substring ('PostgreSQL', 1, 5)` | Postg |
| 5 | Remover os espaços extras de " exemplo " | `select trim (' exemplo ')` | exemplo |

### Parte B — tabela `clientes` (resolução de referência)

Tabela do enunciado: `clientes(id, nome, email, telefone)`, com 5 clientes fictícios (e-mails com maiúsculas e minúsculas misturadas e telefones em formatos diferentes).

**2 — nome em letras maiúsculas** (`upper(nome)`):

| id | nome_maiusculo |
|---|---|
| 1 | MARIA DA SILVA |
| 2 | JOÃO PEREIRA |
| 3 | ANA COSTA |
| 4 | CARLOS SOUZA |
| 5 | FERNANDA LIMA |

**3 — e-mails em letras minúsculas** (`lower(email)`):

| id | email_minusculo |
|---|---|
| 1 | maria.silva@exemplo.com.br |
| 2 | joao.pereira@exemplo.com |
| 3 | ana.costa@dominio.org |
| 4 | carlos@mail.exemplo.net |
| 5 | fernanda.lima@exemplo.com.br |

**4 — "Cliente: " antes do nome** (`concat('Cliente: ', nome)`):

| id | nome_com_rotulo |
|---|---|
| 1 | Cliente: Maria da Silva |
| 2 | Cliente: João Pereira |
| 3 | Cliente: Ana Costa |
| 4 | Cliente: Carlos Souza |
| 5 | Cliente: Fernanda Lima |

**5 — quantidade de caracteres do telefone**, contando espaços, parênteses e hífen (`length(telefone)`):

| id | nome | telefone | qtd_caracteres |
|---|---|---|---|
| 1 | Maria da Silva | (37) 99999-0001 | 15 |
| 2 | João Pereira | (37) 3225-0002 | 14 |
| 3 | Ana Costa | (31) 98888-0003 | 15 |
| 4 | Carlos Souza | 37 99777-0004 | 13 |
| 5 | Fernanda Lima | (31) 3333-0005 | 14 |

**6 — domínio do e-mail**, a parte depois do `@`. O `position` acha o `@`, e `substring(email from posição + 1)` devolve o resto:

| id | email | dominio |
|---|---|---|
| 1 | Maria.Silva@Exemplo.com.br | Exemplo.com.br |
| 2 | joao.pereira@EXEMPLO.com | EXEMPLO.com |
| 3 | ANA.COSTA@dominio.org | dominio.org |
| 4 | carlos@mail.exemplo.net | mail.exemplo.net |
| 5 | fernanda.lima@exemplo.com.br | exemplo.com.br |

O script traz mais duas formas de obter o mesmo resultado: `split_part(email, '@', 2)` e `substring(email, position('@' in email) + 1)`.

## Exercícios de data e hora (`sql/04-exercicios-funcoes-data-hora.sql`)

Resolução de referência. Tabela `clientes(id, nome, data_nascimento)` com 10 clientes fictícios, 5 deles nascidos antes de 2000 (um nasceu em 31/12/1999 e outro em 01/01/2000, para testar a fronteira). Os resultados de idade abaixo são de **12/12/2026** e mudam com o tempo.

**2 — nome e data atual** (`current_date`): retorna a mesma data nas 10 linhas (12/12/2026 na execução do README).

**3 — nome e idade.** `age(data_nascimento)` devolve anos, meses e dias; `extract(year from age(...))` fica só com os anos:

| nome | data_nascimento | diferenca | idade |
|---|---|---|---|
| Maria da Silva | 1985-03-14 | 41 years 8 mons 29 days | 41 |
| João Pereira | 1992-11-02 | 34 years 1 mon 10 days | 34 |
| Ana Costa | 1978-07-30 | 48 years 4 mons 13 days | 48 |
| Carlos Souza | 1999-12-31 | 26 years 11 mons 12 days | 26 |
| Fernanda Lima | 1969-01-09 | 57 years 11 mons 3 days | 57 |
| Lucas Martins | 2000-01-01 | 26 years 11 mons 11 days | 26 |
| Beatriz Rocha | 2003-05-21 | 23 years 6 mons 22 days | 23 |
| Pedro Almeida | 2007-09-08 | 19 years 3 mons 4 days | 19 |
| Juliana Ramos | 2011-02-27 | 15 years 9 mons 13 days | 15 |
| Rafael Teixeira | 2015-12-05 | 11 years 7 days | 11 |

Com uma data de referência fixa (`age(date '2025-10-28', data_nascimento)`), o resultado não muda com o tempo:

| nome | idade_em_28_10_2025 |
|---|---|
| Maria da Silva | 40 |
| João Pereira | 32 |
| Ana Costa | 47 |
| Carlos Souza | 25 |
| Fernanda Lima | 56 |
| Lucas Martins | 25 |
| Beatriz Rocha | 22 |
| Pedro Almeida | 18 |
| Juliana Ramos | 14 |
| Rafael Teixeira | 9 |

**4 — clientes nascidos antes de 2000** (`where data_nascimento < '2000-01-01'`; quem nasceu em 01/01/2000 não entra):

| nome |
|---|
| Maria da Silva |
| João Pereira |
| Ana Costa |
| Carlos Souza |
| Fernanda Lima |

O script traz também a versão com `extract(year from data_nascimento) < 2000`, que dá o mesmo resultado (mas a comparação direta com a data permite usar índice, e o `extract` em geral, não).

## Exercícios de funções condicionais (`sql/05-exercicios-funcoes-condicionais.sql`)

Resolução de referência. Tabela `funcionarios(id, nome, endereco, salario)` com 10 funcionários fictícios e o endereço nulo, como o enunciado pede. A fronteira de 2.000 aparece de propósito: Bruno ganha 1999,99 e Carla, 2000,00.

**2 — "Alto" para quem recebe 2.000 ou mais e "Baixo" para quem recebe menos** (`case when salario >= 2000`):

| nome | salario | categoria |
|---|---|---|
| Saulo | 1000.00 | Baixo |
| Ana | 1500.50 | Baixo |
| Bruno | 1999.99 | Baixo |
| Carla | 2000.00 | Alto |
| Daniel | 2350.00 | Alto |
| Eduarda | 3100.75 | Alto |
| Felipe | 4200.00 | Alto |
| Gabriela | 5000.00 | Alto |
| Henrique | 6800.00 | Alto |
| Isabela | 9500.00 | Alto |

**3 — endereço de cada funcionário, ou "não possui endereço cadastrado"** (`coalesce(endereco, '...')`). Como todos os endereços são nulos, a resposta é sempre o texto padrão:

| nome | endereco |
|---|---|
| Saulo | não possui endereço cadastrado |
| Ana | não possui endereço cadastrado |
| Bruno | não possui endereço cadastrado |
| Carla | não possui endereço cadastrado |
| Daniel | não possui endereço cadastrado |
| Eduarda | não possui endereço cadastrado |
| Felipe | não possui endereço cadastrado |
| Gabriela | não possui endereço cadastrado |
| Henrique | não possui endereço cadastrado |
| Isabela | não possui endereço cadastrado |

Cadastrando o endereço de dois funcionários (Saulo e Carla), a mesma consulta mostra as duas situações:

| nome | endereco |
|---|---|
| Saulo | Rua das Flores, 100 |
| Ana | não possui endereço cadastrado |
| Bruno | não possui endereço cadastrado |
| Carla | Avenida Central, 250 |
| Daniel | não possui endereço cadastrado |
| Eduarda | não possui endereço cadastrado |
| Felipe | não possui endereço cadastrado |
| Gabriela | não possui endereço cadastrado |
| Henrique | não possui endereço cadastrado |
| Isabela | não possui endereço cadastrado |

**NULL × texto vazio:** um endereço em branco (`''`) **não é** `NULL`, então o `COALESCE` o mantém (a linha da Ana abaixo fica vazia). Combinar com `NULLIF(trim(endereco), '')` transforma o texto vazio em `NULL` antes do `COALESCE`:

| nome | com_coalesce | com_nullif |
|---|---|---|
| Saulo | Rua das Flores, 100 | Rua das Flores, 100 |
| Ana | *(vazio)* | não possui endereço cadastrado |
| Bruno | não possui endereço cadastrado | não possui endereço cadastrado |

## Correções aplicadas à resolução

A resolução feita na aula foi corrigida em `resolucao/funcoes_matematicas_e_strings.sql`. Ao executar a versão original no PostgreSQL 16, os pontos abaixo apareceram; a coluna da direita diz o que mudou. Os resultados numéricos das respostas não mudaram.

| # | Onde | O que foi encontrado | Correção aplicada |
|---|---|---|---|
| 1 | Todo o arquivo | O arquivo não criava a tabela `produtos` (o `CREATE TABLE` está só no slide). Executado sozinho, os 5 `INSERT` e as 3 consultas falhavam com `relation "produtos" does not exist` (8 comandos com erro, de 13) | Incluídos `DROP TABLE IF EXISTS produtos` e o `CREATE TABLE` do enunciado no início do arquivo |
| 2 | Todo o arquivo | Os comandos não terminavam com `;`. Isso funciona selecionando um comando por vez no pgAdmin, mas o arquivo inteiro não rodava de uma vez | `;` ao fim de cada comando |
| 3 | Matemáticas, exercícios 2 a 4 | As consultas não mostravam o nome do produto, então não dava para saber a qual produto cada linha se referia. O exercício 3 pede também "o desconto aplicado", que não aparecia | Incluídas as colunas `nome` e `desconto`, `order by id` e nomes de coluna (`prec_ceil`, `prec_floor`) |
| 4 | Strings, exercícios 2, 3 e 5 | Os textos usados diferiam dos do enunciado: `'exemplos'` em vez de `'exemplo'` (exercícios 2 e 5) e `'Meu carro é velho'` em vez de `'meu carro é velho'` (exercício 3) | Textos do enunciado |
| 5 | Matemáticas, exercícios 2 a 4 | O enunciado não define se `desconto` é valor em reais ou porcentagem. Os resultados tratavam como reais (`preco - desconto`), e os dados (5, 8, 10, 12 e 15) também combinam com porcentagem | **Mantido** como valor em reais, e registrado em comentário no arquivo. A leitura em porcentagem (em que o `ROUND` faz diferença) está como complemento em `sql/02-exercicios-funcoes-matematicas.sql`; vale confirmar com o professor qual é a esperada |
| 6 | Cobertura | O arquivo não tem as respostas dos exercícios da tabela `clientes` (strings), de data e hora e de condicionais | Resolução de referência escrita nos scripts `03` (parte B), `04` e `05`, marcada como tal |

## Como executar

### pgAdmin

1. Conecte-se ao servidor e abra a **Query Tool** no banco `postgres`.
2. Execute o comando de `00-criar-bancos.sql` (selecione a linha e pressione F5). O `CREATE DATABASE` não pode ser enviado junto com outros comandos.
3. Abra a Query Tool no banco `aula_funcoes_internas`, cole o conteúdo de cada script e execute tudo (F5). O pgAdmin mostra no painel de resultados apenas a **última** consulta; para ver as outras, selecione cada `select` e execute-o sozinho.

### psql

```bash
psql -U postgres -f sql/00-criar-bancos.sql
psql -U postgres -d aula_funcoes_internas -f sql/01-exemplos-dos-slides.sql
psql -U postgres -d aula_funcoes_internas -f sql/02-exercicios-funcoes-matematicas.sql
psql -U postgres -d aula_funcoes_internas -f sql/03-exercicios-funcoes-strings.sql
psql -U postgres -d aula_funcoes_internas -f sql/04-exercicios-funcoes-data-hora.sql
psql -U postgres -d aula_funcoes_internas -f sql/05-exercicios-funcoes-condicionais.sql
```

Cada script começa com `drop schema ... cascade` e recria o seu schema, então pode ser executado de novo sem erro. Para consultar as tabelas de uma parte no pgAdmin, use o schema correspondente (por exemplo, `set search_path to strings;` e depois `select * from clientes;`).

## Referências

- Material da aula: slides do professor Saulo Morais (pasta [`material/`](material/)).
- PostgreSQL Documentation — [Funções e operadores matemáticos](https://www.postgresql.org/docs/16/functions-math.html).
- PostgreSQL Documentation — [Funções e operadores de strings](https://www.postgresql.org/docs/16/functions-string.html).
- PostgreSQL Documentation — [Funções e operadores de data e hora](https://www.postgresql.org/docs/16/functions-datetime.html).
- PostgreSQL Documentation — [Expressões condicionais (`CASE`, `COALESCE`, `NULLIF`)](https://www.postgresql.org/docs/16/functions-conditional.html).

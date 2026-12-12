# Aula 08 — Code Review de consultas SQL e exercícios de CASE WHEN

Oitava e última aula da disciplina de **Banco de Dados I**. Até aqui o trabalho era escrever consultas; nesta aula o exercício é o contrário: **ler consultas prontas e dizer se estão certas**, justificar e corrigir. É a prática de **code review** (revisão de código), que no dia a dia de uma equipe é tão comum quanto escrever código. A aula tem três partes: a **atividade de Code Review** (20 comandos de um sistema de academia), uma lista de **10 exercícios de `CASE WHEN`** e as respostas dos exercícios 7 a 15 da **prova da 3ª etapa**.

## Contexto

| Item | Detalhe |
|---|---|
| Disciplina | Banco de Dados I |
| Instituição | FANS — Faculdade de Nova Serrana |
| Período | 2º período |
| Professor | Saulo Morais |
| SGBD | PostgreSQL (testado na versão 16.15) |
| Material de origem | Enunciado do Code Review (4 páginas, 20 comandos) com o arquivo de respostas; lista de exercícios de `CASE WHEN` (2 páginas, 10 exercícios) com o arquivo de respostas dos 5 primeiros; arquivo de respostas da prova da 3ª etapa (exercícios 7 a 15) |

## Conteúdo desta pasta

```
aula-08-code-review/
├── README.md
├── material/
│   ├── atividade-code-review.pdf                  # enunciado do Code Review (original, sem alterações)
│   ├── exercicios-case-when.pdf                   # lista de exercícios de CASE WHEN (original, sem alterações)
│   └── errata-slides.md                           # pontos de atenção e de interpretação dos enunciados
├── resolucao/
│   ├── atividade_code_review.sql                  # respostas do Code Review, corrigidas
│   ├── exercicios_case_when_parte_1.sql           # respostas dos exercícios de CASE WHEN 1 a 5, corrigidas
│   └── prova_etapa03.sql                          # respostas da prova da 3ª etapa (exercícios 7 a 15), corrigidas
├── resolucao-original/                            # arquivos como foram feitos na aula, antes das correções
│   ├── atividade_code_review.sql
│   ├── exercicios_case_when_parte_1.sql
│   └── prova_etapa03.sql
└── sql/
    ├── 00-criar-bancos.sql                        # cria o banco da aula
    ├── 01-code-review-tabelas-e-dados.sql         # tabelas e dados do sistema de academia
    ├── 02-code-review-comandos-do-enunciado.sql   # os 20 comandos do enunciado, para ver o que cada um devolve
    ├── 03-code-review-resolucao-e-revisao.sql     # resolução corrigida do Code Review + demonstrações
    ├── 04-exercicios-case-when.sql                # CASE WHEN: parte 1 (respostas da aula) e parte 2 (referência)
    └── 05-prova-etapa-03.sql                      # a prova da 3ª etapa, em script executável
```

A pasta `resolucao-original/` guarda, **sem alterações**, os arquivos exatamente como foram feitos na aula, e `resolucao/` guarda a versão **já corrigida**. O que mudou de uma para a outra está em [Correções aplicadas à resolução](#correções-aplicadas-à-resolução); para comparar, basta abrir o mesmo arquivo nas duas pastas.

Os arquivos de `resolucao/` são as respostas do aluno **já corrigidas** (as correções estão em [Correções aplicadas à resolução](#correções-aplicadas-à-resolução)) e podem ser executados direto em um banco de testes: cada um recria as suas tabelas. A resposta de Code Review era um arquivo de **anotações** (as linhas começavam com `#1.`, `#2.`... e os comentários estavam entre aspas), que o PostgreSQL não executa; agora é um arquivo SQL com um comentário por item. Em `sql/`, `02` executa os 20 comandos do enunciado (para ver o que cada um devolve) e `03` é a resolução corrigida, com demonstrações dos erros. Os exercícios 6 a 10 de `CASE WHEN` **não estavam no arquivo de respostas**; a parte 2 de `04-exercicios-case-when.sql` é uma **resolução de referência escrita para este repositório**, com as tabelas e os dados do enunciado. Os enunciados da prova não vieram junto com as respostas, então as descrições da seção da prova dizem o que cada resposta faz. Tudo fica em um banco só (`aula_code_review`), com um schema para cada parte (`code_review`, `case_when` e `prova_etapa03`), porque tabelas como `alunos` e `clientes` se repetem com colunas diferentes.

## Conceitos

### Como revisar uma consulta SQL

Revisar não é só ler: é **executar, comparar com o que se espera e testar os casos de borda**. Os 20 comandos da atividade têm, entre eles, os erros mais comuns de quem escreve SQL:

| O que verificar | Exemplo nesta atividade |
|---|---|
| **Precedência de operadores**: `*` e `/` têm a mesma precedência e são avaliados da esquerda para a direita, então um denominador composto precisa de parênteses | Item 1: `peso / altura * altura` é `(peso / altura) * altura`, ou seja, o próprio peso |
| **Condição do `JOIN`**: ligar as tabelas pela chave estrangeira, e não por colunas que só combinam por acaso | Item 2: `a.id = p.id` em vez de `a.plano_id = p.id` |
| **Qual agregação**: `COUNT` conta linhas, `SUM` soma valores | Item 4: o enunciado pede a soma dos minutos, e o comando conta os treinos |
| **Função certa para o tipo do resultado**: subtrair duas datas dá um número de dias; `AGE` dá um intervalo (anos, meses e dias); `EXTRACT` pega uma parte da data | Itens 5 e 10 |
| **Posições em texto**: `POSITION` devolve a posição do espaço, e o pedaço extraído pode incluir ou deixar de fora esse espaço | Itens 11, 16 e 19 |
| **Tabela e colunas certas** | Itens 2 e 18 (`alunos` no lugar de `planos`) |
| **Sintaxe**: vírgulas entre argumentos, parênteses e ponto e vírgula | Item 18: falta a vírgula no `CONCAT` |
| **Dados que revelam o erro**: um comando errado pode dar o resultado certo com dados "comportados" | Item 2 (os ids coincidem) e item 14 (nenhum nome tem espaço sobrando) |

### `CASE WHEN`

`CASE` é o "se... senão" do SQL (visto na Aula 07). Tem duas formas:

| Forma | Sintaxe | Quando usar |
|---|---|---|
| Com condições (*searched*) | `CASE WHEN condição THEN resultado ... ELSE resultado END` | Condições quaisquer: faixas (`nota >= 7`), nulos (`email IS NOT NULL`), comparações entre colunas |
| Com valor (*simple*) | `CASE coluna WHEN valor THEN resultado ... END` | Comparar uma coluna com valores exatos (`CASE prioridade WHEN 'Alta' THEN 1 ...`) |

Regras que os exercícios usam:

- Os `WHEN` são avaliados **de cima para baixo**, e vale o **primeiro** que for verdadeiro; por isso, em faixas, basta escrever `>= 9`, depois `>= 7`, e assim por diante.
- Sem `ELSE`, o `CASE` devolve `NULL` quando nenhum `WHEN` é verdadeiro.
- Os resultados de todos os `THEN` e do `ELSE` precisam ser de tipos compatíveis (todos texto, ou todos números).
- O `CASE` pode ficar no `SELECT` (criar uma coluna) e também no `ORDER BY` (definir uma ordem que não é a alfabética nem a numérica), como no exercício 9.

## Atividade Code Review: os 20 comandos

O enunciado descreve o banco de uma academia, com três tabelas (`sql/01-code-review-tabelas-e-dados.sql`):

| Tabela | Colunas | Dados |
|---|---|---|
| `planos` | `id`, `nome`, `valor_mensal` | Básico (89,90), Intermediário (129,90), Premium (179,90) |
| `alunos` | `id`, `nome`, `peso`, `altura`, `data_matricula`, `plano_id` (FK para `planos`) | João Silva (80 kg, 1,80 m, 10/01/2024, plano 1), Maria Souza (65 kg, 1,65 m, 05/11/2023, plano 2), Pedro Lima (90 kg, 1,75 m, 15/07/2022, plano 3) |
| `treinos` | `id`, `aluno_id` (FK para `alunos`), `tipo`, `duracao_minutos`, `calorias_gastas` | João: Musculação (60 min) e Cardio (40 min); Maria: Cardio (30 min); Pedro: Crossfit (50 min) |

Para cada comando, o enunciado pede: dizer se está **correto ou com erro**, justificar e corrigir. A tabela abaixo cruza o veredito que estava na resolução original com o que acontece ao executar cada comando no PostgreSQL 16. Todos os itens já estão corrigidos em `resolucao/atividade_code_review.sql`:

| # | O que o comando deveria fazer | Veredito original | Conferência ao executar |
|---|---|---|---|
| 1 | IMC com duas casas decimais | Correto | **Não confere**: devolve o peso, não o IMC |
| 2 | Nome do aluno em maiúsculas e nome do plano | Errado (`JOIN` com `alunos` em vez de `planos`) | Veredito confere; a correção troca a tabela, mas a condição do `JOIN` continua errada |
| 3 | Média de duração dos treinos | Correto | Confere (45.00) |
| 4 | Tempo total de treino por aluno | Correto | **Não confere**: `COUNT` conta treinos; o pedido é `SUM` |
| 5 | Mês da matrícula (1 a 12) | Errado (mostra a data inteira) | Confere; `EXTRACT(month ...)` |
| 6 | Quantidade de letras do nome | Correto | Confere (`LENGTH` conta o espaço: 10, 11 e 10) |
| 7 | Primeiro nome (`SPLIT_PART`) | Errado (devolve o sobrenome) | Confere; posição 1 |
| 8 | Valor anual do plano de cada aluno | Correto | Confere |
| 9 | Média de treino por tipo, tipo em minúsculas | Errado ("as tabelas não estão nomeadas corretamente") | **Não confere**: o comando já está certo (só faltam apelidos nas colunas) |
| 10 | Dias desde a matrícula | Errado (`AGE` devolve intervalo) | Confere; subtração de datas |
| 11 | Primeiro nome (`SUBSTRING` + `POSITION`) | Correto | **Não confere**: o espaço vem junto (`'João '`) |
| 12 | "SOBRENOME, PRIMEIRO" | Errado (só separa em colunas) | Confere; `CONCAT` com `UPPER` |
| 13 | `'Plano '` no início do nome do plano | Correto | Confere |
| 14 | Nome sem espaços extras nas pontas | Errado (`REPLACE` tira todos os espaços) | Confere; `TRIM` |
| 15 | Trocar `'a'` por `'@'` | Correto | Confere |
| 16 | Primeiro nome (erro lógico) | Errado (devolve o sobrenome) | Veredito confere; a correção deixa o espaço junto |
| 17 | Posição da primeira letra `'o'` | Correto | Confere (2, 8 e 5) |
| 18 | `' - Academia'` no final do nome do plano | Errado (usa `alunos`) | Confere; a correção troca a tabela e a vírgula |
| 19 | Sobrenome | Correto | **Não confere**: o espaço vem no início (`' Silva'`) |
| 20 | Trocar `'Cardio'` por `'Aeróbico'` | Correto | Confere |

**Resumo:** 13 itens conferem por inteiro (3, 5, 6, 7, 8, 10, 12, 13, 14, 15, 17, 18 e 20); em 2 itens o veredito está certo e a correção ficou incompleta (2 e 16); em 5 itens a conferência dá um resultado diferente do veredito (1, 4, 9, 11 e 19). Os 7 itens que mudaram estão detalhados a seguir, e os demais resultados vêm depois.

### Itens corrigidos

**Item 1 — IMC.** O comando do enunciado, `ROUND(peso / altura * altura, 2)`, devolve o próprio peso:

| nome | imc |
|---|---|
| João Silva | 80.00 |
| Maria Souza | 65.00 |
| Pedro Lima | 90.00 |

Com o denominador entre parênteses, `ROUND(peso / (altura * altura), 2)`, sai o IMC:

| nome | imc |
|---|---|
| João Silva | 24.69 |
| Maria Souza | 23.88 |
| Pedro Lima | 29.39 |

**Item 2 — `JOIN` pela condição certa.** A troca de `alunos` por `planos` está certa, mas `a.id = p.id` liga o aluno ao plano que tem o mesmo número de id. Com os 3 alunos do enunciado o resultado é o mesmo por coincidência. O `JOIN` correto usa a chave estrangeira: `a.plano_id = p.id`. Com um 4º aluno (Ana Costa, plano 1, em uma cópia da tabela), a diferença aparece. Com `a.id = p.id`, ela some do resultado, porque não existe plano de id 4:

| upper | nome |
|---|---|
| JOÃO SILVA | Básico |
| MARIA SOUZA | Intermediário |
| PEDRO LIMA | Premium |

Com `a.plano_id = p.id`, ela aparece com o plano certo:

| upper | nome |
|---|---|
| JOÃO SILVA | Básico |
| MARIA SOUZA | Intermediário |
| PEDRO LIMA | Premium |
| ANA COSTA | Básico |

**Item 4 — `COUNT` ou `SUM`.** O comando do enunciado conta os treinos de cada aluno:

| nome | total_treino |
|---|---|
| João Silva | 2 |
| Maria Souza | 1 |
| Pedro Lima | 1 |

O pedido é "somando todos os minutos registrados", ou seja, `SUM(t.duracao_minutos)`:

| nome | total_treino |
|---|---|
| João Silva | 100 |
| Maria Souza | 30 |
| Pedro Lima | 50 |

**Item 9 — o comando já está certo.** `SELECT LOWER(tipo), ROUND(AVG(duracao_minutos), 1) FROM treinos GROUP BY tipo` executa e entrega o que o enunciado pede; as colunas só saem sem apelido (`lower` e `round`). O enunciado informa que as tabelas e os campos estão nomeados corretamente, então a justificativa de "tabelas não nomeadas corretamente" não se aplica. Os apelidos que a resolução já usava (`tipo_minusculo` e `media_minutos`) são uma melhoria de leitura, e a resolução corrigida os mantém:

| lower | round |
|---|---|
| musculação | 60.0 |
| crossfit | 50.0 |
| cardio | 35.0 |

Um detalhe que os dados do enunciado não mostram: `GROUP BY tipo` separa `'Cardio'` e `'cardio'` em dois grupos, mesmo com `LOWER` no `SELECT`:

| tipo_minusculo | media_minutos |
|---|---|
| cardio | 30.0 |
| cardio | 40.0 |

`GROUP BY LOWER(tipo)` junta os dois:

| tipo_minusculo | media_minutos |
|---|---|
| cardio | 35.0 |

**Item 11 — o espaço que vem junto.** `SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome))` extrai `POSITION` caracteres a partir do primeiro, e o espaço é um desses caracteres. Os colchetes mostram o espaço (coluna `enunciado`); parando um caractere antes (`POSITION(' ' IN nome) - 1`), ele some (coluna `revisado`):

| nome | enunciado | correto |
|---|---|---|
| João Silva | [João ] | [João] |
| Maria Souza | [Maria ] | [Maria] |
| Pedro Lima | [Pedro ] | [Pedro] |

`SPLIT_PART(nome, ' ', 1)` também resolve, e ainda funciona para um nome sem espaço (em que o `SUBSTRING` com `- 1` daria erro de comprimento negativo).

**Item 16 — a correção original tinha o mesmo problema do item 11.** O comando do enunciado devolve o sobrenome:

| primeiro_nome |
|---|
| Silva |
| Souza |
| Lima |

A correção que estava na resolução original (`SUBSTRING(nome FROM 1 FOR POSITION(' ' IN nome))`) devolvia o primeiro nome, mas com o espaço no final (`'João '`, como no item 11). Com `- 1`:

| nome | primeiro_nome |
|---|---|
| João Silva | João |
| Maria Souza | Maria |
| Pedro Lima | Pedro |

**Item 19 — o espaço no início.** `SUBSTRING(nome FROM POSITION(' ' IN nome))` começa **no** espaço, então ele vem junto (`' Silva'`). Começando um caractere depois (`+ 1`), sai só o sobrenome:

| nome | enunciado | correto |
|---|---|---|
| João Silva | [ Silva] | [Silva] |
| Maria Souza | [ Souza] | [Souza] |
| Pedro Lima | [ Lima] | [Lima] |

### Demais itens (resultados)

**Item 5 — mês da matrícula** (`EXTRACT(month FROM data_matricula)`):

| nome | mes_matricula |
|---|---|
| João Silva | 1 |
| Maria Souza | 11 |
| Pedro Lima | 7 |

**Item 7 — primeiro nome** (`SPLIT_PART(nome, ' ', 1)`):

| nome | primeiro_nome |
|---|---|
| João Silva | João |
| Maria Souza | Maria |
| Pedro Lima | Pedro |

**Item 8 — valor anual do plano** (mensalidade × 12). O `SUM` é desnecessário, porque cada aluno tem um plano só, mas o resultado está certo:

| nome | total_anual |
|---|---|
| João Silva | 1078.80 |
| Maria Souza | 1558.80 |
| Pedro Lima | 2158.80 |

**Item 10 — dias desde a matrícula.** A subtração `CURRENT_DATE - data_matricula` devolve um número inteiro de dias, enquanto `AGE(CURRENT_DATE, data_matricula)` devolve um intervalo em anos, meses e dias. Os resultados abaixo são de **12/12/2026** e mudam a cada dia:

| nome | dias_desde_matricula |
|---|---|
| João Silva | 1067 |
| Maria Souza | 1133 |
| Pedro Lima | 1611 |

Para comparar, o `AGE` do enunciado:

| nome | tempo_desde_matricula |
|---|---|
| João Silva | 2 years 11 mons 2 days |
| Maria Souza | 3 years 1 mon 7 days |
| Pedro Lima | 4 years 4 mons 28 days |

**Item 12 — "SOBRENOME, PRIMEIRO"** (a correção monta o texto com `CONCAT`, `SUBSTRING` e `UPPER`; o `WHERE POSITION(' ' IN nome) > 0` deixa de fora nomes sem espaço):

| nome | nome_formatado |
|---|---|
| João Silva | SILVA, JOÃO |
| Maria Souza | SOUZA, MARIA |
| Pedro Lima | LIMA, PEDRO |

**Item 14 — `TRIM` e `REPLACE`.** Com os dados do enunciado, nenhum nome tem espaço sobrando e o `TRIM` não muda nada. Com espaços sobrando (coluna `antes`), o `TRIM` tira só as pontas e o `REPLACE` do enunciado tira todos os espaços, inclusive o do meio:

| antes | depois_do_trim | depois_do_replace |
|---|---|---|
| [  João Silva ] | [João Silva] | [JoãoSilva] |
| [Maria Souza] | [Maria Souza] | [MariaSouza] |

**Itens 3, 6, 13, 15, 17, 18 e 20** têm os resultados em `sql/03-code-review-resolucao-e-revisao.sql` (por exemplo, o item 17 devolve 2, 8 e 5, e o item 15 troca os `a` por `@`: `João Silv@`, `M@ri@ Souz@` e `Pedro Lim@`). O item 18 do enunciado (`CONCAT(nome ' - Academia')`) **não executa** (`ERROR: type "nome" does not exist`, por falta da vírgula entre os argumentos) e consulta `alunos` em vez de `planos`; a correção resolve os dois pontos.

## Exercícios de CASE WHEN (`sql/04-exercicios-case-when.sql`)

### Parte 1 — exercícios fáceis (respostas da aula, corrigidas)

**1 — classificação de preço** (`Barato` abaixo de 50, `Normal` de 50 a 200, `Caro` acima de 200):

| nome | preco | categoria_preco |
|---|---|---|
| Mouse | 45 | Barato |
| Teclado | 120 | Normal |
| Monitor | 850 | Caro |

Nos limites das faixas:

| preco | categoria_preco |
|---|---|
| 49.99 | Barato |
| 50 | Normal |
| 200 | Normal |
| 200.01 | Caro |

**2 — clientes com e sem e-mail**, com os textos do enunciado (`Possui e-mail` e `Sem e-mail`; a resposta original usava `Possui email` e `Não possui email`):

| nome | email | status_email |
|---|---|---|
| Ana | ana@email.com | Possui e-mail |
| Carlos | NULL | Sem e-mail |
| João | joao@email.com | Possui e-mail |

**3 — maioridade:**

| nome | idade | faixa_etaria |
|---|---|---|
| Bruno | 16 | Menor de idade |
| Daniela | 34 | Adulto |
| Marcos | 70 | Adulto |

**4 — status de usuários:**

| nome | ativo | status |
|---|---|---|
| Sofia | t | Ativo |
| Pedro | f | Inativo |
| Larissa | t | Ativo |

**5 — desconto de 10% quando o valor passa de 100.** A resposta da aula usa `valor - ((valor * 1.1) - valor)`, que é igual a `valor * 0.9`:

| produto | valor | valor_com_desconto |
|---|---|---|
| Cadeira | 350 | 315.0 |
| Copo | 20 | 20 |
| Notebook | 3500 | 3150.0 |

A forma direta, `valor * 0.9`, dá o mesmo resultado:

| produto | valor | valor_com_desconto |
|---|---|---|
| Cadeira | 350 | 315.0 |
| Copo | 20 | 20 |
| Notebook | 3500 | 3150.0 |

### Parte 2 — exercícios intermediários (resolução de referência)

**6 — desempenho de alunos** (`Excelente` a partir de 9, `Bom` a partir de 7, `Regular` a partir de 5, `Ruim` abaixo de 5):

| nome | nota | desempenho |
|---|---|---|
| Tiago | 9.2 | Excelente |
| Fernanda | 7.8 | Bom |
| Lucia | 5.5 | Regular |

Nos limites das faixas (a tabela do enunciado não tem ninguém na faixa `Ruim`):

| nota | desempenho |
|---|---|
| 10 | Excelente |
| 9 | Excelente |
| 8.99 | Bom |
| 7 | Bom |
| 5 | Regular |
| 4.99 | Ruim |
| 0 | Ruim |

**7 — situação de pagamento:**

| pedido_id | valor_total | valor_pago | status_pagamento |
|---|---|---|---|
| 1 | 500 | 500 | Pago |
| 2 | 300 | 150 | Parcial |
| 3 | 200 | 0 | Não pago |

**8 — aprovação por disciplina:**

| aluno | disciplina | nota | situacao |
|---|---|---|---|
| Tiago | Matemática | 8 | Aprovado |
| Tiago | História | 6 | Reprovado |
| Fernanda | Matemática | 7 | Aprovado |
| Fernanda | História | 9 | Aprovado |

**9 — chamados por prioridade, com `CASE` no `ORDER BY`.** Sem o `CASE`, o `ORDER BY prioridade` seguiria a ordem alfabética (Alta, Baixa, Média). Com ele, Alta vale 1, Média 2 e Baixa 3:

| titulo | prioridade |
|---|---|
| Erro no sistema | Alta |
| Falha de login | Média |
| Ajuste visual | Baixa |

O mesmo, mostrando o número que o `CASE` atribui a cada chamado:

| titulo | prioridade | ordem |
|---|---|---|
| Erro no sistema | Alta | 1 |
| Falha de login | Média | 2 |
| Ajuste visual | Baixa | 3 |

**10 — situação do estoque**, na ordem das faixas:

| produto | quantidade | situacao |
|---|---|---|
| Água | 0 | Esgotado |
| Biscoito | 5 | Baixo estoque |
| Arroz | 30 | OK |

## Prova da 3ª etapa — exercícios 7 a 15 (`sql/05-prova-etapa-03.sql`)

Os enunciados da prova não vieram junto com as respostas; a tabela diz o que cada resposta faz. As respostas são executadas em ordem, no schema `prova_etapa03`.

| Exercício | O que a resposta faz |
|---|---|
| 7 | Cria a tabela `departamentos` (`id` e `nome`, obrigatório) |
| 8 | Cria a tabela `funcionarios` (`id`, `nome`, `salario` e `departamento_id`, obrigatório, único e chave estrangeira para `departamentos`) |
| 9 | Cria `clientes` (`id`, `nome`, `email`) e `pedidos` (`id`, `cliente_id` com chave estrangeira, `valor_total`, `data_pedido`); insere o cliente 3 e o pedido 3 |
| 10 | Insere o pedido 10 do cliente 3 e altera o valor dele para 500,00 |
| 11 | Soma dos valores dos pedidos |
| 12 | Quantidade de pedidos por cliente |
| 13 | Tenta inserir um pedido de um cliente que não existe, e o PostgreSQL recusa por violar a chave estrangeira |
| 14 | Média dos pedidos de janeiro de 2025 (insere um cliente e dois pedidos nessa data) |
| 15 | Domínio do e-mail de cada cliente (o texto depois do `@`) |

Estado dos pedidos depois do exercício 10:

| id | cliente_id | valor_total | data_pedido |
|---|---|---|---|
| 3 | 3 | 250.00 | 2025-12-02 |
| 10 | 3 | 500.00 | 2025-12-02 |

**11 — soma dos pedidos:**

| sum |
|---|
| 750.00 |

**12 — pedidos por cliente:**

| cliente_id | count |
|---|---|
| 3 | 2 |

**13 — resposta do PostgreSQL** ao pedido do cliente 9999, que não existe (no script, o comando e a mensagem estão em comentário, para o script não parar):

```
ERROR:  insert or update on table "pedidos" violates foreign key constraint "pedidos_cliente_id_fkey"
DETAIL:  Key (cliente_id)=(9999) is not present in table "clientes".
```

**14 — média dos pedidos de janeiro de 2025:**

| media_pedidos_janeiro_2025 |
|---|
| 250.00 |

**15 — domínio do e-mail** (nos scripts, o e-mail dos clientes é fictício):

| nome | dominio_email |
|---|---|
| Diego | exemplo.com |
| Diego | exemplo.com |

## Correções aplicadas à resolução

Os arquivos originais foram corrigidos em `resolucao/`. Ao executá-los no PostgreSQL 16, os pontos abaixo apareceram; a coluna da direita diz o que mudou.

| # | Onde | O que foi encontrado | Correção aplicada |
|---|---|---|---|
| 1 | Code Review, itens 1, 4, 11 e 19 | O veredito era "correto", mas a execução mostra o contrário: item 1, devolve o peso em vez do IMC (precedência); item 4, `COUNT` em vez de `SUM`; itens 11 e 19, o espaço vem junto no texto | Veredito trocado para "errado", com a justificativa e o comando corrigido: `peso / (altura * altura)`, `SUM`, `POSITION(' ' IN nome) - 1` e `POSITION(' ' IN nome) + 1` |
| 2 | Code Review, item 2 | A correção trocava `alunos` por `planos`, mas mantinha `a.id = p.id`; o resultado é igual ao correto só porque os ids coincidem nos dados do enunciado | Condição do `JOIN` trocada para `a.plano_id = p.id`, e a justificativa passou a citar a chave estrangeira |
| 3 | Code Review, item 16 | A correção devolvia o primeiro nome com o espaço no final (mesmo ponto do item 11) | `POSITION(' ' IN nome) - 1` |
| 4 | Code Review, item 9 | O comando do enunciado já está certo, e a justificativa ("tabelas não nomeadas corretamente") não se aplica, porque o enunciado informa que os nomes estão corretos | Veredito trocado para "correto", com a justificativa; os apelidos nas colunas foram mantidos como melhoria de leitura |
| 5 | Code Review, item 18 | O comentário citava só a tabela errada, mas a correção também acrescenta a vírgula que faltava, e é ela que causa o erro de execução | Justificativa completa (vírgula e tabela) |
| 6 | Code Review, arquivo todo | O arquivo era de anotações (`#1.`, comentários entre aspas) e não executava; faltavam também as tabelas e os dados do enunciado | Arquivo SQL com `DROP TABLE IF EXISTS`, `CREATE TABLE` e `INSERT` do enunciado, um comentário por item (comando do enunciado, veredito e justificativa) e `;` ao fim de cada comando. Os vereditos que já estavam certos e as suas justificativas foram mantidos |
| 7 | `CASE WHEN`, arquivo todo | Os comandos não terminavam com `;` (o que funciona selecionando um de cada vez no pgAdmin, mas o arquivo inteiro não rodava de uma vez), e as linhas `#1.` a `#5.` não são SQL | `;` ao fim de cada comando, `#N.` virou comentário e `DROP TABLE IF EXISTS` antes de cada `CREATE TABLE` |
| 8 | `CASE WHEN`, exercício 2 | Os textos usados (`Possui email`, `Não possui email`) diferiam dos do enunciado (`Possui e-mail`, `Sem e-mail`) | Textos do enunciado |
| 9 | `CASE WHEN`, exercício 5 | `valor - ((valor * 1.1) - valor)` dá o resultado certo, mas é uma forma indireta de escrever `valor * 0.9` | **Mantido**, porque está correto. A forma direta está como complemento em `sql/04-exercicios-case-when.sql` |
| 10 | `CASE WHEN`, cobertura | O arquivo não tem as respostas dos exercícios 6 a 10 | Resolução de referência na parte 2 do script `04`, marcada como tal |
| 11 | Prova, arquivo todo | Os comandos não terminavam com `;`, e a mensagem de erro do exercício 13 estava no meio do arquivo (entre aspas, fora de comentário), então o arquivo não executava de uma vez | `;` ao fim de cada comando, `DROP TABLE IF EXISTS` das quatro tabelas no início, e o exercício 13 (o comando e a mensagem de erro) em comentário |
| 12 | Prova, exercícios 9 e 14 | Os dados de exemplo usavam o que parece ser um endereço de e-mail pessoal | Trocado por um endereço fictício (`diego@exemplo.com`) |
| 13 | Prova, exercício 8 | `departamento_id` é `unique`, então cada departamento aceita no máximo um funcionário (relação 1:1); um segundo funcionário no mesmo departamento é recusado (`duplicate key value violates unique constraint "funcionarios_departamento_id_key"`). Se o enunciado pedia que um departamento tivesse vários funcionários, o `unique` não deveria estar lá; como o enunciado não veio no zip, não dá para saber | **Mantido**, por falta do enunciado. Conferir com ele |

## Como executar

### pgAdmin

1. Conecte-se ao servidor e abra a **Query Tool** no banco `postgres`.
2. Execute o comando de `00-criar-bancos.sql` (selecione a linha e pressione F5). O `CREATE DATABASE` não pode ser enviado junto com outros comandos.
3. Abra a Query Tool no banco `aula_code_review`, cole o conteúdo de cada script (`01`, `02`, ...) e execute tudo (F5). O pgAdmin mostra no painel de resultados apenas a **última** consulta; para ver as outras, selecione cada `select` e execute-o sozinho.

### psql

```bash
psql -U postgres -f sql/00-criar-bancos.sql
psql -U postgres -d aula_code_review -f sql/01-code-review-tabelas-e-dados.sql
psql -U postgres -d aula_code_review -f sql/02-code-review-comandos-do-enunciado.sql
psql -U postgres -d aula_code_review -f sql/03-code-review-resolucao-e-revisao.sql
psql -U postgres -d aula_code_review -f sql/04-exercicios-case-when.sql
psql -U postgres -d aula_code_review -f sql/05-prova-etapa-03.sql
```

Os arquivos de `resolucao/` também podem ser executados direto em um banco de testes (cada um recria as suas tabelas; como `clientes` e `alunos` aparecem em mais de um deles, a ordem de execução importa pouco, mas cada arquivo apaga e recria as tabelas de mesmo nome). Os scripts `01`, `04` e `05` começam com `drop schema ... cascade` e recriam o seu schema, então podem ser executados de novo sem erro. Os scripts `02` e `03` usam as tabelas do `01` (o `03` recria a cópia `alunos_demo` a cada execução). Para consultar as tabelas de uma parte no pgAdmin, use o schema correspondente (por exemplo, `set search_path to code_review;` e depois `select * from alunos;`).

Os resultados que dependem do dia (item 10 do Code Review) foram gerados em 12/12/2026.

## Referências

- Material da aula: enunciados do professor Saulo Morais (pasta [`material/`](material/)).
- PostgreSQL Documentation — [Precedência de operadores](https://www.postgresql.org/docs/16/sql-syntax-lexical.html#SQL-PRECEDENCE).
- PostgreSQL Documentation — [Expressões condicionais (`CASE`)](https://www.postgresql.org/docs/16/functions-conditional.html).
- PostgreSQL Documentation — [Funções e operadores de strings](https://www.postgresql.org/docs/16/functions-string.html).
- PostgreSQL Documentation — [Funções e operadores de data e hora](https://www.postgresql.org/docs/16/functions-datetime.html).
- PostgreSQL Documentation — [Funções agregadas](https://www.postgresql.org/docs/16/functions-aggregate.html).

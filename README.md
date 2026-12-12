# Banco de Dados I

Atividades, exercícios e scripts SQL da disciplina de **Banco de Dados I** do curso de **Engenharia de Software** da **FANS — Faculdade de Nova Serrana** (Nova Serrana, MG). O material de cada aula fica em uma pasta própria, com os arquivos originais (slides e enunciados), os scripts SQL testados e um README que explica o contexto, os conceitos e como executar.

## Sobre a disciplina

Disciplina cursada no **2º período**, com o professor **Saulo Morais**. Introdução à modelagem e à linguagem de bancos de dados relacionais, usando o **PostgreSQL** como SGBD e o **pgAdmin** como ferramenta gráfica. Os diagramas são feitos no **draw.io**.

## Aulas

| Aula | Tema | Conteúdo |
|---|---|---|
| [01](aula-01-introducao-e-ddl/) | Introdução a banco de dados e DDL | Modelo relacional, PostgreSQL, ERD, tipos de dados, padrões de nomes, `CREATE` / `ALTER` / `DROP`, `NOT NULL`; atividade da tabela `funcionarios` e lista de 8 exercícios de DDL |
| [02](aula-02-dml/) | DML: inserir e consultar dados | `INSERT`, `SELECT`, `WHERE`, `LIKE` e `ORDER BY`; diagrama ER, banco `aula_dml` e lista de 13 exercícios |
| [03](aula-03-fk-e-inner-join/) | Chave estrangeira (FK) e `INNER JOIN` | Relacionamentos 1:N, 1:1 e N:N, tabela de junção, chave primária composta, alias e ações em cascata; exercícios dos slides e lista de 15 exercícios |
| [04](aula-04-delete-e-update/) | `DELETE` e `UPDATE` | Remover e alterar registros, `WHERE` como trava de segurança, boas práticas, `DELETE` com chave estrangeira; atividades dos slides e questões 6 a 10 da prova da 1ª etapa |
| [05](aula-05-funcoes-agregadas/) | Funções agregadas, `GROUP BY` e `HAVING` | Tipo `SERIAL`, `COUNT`, `SUM`, `AVG`, `MIN` e `MAX`, agrupamento e filtro de grupos; atividade do sistema de vendas online (diagrama ER, tabelas, dados e 6 consultas), com a resolução corrigida e lista de 10 exercícios |
| [06](aula-06-normalizacao/) | Normalização (1FN, 2FN e 3FN) | Redundância e anomalias, dependências parciais e transitivas; 4 exemplos e 3 exercícios dos slides, e respostas dos exercícios 6, 7 e 9 da prova da 2ª etapa |
| [07](aula-07-funcoes-internas/) | Funções internas | Funções matemáticas (`CEIL`, `FLOOR`, `ROUND`, `POWER`, `SQRT`), de strings, de data e hora (`AGE`, `EXTRACT`) e condicionais (`CASE`, `COALESCE`, `NULLIF`); exemplos e exercícios dos slides |
| [08](aula-08-code-review/) | Code Review e `CASE WHEN` | Revisão de 20 consultas SQL (certo ou errado, justificativa e correção), 10 exercícios de `CASE WHEN` e respostas dos exercícios 7 a 15 da prova da 3ª etapa |

As aulas 01 a 08 cobrem todo o material da disciplina. *A tabela é atualizada a cada aula adicionada ao repositório.*

## Estrutura

```
banco-de-dados-I/
├── README.md
├── aula-01-introducao-e-ddl/
│   ├── README.md        # contexto, conceitos, atividades e como executar
│   ├── material/        # slides e enunciados originais (PDF)
│   └── sql/             # scripts SQL, numerados na ordem de execução
├── aula-02-dml/
│   ├── README.md
│   ├── material/        # slides
│   ├── diagrama/        # diagrama ER
│   ├── resolucao/       # respostas dos exercícios (SQL e Word)
│   ├── resolucao-original/  # arquivos como foram feitos na aula, antes das correções
│   └── sql/             # scripts SQL executáveis
├── aula-03-fk-e-inner-join/
│   ├── README.md
│   ├── material/            # slides, lista de exercícios e errata dos slides
│   ├── diagrama/            # diagrama ER (PNG e draw.io)
│   ├── resolucao/           # respostas dos exercícios (SQL e Word), corrigidas
│   ├── resolucao-original/  # arquivos como foram feitos na aula, antes das correções
│   └── sql/                 # scripts SQL executáveis
├── aula-04-delete-e-update/
│   ├── README.md
│   ├── material/            # slides e errata dos slides
│   ├── resolucao/           # respostas da prova, com a questão 9 corrigida
│   ├── resolucao-original/  # arquivos como foram feitos na aula, antes das correções
│   └── sql/                 # scripts SQL executáveis
├── aula-05-funcoes-agregadas/
│   ├── README.md
│   ├── material/            # slides, lista de exercícios e errata dos slides
│   ├── diagrama/            # diagrama ER (PNG e draw.io)
│   ├── resolucao/           # resolução da aula, corrigida
│   ├── resolucao-original/  # arquivos como foram feitos na aula, antes das correções
│   └── sql/                 # scripts SQL executáveis
├── aula-06-normalizacao/
│   ├── README.md
│   ├── material/            # slides e errata dos slides
│   ├── resolucao/           # respostas da prova da 2ª etapa, corrigidas
│   ├── resolucao-original/  # arquivos como foram feitos na aula, antes das correções
│   └── sql/                 # scripts SQL executáveis
├── aula-07-funcoes-internas/
│   ├── README.md
│   ├── material/            # slides e errata dos slides
│   ├── resolucao/           # respostas dos exercícios, corrigidas
│   ├── resolucao-original/  # arquivos como foram feitos na aula, antes das correções
│   └── sql/                 # scripts SQL executáveis
└── aula-08-code-review/
    ├── README.md
    ├── material/            # enunciados e errata
    ├── resolucao/           # respostas dos exercícios e da prova, corrigidas
    ├── resolucao-original/  # arquivos como foram feitos na aula, antes das correções
    └── sql/                 # scripts SQL executáveis
```

## Como usar

1. Instale o [PostgreSQL](https://www.postgresql.org/download/) (os scripts foram testados na versão 16) e, se quiser uma interface gráfica, o [pgAdmin](https://www.pgadmin.org/).
2. Entre na pasta da aula e leia o `README.md` dela: ele traz a ordem de execução dos scripts, tanto pelo pgAdmin quanto pelo `psql`.
3. Os scripts de cada aula criam bancos de teste próprios (por exemplo, `aula01`, `aula_ddl`, `aula_dml`, `aula_fk`, `aula_delete_update`, `vendas_online`, `aula_normalizacao`, `aula_funcoes_internas` e `aula_code_review`), sem tocar em outros bancos do servidor.

## Convenções do repositório

- Uma pasta por aula, nomeada `aula-NN-tema`.
- Scripts SQL numerados (`00-`, `01-`, ...) na ordem em que devem ser executados.
- Material original em `material/`, sem alterações; respostas dos exercícios em `resolucao/` (já corrigidas). Quando houve correção, os arquivos originais, como foram feitos na aula, ficam preservados em `resolucao-original/`, para comparação.
- Nenhuma senha ou dado de conexão é guardado no repositório.

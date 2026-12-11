# Banco de Dados I

Atividades, exercícios e scripts SQL da disciplina de **Banco de Dados I** do curso de **Engenharia de Software** da **FANS — Faculdade de Nova Serrana** (Nova Serrana, MG). O material de cada aula fica em uma pasta própria, com os arquivos originais (slides e enunciados), os scripts SQL testados e um README que explica o contexto, os conceitos e como executar.

## Sobre a disciplina

Disciplina cursada no **2º período**, com o professor **Saulo Morais**. Introdução à modelagem e à linguagem de bancos de dados relacionais, usando o **PostgreSQL** como SGBD e o **pgAdmin** como ferramenta gráfica. Os diagramas são feitos no **draw.io**.

## Aulas

| Aula | Tema | Conteúdo |
|---|---|---|
| [01](aula-01-introducao-e-ddl/) | Introdução a banco de dados e DDL | Modelo relacional, PostgreSQL, ERD, tipos de dados, padrões de nomes, `CREATE` / `ALTER` / `DROP`, `NOT NULL`; atividade da tabela `funcionarios` e lista de 8 exercícios de DDL |
| [02](aula-02-dml/) | DML: inserir e consultar dados | `INSERT`, `SELECT`, `WHERE`, `LIKE` e `ORDER BY`; diagrama ER, banco `aula_dml` e lista de 13 exercícios |

*A tabela é atualizada a cada aula adicionada ao repositório.*

## Estrutura

```
banco-de-dados-I/
├── README.md
├── aula-01-introducao-e-ddl/
│   ├── README.md        # contexto, conceitos, atividades e como executar
│   ├── material/        # slides e enunciados originais (PDF)
│   └── sql/             # scripts SQL, numerados na ordem de execução
└── aula-02-dml/
    ├── README.md
    ├── material/        # slides
    ├── diagrama/        # diagrama ER
    ├── resolucao-original/   # respostas entregues, sem alterações
    └── sql/             # scripts SQL executáveis
```

## Como usar

1. Instale o [PostgreSQL](https://www.postgresql.org/download/) (os scripts foram testados na versão 16) e, se quiser uma interface gráfica, o [pgAdmin](https://www.pgadmin.org/).
2. Entre na pasta da aula e leia o `README.md` dela: ele traz a ordem de execução dos scripts, tanto pelo pgAdmin quanto pelo `psql`.
3. Os scripts de cada aula criam bancos de teste próprios (por exemplo, `aula01`, `aula_ddl` e `aula_dml`), sem tocar em outros bancos do servidor.

## Convenções do repositório

- Uma pasta por aula, nomeada `aula-NN-tema`.
- Scripts SQL numerados (`00-`, `01-`, ...) na ordem em que devem ser executados.
- Material original em `material/`, sem alterações; respostas entregues em `resolucao-original/`, quando existirem, também sem alterações.
- Nenhuma senha ou dado de conexão é guardado no repositório.

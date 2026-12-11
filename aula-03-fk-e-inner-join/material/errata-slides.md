# Errata dos slides — Aula 03 (FK e INNER JOIN)

Os slides do professor (`slides-aula-03-foreign-key.pdf`) foram mantidos **sem alterações**. Este arquivo lista os pontos em que o código dos slides não executa como está no PostgreSQL 16 e traz a versão corrigida de cada um. Os scripts de [`../sql/`](../sql/) já usam o código corrigido. Os números são as páginas do PDF.

| Página | Problema | Correção |
|---|---|---|
| 7, 10 | Os `create table` terminam com `)` sem `;`. Com vários comandos enviados juntos, o PostgreSQL precisa do `;` para separá-los | Terminar cada comando com `;` |
| 8 | O 2º e o 3º `insert into pedidos` estão sem a palavra `values` (`insert into pedidos (2, '2025-08-02', 1)`): erro de sintaxe | Ver o bloco 1 abaixo |
| 8, 11 | Apóstrofo curvo em `'Marcela’` (`unterminated quoted string`) | Usar a aspa simples reta `'` |
| 11 | Aspas curvas `‘MG12345678’`, `‘044.557.989-99’` etc.: erro de sintaxe | Usar a aspa simples reta `'` |
| 16 | `clientes.nomefrom pedidos` (sem espaço antes do `from`) gera erro de sintaxe | Ver o bloco 2 abaixo |
| 21 | Em `matriculas` a coluna aparece como `clientes_id`, mas o diagrama (p. 20), a consulta (p. 23) e o `primary key` da p. 26 usam `alunos_id` | Chamar a coluna de `alunos_id` |
| 26 | A coluna `clientes_id` não existe quando o `primary key (alunos_id, disciplinas_id)` é declarado: `column "alunos_id" named in key does not exist` | Ver o bloco 3 abaixo |
| 14 | "Alguns SGBDs usam índices automáticos em FKs": no **PostgreSQL isto não ocorre** (só a chave primária e o `unique` criam índice) | Se a consulta for frequente, criar o índice: `create index on pedidos (cliente_id);` |

## Bloco 1 — inserts do exemplo 1:N (p. 8)

```sql
insert into clientes values (1, 'Saulo');
insert into clientes values (2, 'Marcela');

insert into pedidos values (1, '2025-08-01', 1);   -- sucesso
insert into pedidos values (2, '2025-08-02', 1);   -- sucesso
insert into pedidos values (3, '2025-08-03', 3);   -- erro: o cliente 3 não existe
```

## Bloco 2 — INNER JOIN (p. 16)

```sql
select pedidos.id, pedidos.data, clientes.nome
from pedidos
inner join clientes on clientes.id = pedidos.cliente_id;

select pedidos.id, pedidos.data, clientes.nome
from pedidos
inner join clientes on pedidos.cliente_id = clientes.id;
```

## Bloco 3 — N:N com chave primária composta (p. 21 e 26)

```sql
create table alunos (
    id integer primary key,
    nome varchar
);

create table disciplinas (
    id integer primary key,
    nome varchar
);

create table matriculas (
    data date,
    alunos_id integer not null references alunos(id),
    disciplinas_id integer not null references disciplinas(id),
    primary key (alunos_id, disciplinas_id)
);
```

A versão com `id` próprio (p. 21), também com `alunos_id`, está em [`../sql/01-exemplos-dos-slides.sql`](../sql/01-exemplos-dos-slides.sql).

# Errata dos slides — Aula 04 (DELETE e UPDATE)

Os slides do professor (`slides-aula-04-delete-e-update.pdf`) foram mantidos **sem alterações**. Este arquivo lista os exemplos que não executam no PostgreSQL 16 e traz a versão corrigida. Os scripts de [`../sql/`](../sql/) já usam o código corrigido. Os números são as páginas do PDF.

| Página | Exemplo no slide | Problema | Correção |
|---|---|---|---|
| 3 | `UPDATE funcionarios SET salario = salario * 1.10 WHERE setor = 'TI’;` | O apóstrofo que fecha `'TI'` é o curvo (`’`), gerado pelo editor de slides: `ERROR: unterminated quoted string at or near "'TI’"` | Usar a aspa simples reta `'` nos dois lados |
| 3 | `UPDATE produtos SET preco_vista = 50.00, SET preco_prazo = 60.90 WHERE id = 100;` | O segundo `SET` é inválido: `ERROR: syntax error at or near "preco_prazo"`, isto é, o banco para na coluna que vem depois do segundo `SET`. A sintaxe mostrada no próprio slide usa um só `SET` | Um único `SET`, com as atribuições separadas por vírgula |

## Versão corrigida

```sql
UPDATE funcionarios SET salario = salario * 1.10 WHERE setor = 'TI';

UPDATE produtos SET preco_vista = 50.00, preco_prazo = 60.90 WHERE id = 100;
```

## Observação sobre o texto dos slides

- Página 1: `DELETE FROM nome_da_tabela;` (sem `WHERE`) apaga **todas** as linhas; a tabela em si continua existindo. O comando que remove a tabela é o `DROP TABLE`.
- Páginas 2 e 4: as atividades pedem para gerar os `INSERT` com o ChatGPT. O repositório traz uma resolução de referência com dados fictícios em [`../sql/02-atividades-dos-slides.sql`](../sql/02-atividades-dos-slides.sql).

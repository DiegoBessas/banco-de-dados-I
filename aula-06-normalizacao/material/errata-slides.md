# Errata dos slides — Aula 06 (Normalização)

Os slides do professor (`slides-aula-06-normalizacao.pdf`) foram mantidos **sem alterações**. Os slides desta aula não trazem código SQL (as tabelas são imagens), então os pontos abaixo são de texto e de modelagem. Os números são as páginas do PDF.

| Página | O que está no slide | Observação | Como ler |
|---|---|---|---|
| 9 | "Segunda Forma Normal (**1FN**) quando:" | O título diz 2FN e o texto entre parênteses diz 1FN | É um erro de digitação: o certo é "Segunda Forma Normal (2FN)" |
| 10 | "NomeProduto **depente** apenas de ProdutoID" | Erro de digitação | "depende" |
| 10 | Problemas listados: a chave é composta e `NomeProduto` depende só de `ProdutoID` | A lista está incompleta: `Preço` também depende só de `ProdutoID`, e `Cliente` depende só de `PedidoID`. A solução da página 11 separa as três tabelas (`Pedidos`, `Produtos` e `ItensPedido`), ou seja, trata os três atributos, mas o texto da página 10 cita só um | As dependências parciais da tabela são: `PedidoID` → `Cliente` e `ProdutoID` → `NomeProduto` e `Preço` |
| 8 | `Telefones(Cliente, Telefone)` liga os telefones ao pedido pelo **nome** do cliente | O nome não identifica uma pessoa (dois clientes chamados "João" teriam os telefones misturados), e não dá para criar chave estrangeira para `Pedidos.Cliente`, que não é único (o mesmo cliente pode fazer vários pedidos). Para o exemplo didático, a ideia de separar os telefones em outra tabela (1:N) está certa | Na prática, o cliente teria um `id` próprio, e `telefones` e `pedidos` apontariam para ele (versão recomendada em `../sql/01-exemplos-dos-slides.sql`, exemplo 2) |
| 13 e 14 | A tabela da página 13 mostra a cidade "Rio de **Jan.**"; a da página 14 mostra "Rio de **Janeiro**" | A mesma cidade está escrita de dois jeitos, e a tabela normalizada (3FN) não deveria mudar um dado só por ser normalizada | É um descuido na imagem. Por coincidência, é o tipo de inconsistência que a 3FN evita (o exemplo 4 de `../sql/01-exemplos-dos-slides.sql` mostra isso) |
| 18 | Exercício 3: `FornecedorID` 1 e 3 são ambos "TecnoShop", cada um com um produto | Se `FornecedorID` fosse o identificador do fornecedor, o mesmo fornecedor teria dois ids. Na tabela, ele identifica a linha (fornecedor + produto) | A resposta pedida (dependência transitiva `Produto` → `Categoria`) vale nos dois casos. Uma variante com tabela de junção está em `../sql/02-exercicios-dos-slides.sql` |
| 6 e 8 | Imagens das tabelas | Na página 6, a tabela de junção tem traços ("--") sobrando à direita, e na página 8 há um balão com o texto "Normalização" cortado sobre o cabeçalho "Telefones" | São restos de captura de tela, sem efeito sobre o conteúdo |
| 5, 6, 7, 8, 10, 11, 13, 14, 16, 17 e 18 | Nomes de colunas como `AlunoID`, `NomeCurso`, `PedidoID` | No PostgreSQL, nomes sem aspas são convertidos para minúsculas (`AlunoID` vira `alunoid`), e o padrão do curso (Aula 01) é minúsculas com "_" | Nos scripts de `../sql/`, os nomes estão no padrão `aluno_id`, `nome_curso`, `pedido_id` |

## Observação sobre o conteúdo

O slide da página 3 diz que veremos "as três [formas normais] mais utilizadas". As definições das páginas 4, 9 e 12 estão corretas e resumem bem a ideia: a 1FN exige valores atômicos, a 2FN elimina dependências parciais da chave composta e a 3FN elimina dependências transitivas.

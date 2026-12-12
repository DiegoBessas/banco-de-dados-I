-- Aula 05 - Atividade prática: sistema de vendas online
-- Entrega 3: script com os dados inseridos (5 clientes, 5 categorias, 10 produtos, pedidos e itens).
-- Banco: vendas_online   (execute depois de 02-vendas-online-tabelas.sql)
--
-- Mesmos dados de ../resolucao-original/sistema_vendas_online.sql. Mudanças:
--   * vírgula entre as linhas do INSERT de pedidos e do INSERT de itens_pedido (faltava; o banco recusava os dois comandos);
--   * ponto e vírgula ao fim de cada comando;
--   * ajuste das sequências (setval) no final, explicado abaixo.
-- Pode ser executado inteiro e repetido (o "truncate" do início esvazia as tabelas e reinicia os ids).

truncate itens_pedido, pedidos, produtos, categorias, clientes restart identity;

INSERT INTO clientes (id, nome, email, endereco) VALUES
(1, 'João Silva', 'joao.silva@email.com', 'Rua A, 123'),
(2, 'Maria Oliveira', 'maria.oliveira@email.com', 'Avenida B, 456'),
(3, 'Carlos Pereira', 'carlos.pereira@email.com', 'Rua C, 789'),
(4, 'Ana Souza', 'ana.souza@email.com', 'Praça D, 101'),
(5, 'Felipe Lima', 'felipe.lima@email.com', 'Rua E, 202');

INSERT INTO categorias (id, nome) VALUES
(1, 'Tênis Esportivos'),
(2, 'Sapatos Sociais'),
(3, 'Botas'),
(4, 'Chinelos e Sandálias'),
(5, 'Calçados Casuais');

INSERT INTO produtos (id, nome, categorias_id, quantidade, preco) VALUES
(1, 'Nike Air Max 270', 1, 50, 750.00),
(2, 'Adidas Ultraboost', 1, 30, 850.00),
(3, 'Mizuno Wave Rider 24', 1, 40, 600.00),
(4, 'Oxford Clássico', 2, 60, 350.00),
(5, 'Sapato Derby', 2, 50, 400.00),
(6, 'Bota Timberland', 3, 35, 800.00),
(7, 'Bota de Couro Dr. Martens', 3, 25, 950.00),
(8, 'Chinelos Havaianas', 4, 100, 30.00),
(9, 'Sandália Anabela', 4, 80, 120.00),
(10, 'Tênis Casual Vans Old Skool', 5, 60, 220.00);

INSERT INTO pedidos (id, data, cliente_id, valor_total) VALUES
(6, '2025-09-05', 5, 1100.00),
(1, '2025-09-01', 1, 2200.00),
(2, '2025-09-02', 2, 1600.00),
(3, '2025-09-03', 3, 800.00),
(4, '2025-09-04', 4, 1300.00),
(5, '2025-09-05', 5, 1100.00);

INSERT INTO itens_pedido (id, pedido_id, produto_id, quantidade, valor_unitario, valor_total) VALUES
(11, 5, 9, 1, 120.00, 120.00),
(1, 1, 1, 1, 750.00, 750.00),  -- Nike Air Max 270
(2, 1, 4, 1, 350.00, 350.00),  -- Oxford Clássico
(3, 2, 2, 1, 850.00, 850.00),  -- Adidas Ultraboost
(4, 2, 5, 1, 400.00, 400.00),  -- Sapato Derby
(5, 3, 6, 1, 800.00, 800.00),  -- Bota Timberland
(6, 3, 8, 1, 30.00, 30.00),    -- Chinelos Havaianas
(7, 4, 7, 1, 950.00, 950.00),  -- Bota de Couro Dr. Martens
(8, 4, 9, 1, 120.00, 120.00),  -- Sandália Anabela
(9, 5, 10, 1, 220.00, 220.00), -- Tênis Casual Vans Old Skool
(10, 5, 8, 1, 30.00, 30.00);   -- Chinelos Havaianas

-- Ajuste das sequências do SERIAL.
-- Como os INSERTs acima informam o id à mão, a sequência de cada tabela continua no valor 1.
-- Sem este ajuste, um INSERT sem id (como os dos slides) tentaria usar o id 1 e falharia com
-- "duplicate key value violates unique constraint". O setval coloca cada sequência no maior id existente.
select setval(pg_get_serial_sequence('clientes', 'id'),      (select max(id) from clientes));
select setval(pg_get_serial_sequence('categorias', 'id'),    (select max(id) from categorias));
select setval(pg_get_serial_sequence('produtos', 'id'),      (select max(id) from produtos));
select setval(pg_get_serial_sequence('pedidos', 'id'),       (select max(id) from pedidos));
select setval(pg_get_serial_sequence('itens_pedido', 'id'),  (select max(id) from itens_pedido));

-- Aula 05 - Atividade prática: sistema de vendas online
-- Entrega 3: script com os dados inseridos (5 clientes, 5 categorias, 10 produtos, 5 pedidos e 11 itens).
-- Banco: vendas_online   (execute depois de 02-vendas-online-tabelas.sql)
--
-- Mesmo conteúdo da seção "Entrega 3" de ../resolucao/sistema_vendas_online.sql.
-- Pode ser executado inteiro e repetido (o "truncate" do início esvazia as tabelas e reinicia os ids).

truncate itens_pedido, pedidos, produtos, categorias, clientes restart identity;

-- O id é gerado pelo serial (1, 2, 3...), na ordem das linhas.
-- Por isso as linhas de cada INSERT seguem a ordem dos ids usados nas chaves estrangeiras abaixo.

INSERT INTO clientes (nome, email, endereco) VALUES
('João Silva', 'joao.silva@email.com', 'Rua A, 123'),             -- id 1
('Maria Oliveira', 'maria.oliveira@email.com', 'Avenida B, 456'), -- id 2
('Carlos Pereira', 'carlos.pereira@email.com', 'Rua C, 789'),     -- id 3
('Ana Souza', 'ana.souza@email.com', 'Praça D, 101'),             -- id 4
('Felipe Lima', 'felipe.lima@email.com', 'Rua E, 202');           -- id 5

INSERT INTO categorias (nome) VALUES
('Tênis Esportivos'),      -- id 1
('Sapatos Sociais'),       -- id 2
('Botas'),                 -- id 3
('Chinelos e Sandálias'),  -- id 4
('Calçados Casuais');      -- id 5

INSERT INTO produtos (nome, categoria_id, quantidade, preco) VALUES
('Nike Air Max 270', 1, 50, 750.00),           -- id 1
('Adidas Ultraboost', 1, 30, 850.00),          -- id 2
('Mizuno Wave Rider 24', 1, 40, 600.00),       -- id 3
('Oxford Clássico', 2, 60, 350.00),            -- id 4
('Sapato Derby', 2, 50, 400.00),               -- id 5
('Bota Timberland', 3, 35, 800.00),            -- id 6
('Bota de Couro Dr. Martens', 3, 25, 950.00),  -- id 7
('Chinelos Havaianas', 4, 100, 30.00),         -- id 8
('Sandália Anabela', 4, 80, 120.00),           -- id 9
('Tênis Casual Vans Old Skool', 5, 60, 220.00);-- id 10

-- 5 pedidos; o valor_total de cada um é a soma dos seus itens (conferido abaixo, na tabela itens_pedido).
INSERT INTO pedidos (data, cliente_id, valor_total) VALUES
('2025-09-01', 1, 1100.00),  -- id 1: 750 + 350
('2025-09-02', 2, 1250.00),  -- id 2: 850 + 400
('2025-09-03', 3, 830.00),   -- id 3: 800 + 30
('2025-09-04', 4, 1070.00),  -- id 4: 950 + 120
('2025-09-05', 5, 370.00);   -- id 5: 220 + 30 + 120

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, valor_unitario, valor_total) VALUES
(1, 1, 1, 750.00, 750.00),  -- id 1:  Nike Air Max 270
(1, 4, 1, 350.00, 350.00),  -- id 2:  Oxford Clássico
(2, 2, 1, 850.00, 850.00),  -- id 3:  Adidas Ultraboost
(2, 5, 1, 400.00, 400.00),  -- id 4:  Sapato Derby
(3, 6, 1, 800.00, 800.00),  -- id 5:  Bota Timberland
(3, 8, 1, 30.00, 30.00),    -- id 6:  Chinelos Havaianas
(4, 7, 1, 950.00, 950.00),  -- id 7:  Bota de Couro Dr. Martens
(4, 9, 1, 120.00, 120.00),  -- id 8:  Sandália Anabela
(5, 10, 1, 220.00, 220.00), -- id 9:  Tênis Casual Vans Old Skool
(5, 8, 1, 30.00, 30.00),    -- id 10: Chinelos Havaianas
(5, 9, 1, 120.00, 120.00);  -- id 11: Sandália Anabela

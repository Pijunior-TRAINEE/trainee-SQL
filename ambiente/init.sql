-- Criação das tabelas da base de exemplo (Cafeteria Pi)
CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    cidade VARCHAR(60) NOT NULL,
    data_cadastro DATE NOT NULL
);

CREATE TABLE produtos (
    id_produto SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL
);

CREATE TABLE vendas (
    id_venda SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL REFERENCES clientes(id_cliente),
    id_produto INT NOT NULL REFERENCES produtos(id_produto),
    quantidade INT NOT NULL,
    valor_total DECIMAL(10, 2) NOT NULL,
    data_venda DATE NOT NULL
);

-- Inserção de clientes (IDs 7 e 8 ficam sem compras inicialmente para testes de LEFT JOIN)
INSERT INTO clientes (nome, email, cidade, data_cadastro) VALUES
('Ana Souza', 'ana.souza@email.com', 'Belo Horizonte', '2026-01-10'),
('Bruno Lima', 'bruno.lima@email.com', 'Contagem', '2026-01-15'),
('Carla Mendes', 'carla.mendes@email.com', 'Belo Horizonte', '2026-02-02'),
('Diego Ferreira', 'diego.ferreira@email.com', 'Nova Lima', '2026-02-14'),
('Eduarda Rocha', 'eduarda.rocha@email.com', 'Belo Horizonte', '2026-03-01'),
('Felipe Alves', 'felipe.alves@email.com', 'Betim', '2026-03-12'),
('Gabriela Costa', 'gabriela.costa@email.com', 'Belo Horizonte', '2026-04-05'),
('Henrique Dias', 'henrique.dias@email.com', 'Contagem', '2026-04-20');

-- Inserção de produtos (4 Bebidas, 3 Salgados, 3 Doces)
INSERT INTO produtos (nome, categoria, preco) VALUES
('Café Expresso', 'Bebidas', 7.50),
('Cappuccino Cremoso', 'Bebidas', 13.00),
('Suco Natural de Laranja', 'Bebidas', 11.00),
('Chá Gelado de Pêssego', 'Bebidas', 16.50),
('Pão de Queijo Recheado', 'Salgados', 9.00),
('Croissant de Frango', 'Salgados', 14.50),
('Empada de Palmito', 'Salgados', 12.00),
('Bolo de Cenoura com Chocolate', 'Doces', 13.50),
('Brownie de Chocolate Belga', 'Doces', 16.00),
('Torta de Limão', 'Doces', 18.00);

-- Inserção de vendas históricas
INSERT INTO vendas (id_cliente, id_produto, quantidade, valor_total, data_venda) VALUES
(1, 1, 2, 15.00, '2026-05-01'),
(1, 5, 3, 27.00, '2026-05-01'),
(2, 2, 1, 13.00, '2026-05-02'),
(2, 6, 2, 29.00, '2026-05-02'),
(3, 8, 2, 27.00, '2026-05-03'),
(3, 3, 2, 22.00, '2026-05-03'),
(1, 9, 2, 32.00, '2026-05-04'),
(4, 10, 2, 36.00, '2026-05-05'),
(5, 1, 4, 30.00, '2026-05-06'),
(5, 7, 2, 24.00, '2026-05-06'),
(6, 4, 2, 33.00, '2026-05-07'),
(3, 2, 3, 39.00, '2026-05-08'),
(1, 10, 1, 18.00, '2026-05-09'),
(4, 6, 3, 43.50, '2026-05-10');
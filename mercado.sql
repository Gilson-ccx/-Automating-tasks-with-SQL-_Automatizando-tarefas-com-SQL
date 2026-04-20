/* Este projeto é uma demonstração simples de como construir um banco de dados para um minimercado, utilizando SQL (MySQL).
Ele foi pensado para iniciantes que estão aprendendo sobre modelagem de dados e controle de estoque.

O objetivo é criar um banco de dados básico capaz de:

Armazenar produtos
Controlar estoque
Registrar movimentações (entradas e saídas)
Gerenciar fornecedores
Controlar validade de produtos por lote */

-- Bem... O primeiro passo é criar um banco de dados com base no problema proposto

CREATE DATABASE mercadinho;
USE mercadinho;

-- Agora vamos criar tabelas para o banco de dados minimercado_vieira;

CREATE TABLE fornecedores(
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100),
telefone VARCHAR(20),
email VARCHAR(100)
);

CREATE TABLE produtos(
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
codigo_barras VARCHAR(13), --  13 números (padrão de varejo no Brasil)
categoria VARCHAR(50),
preco_compra DECIMAL(10,2),
preco_venda DECIMAL(10,2),
estoque_atual INT DEFAULT 0,
estoque_minimo INT DEFAULT 5
);

CREATE TABLE lotes(
id INT AUTO_INCREMENT PRIMARY KEY,
produto_id INT,
quantidade INT,
data_validade DATE,
data_entrada DATE,
FOREIGN KEY(produto_id) REFERENCES produtos(id)
);

CREATE TABLE movimentacoes(
id INT AUTO_INCREMENT PRIMARY KEY,
produto_id INT,
tipo ENUM("entrada", "saída"),
quantidade INT,
data_movimentacao DATETIME DEFAULT CURRENT_TIMESTAMP,
observacao TEXT,
FOREIGN KEY(produto_id) REFERENCES produtos(id)
);

-- automação para controle de estoque
-- trigger do mysql que mantém o estoque atualizado automaticamente

DELIMITER $$

CREATE TRIGGER atualizar_estoque
AFTER INSERT ON movimentacoes
FOR EACH ROW
BEGIN
    IF NEW.tipo = 'entrada' THEN
        UPDATE produtos
        SET estoque_atual = estoque_atual + NEW.quantidade
        WHERE id = NEW.produto_id;
    ELSE
        UPDATE produtos
        SET estoque_atual = estoque_atual - NEW.quantidade
        WHERE id = NEW.produto_id;
    END IF;
END$$

DELIMITER ;

-- inserido dados nas tabelas

INSERT INTO produtos (nome, codigo_barras, categoria, preco_compra, preco_venda, estoque_atual, estoque_minimo) VALUES
('Arroz 5kg', '789100000001', 'Alimentos', 18.50, 25.90, 50, 10),
('Feijão 1kg', '789100000002', 'Alimentos', 6.00, 8.50, 40, 10),
('Leite Integral', '789100000003', 'Laticínios', 3.50, 5.00, 60, 15),
('Óleo de Soja', '789100000004', 'Alimentos', 5.20, 7.50, 30, 8),
('Macarrão', '789100000005', 'Alimentos', 2.00, 3.50, 80, 20),
('Café 500g', '789100000006', 'Bebidas', 8.00, 12.00, 25, 5),
('Açúcar 1kg', '789100000007', 'Alimentos', 3.00, 4.80, 70, 15),
('Refrigerante 2L', '789100000008', 'Bebidas', 5.50, 8.00, 45, 10),
('Pão de Forma', '789100000009', 'Padaria', 4.00, 6.50, 20, 5),
('Margarina 500g', '789100000010', 'Laticínios', 4.50, 6.80, 35, 10);

INSERT INTO lotes (produto_id, quantidade, data_validade, data_entrada) VALUES
(1, 20, '2026-05-10', '2026-03-20'),
(2, 15, '2026-04-15', '2026-03-18'),
(3, 30, '2026-04-05', '2026-03-22'),
(4, 10, '2026-06-01', '2026-03-21'),
(5, 25, '2026-07-10', '2026-03-19'),
(6, 12, '2026-05-25', '2026-03-17'),
(7, 40, '2026-08-01', '2026-03-20'),
(8, 18, '2026-04-02', '2026-03-22'),
(9, 10, '2026-03-28', '2026-03-23'),
(10, 22, '2026-05-30', '2026-03-21');

INSERT INTO movimentacoes (produto_id, tipo, quantidade, observacao) VALUES
(1, 'entrada', 20, 'Compra fornecedor'),
(2, 'entrada', 15, 'Reposição estoque'),
(3, 'saida', 5, 'Venda diária'),
(4, 'saida', 2, 'Venda diária'),
(5, 'entrada', 25, 'Compra semanal'),
(6, 'saida', 3, 'Venda diária'),
(7, 'saida', 4, 'Produto vencido - perda'),
(8, 'entrada', 18, 'Compra fornecedor'),
(9, 'saida', 2, 'Venda diária'),
(10, 'saida', 1, 'Produto avariado - perda');

INSERT INTO fornecedores (nome, telefone, email) VALUES
('Distribuidora Alimentos Brasil', '79999990001', 'contato@alimentosbrasil.com'),
('Fornecedor Bom Preço', '79999990002', 'vendas@bompreco.com'),
('Laticínios Nordeste', '79999990003', 'contato@laticiniosne.com'),
('Atacado Sergipe', '79999990004', 'atendimento@atacadose.com'),
('Distribuidora Central', '79999990005', 'central@distribuidora.com'),
('Mercantil Brasil', '79999990006', 'vendas@mercantil.com'),
('Fornecedor Econômico', '79999990007', 'eco@fornecedor.com'),
('Alimentos Nordeste', '79999990008', 'contato@alimentosne.com'),
('Rede Atacadista', '79999990009', 'rede@atacado.com'),
('Super Distribuição', '79999990010', 'super@distribuicao.com');

-- os dados apresentados acima são INVENTADOS!!!



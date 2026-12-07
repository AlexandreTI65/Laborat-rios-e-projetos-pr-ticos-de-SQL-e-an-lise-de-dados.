
CREATE DATABASE IF NOT EXISTS vendas_lab2_db;

USE vendas_lab2_db;

USE vendas_lab2_db;

CREATE TABLE produtos (
    id_produto INT PRIMARY KEY,
    nome_produto VARCHAR(100),
    preco DECIMAL(10, 2)
);

INSERT INTO produtos (id_produto, nome_produto, preco)
VALUES
(1001, 'Produto A', 20.00),
(1002, 'Produto B', 30.00),
(1003, 'Produto C', 40.00),
(1004, 'Produto D', 50.00);

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nome_cliente VARCHAR(100)
);

INSERT INTO clientes (id_cliente, nome_cliente)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Bob Johnson'),
(104, 'Alice Brown'),
(105, 'Mary Davis');


CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY,
    data_pedido DATE,
    id_cliente INT,
    id_produto INT,
    quantidade INT,
    total DECIMAL(10, 2),

    FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),

    FOREIGN KEY (id_produto)
        REFERENCES produtos(id_produto)
);

INSERT INTO pedidos
(id_pedido, data_pedido, id_cliente, id_produto, quantidade, total)
VALUES
(1, '2023-12-01', 101, 1001, 10, 200.00),
(2, '2023-12-02', 102, 1002, 5, 150.00),
(3, '2023-12-03', 103, 1001, 3, 60.00),
(4, '2023-12-03', 104, 1003, 8, 240.00),
(5, '2023-12-05', 101, 1001, 15, 300.00),
(6, '2023-12-06', 102, 1004, 7, 350.00),
(7, '2023-12-07', 103, 1002, 6, 180.00),
(8, '2023-12-08', 104, 1003, 10, 400.00),
(9, '2023-12-09', 105, 1001, 12, 240.00);
USE vendas_lab2_db;

SELECT * FROM produtos;
SELECT * FROM clientes;
SELECT * FROM pedidos;
SELECT clientes.nome_cliente,
       SUM(pedidos.total) AS total_vendas
FROM pedidos
INNER JOIN clientes
    ON pedidos.id_cliente = clientes.id_cliente
GROUP BY clientes.nome_cliente;
SELECT produtos.nome_produto,
       SUM(pedidos.quantidade) AS quantidade_total
FROM pedidos
INNER JOIN produtos
    ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.nome_produto
ORDER BY quantidade_total DESC
LIMIT 1;
SELECT produtos.nome_produto,
       SUM(pedidos.total) AS receita_total
FROM pedidos
INNER JOIN produtos
    ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.nome_produto;
SELECT data_pedido,
       COUNT(id_pedido) AS total_pedidos
FROM pedidos
GROUP BY data_pedido;

SELECT clientes.nome_cliente,
       SUM(pedidos.total) AS total_vendas
FROM pedidos
INNER JOIN clientes
    ON pedidos.id_cliente = clientes.id_cliente
GROUP BY clientes.nome_cliente
ORDER BY total_vendas DESC
LIMIT 3;

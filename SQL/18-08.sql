CREATE DATABASE INNER18;
USE INNER18;

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(100),
    cidade VARCHAR(100),
    estado VARCHAR(2)
);

CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY,
    id_cliente INT,
    produto VARCHAR(100),
    categoria VARCHAR(50),
    valor DECIMAL(10,2),
    data_pedido DATE,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);


INSERT INTO clientes (id_cliente, nome, cidade, estado) VALUES
(1, 'Ana Silva', 'São Paulo', 'SP'),
(2, 'Bruno Souza', 'Campinas', 'SP'),
(3, 'Carla Oliveira', 'Santos', 'SP'),
(4, 'Diego Santos', 'Rio de Janeiro', 'RJ'),
(5, 'Elisa Costa', 'Belo Horizonte', 'MG'),
(6, 'Felipe Lima', 'Curitiba', 'PR'),
(7, 'Gabriela Alves', 'São Paulo', 'SP'),
(8, 'Henrique Rocha', 'Salvador', 'BA');

INSERT INTO pedidos
(id_pedido, id_cliente, produto, categoria, valor, data_pedido) VALUES
(101, 1, 'Notebook', 'Informática', 3500.00, '2026-08-01'),
(102, 2, 'Mouse', 'Informática', 80.00, '2026-08-02'),
(103, 1, 'Teclado', 'Informática', 150.00, '2026-08-03'),
(104, 3, 'Monitor', 'Informática', 1200.00, '2026-08-04'),
(105, 4, 'Celular', 'Telefonia', 2500.00, '2026-08-05'),
(106, 5, 'Fone de ouvido', 'Áudio', 300.00, '2026-08-06'),
(107, 2, 'Webcam', 'Informática', 250.00, '2026-08-07'),
(108, 6, 'Smartwatch', 'Eletrônicos', 900.00, '2026-08-08'),
(109, 1, 'Impressora', 'Informática', 1800.00, '2026-08-09'),
(110, 7, 'Tablet', 'Eletrônicos', 2200.00, '2026-08-10'),
(111, 4, 'Carregador', 'Telefonia', 120.00, '2026-08-11'),
(112, 5, 'Caixa de som', 'Áudio', 450.00, '2026-08-12');



SELECT clientes.nome, pedidos.produto
FROM clientes
INNER JOIN pedidos
    ON clientes.id_cliente = pedidos.id_cliente;






-- ////////////////////
-- Básico ////////////
-- //////////////////

-- 1. Mostre o nome do cliente e o produto comprado.
SELECT clientes.nome, pedidos.produto
FROM clientes
INNER JOIN pedidos
    ON clientes.id_cliente = pedidos.id_cliente;

-- 2. Mostre o nome do cliente, o produto e o valor do pedido.
SELECT clientes.nome, pedidos.produto, pedidos.valor
FROM clientes
INNER JOIN pedidos
ON clientes.ID_cliente = pedidos.ID_cliente;

-- 3. Mostre o nome do cliente, a cidade e o produto comprado.
SELECT clientes.nome, clientes.cidade, pedidos.produto
FROM clientes
INNER JOIN pedidos
    ON clientes.id_cliente = pedidos.id_cliente;

-- 4. Mostre o nome do cliente e a data do pedido.
SELECT clientes.nome, pedidos.data_pedido
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente;

-- 5. Mostre o nome do cliente, o produto e a categoria.
SELECT clientes.nome, pedidos.produto, pedidos.categoria
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente;

-- ////////////////////
-- Intermediário /////
-- //////////////////

-- 6. Mostre apenas os clientes que compraram produtos com valor maior que R$ 1.000.
SELECT clientes.nome, pedidos.valor
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
WHERE valor > 1000;

-- 7. Mostre os clientes que compraram produtos da categoria Informática.
SELECT clientes.nome, pedidos.produto, pedidos.categoria
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
WHERE pedidos.categoria = "Informática";

-- 8. Mostre os pedidos realizados por clientes do estado de SP.
SELECT clientes.nome, clientes.estado, pedidos.produto
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
WHERE clientes.estado = "SP";

-- 9. Mostre o nome do cliente e o produto, ordenando pelo valor do pedido do maior para o menor.
SELECT clientes.nome, pedidos.produto, pedidos.valor
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
ORDER BY pedidos.valor desc;

-- 10. Mostre os clientes que compraram Notebook, Monitor ou Tablet.
SELECT clientes.nome, pedidos.produto
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
WHERE pedidos.produto IN ('Notebook', 'Monitor', 'Tablet');

-- 11. Mostre os clientes cujo nome começa com a letra A.
SELECT clientes.nome
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
where clientes.nome like "A%";

-- 12. Mostre os pedidos realizados entre os dias 01/08/2026 e 08/08/2026.
SELECT pedidos.produto, pedidos.data_pedido
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
WHERE pedidos.data_pedido BETWEEN '2026-08-01' AND '2026-08-08';

-- 13. Mostre o nome do cliente e o valor dos pedidos cujo valor esteja entre R$ 200 e R$ 1.000.
SELECT clientes.nome, pedidos.valor
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
where pedidos.valor between 200 and 1000;

-- 14. Mostre os clientes de São Paulo que fizeram pedidos acima de R$ 1.000.
SELECT clientes.nome, pedidos.valor, clientes.cidade
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
where pedidos.valor > 1000 AND clientes.cidade = 'São Paulo';

-- ////////////////////
-- Desafio ///////////
-- //////////////////

-- 15. Mostre o nome do cliente e o total gasto por cada cliente.
SELECT clientes.id_cliente, clientes.nome, sum(pedidos.valor) as Valor_gasto
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
group by clientes.id_cliente;

-- 16. Mostre o nome do cliente e a quantidade de pedidos realizados por ele.
SELECT clientes.nome, COUNT(clientes.nome) AS Quantidade_Pedidos
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
group by clientes.id_cliente
ORDER BY Quantidade_Pedidos DESC;

-- 17. Mostre apenas os clientes que fizeram mais de um pedido.
SELECT clientes.id_cliente, clientes.nome, count(pedidos.id_cliente) as QTD_pedidos
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
group by pedidos.id_cliente
having QTD_pedidos > 1;

-- 18. Mostre o cliente que realizou o pedido de maior valor.
SELECT clientes.id_cliente, clientes.nome, MAX(pedidos.valor) as Maior_Valor
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
GROUP BY clientes.id_cliente
LIMIT 1;

-- 19. Mostre o total de vendas por categoria.
SELECT pedidos.categoria, sum(pedidos.valor) as total_vendas
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
group by pedidos.categoria;

-- 20. Mostre o nome do cliente, cidade e total gasto, mas apenas para clientes que gastaram mais de R$ 1.000 no total.
SELECT clientes.id_cliente, clientes.nome, clientes.cidade, SUM(pedidos.valor) as Total_Clientes
FROM clientes
INNER JOIN pedidos
ON clientes.id_cliente = pedidos.id_cliente
GROUP BY clientes.id_cliente
HAVING Total_Clientes > 1000 
ORDER BY Total_Clientes DESC;

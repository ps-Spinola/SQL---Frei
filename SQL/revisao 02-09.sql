CREATE DATABASE loja1;
USE loja1;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    cidade VARCHAR(100)
);

CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    produto VARCHAR(100),
    preco DECIMAL(10,2)
);

CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    id_produto INT,
    quantidade INT,

    -- CHAVE ESTRANGEIRA PARA CLIENTES
    FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),

    -- CHAVE ESTRANGEIRA PARA PRODUTOS
    FOREIGN KEY (id_produto)
        REFERENCES produtos(id_produto)
);

INSERT INTO clientes (nome, cidade)
VALUES
('João', 'São Paulo'),
('Maria', 'Curitiba'),
('Pedro', 'Rio de Janeiro');


INSERT INTO produtos (produto, preco)
VALUES
('Notebook', 3500.00),
('Mouse', 80.00),
('Teclado', 150.00);


INSERT INTO pedidos (id_cliente, id_produto, quantidade)
VALUES
(1, 1, 2),
(1, 2, 1),
(2, 3, 1),
(3, 1, 1);


-- 1
SELECT c.nome, pro.produto, p.quantidade
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
INNER JOIN produtos AS pro
ON pro.id_produto = p.id_produto;

-- 2
SELECT c.nome, pro.produto, p.quantidade
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
INNER JOIN produtos AS pro
ON pro.id_produto = p.id_produto
WHERE nome = 'João';

-- 3
SELECT c.nome, c.cidade, p.quantidade
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
WHERE cidade = 'São Paulo';

-- 4
SELECT c.nome, pro.produto, pro.preco
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
INNER JOIN produtos AS pro
ON pro.id_produto = p.id_produto
WHERE preco > 100;

-- 5
SELECT c.nome, pro.produto, pro.preco
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
INNER JOIN produtos AS pro
ON pro.id_produto = p.id_produto
WHERE preco BETWEEN 100 AND 3000;

-- 6
SELECT c.nome, pro.produto, p.quantidade
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
INNER JOIN produtos AS pro
ON pro.id_produto = p.id_produto
WHERE quantidade BETWEEN 1 AND 2;

-- 7
SELECT c.nome, pro.produto
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
INNER JOIN produtos AS pro
ON pro.id_produto = p.id_produto
WHERE nome LIKE 'm%';

-- 8
SELECT c.nome, pro.produto
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
INNER JOIN produtos AS pro
ON pro.id_produto = p.id_produto
WHERE pro.produto LIKE '%te%';

-- 9
SELECT c.nome, pro.produto, pro.preco
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
INNER JOIN produtos AS pro
ON pro.id_produto = p.id_produto
WHERE pro.produto LIKE '%te%';

-- 10
SELECT c.nome, pro.produto, c.cidade
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
INNER JOIN produtos AS pro
ON pro.id_produto = p.id_produto
WHERE c.cidade IN ('São Paulo', 'Curitiba', 'Rio de Janeiro');

-- 11
SELECT c.nome, pro.produto, pro.preco, p.quantidade
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
INNER JOIN produtos AS pro
ON pro.id_produto = p.id_produto
WHERE pro.preco BETWEEN 50 AND 4000
ORDER BY pro.preco ASC;

-- 12
SELECT c.nome, pro.produto, pro.preco, p.quantidade
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
INNER JOIN produtos AS pro
ON pro.id_produto = p.id_produto
WHERE c.cidade = 'São Paulo'
AND pro.preco BETWEEN 100 AND 4000;

-- 13
SELECT c.nome, pro.produto, c.cidade
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
INNER JOIN produtos AS pro
ON pro.id_produto = p.id_produto
WHERE c.nome LIKE 'p%';

-- 14
SELECT c.nome, c.cidade, pro.produto, pro.preco, p.quantidade 
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
INNER JOIN produtos AS pro
ON pro.id_produto = p.id_produto
WHERE pro.preco BETWEEN 50 AND 4000
AND c.nome LIKE '%a%'
ORDER BY pro.preco DESC;


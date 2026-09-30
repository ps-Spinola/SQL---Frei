CREATE DATABASE livraria2;
USE livraria2;

CREATE TABLE pedidos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    livro VARCHAR(100),
    genero VARCHAR(50),
    cliente VARCHAR(50),
    quantidade INT,
    preco DECIMAL(10,2),
    cidade VARCHAR(50),
    data_pedido DATE
);


INSERT INTO pedidos (livro, genero, cliente, quantidade, preco, cidade, data_pedido)
VALUES
('Dom Casmurro', 'Romance', 'Ana', 2, 45.00, 'São Paulo', '2026-03-01'),
('1984', 'Ficção', 'Carlos', 1, 60.00, 'Rio de Janeiro', '2026-03-02'),
('O Hobbit', 'Fantasia', 'Julia', 3, 75.00, 'Curitiba', '2026-03-03'),
('A Revolução dos Bichos', 'Ficção', 'Marcos', 2, 40.00, 'Campinas', '2026-03-04'),
('Harry Potter', 'Fantasia', 'Ana', 1, 90.00, 'São Paulo', '2026-03-05'),
('Percy Jackson', 'Fantasia', 'Carlos', 4, 55.00, 'Rio de Janeiro', '2026-03-06'),
('It: A Coisa', 'Terror', 'Julia', 2, 80.00, 'Curitiba', '2026-03-07'),
('Drácula', 'Terror', 'Marcos', 1, 50.00, 'Campinas', '2026-03-08'),
('Orgulho e Preconceito', 'Romance', 'Ana', 5, 35.00, 'São Paulo', '2026-03-09'),
('O Iluminado', 'Terror', 'Carlos', 2, 70.00, 'Rio de Janeiro', '2026-03-10'),
('Senhor dos Anéis', 'Fantasia', 'Julia', 1, 120.00, 'Curitiba', '2026-03-11'),
('Verity', 'Suspense', 'Marcos', 3, 65.00, 'Campinas', '2026-03-12'),
('Código Da Vinci', 'Suspense', 'Ana', 2, 58.00, 'São Paulo', '2026-03-13'),
('A Cabana', 'Drama', 'Carlos', 1, 48.00, 'Rio de Janeiro', '2026-03-14'),
('Coraline', 'Fantasia', 'Julia', 2, 52.00, 'Curitiba', '2026-03-15');

-- EXERCÍCIOS
SELECT * FROM pedidos;

-- 1.
-- Liste todos os livros e preços em ordem crescente de preço.
SELECT livro, preco FROM pedidos
ORDER BY preco ASC;

-- 2.
-- Liste os clientes em ordem alfabética.
SELECT cliente
FROM pedidos
GROUP BY cliente
ORDER BY cliente ASC;

-- 3.
-- Mostre o maior preço cadastrado na tabela.
SELECT MAX(preco)
AS Maior
FROM pedidos;

-- 4.
-- Mostre o menor preço cadastrado.
SELECT MIN(preco)
AS Menor
FROM pedidos;

-- 5.
-- Calcule a média de preços dos livros.
SELECT ROUND(AVG(preco),2)
AS Média_de_Preços
FROM pedidos; 

-- 6.
-- Mostre a soma total das quantidades vendidas.
SELECT SUM(quantidade)
AS Soma_Total_Qtd
FROM pedidos;

-- 7.
-- Conte quantos pedidos foram realizados.
SELECT COUNT(id)
AS Qtd_Pedidos
FROM pedidos;

-- 8.
-- Liste a quantidade total comprada por cliente usando GROUP BY.
SELECT cliente, SUM(quantidade)
AS Qtd_Por_Cliente
FROM pedidos
GROUP BY cliente;

-- 9.
-- Mostre o valor médio dos livros por gênero.
SELECT genero, ROUND(AVG(preco),2)
AS Valor_Médio_Gênero
FROM pedidos
GROUP BY genero;

-- 10.
-- Liste o maior preço de livro por gênero.
SELECT genero, MAX(preco)
AS Maior_Preco
FROM pedidos
GROUP BY genero
ORDER BY Maior_Preco DESC;

-- 11.
-- Mostre quantos pedidos cada cidade realizou.
SELECT cidade, COUNT(quantidade)
AS Pedidos_Cidade
FROM pedidos
GROUP BY cidade
ORDER BY Pedidos_Cidade DESC;

-- 12.
-- Liste o total arrecadado por cliente usando:
-- SUM(quantidade * preco)
-- Ordene do maior para o menor valor arrecadado.
SELECT cliente, SUM(quantidade * preco)
AS Total_Cliente
FROM pedidos
GROUP BY cliente
ORDER BY Total_Cliente DESC;

-- 13.
-- Mostre a quantidade total vendida de cada livro.
SELECT livro, SUM(quantidade)
AS Total_Livro
FROM pedidos
GROUP BY livro
ORDER BY Total_Livro DESC;

-- 14.
-- Liste os gêneros e o total de livros vendidos em cada um,
-- ordenando da maior para a menor quantidade.
SELECT genero, SUM(quantidade)
AS Total_Livros_Gênero
FROM pedidos
GROUP BY genero
ORDER BY Total_Livros_Gênero DESC;

-- 15.
-- Mostre a média de preços dos livros por cidade
-- e ordene pelo maior valor médio.
SELECT cidade, ROUND(AVG(preco),2)
AS Média_Preço
FROM pedidos
GROUP BY cidade
ORDER BY Média_Preço DESC;

-- 16.
-- Liste todos os livros com preço maior que 60.
SELECT livro, preco
FROM pedidos
WHERE preco > 60;

-- 17.
-- Mostre os pedidos realizados na cidade de São Paulo.
SELECT *
FROM pedidos
WHERE cidade = "São Paulo" ;

-- 18.
-- Liste os livros do gênero Fantasia.
SELECT livro, genero 
FROM pedidos
WHERE genero = "Fantasia";

-- 19.
-- Mostre os pedidos realizados entre '2026-03-05' e '2026-03-12'.
SELECT *
FROM pedidos
WHERE data_pedido BETWEEN '2026-03-05' AND '2026-03-12';

-- 20.
-- Liste os livros com preço entre 50 e 80.
SELECT livro, preco
FROM pedidos
WHERE preco BETWEEN 50 AND 80;
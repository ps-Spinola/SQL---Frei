create database depoisdaprova;
use depoisdaprova;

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

-- Exercícios SQL - Tabela PEDIDOS
-- 1. Listar os livros com preço entre R$ 50 e R$ 80.
-- Utilize BETWEEN
select * from pedidos
where preco between 50 and 80;

-- 2. Mostrar todos os pedidos realizados na cidade de São Paulo.
-- Utilize WHERE
SELECT * FROM pedidos
WHERE cidade = 'São Paulo';

-- 3. Exibir os livros do gênero Fantasia com preço superior a R$ 60.
-- Utilize WHERE e AND
select * from pedidos
where genero = 'Fantasia' and preco > 60;

-- 4. Mostrar os pedidos realizados entre os dias 05/03/2026 e 12/03/2026.
-- Utilize BETWEEN para datas
SELECT * FROM pedidos
WHERE data_pedido BETWEEN '2026-03-05' AND '2026-03-12';

-- 5. Listar os clientes que compraram mais de 2 livros em um único pedido.
-- Utilize WHERE
select * from pedidos
where quantidade > 2;

-- 6. Exibir a quantidade total de livros vendidos por cliente.
-- Utilize GROUP BY e SUM
SELECT cliente, SUM(quantidade)
AS Qtd_Cliente
FROM pedidos
GROUP BY cliente
ORDER BY Qtd_Cliente DESC;

-- 7. Mostrar apenas os clientes que compraram mais de 5 livros no total.
-- Utilize GROUP BY e HAVING
SELECT cliente, SUM(quantidade) AS Qtd_Cliente
FROM pedidos
GROUP BY cliente
having Qtd_Cliente > 5
ORDER BY Qtd_Cliente DESC;

-- 8. Calcular a média de preço dos livros por gênero.
-- Utilize GROUP BY e AVG
SELECT genero, ROUND(AVG(preco),2)
AS Média_Gênero
FROM pedidos
GROUP BY genero
ORDER BY Média_Gênero DESC;

-- 9. Mostrar apenas os gêneros cuja média de preço seja maior que R$ 60.
-- Utilize GROUP BY e HAVING
select genero, round(avg(preco),2) as mediaPreco from pedidos
group by genero 
having mediaPreco > 60;

-- 10. Exibir o faturamento total por cidade.
-- Utilize SUM(QUANTIDADE * PRECO)
SELECT cidade, SUM(QUANTIDADE * PRECO)
AS Faturamento_Total
FROM pedidos
GROUP BY cidade
ORDER BY Faturamento_Total DESC;

-- 11. Mostrar apenas as cidades cujo faturamento ultrapasse R$ 500.
-- Utilize GROUP BY e HAVING
select cidade, sum(quantidade * preco) as faturamento from pedidos
group by cidade 
having faturamento > 100;


-- 12. Contar quantos pedidos foram realizados por gênero.
-- Utilize COUNT e GROUP BY
SELECT genero, COUNT(quantidade)
AS Pedidos_Gênero
FROM pedidos
GROUP BY genero
ORDER BY Pedidos_Gênero DESC;

-- 13. Mostrar apenas os gêneros com mais de 3 pedidos registrados.
-- Utilize HAVING
select genero, count(id) as Qtd_pedidos from pedidos
group by genero
having Qtd_pedidos > 3;

-- 14. Exibir o maior preço de livro de cada gênero.
-- Utilize MAX e GROUP BY
SELECT genero, MAX(preco)
AS Maior_Preco
FROM pedidos
GROUP BY genero
ORDER BY Maior_Preco DESC;

-- 15. Mostrar os clientes cujo gasto total esteja entre R$ 400 e R$ 600.
-- Utilize SUM, GROUP BY e HAVING com BETWEEN
select cliente, sum(quantidade * preco) as gasto_cliente from pedidos
group by cliente
having gasto_cliente between 400 and 600;

-- //////////////////
-- Desafio Extra ///
-- ////////////////

-- 16. Exibir:
-- Cliente
-- Quantidade total comprada
-- Valor total gasto
-- Mostrando apenas clientes que:
-- Compraram mais de 5 livros;
-- Gastaram mais de R$ 450;
-- Ordene do maior gasto para o menor.
select cliente, sum(quantidade) as Qtd_total, sum(quantidade * preco) as Total_pago from pedidos
group by cliente 
having Qtd_total > 5 and Total_pago > 450
order by Total_pago desc;

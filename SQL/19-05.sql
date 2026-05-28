CREATE DATABASE empresa3;
USE empresa3;

CREATE TABLE vendas (
    id_venda INT PRIMARY KEY AUTO_INCREMENT,
    produto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    vendedor VARCHAR(100) NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    valor_venda DECIMAL(10,2) NOT NULL,
    data_venda DATE,
    cidade varchar(100),
    forma_pagamento varchar(100)
);
drop table vendas;

INSERT INTO vendas (produto, categoria, vendedor, quantidade, preco_unitario, valor_venda, data_venda, cidade, forma_pagamento)
VALUES

('Headset Gamer HyperX', 'Informática', 'Lucas', 3, 450.00, 1350.00, '2026-05-11', 'São Paulo', 'Pix'),
('Notebook Lenovo', 'Informática', 'Fernanda', 1, 4200.00, 4200.00, '2026-05-11', 'Rio de Janeiro', 'Cartão'),
('Geladeira Brastemp', 'Eletrodomésticos', 'Carlos', 2, 3100.00, 6200.00, '2026-05-12', 'Curitiba', 'Boleto'),
('Fogão 5 Bocas', 'Eletrodomésticos', 'Ana', 1, 1800.00, 1800.00, '2026-05-12', 'Campinas', 'Pix'),
('Air Fryer Mondial', 'Eletrodomésticos', 'Marina', 4, 500.00, 2000.00, '2026-05-12', 'São Paulo', 'Cartão'),
('HD Externo 1TB', 'Informática', 'Lucas', 6, 380.00, 2280.00, '2026-05-13', 'Sorocaba', 'Pix'),
('Smart TV Samsung 65"', 'Eletrônicos', 'Carlos', 2, 4500.00, 9000.00, '2026-05-13', 'São Paulo', 'Cartão'),
('Ventilador Arno', 'Eletrodomésticos', 'Fernanda', 5, 250.00, 1250.00, '2026-05-14', 'Belo Horizonte', 'Pix'),
('PlayStation 5', 'Eletrônicos', 'Lucas', 2, 4200.00, 8400.00, '2026-05-14', 'Rio de Janeiro', 'Cartão'),
('Xbox Series X', 'Eletrônicos', 'Ana', 1, 3900.00, 3900.00, '2026-05-14', 'Campinas', 'Pix'),
('Câmera Canon', 'Eletrônicos', 'Marina', 2, 2800.00, 5600.00, '2026-05-15', 'São Paulo', 'Boleto'),
('Mesa Gamer', 'Móveis', 'Carlos', 3, 950.00, 2850.00, '2026-05-15', 'Curitiba', 'Cartão'),
('Notebook Acer Nitro', 'Informática', 'Fernanda', 2, 5200.00, 10400.00, '2026-05-16', 'São Paulo', 'Pix'),
('Mouse Logitech', 'Informática', 'Lucas', 8, 120.00, 960.00, '2026-05-16', 'Santos', 'Pix'),
('Armário Multiuso', 'Móveis', 'Ana', 2, 700.00, 1400.00, '2026-05-16', 'Campinas', 'Cartão'),
('Tablet Samsung', 'Eletrônicos', 'Carlos', 4, 1600.00, 6400.00, '2026-05-17', 'São Paulo', 'Pix'),
('Monitor Samsung 27"', 'Informática', 'Marina', 3, 1400.00, 4200.00, '2026-05-17', 'Sorocaba', 'Cartão'),
('Cadeira Gamer', 'Móveis', 'Lucas', 2, 1500.00, 3000.00, '2026-05-18', 'Rio de Janeiro', 'Boleto'),
('Micro-ondas Electrolux', 'Eletrodomésticos', 'Fernanda', 3, 850.00, 2550.00, '2026-05-18', 'Belo Horizonte', 'Pix'),
('Smartwatch Apple', 'Eletrônicos', 'Ana', 5, 2300.00, 11500.00, '2026-05-19', 'São Paulo', 'Cartão'),
('SSD Kingston 1TB', 'Informática', 'Carlos', 7, 600.00, 4200.00, '2026-05-19', 'Curitiba', 'Pix'),
('Lavadora Brastemp', 'Eletrodomésticos', 'Marina', 1, 3500.00, 3500.00, '2026-05-19', 'São Paulo', 'Boleto'),
('Router TP-Link', 'Informática', 'Lucas', 4, 300.00, 1200.00, '2026-05-20', 'Campinas', 'Pix'),
('Home Theater LG', 'Eletrônicos', 'Fernanda', 2, 2700.00, 5400.00, '2026-05-20', 'Rio de Janeiro', 'Cartão'),
('Poltrona Reclinável', 'Móveis', 'Carlos', 1, 2200.00, 2200.00, '2026-05-20', 'São Paulo', 'Cartão');

SELECT * FROM vendas;

-- 1. Soma total dos valores vendidos
SELECT vendedor, SUM(valor_venda)
as Soma_Total_Vendas
FROM vendas
GROUP BY vendedor; 

-- 2. Média de valor dos produtos
select produto, round(avg(preco_unitario),2) as Preço_dos_produtos from vendas
group by produto;

-- 3. Maior valor de venda
SELECT MAX(valor_venda) 
AS Maior_Valor
FROM vendas;

-- 4. Menor valor de venda
select min(valor_venda) as Menor_valor from vendas;

-- 5. Quantidade de registros
SELECT vendedor, COUNT(id_venda)
AS Quantidade_Registros
FROM vendas
GROUP BY vendedor;

-- 6. Quantidade total de produtos vendidos
select categoria, count(quantidade) as Total_vendido from vendas
group by categoria;

-- 7. Média de quantidade vendida
SELECT AVG(quantidade)
AS Média_Quantidade
FROM vendas;

-- 8. Total vendido por vendedor
SELECT vendedor, SUM(valor_venda)
AS Total_vendido
FROM vendas
GROUP BY vendedor;

-- 9. Quantidade de vendas por vendedor
select vendedor, count(quantidade) as Total_vendido_por_vendedor from vendas
group by vendedor;

-- 10. Maior valor vendido por vendedor
select vendedor, max(valor_venda) as Maior_valor_vendedor from vendas
group by vendedor;

-- 11. Menor valor por categoria
SELECT categoria, MIN(valor_venda)
AS Menor_valor
FROM vendas
GROUP BY categoria;

-- 12. Média de preços por categoria
select categoria, round(avg(valor_venda),2) as Média_valor from vendas
group by categoria;

-- 13. Total de produtos vendidos por categoria
SELECT categoria, SUM(quantidade) 
AS Total_vendidos
FROM vendas
GROUP BY categoria;

-- 14. Quantidade de produtos diferentes
select categoria, count(distinct produto) as Quantidade_dos_produtos from vendas
group by categoria;

-- 15. Total arrecadado em Informática
SELECT categoria, SUM(valor_venda)
AS  Total_Informática
FROM vendas
GROUP BY categoria
HAVING categoria = 'Informática';

-- 16. Total vendido maior que 3000
SELECT produto, SUM(valor_venda)
AS Total_Venda
FROM vendas
GROUP BY produto
having Total_venda > 3000;

-- 17. Média de vendas por vendedor
select vendedor, round(avg(quantidade),2) as venda_vendedor from vendas
group by vendedor;

-- 18. Soma das quantidades por vendedor
SELECT vendedor, SUM(quantidade)
AS Soma_Quantidade
FROM vendas
GROUP BY vendedor 
ORDER BY soma_quantidade ASC;

-- 19. Categoria com maior total de vendas
select categoria, sum(quantidade) as Maior_quantidade from vendas
group by categoria
order by Maior_quantidade desc
limit 1;

-- 20. Vendedor com maior número de vendas
SELECT vendedor, SUM(quantidade)
AS Quantidade_de_Vendas
FROM vendas
GROUP BY vendedor
ORDER BY Quantidade_de_Vendas DESC
LIMIT 1;

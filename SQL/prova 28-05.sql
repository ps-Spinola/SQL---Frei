create database livraria01;
use livraria01;

-- NOVA TABELA: PEDIDOS DE UMA LIVRARIA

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


-- 1.
-- Liste todos os livros e preços em ordem crescente de preço.
select livro, preco from pedidos
order by preco asc;

-- 2.
-- Liste os clientes em ordem alfabética.
select cliente from pedidos
order by cliente asc;

-- 3.
-- Mostre o maior preço cadastrado na tabela.
select max(preco) as Maior_preco from pedidos;

-- 4.
-- Mostre o menor preço cadastrado.
select min(preco) as Menor_preco from pedidos;

-- 5.
-- Calcule a média de preços dos livros.
select round(avg(preco),2) as Media_preco from pedidos;

-- 6.
-- Mostre a soma total das quantidades vendidas.
select sum(quantidade) as Total_quantidade from pedidos;

-- 7.
-- Conte quantos pedidos foram realizados.
select count(id) as Total_pedidos from pedidos;

-- 8.
-- Liste a quantidade total comprada por cliente usando GROUP BY.
select cliente, max(quantidade) as Quantidade_comprada from pedidos
group by cliente;

-- 9.
-- Mostre o valor médio dos livros por gênero.
select genero, round(avg(preco),2) as Media_valor from pedidos
group by genero;

-- 10.
-- Liste o maior preço de livro por gênero.
select genero, max(preco) as Maior_valor from pedidos
group by genero;

-- 11.
-- Mostre quantos pedidos cada cidade realizou.
select cidade, count(id) as Quantidade_pedidos from pedidos
group by cidade;

-- 12.
-- Liste o total arrecadado por cliente usando:
-- SUM(quantidade * preco)
-- Ordene do maior para o menor valor arrecadado.
select cliente, sum(quantidade * preco) as Quantidade_arrecadado_cliente from pedidos
group by cliente;

-- 13.
-- Mostre a quantidade total vendida de cada livro.
select livro, sum(quantidade) as Quantidade_livro from pedidos
group by livro;

-- 14.
-- Liste os gêneros e o total de livros vendidos em cada um,
-- ordenando da maior para a menor quantidade.
select genero, sum(quantidade) as Quantidade_livros from pedidos
group by genero
order by Quantidade_livros desc;

-- 15.
-- Mostre a média de preços dos livros por cidade
-- e ordene pelo maior valor médio.
select cidade, round(avg(preco),2) as Media_livro_cidade from pedidos
group by cidade
order by Media_livro_cidade desc;



-- 16.
-- Liste todos os livros com preço maior que 60.
select * from pedidos
where preco > 60;

-- 17.
-- Mostre os pedidos realizados na cidade de São Paulo.
select * from pedidos
where cidade = 'São Paulo';

-- 18.
-- Liste os livros do gênero Fantasia.
select * from pedidos
where genero = 'Fantasia';

-- 19.
-- Mostre os pedidos realizados entre '2026-03-05' e '2026-03-12'.
select * from pedidos
where data_pedido between '2026-03-05' and '2026-03-12';

-- 20.
-- Liste os livros com preço entre 50 e 80.
select * from pedidos
where preco between 50 and 80;
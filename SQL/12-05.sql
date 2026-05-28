CREATE DATABASE empresa1;
USE empresa1;

CREATE TABLE produtos(
	id int auto_increment primary key,
    Nome Varchar (100),
    Marca varchar(100),
    Categoria Varchar(100),
    Preço int,
    Estoque int
);

INSERT INTO produtos (Nome, Marca, Categoria, Preço, Estoque)
VALUES
('Smartphone Galaxy S23', 'Samsung', 'Eletrônicos', 4500, 15),
('iPhone 14 Pro', 'Apple', 'Eletrônicos', 7200, 8),
('Monitor 24 Pol', 'LG', 'Informática', 850, 12),
('Notebook Dell Inspiron', 'Dell', 'Informática', 3800, 5),
('Mouse Sem Fio', 'Logitech', 'Informática', 45, 20),
('Teclado Mecânico', 'Razer', 'Informática', 250, 0),
('Console PlayStation 5', 'Sony', 'Games', 3990, 4),
('Jogo Elden Ring', 'FromSoftware', 'Games', 250, 25),
('Tablet Galaxy Tab', 'Samsung', 'Eletrônicos', 1200, 2),
('Monitor UltraWide', 'LG', 'Informática', 1500, 10),
('Smart TV 55', 'Samsung', 'Eletrônicos', 2800, 6),
('Microfone Condensador', 'HyperX', 'Eletrônicos', 180, 3),
('Cabo HDMI 2.0', 'Pix', 'Eletrônicos', 30, 50),
('Memória RAM 16GB', 'Kingston', 'Informática', 400, 9),
('MacBook Pro', 'Apple', 'Informática', 12000, 3);

-- 1. Liste todos os produtos.
SELECT * FROM produtos;

-- 2. Mostre apenas o nome e o preço dos produtos.
select Nome, Preço from produtos;

-- 3. Liste os produtos com preço maior que 100.
SELECT * FROM produtos
WHERE preço > 100;

-- 4. Mostre os produtos com estoque menor que 10.
select * from produtos
where Estoque < 10;

-- 5. Liste os produtos da categoria "Eletrônicos".
SELECT * FROM produtos
WHERE categoria = 'Eletrônicos';

-- 6. Mostre os produtos da marca Samsung.
select * from produtos
WHERE marca = 'Samsung';

-- 7. Liste os produtos com preço entre 50 e 500.
select * from produtos
where Preço between 50 and 500;

-- 8. Mostre os produtos cujo estoque seja igual a 0 ou menor que 5.
SELECT * FROM produtos
WHERE estoque = 0 OR estoque < 5;

-- 9. Liste os produtos da categoria "Informática" e da marca Dell.
select * from produtos
where Categoria = 'Informática' and Marca = 'Dell';

-- 10. Mostre os produtos que pertencem às categorias: Eletrônicos, Informática ou Games.
SELECT * FROM produtos
WHERE categoria = 'Eletrônicos' OR categoria = 'Informática' OR categoria = 'Games';

-- 11. Liste os produtos cujo nome começa com a letra "M".
select * from produtos
where nome like 'M%';

-- 12. Mostre os produtos cujo nome termina com "Pro".
SELECT * FROM produtos
WHERE nome LIKE '%pro';

-- 13. Liste os produtos que possuem a palavra "Note" no nome.
select * from produtos
where nome like '%note%';

-- 14. Mostre os produtos com preço maior que 1000 e estoque maior que 3.
SELECT * FROM produtos
WHERE preço > 1000 AND estoque = 3;

-- 15. Liste os produtos da marca LG ou Samsung.
select * from produtos
where marca = 'LG' or marca = 'Samsung';








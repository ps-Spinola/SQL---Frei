Create database hj;
use hj;

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(50),
    idade INT,
    cidade VARCHAR(50)
);

INSERT INTO clientes (id_cliente, nome, idade, cidade) VALUES
(1, 'Ana', 22, 'São Paulo'),
(2, 'Carlos', 25, 'Curitiba'),
(3, 'Marcos', 28, 'Rio de Janeiro'),
(4, 'Juliana', 30, 'Belo Horizonte'),
(5, 'Fernanda', 35, 'São Paulo'),
(6, 'Roberto', 40, 'Curitiba'),
(7, 'Lucas', 25, 'Rio de Janeiro'),
(8, 'Beatriz', 28, 'Belo Horizonte'),
(9, 'Pedro', 30, 'São Paulo'),
(10, 'Mariana', 35, 'Curitiba'),
(11, 'João', 22, 'Rio de Janeiro'),
(12, 'Gabriela', 28, 'São Paulo'),
(13, 'Rafael', 40, 'Belo Horizonte'),
(14, 'Camila', 25, 'Curitiba'),
(15, 'Daniel', 30, 'Rio de Janeiro');

CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY,
    id_cliente INT,
    produto VARCHAR(50),
    valor DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

INSERT INTO pedidos (id_pedido, id_cliente, produto, valor) VALUES
(1, 1, 'Notebook', 900),
(2, 2, 'Mouse', 80),
(3, 3, 'Teclado', 120),
(4, 4, 'Mesa', 500),
(5, 5, 'Monitor', 3500),
(6, 6, 'Notebook', 4000),
(7, 1, 'Mouse', 120),
(8, 2, 'Mesa', 700),
(9, 3, 'Notebook', 900),
(10, 4, 'Cadeira', 500),
(11, 5, 'Monitor', 4000),
(12, 6, 'Mouse', 80),
(13, 7, 'Notebook', 3500),
(14, 8, 'Mesa', 900),
(15, 9, 'Teclado', 120),
(16, 10, 'Notebook', 700),
(17, 11, 'Mouse', 500),
(18, 12, 'Monitor', 3500),
(19, 13, 'Mesa', 900),
(20, 14, 'Notebook', 4000),
(21, 15, 'Cadeira', 700);


-- 1. Liste todos os clientes que moram em São Paulo ou Curitiba.
select * from clientes
where cidade = "São Paulo" or cidade = "Curitiba";

-- 2. Liste os clientes que têm idade 22 ou 25.
select * from clientes
where idade between 22 and 25;

-- 3. Liste todos os pedidos dos produtos Notebook ou Mouse.
select * from pedidos
where produto = "Notebook" or produto = "Mouse";

-- 4. Liste os pedidos com valores 80 ou 120.
select * from pedidos
where valor = 80 or valor = 120;

-- 5. Liste apenas os nomes dos clientes Ana e Carlos.
select * from clientes
where nome = "Ana" or nome = "Carlos";

-- 6. Liste clientes que moram em Rio de Janeiro ou Belo Horizonte.
select * from clientes
where cidade = "Rio de Janeiro" or cidade = "Belo Horizonte";

-- 7. Liste todos os pedidos feitos pelos clientes 1 e 2.
select * from pedidos
where id_cliente = 1 or id_cliente = 2;

-- 8. Liste os produtos que são Mesa ou Cadeira.
select * from pedidos
where produto = "Mesa" or produto = "Cadeira";

-- 9. Liste clientes com idade 28, 30 ou 35.
select * from clientes 
where idade = 28 or idade = 30 or idade = 35;

-- 10. Liste pedidos com valor 500 ou 700.
select * from pedidos
where valor = 500 or valor = 700;

-- 11. Liste clientes que NÃO moram em São Paulo ou Curitiba.
select * from clientes
where not cidade = "São Paulo" or cidade = "Curitiba";

-- 12. Liste pedidos que NÃO são dos produtos Mouse ou Teclado.
select * from pedidos
where not produto = "Mouse" or "Teclado";

-- 13. Liste clientes que NÃO se chamam Ana ou Marcos.
select * from clientes 
where not nome = "Ana" or "Marcos";

-- 14. Liste pedidos feitos pelos clientes 3, 4 e 5.
select * from pedidos
where id_cliente = 3 or id_cliente = 4 or id_cliente = 5;

-- 15. Liste clientes que NÃO têm idade 22 ou 25.
select * from clientes
where not idade between 22 and 25;

-- 16. Liste os produtos e valores dos pedidos com valor 900 ou 3500.
select produto, valor from pedidos
where valor = 900 or valor = 3500;

-- 17. Liste nome e cidade dos clientes que moram em São Paulo ou Belo Horizonte.
select nome, cidade from clientes
where not cidade = "São Paulo" or cidade = "Belo Horizonte";

-- 18. Liste pedidos que NÃO foram feitos pelos clientes 1 e 2.
select * from pedidos
where not id_cliente = 1 or id_cliente = 2;

-- 19. Liste clientes que têm idade 25, 28 ou 30 e moram em São Paulo ou Rio de Janeiro.
select * from clientes 
where idade = 25 or idade = 28 or idade = 30 and cidade = "São Paulo" or cidade = "Rio de Janeiro";

-- 20. Liste pedidos com valor 80, 120 ou 500 e produtos Mouse, Teclado ou Mesa.
select * from pedidos
where valor = 80 or valor = 120 or valor = 500 and produto = "Mouse" or produto = "Teclado" or produto = "Mesa";

-- 21. Liste clientes que moram em São Paulo ou Curitiba, mas não têm idade 22.
select * from clientes
where (cidade = "São Paulo" or cidade = "Curitiba") and idade <> 22;

-- 22. Liste pedidos feitos pelos clientes 1, 3 e 5, mas com valor diferente de 80.
select * from pedidos
where (id_cliente = 1 or id_cliente = 3 or id_cliente = 5) and valor <> 80;

-- 23. Liste nomes dos clientes que são Ana, Juliana ou Fernanda e têm idade 25, 28 ou 35.
select * from clientes
where (nome = "Ana" or nome = "Juliana" or nome = "Fernanda") and (idade = 25 or idade = 28 or idade = 35);

-- 24. Liste pedidos dos produtos Notebook ou Monitor com valores 900, 3500 ou 4000.
select * from pedidos
where (produto = "Notebooke" or produto = "Monitor") and (valor = 900 or valor = 3500 or valor = 4000);

-- 25. Liste clientes que não moram no Rio de Janeiro e têm idade 30, 35 ou 40.
select * from clientes
where not cidade = "Rio de Janeiro" and (idade = 30 or idade = 35 or idade = 40);

-- 26. Liste pedidos que não são do produto Mesa e têm valor 500, 700 ou 900.
select * from pedidos
where not produto = "mesa" and (valor = 500 or valor = 700 or valor = 900);

-- 27. Liste clientes chamados Roberto ou Carlos que moram em Curitiba ou Rio de Janeiro.
select * from clientes
where (nome = "Roberto" or nome = "Carlos") and (cidade = "Curitiba" or cidade = "Rio de Janeiro");

-- 28. Liste pedidos feitos pelos clientes 2, 4 ou 6 e com produtos Mouse, Notebook ou Mesa.
select * from pedidos
where (id_cliente = 2 or id_cliente = 4 or id_cliente = 6) and (produto = "Mouse" or produto = "Notebooke" or produto = "mesa");

-- 29. Liste clientes com idade 22, 25 ou 28, mas que não moram em Belo Horizonte.
select * from clientes
where (idade = 22 or idade = 25 or idade = 28) and not cidade = "Belo Horizonte";

-- 30. Liste pedidos com valor diferente de 120 feitos pelos clientes 1, 2, 3 ou 4.
select * from pedidos
where valor <> 120 and (id_cliente = 1 or id_cliente = 2 or id_cliente = 3 or id_cliente = 4); 

-- 31. Liste clientes que moram em São Paulo, Curitiba ou Rio de Janeiro e têm idade 25, 28 ou 30, mas não se chamam Ana.
select * from clientes
where cidade in ("São Paulo", "Curitiba", "Rio de Janeiro") and idade in (25, 28, 30) and not nome = "Ana";

-- 32. Liste pedidos com produtos Notebook, Monitor ou Mesa, com valor 500, 900 ou 3500, mas que não sejam do cliente 1.
select *from pedidos
where produto in ("Notebook", "Monitor", "Mesa") and valor in (500, 900, 3500) and not id_cliente = 1;

create database pesquisa;
use pesquisa;

CREATE TABLE sistema (
    id int auto_increment primary key,
    nome VARCHAR(50),
    idade INT,
    cidade VARCHAR(50),
    id_pedido INT,
    produto VARCHAR(50),
    valor INT
);

INSERT INTO sistema (nome, idade, cidade, id_pedido, produto, valor) 
VALUES
-- Clientes e pedidos variados
('Ana', 22, 'São Paulo', 101, 'Notebook', 3500),
('Carlos', 25, 'Curitiba', 102, 'Mouse', 80),
('Juliana', 28, 'Rio de Janeiro', 103, 'Teclado', 120),
('Fernanda', 35, 'Belo Horizonte', 104, 'Monitor', 900),
('Roberto', 30, 'São Paulo', 105, 'Mesa', 500),
('Marcos', 40, 'Curitiba', 106, 'Cadeira', 700),

-- Mais combinações para cobrir todos os casos
('Ana', 22, 'São Paulo', 107, 'Mouse', 120),
('Carlos', 25, 'Curitiba', 108, 'Teclado', 500),
('Juliana', 28, 'Rio de Janeiro', 109, 'Notebook', 4000),
('Fernanda', 35, 'Belo Horizonte', 110, 'Mesa', 700),
('Roberto', 30, 'São Paulo', 111, 'Monitor', 900),
('Marcos', 40, 'Curitiba', 112, 'Notebook', 3500),

-- Casos extras para filtros negativos e combinações
('Pedro', 28, 'São Paulo', 113, 'Mouse', 80),
('Lucas', 25, 'Rio de Janeiro', 114, 'Mesa', 500),
('Bruna', 35, 'Curitiba', 115, 'Monitor', 4000),
('Carla', 30, 'Belo Horizonte', 116, 'Notebook', 900);

select * from sistema;
    
-- 🟢 NÍVEL 1 – BÁSICO (1–10)
-- Liste todos os clientes que moram em São Paulo ou Curitiba.
select * from sistema
where cidade in ('São Paulo','Curitiba');

-- Liste os clientes que têm idade 22 ou 25.
SELECT * FROM sistema
WHERE idade IN (22, 25);

-- Liste todos os pedidos dos produtos Notebook ou Mouse.
select * from sistema
where produto in ('Notebook','Mouse');

-- Liste os pedidos com valores 80 ou 120.
SELECT * FROM sistema
WHERE valor IN (80, 120); 

-- Liste apenas os nomes dos clientes Ana e Carlos.
select * from sistema
where nome in ('Ana', 'Carlos');

-- Liste clientes que moram em Rio de Janeiro ou Belo Horizonte.
SELECT * FROM sistema
WHERE cidade IN ('Rio de Janeiro', 'Belo Horizonte');

-- Liste todos os pedidos feitos pelos clientes 1 e 2.
select * from sistema
where id in (1, 2);

-- Liste os produtos que são Mesa ou Cadeira.
SELECT * FROM sistema
WHERE produto IN ('Mesa', 'Cadeira');

-- Liste clientes com idade 28, 30 ou 35.
select * from sistema
where idade in (28, 30, 35);

-- Liste pedidos com valor 500 ou 700.
SELECT * FROM sistema
WHERE valor IN ('500', '700');

-- 🟡 NÍVEL 2 – INTERMEDIÁRIO (11–20)
-- Liste clientes que NÃO moram em São Paulo ou Curitiba.
select * from sistema
where cidade not in ('São Paulo', 'Curitiba');

-- Liste pedidos que NÃO são dos produtos Mouse ou Teclado.
SELECT * FROM sistema
WHERE produto NOT IN ('Mouse', 'Teclado');

-- Liste clientes que NÃO se chamam Ana ou Marcos.
select * from sistema
where nome not in ('Ana', 'Marcos');

-- Liste pedidos feitos pelos clientes 3, 4 e 5.
SELECT * FROM sistema
WHERE id IN (3, 4, 5);

-- Liste clientes que NÃO têm idade 22 ou 25.
select * from sistema
where idade not in (22, 25);

-- Liste os produtos e valores dos pedidos com valor 900 ou 3500.
SELECT * FROM sistema
WHERE valor IN (900, 3500);

-- Liste nome e cidade dos clientes que moram em São Paulo ou Belo Horizonte.
select nome, cidade from sistema
where cidade in ('São Paulo','Belo Horizonte');

-- Liste pedidos que NÃO foram feitos pelos clientes 1 e 2.
SELECT * FROM sistema
WHERE id NOT IN (1, 2);

-- Liste clientes que têm idade 25, 28 ou 30 e moram em São Paulo ou Rio de Janeiro.
select * from sistema
where idade in (25, 28, 30) and cidade in ('São Paulo', 'Rio de Janeiro');

-- Liste pedidos com valor 80, 120 ou 500 e produtos Mouse, Teclado ou Mesa.
SELECT * FROM sistema 
WHERE valor IN (80, 120, 500) AND produto IN ('Mouse', 'Teclado', 'Mesa');

-- 🔴 NÍVEL 3 – AVANÇADO (21–30)
-- Liste clientes que moram em São Paulo ou Curitiba, mas não têm idade 22.
select * from sistema
where cidade in ('São Paulo', 'Curitiba') and idade not in (22);

-- Liste pedidos feitos pelos clientes 1, 3 e 5, mas com valor diferente de 80.
SELECT * FROM sistema
WHERE id IN (1, 3, 5);

-- Liste nomes dos clientes que são Ana, Juliana ou Fernanda e têm idade 25, 28 ou 35.
SELECT nome FROM sistema
where nome in ('Ana', 'Juliana', 'Fernanda') and idade in (25, 28, 35);

-- Liste pedidos dos produtos Notebook ou Monitor com valores 900, 3500 ou 4000.
select * from sistema
where produto in ('Notebook', 'Monitor') and valor in (900, 3500, 4000);

-- Liste clientes que não moram no Rio de Janeiro e têm idade 30, 35 ou 40.
SELECT * FROM sistema
WHERE cidade NOT IN ('Rio de Janeiro') AND idade IN (30, 35, 40);

-- Liste pedidos que não são do produto Mesa e têm valor 500, 700 ou 900.
select * from sistema
where produto not in ('Mesa') and valor in (500, 700, 900);

-- Liste clientes chamados Roberto ou Carlos que moram em Curitiba ou Rio de Janeiro.
SELECT * FROM sistema
WHERE nome IN ('Roberto', 'Carlos') AND cidade IN ('Curitiba', 'Rio de Janeiro');

-- Liste pedidos feitos pelos clientes 2, 4 ou 6 e com produtos Mouse, Notebook ou Mesa.
select * from sistema
where id in (2, 4, 6) and produto in ('Mouse', 'Notebook', 'Mesa');

-- Liste clientes com idade 22, 25 ou 28, mas que não moram em Belo Horizonte.
SELECT * FROM sistema
WHERE idade IN (22, 25, 28) AND cidade NOT IN ('Belo Horizonte');

-- Liste pedidos com valor diferente de 120 feitos pelos clientes 1, 2, 3 ou 4.
select * from sistema
where valor not in (120) and id in (1, 2, 3, 4);

-- 💀 DESAFIO EXTRA (nível prova difícil)
-- Liste clientes que moram em São Paulo, Curitiba ou Rio de Janeiro e têm idade 25, 28 ou 30, mas não se chamam Ana.
select * from sistema
where cidade in ('São Paulo', 'Curitiba', 'Rio de Janeiro') and idade in (25, 28, 30) and nome not in ('Ana');

-- Liste pedidos com produtos Notebook, Monitor ou Mesa, com valor 500, 900 ou 3500, mas que não sejam do cliente 1.
SELECT * FROM sistema
WHERE produto IN ('Notebook', 'Monitor', 'Mesa') AND valor IN (500, 900, 3500) AND id NOT IN (1);

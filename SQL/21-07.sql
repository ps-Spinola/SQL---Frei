Create database volta_aulas;
use volta_aulas;

-- CREATE (Inserção de dados)
-- Insira 5 clientes diferentes na tabela clientes, com nome, e-mail, cidade e data de cadastro.
create table clientes(
	id int auto_increment primary key,
    Nome varchar(100),
    Email varchar(100),
    Cidade varchar(100),
    Data_cadastro date
);

insert into clientes(Nome, Email, Cidade, Data_cadastro)
value
	('Ana', 'aninha02@gmail.com', 'Rio de Janeiro', '2015-03-21'),
    ('Ségio', 'serjaodograu@yahoo.com.br', 'São Paulo', '2020-08-10'),
    ('Matheus', 'matzin77@gmail.com', 'Santa Catarina', '2026-02-19'),
    ('Seu zé', 'zézinho@yahoo.com.br', 'Bahia', '2023-05-12'),
    ('Ronaldo', 'ronaldinho7@gmail.com', 'Lizboa', '2022-11-07');
    
select * from clientes;

-- Insira 5 produtos na tabela produtos, variando preço e quantidade em estoque.
CREATE TABLE produtos(
	ID INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(50),
    Preco DECIMAL (10,2),
    Estoque INT
    );

INSERT INTO produtos(Nome, Preco, Estoque)
VALUES
	('Farinha de trigo', 5.40, 50);
    
INSERT INTO produtos(Nome, Preco, Estoque)
VALUES
	('Leite Condensado', 7.30, 40),
    ('Açúcar', 3.00, 75),
    ('Creme de Leite', 6.20, 60),
    ('Farinha de Trigo', 2.75, 32),
    ('Suco de Uva', 6.00, 25);

SELECT * FROM produtos;

-- Adicione mais 2 clientes de uma cidade que ainda não existe na tabela.
INSERT INTO clientes(Nome, Email, Cidade, Data_cadastro)
VALUES
	('Josefa Carla', 'jseffina123@gmail.com', 'São José dos Campos', '2024-05-21'),
    ('Alberto Sincrácio', 'albertsins@yahoo.com.br', 'Campinas', '2018-03-11');

-- Crie uma nova coluna telefone na tabela clientes (use ALTER TABLE) e insira valores para os clientes já cadastrados (use UPDATE).

ALTER TABLE clientes
ADD telefone INT;

UPDATE clientes
SET telefone = 986753114
where id = 7;

select * from clientes;




-- READ (Consulta de dados)
-- Liste todos os clientes cadastrados, ordenados por nome em ordem alfabética.
SELECT * FROM clientes
ORDER BY nome ASC;

-- Liste todos os produtos cadastrados, ordenados do mais caro para o mais barato.
SELECT * FROM produtos
ORDER BY preco DESC;

-- Liste os produtos com preço maior que R$ 50,00.
SELECT * FROM produtos
WHERE preco > 50;

-- Liste os clientes cadastrados depois de uma data específica (use WHERE com data_cadastro).
SELECT * FROM clientes
WHERE Data_cadastro > '2020-05-05';


-- Conte quantos clientes existem de cada cidade (use GROUP BY).
select Cidade, count(cidade) as Cliente_cidade from clientes
Group by cidade;

-- Encontre o produto mais caro e o mais barato da tabela produtos (use MAX() e MIN()).
select nome, max(preco) as Preco_mais_alto from produtos
group by nome
ORDER BY Preco_mais_alto DESC;

select nome, min(preco) as Preco_mais_baixo from produtos
group by nome
ORDER BY Preco_mais_baixo ASC;

select * from produtos;


-- Liste os produtos com estoque abaixo de 10 unidades.
select * from produtos
where estoque < 10;

-- UPDATE (Atualização de dados)
-- Atualize o preço de um produto específico, aumentando-o em 10%.
UPDATE produtos
SET preco = preco * 1.1
where nome = 'Açúcar';

set sql_safe_updates = 0;

-- Corrija o e-mail de um cliente específico.
UPDATE clientes
SET email = 'alberts@yahoo.com.br'
WHERE id = 7;

-- Atualize a cidade de um cliente específico.
update clientes
set cidade = 'Recífe'
where nome = 'Seu zé';

-- DELETE (Exclusão de dados)
-- Exclua um produto específico pelo seu id.
DELETE FROM produtos 
WHERE id = 2;


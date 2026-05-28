create database new_table;
use new_table;

CREATE TABLE funcionarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    departamento VARCHAR(50) NOT NULL,
    data_contratacao DATE NOT NULL,
    idade INT NOT NULL
);

insert into funcionarios (Nome, salario, departamento, data_contratacao, idade)
	value
    ('José Vieira', 5031.54, 'Vendas', '2019-08-02', 33),
    ('Cleide', 2350.45, 'Limpeza', '2022-05-23', 58),
    ('Maria Clara', 4320.66, 'TI', '2020-08-30', 19),
    ('Fábio', 3600.48, 'RH', '2010-04-15', 42);

select * from funcionarios;

insert into funcionarios (Nome, salario, departamento, data_contratacao, idade)
	value
    ('Amélia', 4031.54, 'Vendas', '2019-08-02', 27);

-- Selecione todos os registros do departamento de TI.
select * from funcionarios
where departamento = 'TI';

-- Selecione todos os registros com salário maior que 4000.
select * from funcionarios
where salario > 4000;

-- Selecione todos os registros com salário entre 3000 e 4000.
select * from funcionarios
where salario between 3000 and 4000;

-- Selecione todos os registros do departamento de Vendas com salário maior que 3300.
select * from funcionarios
where departamento = 'vendas' and salario > 3300;

-- Selecione todos os registros com idade entre 25 e 35 anos.
select * from funcionarios
where idade between 25 and 35;

-- Selecione todos os registros que NÃO pertencem ao departamento de RH.
select * from funcionarios
where departamento <> 'RH';

select * from funcionarios
where not departamento = 'RH';

-- Selecione todos os registros com salário menor que 3500 OU idade maior que 30.
select * from funcionarios
where salario < 3500 or idade > 30;

-- Selecione todos os registros com data de contratação entre 2019 e 2021.
select * from funcionarios
where data_contratacao between '2019-01-01' and '2021-12-31';

-- Selecione todos os registros do departamento de TI OU Vendas.
select * from funcionarios
where departamento = 'TI' or departamento = 'vendas';

-- Selecione todos os registros com salário maior que 3800 E idade menor que 35.
select * from funcionarios
where salario > 3800 and idade < 35;

CREATE TABLE produtos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    estoque INT NOT NULL
);

insert into produtos(nome, preco, categoria, estoque)
value
	('Notebook', 3200.50, 'Eletrônicos', 30),
    ('Sofá', 1345.99, 'Móveis', 25),
    ('Mouse', 320.87, 'Eletrônicos', 60),
    ('Cavalete', 129.99, 'Papelaria', 26), 
    ('Bicicleta', 1235.99, 'Esportes', 15);

select * from produtos;

insert into produtos(nome, preco, categoria, estoque)
value
	('Teclado', 1600.50, 'Eletrônicos', 17);


-- Selecione todos os registros com preço entre 300 e 1000.
select * from produtos
where preco between 300 and 1000;

-- Selecione todos os registros da categoria Eletrônicos com estoque entre 10 e 25.
select * from produtos
where categoria = 'Eletrônicos' and estoque between 10 and 25;

-- Selecione todos os registros com preço entre 200 e 500 OU estoque maior que 15.
select * from produtos
where preco between 200 and 500 or estoque > 15;

-- Selecione todos os registros que NÃO são da categoria Móveis.
select * from produtos
where not categoria = 'Móveis';

-- Selecione todos os registros com preço menor que 500 E estoque maior que 5.
select * from produtos
where preco < 500 and estoque > 5;

-- Selecione todos os registros com preço entre 800 e 2500 E categoria Eletrônicos.
select * from produtos
where preco between 800 and 2500
and categoria = "Eletrônicos";

-- Selecione todos os registros com estoque entre 5 e 15 OU preço menor que 400.
select * from produtos
where estoque between 5 and 15 or preco < 400;

-- Selecione todos os registros com preço entre 100 e 1000 E que NÃO sejam da categoria Móveis.
select * from produtos
where preco between 100 and 1000
and not categoria = "Móveis";

-- Selecione todos os registros com estoque entre 10 e 30 E preço maior que 300.
select * from produtos
where estoque between 10 and 30 and preco > 300;

-- Selecione todos os registros com preço entre 200 e 800 OU estoque menor que 10.
select * from produtos
where preco between 200 and 800
or estoque < 10;    

-- Novos enunciados

select * from funcionarios;

-- Selecione todos os funcionários com salário acima da média salarial da empresa.
select * from funcionarios
where salario > 3825.79;

select AVG(salario)
From funcionarios; 

-- Selecione todos os funcionários do departamento de TI contratados após 2020.
select * from funcionarios
where departamento = 'TI' and data_contratacao > '2020-01-01';

-- Selecione todos os funcionários com idade maior que 40 e salário menor que 5000.
select * from funcionarios
where idade > 40 and salario < 5000;

-- Selecione todos os funcionários cujo nome começa com a letra “A”.
select * from funcionarios
where nome like 'A%';

-- Selecione todos os funcionários contratados antes de 2018 ou que pertençam ao departamento de RH.
select * from funcionarios
where data_contratacao < '2018-12-31' or departamento = 'RH';

-- Selecione todos os funcionários com salário entre 2500 e 4500, exceto os do departamento de Vendas.
select * from funcionarios
where salario between 2500 and 4500 
and not departamento = 'vendas';

-- Selecione todos os funcionários que possuem mais de 30 anos e não pertencem ao departamento de TI.
select * from funcionarios
where idade > 30
and not departamento = 'ti';

-- Selecione todos os funcionários do departamento de Vendas com idade entre 25 e 40 anos.
select * from funcionarios
where departamento = 'vendas'
and idade between 25 and 40;

-- Selecione todos os funcionários com salário maior que 6000 ou idade menor que 23.
select * from funcionarios
where salario > 6000 or idade < 23;

-- Selecione todos os funcionários contratados no ano de 2022.
select * from funcionarios
where year (data_contratacao) = 2022;

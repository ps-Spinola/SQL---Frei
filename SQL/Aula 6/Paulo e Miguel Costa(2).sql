Create database Tabela;
use Tabela;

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

CREATE DATABASE variavel;
USE variavel;

CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    idade INT
);
insert into clientes (nome, idade)
value
	('Paulo Spínola', 15),
    ('Miguel Costa', 22),
    ('Pedro Cardoso', 21),
    ('Gilherme André', 16);


CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    preco DECIMAL(10,2)
);
insert into produtos (nome, preco)
value
	('Teclado', 30.0),
    ('Mouse', 10.5),
    ('Monitor', 55.0);

CREATE TABLE funcionarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    salario DECIMAL(10,2)
);
insert into funcionarios (nome, salario)
value
	('Diogo', 1200.0),
    ('Robson', 1400.0),
    ('Natan', 200.0);

select  count(salario) from funcionarios;
select  sum(salario) from funcionarios AS Soma_salarios;

Select max(salario) from funcionarios As Maior_salario;
Select min(salario) from funcionarios As Menor_salario;




-- 1. Crie uma variável @nome e atribua seu nome. Exiba o valor.
SET @nome = 'Miguel Costa';
SELECT * FROM clientes
WHERE nome = @nome;

-- 2. Crie uma variável @idade com valor 20 e exiba.
SET @idade = 21;
SELECT * FROM clientes
WHERE idade = @idade;

-- 3. Crie uma variável @numero e mostre o dobro.
set @numero = 5;
select @numero * 2 AS Dobro;

-- 4. Crie duas variáveis @a e @b e mostre a soma.
set @a = 8;
set @b = 10;
select @a + @b AS Soma;

-- 5. Crie duas variáveis e mostre a subtração.
set @a = 8;
set @b = 10;
select @a - @b AS Subitração;

-- 6. Crie duas variáveis e mostre a multiplicação.
set @a = 8;
set @b = 10;
select @a * @b AS Multiplicação;

-- 7. Crie duas variáveis e mostre a divisão.
set @a = 8;
set @b = 10;
select @a / @b AS Divisão;

-- 8. Atribua valor 100 a uma variável usando SELECT.
set @numero = 50;
select sum(@numero + 50) AS Variável;

-- 9. Atribua o resultado de 10 + 5 a uma variável.
set @soma = 10 + 5;
select @soma;

-- 10. Atribua o resultado de uma multiplicação a uma variável.
set @mult = 2 * 5;
select @mult;

-- 11. Armazene o maior preço da tabela produtos em uma variável.
SELECT max(preco) FROM produtos AS Maior_preco;

-- 12. Armazene o menor preço da tabela produtos.
select min(preco) from produtos AS Menor_preço;

-- 13. Armazene a média de preços dos produtos.
select avg(preco) from produtos AS Média;

-- 14. Armazene o total de produtos cadastrados.
select count(*) from produtos AS Total;

-- 15. Armazene o maior salário da tabela funcionarios.
select max(salario) from funcionarios AS Maior_salário;

-- 16. Armazene o menor salário da tabela funcionarios.
select min(salario) from funcionarios AS Menor_salário;

-- 17. Armazene a média salarial dos funcionarios.
select avg(salario) from funcionarios AS Média;

-- 18. Crie uma variável com valor 100 e mostre produtos com preço maior.
SET @valor = 100;
SELECT * FROM produtos
WHERE preco > @valor; 

-- 19. Crie uma variável com valor 2000 e mostre funcionarios com salário maior.
SET @valor = 2000;
SELECT * FROM funcionarios
WHERE salario > @valor;

-- 20. Crie uma variável com ID e busque um cliente.
set @id = 2;
select * from clientes
where id = @id;

-- 21. Crie uma variável com nome e filtre produtos.
set @nomes = 'n';
select * from produtos
where nome like '%@nomes%';

-- 22. Crie uma variável @desconto e aplique desconto nos produtos.
SET @desconto = 0.15;
SELECT *, preco - round(preco * @desconto, 2) AS Desconto FROM produtos;

-- 23. Crie uma variável @aumento e aplique nos salários.
SET @aumento = 2;
SELECT *, salario + round(salario * @aumento, 2) AS Aumento FROM funcionarios;  

-- 24. Use variável para somar com uma coluna.
SET @soma = 1;
SELECT *, idade + round(@soma) AS Idade_2027 FROM clientes;

set @soma = 30;
select *, round(preco + @soma, 1) AS Preço_somado from produtos;

-- 25. Use variável para multiplicar uma coluna.
SET @multiplicacao = 5;
SELECT *, preco * round(@multiplicação, 2) AS Inflação FROM produtos;

set @mult = 2;
select *, round(salario * @mult, 2) AS Salário_multiplicado from funcionarios;

-- 26. Use IF com variável para mostrar "Alto" se valor > 100.
SET @aumento = 500;
SELECT *, IF (@aumento > 100, 'Muito caro', 'Muito barato') AS Aumento FROM produtos;

set @var = 100;
select *, if (preco > @var, "Alto", "Baixo") AS Alto_ou_baixo from produtos; 

-- 27. Use IF para verificar se número é par ou ímpar.
SELECT *, IF (idade % 2 = 0, 'Par', 'Ímpar') AS Qualé FROM clientes;


-- 28. Use IF para mostrar "Aprovado" se nota >= 6.
SET @nota = 10;
SELECT *, IF (@nota >= 6, 'Aprovado', 'Reprovado') AS Resultado FROM clientes;

-- 29. Crie uma variável acumuladora para somar preços.
SET @acumular = (SELECT sum(preco) FROM produtos);
SELECT @acumular AS Soma_Total;

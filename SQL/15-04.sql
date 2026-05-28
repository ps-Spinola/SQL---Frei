CREATE DATABASE variavel1;
USE variavel1;

CREATE TABLE clientes1 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    idade INT,
    saldo DECIMAL(10,2)
);
insert into clientes1 (nome, idade, saldo)
value
	('Paulo Spínola', 15, 10.00),
    ('Miguel Costa', 22, 80.00),
    ('Pedro Cardoso', 21, 65.00),
    ('Gilherme André', 16, 5.00);


CREATE TABLE produtos1 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    preco DECIMAL(10,2)
);
insert into produtos1 (nome, preco)
value
	('Teclado', 30.0),
    ('Mouse', 10.5),
    ('Monitor', 55.0);
    
    drop table produtos1;

CREATE TABLE funcionarios1 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    salario DECIMAL(10,2)
);
insert into funcionarios1 (nome, salario)
value
	('Diogo', 1200.0),
    ('Robson', 1400.0),
    ('Natan', 200.0);

select  count(salario) from funcionarios;
select  sum(salario) from funcionarios AS Soma_salarios;

Select max(salario) from funcionarios As Maior_salario;
Select min(salario) from funcionarios As Menor_salario;

-- -------------------------------------------------------------------------------------------------------------------

-- 1.     Verifique se um salário é classificado como "Alto", "Médio" ou "Baixo", de acordo com seu valor.
select *, if (salario >= 1000, 'Alto', 
		if (salario >= 600, 'Médio', 'Baixo')) AS IF_if from funcionarios1;

-- 2.     Verifique se uma pessoa é maior ou menor de idade com base na idade informada.
SELECT *, 
IF (idade >= 18, 'Maior', 'Menor') AS Maioridade FROM clientes1;

-- 3.     Verifique se o preço de um produto é considerado caro ou barato.
select *, if ( preco >= 50, 'Caro', 'Barato') AS Será_q_é_Caro from produtos1; 

-- 4.     Classifique um número como positivo, negativo ou zero.
SELECT *, IF
	(salario >= 1, 'Positivo',
IF
    (salario = 0, 'Zero', 'Negativo')) AS POSITIVIDADE FROM funcionarios1;

-- 5.     Calcule o salário com bônus, aplicando uma porcentagem diferente dependendo do valor do salário.
  set @porcentagem1 = 1.30;
  set @porcentagem2 = 1.40;
  set @porcentagem3 = 1.50;
	SELECT *, round(IF (salario >= 1300, @porcentagem3 * salario,
			  IF (salario >= 700 , @porcentagem2 * salario, @porcentagem1 * salario)),2) AS Salario_com_Bonus FROM funcionarios1;
    
-- 6.     Verifique se um cliente pode realizar uma compra com base na idade e no saldo disponível.
	SET @celular = 2000;
    SET @passagemOnibus = 5.30;
    SELECT *, IF (saldo >= @celular and idade > 18, 'Saldo suficiente', 'Saldo insuficiente ou Idade insuficiente') AS Condição FROM clientes1;
    SELECT *, IF (saldo >= @passagemOnibus and idade > 18, 'Saldo suficiente', 'Saldo insuficiente ou Idade insuficiente') AS Condição FROM clientes1;

-- 7.     Verifique se um produto está em promoção com base no preço.
	SELECT *, IF (preco <= 50, 'Promoção', 'Valor integral') AS Promocao FROM produtos1;

-- 8.     Classifique uma nota em categorias (A, B, C ou D) de acordo com seu valor.
	set @Nota = 7;
    select @Nota AS nota, if (@Nota >= 8.5, 'Categoria A',
			  if (@Nota >= 6.6, 'Categoria B',
              if (@Nota >= 4.5, 'Categoria C', 'Categoria D'))) AS Categoria;

-- 9.     Verifique se um número é múltiplo de 5.
set @mult = 25;
	select @mult AS Talvez_multiplo, if (@mult % 5 = 0, 'Sim, é múltiplo', 'Não, não é múltiplo') AS Resultado;

-- 10.  Compare dois valores e identifique qual é o maior.
SET @num1 = 25;
SET @num2 = 60;
SELECT @num1, @num2, IF (@num1 > @num2, 'Número 1 é maior',
		IF (@num2 > @num1, 'Número 2 é maior', 'Os dois são iguais')) AS Maior;

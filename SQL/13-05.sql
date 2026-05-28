-- Exercícios de Funções de Agregação — MySQL

-- Criação do Banco de Dados

CREATE DATABASE escola1;
USE escola1;


-- Criação da Tabela


CREATE TABLE alunos1 (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    curso VARCHAR(50),
    idade INT,
    nota DECIMAL(4,2),
    cidade VARCHAR(50)
);


-- Inserção de Dados

INSERT INTO alunos1 (nome, curso, idade, nota, cidade) VALUES
('Ana', 'Administração', 17, 8.5, 'São Paulo'),
('Carlos', 'Informática', 18, 7.0, 'Diadema'),
('Marina', 'Administração', 16, 9.2, 'São Paulo'),
('Lucas', 'RH', 17, 6.8, 'Santo André'),
('Fernanda', 'Informática', 18, 8.9, 'São Bernardo'),
('João', 'RH', 19, 5.5, 'Diadema'),
('Paula', 'Administração', 17, 7.7, 'São Paulo'),
('Ricardo', 'Informática', 16, 9.5, 'Santo André'),
('Juliana', 'RH', 18, 8.0, 'Diadema'),
('Bruno', 'Administração', 19, 6.5, 'São Bernardo');


-- Exercícios
-- Exercício 1
-- Mostre a quantidade total de alunos cadastrados.
select count(nome) as Quantidade_alunos from alunos1;

-- Exercício 2
-- Mostre a média das notas dos alunos.
select round(avg(nota),2) as Média from alunos1;

-- Exercício 3
-- Mostre a maior nota da tabela.
SELECT MAX(NOTA) AS Maior FROM alunos1;

-- Exercício 4
-- Mostre a menor nota da tabela.
select min(nota) as Menor_nota from alunos1;

-- Exercício 5 
-- Mostre a soma de todas as notas dos alunos.
SELECT SUM(nota) AS Soma FROM alunos1;

-- Exercício 6
-- Mostre a média de idade dos alunos.
select round(avg(idade),2) as Média_idade from alunos1;

-- Exercício 7
-- Mostre quantos alunos existem em cada curso.
select curso, COUNT(ID) AS Soma_de_alunos FROM alunos1
group by curso;


-- Exercício 8
-- Mostre a média das notas por curso.
select curso, round(avg(nota),2) as média_de_notas from alunos1
group by curso; 

-- Exercício 9 
-- Mostre a maior nota de cada curso.
SELECT curso, MAX(nota) AS Maior FROM alunos1
GROUP BY curso;

-- Exercício 10 
-- Mostre a menor idade por curso.
SELECT curso, MIN(idade)
AS Menor
FROM alunos1
GROUP BY curso;

-- Exercício 11 
-- Mostre a soma das notas agrupadas por cidade.
select cidade, sum(nota) as notas_das_cidades
from alunos1
group by cidade;

-- Exercício 12 
-- Mostre quantos alunos existem em cada cidade. 
SELECT cidade, COUNT(id)
AS Alunos_Cidade
FROM alunos1
GROUP BY cidade;

-- Exercício 13 
-- Mostre a média das notas apenas dos alunos de Informática.
select curso, round(avg(nota),2) as média_dos_alunos_de_info from alunos1
where curso = 'Informática';

-- Exercício 14 
-- Mostre a quantidade de alunos com nota maior que 7.
SELECT COUNT(*) AS Nota
FROM alunos1
WHERE nota > 7;

-- Exercício 15 
-- Mostre a média das notas por curso, exibindo apenas cursos
-- com média maior que 7.5.
SELECT curso, ROUND(AVG(nota),2) AS Média_Curso
FROM alunos1
GROUP BY curso
HAVING AVG(nota) > 7.5;


select curso, round(avg(nota),2) as média_de_cada_curso
from alunos1
group by curso
having avg(nota) > 7.5;

-- Funções de Agregação Utilizadas 
 
-- Função
 
-- Descrição 
 
-- COUNT()
 
-- Conta registros

-- AVG()
 
-- Calcula média
 
-- MAX()
 
-- Maior valor
  
-- MIN()
 
-- Menor valor
 
-- SUM()
 
-- Soma valores

-- GROUP BY
 
-- Agrupa registros

-- HAVING

 
-- Filtra agrupamentos
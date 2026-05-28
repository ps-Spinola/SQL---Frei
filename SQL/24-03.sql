create database Revisão;
use Revisão;
create table revisão(
	ID int auto_increment primary key, 
    Nome varchar(100),
    Idade int,
    Curso varchar(100),
    Nota_da_prova decimal(3,1),
    Cidade varchar(100)
    
    );

insert into revisão(Nome, Idade, Curso, Nota_da_prova, Cidade)
value
('Paulo', 15, 'Informática', 8.5, 'São Paulo'),
('Miguel Costa', 22, 'Informática', 10, 'São Paulo'),
('Rafael', 17, 'Administração', 6, 'São Bernardo do Campo'),
('Augusto', 19, 'Comunicação Visual', 7.8, 'Osasco'),
('Julia Cardoso', 25, 'Logística', 9.5, 'Barueri'),
('João Paulo', 16, 'Comunicação Visual', 7, 'São Paulo'),
('Miguel Anannias', 16, 'Informática', 10, 'São Paulo'),
('Pedro Jorge', 21, 'Logística', 8, 'Itu'),
('Ana Claudia', 19, 'Informática', 4.5, 'Peruíbe'),
('Roberta Campos', 20, 'Comunicação Visual', 7.5, 'São Paulo'),
('Higor Costa', 23, 'Logística', 6, 'Barueri'),
('Osvaldo', 65, 'Administração', 10, 'São Paulo'),
('Luis Kaio', 15, 'Comunicação Visual', 9, 'São Bernardo do Campo'),
('Pablo Escobar', 14, 'Informática', 8.7, 'Osasco'),
('Isabella', 25, 'Administração', 9.5, 'Barueri');

SELECT * FROM revisão;

-- Básicos com WHERE
-- 1. Selecione todos os alunos.
	SELECT * FROM revisão;

-- 2. Mostre apenas os alunos do curso de Informática.
	SELECT * FROM revisão
    WHERE curso = 'Informática';

-- 3. Liste os alunos com idade maior que 20.
	SELECT * FROM revisão
    WHERE idade > 20;

-- 4. Mostre alunos com nota maior que 7.
	SELECT * FROM revisão
    WHERE nota_da_prova > 7;

-- 5. Liste alunos da cidade de São Paulo.
	SELECT * FROM revisão
    WHERE cidade = 'São Paulo';
    
-- ---------------------

-- WHERE com AND
-- 6. Alunos do curso Administração com nota maior que 7.
	SELECT * FROM revisão
    WHERE curso = 'Administracão' AND nota_da_prova > 7;

-- 7. Alunos com idade maior que 18 e da cidade de Osasco.
	SELECT * FROM revisão
    WHERE idade > 18 AND cidade = 'Osasco';

-- 8. Alunos de Informática com nota menor que 7.
	SELECT * FROM revisão
    WHERE curso = 'Informática' AND nota_da_prova < 7;

-- 9. Alunos com idade maior que 20 e nota maior que 8.
	SELECT * FROM revisão
    WHERE idade > 20 AND nota_da_prova > 8;

-- 10. Alunos de Logística com idade menor que 22.
	SELECT * FROM revisão
    WHERE curso = 'Logística' AND idade < 22;
    
-- ---------------------

-- WHERE com OR
-- 11. Alunos do curso Administração ou Informática.
	SELECT * FROM revisão
    WHERE curso = 'Administração' OR curso = 'Informática';

-- 12. Alunos com nota menor que 6 ou idade maior que 22.
	SELECT * FROM revisão
    WHERE nota_da_prova < 6 OR idade > 22;

-- 13. Alunos de São Paulo ou Barueri.
	SELECT * FROM revisão
    WHERE cidade = 'São Paulo' OR cidade = 'Barueri';
    
-- 14. Alunos com idade menor que 18 ou nota maior que 9.
	SELECT * FROM revisão
    WHERE idade < 19 OR nota_da_prova > 9; 

-- 15. Alunos de Logística ou com nota acima de 8.
	SELECT * FROM revisão
	WHERE Curso = 'Logística' or nota_da_prova < 8;
    
-- ---------------------

-- WHERE com NOT
-- 16. Alunos que não são de Informática.
	select * from revisão
    where not Curso =  'Informática';

-- 17. Alunos que não são de São Paulo.
	select * from revisão
	where not Cidade = 'São Paulo';
    
-- 18. Alunos que não têm nota maior que 7.
	select * from revisão
    where not nota_da_prova = 7;

-- 19. Alunos que não estão em Administração.
	select * from revisão
	where not Curso = 'Administração';
    
-- 20. Alunos que não têm idade menor que 20.
	select * from revisão
    where not idade < 20;
    
-- ---------------------

-- BETWEEN
-- 21. Alunos com idade entre 18 e 21.
	select * from revisão
	where idade between 18 and 21;
    
-- 22. Alunos com nota entre 7 e 9.
	select * from revisão
	where nota_da_prova between 7 and 9;
    
-- 23. Alunos com idade entre 20 e 23.
	select * from revisão
	where idade between 20 and 23;
    
-- 24. Alunos com nota entre 5 e 8.
	select * from revisão
	where nota_da_prova between 5 and 8;
    
-- 25. Alunos com idade entre 17 e 19 e curso Informática.
	select * from revisão
	where idade between 17 and 19 and Curso = 'Informática';
    
    -- ---------------------
    
-- ORDER BY
-- 26. Liste todos os alunos ordenados por nome (A-Z).
	select * from revisão
	order by nome asc;
    
-- 27. Liste alunos ordenados por idade (decrescente).
	select * from revisão
	order by idade desc;
    
-- 28. Liste alunos ordenados por nota (maior para menor).
	select * from revisão
    order by nota_da_prova desc;

-- 29. Liste alunos de Administração ordenados por nota.
	select * from revisão
    where Curso = 'Administração' order by nota_da_prova asc; 

-- 30. Liste alunos de São Paulo ordenados por idade crescente.
	select * from revisão
    where cidade = 'São Paulo' order by idade asc;
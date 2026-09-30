CREATE DATABASE treinoProva;
USE treinoProva;

CREATE TABLE curso (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nome_curso VARCHAR(100) NOT NULL
);

CREATE TABLE aluno (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    id_curso INT NOT NULL,
    FOREIGN KEY (id_curso) REFERENCES curso(id_curso)
);

CREATE TABLE disciplina (
    id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    nome_disciplina VARCHAR(100) NOT NULL
);

CREATE TABLE nota (
    id_aluno INT NOT NULL,
    id_disciplina INT NOT NULL,
    nota DECIMAL(4,2) NOT NULL,
    PRIMARY KEY (id_aluno, id_disciplina),
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno),
    FOREIGN KEY (id_disciplina) REFERENCES disciplina(id_disciplina)
);

INSERT INTO curso (nome_curso) VALUES
('Administração'),
('Desenvolvimento de Sistemas'),
('Logística'),
('Marketing');

INSERT INTO disciplina (nome_disciplina) VALUES
('Programação'),
('Banco de Dados'),
('Projeto Integrador'),
('Matemática'),
('Gestão de Projetos'),
('Administração');

INSERT INTO aluno (nome, cidade, id_curso) VALUES
('Ana Silva', 'São Paulo', 1),
('Bruno Santos', 'Santo André', 2),
('Carlos Almeida', 'Campinas', 1),
('Daniela Souza', 'São Paulo', 3),
('Amanda Oliveira', 'Santos', 1),
('Beatriz Lima', 'São Paulo', 2),
('Caio Martins', 'Sorocaba', 3),
('Fernanda Silva', 'Rio de Janeiro', 4),
('Gabriela Santos', 'São Paulo', 1),
('João Andrade', 'Curitiba', 3),
('Camila Souza', 'São Bernardo do Campo', 2),
('Bruna Alves', 'São Paulo', 2),
('Mariana Costa', 'Santos', 3),
('Lucas Pereira', 'São Paulo', 4),
('Amanda Silva', 'Salvador', 1);

INSERT INTO nota (id_aluno, id_disciplina, nota) VALUES
(1, 1, 9.0),
(1, 2, 8.0),
(2, 1, 7.5),
(2, 3, 6.0),
(3, 2, 8.5),
(3, 4, 9.0),
(4, 3, 7.0),
(4, 5, 8.0),
(5, 1, 9.5),
(5, 6, 8.5),
(6, 1, 6.5),
(6, 2, 7.5),
(7, 4, 5.5),
(7, 5, 6.0),
(8, 3, 8.0),
(8, 6, 7.0),
(9, 2, 9.0),
(9, 6, 8.5),
(10, 4, 6.5),
(10, 5, 7.5),
(11, 1, 8.0),
(11, 3, 9.0),
(12, 1, 7.5),
(12, 2, 8.5),
(13, 5, 6.5),
(13, 6, 7.0),
(14, 2, 5.0),
(14, 4, 6.0),
(15, 1, 9.0),
(15, 6, 8.0);

-- 1 - Liste o nome do aluno e a disciplina usando INNER JOIN.
SELECT aluno.nome, disciplina.nome_disciplina
FROM nota
INNER JOIN disciplina
ON nota.id_disciplina = disciplina.id_disciplina
inner join aluno
on nota.id_aluno = aluno.id_aluno;

-- 2 - Liste o nome do aluno e a nota de cada aluno.
SELECT a.nome, n.nota
FROM aluno AS a
INNER JOIN nota AS n
ON a.id_aluno=n.id_aluno;

-- 3 - Liste o nome do aluno, a disciplina e a nota.
SELECT a.nome, d.nome_disciplina, n.nota
FROM aluno AS a
INNER JOIN nota AS n
ON a.id_aluno = n.id_aluno
INNER JOIN disciplina AS d
ON n.id_disciplina = d.id_disciplina;

-- 4 - Liste os alunos que tiveram nota maior que 7.
SELECT a.nome, n.nota
FROM aluno AS a
INNER JOIN nota AS n
ON a.id_aluno = n.id_aluno
WHERE nota > 7;

-- 5 - Liste o nome dos alunos que tiveram nota menor que 7.
SELECT a.nome, n.nota
FROM aluno AS a
INNER JOIN nota AS n
ON a.id_aluno = n.id_aluno
WHERE nota < 7;

-- 6 - Liste os alunos cujo nome tiveram nota entre 7 e 9.
SELECT a.nome, n.nota
FROM aluno AS a
INNER JOIN nota AS n
ON a.id_aluno = n.id_aluno
WHERE n.nota BETWEEN 7 AND 9;

-- 7 - Liste o nome dos alunos que moram em São Paulo e mostre a disciplina e a nota.
SELECT a.nome, d.nome_disciplina, n.nota
FROM aluno AS a
INNER JOIN nota AS n
ON a.id_aluno = n.id_aluno
INNER JOIN disciplina AS d
ON n.id_disciplina = d.id_disciplina
WHERE a.cidade = 'São Paulo';

-- 8 - Liste os alunos cujo nome começa com A.
SELECT a.nome
FROM aluno AS a
WHERE a.nome LIKE 'A%';

-- 9 - Liste os alunos cujo nome começa com C.
SELECT a.nome
FROM aluno AS a
WHERE a.nome LIKE 'C%';

-- 10 - Liste os alunos cujo nome termina com A.
SELECT a.nome
FROM aluno AS a
WHERE a.nome LIKE '%a';

-- 11 - Liste os alunos cujo nome contém a letra "a".
SELECT a.nome
FROM aluno AS a
WHERE a.nome LIKE '%a%';

-- 12 - Liste os alunos cujo nome contém a palavra ou parte "Sil".
SELECT a.nome
FROM aluno AS a
WHERE a.nome LIKE '%Sil%';

-- 13 - Liste os alunos do curso de Administração que tiveram nota maior que 8.
SELECT a.nome, c.nome_curso, n.nota
FROM aluno AS a
INNER JOIN curso AS c
ON a.id_curso = c.id_curso
INNER JOIN nota AS n
ON a.id_aluno = n.id_aluno
WHERE c.nome_curso = 'Administração'
AND n.nota > 8;

-- 14 - Liste os alunos de Desenvolvimento de Sistemas cujo nome começa com a letra B.
SELECT a.nome, c.nome_curso
FROM aluno AS a
INNER JOIN curso AS c
ON a.id_curso = c.id_curso
WHERE c.nome_curso = 'Desenvolvimento de Sistemas'
AND a.nome LIKE 'B%';

-- 15 - Liste os alunos que moram em cidades cujo nome começa com "S".
SELECT a.nome, a.cidade
FROM aluno AS a
WHERE a.cidade LIKE 'S%';

-- 16 - Liste os alunos cuja disciplina contém a palavra "Pro".
SELECT a.nome, d.nome_disciplina
FROM aluno AS a
INNER JOIN nota AS n
ON a.id_aluno = n.id_aluno
INNER JOIN disciplina AS d
ON n.id_disciplina = d.id_disciplina
WHERE d.nome_disciplina LIKE '%Pro%';

-- 17 - Liste os alunos cujo nome contém a sequência "an".
SELECT a.nome
FROM aluno AS a
WHERE a.nome LIKE '%an%';

-- 18 - Liste o nome, curso, disciplina e nota dos alunos cujo nome começa com A ou D.
SELECT a.nome, c.nome_curso, d.nome_disciplina, n.nota
FROM aluno AS a
INNER JOIN curso AS c
ON a.id_curso = c.id_curso
INNER JOIN nota AS n
ON a.id_aluno = n.id_aluno
INNER JOIN disciplina AS d
ON n.id_disciplina = d.id_disciplina
WHERE a.nome LIKE 'A%'
OR a.nome LIKE 'D%';

-- 19 - Liste os alunos de Administração ou Logística cujo nome contém a letra "a" e cuja nota seja maior ou igual a 7.
SELECT a.nome, c.nome_curso, n.nota
FROM aluno AS a
INNER JOIN curso AS c
ON a.id_curso = c.id_curso
INNER JOIN nota AS n
ON a.id_aluno = n.id_aluno
WHERE (c.nome_curso = 'Administração'
OR c.nome_curso = 'Logística')
AND a.nome LIKE '%a%'
AND n.nota >= 7;

-- 20 - Liste o nome, curso, disciplina e nota dos alunos cujo nome não começa com "A", cuja disciplina contenha a letra "a" e cuja nota seja maior que 7.
SELECT a.nome, c.nome_curso, d.nome_disciplina, n.nota
FROM aluno AS a
INNER JOIN curso AS c
ON a.id_curso = c.id_curso
INNER JOIN nota AS n
ON a.id_aluno = n.id_aluno
INNER JOIN disciplina AS d
ON n.id_disciplina = d.id_disciplina
WHERE a.nome NOT LIKE 'A%'
AND d.nome_disciplina LIKE '%a%'
AND n.nota > 7;
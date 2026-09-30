Use tabelas;

CREATE TABLE filmes1 (
	ID_filme INT  PRIMARY KEY AUTO_INCREMENT,
    Nome_filme VARCHAR(100),
    Data_Lancamento DATE
);
    
   INSERT INTO filmes1 (Nome_filme, Data_Lancamento)
	VALUE
	('O Poderoso Chefão', '1972-03-24'),
	('Jurassic Park', '1993-06-11'),
	('Harry Potter e a Pedra Filosofal', '2001-11-16'),
	('O Senhor dos Anéis: O Retorno do Rei', '2003-12-17'),
	('Batman: O Cavaleiro das Trevas', '2008-07-18'),
	('A Origem', '2010-07-16'),
	('Os Vingadores', '2012-05-04'),
	('Coringa', '2019-10-04'),
	('Homem-Aranha: Sem Volta para Casa', '2021-12-17'),
	('Oppenheimer', '2023-07-21');
    
CREATE TABLE atores1 (
    ID_atores INT PRIMARY KEY AUTO_INCREMENT,
    Nome_ator VARCHAR (100),
    ID_filme INT,
    FOREIGN KEY (ID_filme) REFERENCES filmes1(ID_filme)
    );
    
INSERT INTO atores1 (Nome_ator, ID_filme)
VALUES
	('Marlon Brando', 1),
	('Sam Neill', 2),
	('Daniel Radcliffe', 3),
	('Elijah Wood', 4),
	('Christian Bale', 5),
	('Leonardo DiCaprio', 6),
	('Robert Downey Jr.', 7),
	('Joaquin Phoenix', 8),
	('Tom Holland', 9),
	('Cillian Murphy', 10);
    
    
SELECT * FROM atores1 
INNER JOIN filmes1
ON atores1.ID_filme = filmes1.ID_filme;
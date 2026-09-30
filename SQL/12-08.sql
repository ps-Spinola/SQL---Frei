Create database tabelas;
use tabelas;

Create table filme(
	id_filme int primary key auto_increment,
    Nm_filme varchar(100),
    Data_lancamento date
);

insert into filme(Nm_filme, Data_lancamento)
value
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
    
Select * from filme;

Create table Atores_filme(
	id_atores int primary key auto_increment,
    Nome_p varchar(100),
	id_filme int,
    foreign key (id_filme) references filme(id_filme) 
   
);

insert into Atores_filme(Nome_p, id_filme)
values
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

select * from Atores_filme;

 Select * from Atores_filme
    inner join filme
        ON  Atores_filme.id_filme = filme.id_filme;
        
        
        


Drop table filme;
Drop table Atores_filme;
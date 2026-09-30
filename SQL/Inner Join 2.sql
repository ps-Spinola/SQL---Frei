CREATE DATABASE cadastro;
USE cadastro;

CREATE TABLE pessoa (
	ID_pessoa INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR (100)
);

INSERT INTO pessoa (Nome)
VALUES
('Miguel'),
('Pedro'),
('Paulo'),
('Ryan'),
('Gustavo'),
('David'),
('João'),
('Ana'),
('Maria'),
('Arthur');

SELECT * FROM pessoa;

CREATE TABLE telefone (
	ID_telefone INT PRIMARY KEY AUTO_INCREMENT,
    Telefone VARCHAR (100),
    ID_pessoa INT,
    FOREIGN KEY (ID_pessoa) REFERENCES pessoa(ID_pessoa)
    );

INSERT INTO telefone (telefone, ID_pessoa)
VALUES
('(11) 90000-0001', 1),
('(21) 98888-1023', 2),
('(31) 97777-4521', 3),
('(41) 96666-7834', 4),
('(51) 95555-2198', 5),
('(61) 94444-6302', 6),
('(71) 93333-8471', 7),
('(81) 92222-5146', 8),
('(85) 91111-3907', 9),
('(91) 90000-7284', 10);

SELECT * FROM telefone;
drop table telefone;

SELECT * FROM telefone
INNER JOIN pessoa
ON pessoa.ID_pessoa = telefone.ID_pessoa;

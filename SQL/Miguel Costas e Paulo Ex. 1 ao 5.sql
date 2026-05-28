create database Date;
use Date;

create table Clientes(
ID int auto_increment primary key,
Nome varchar(100),
Email varchar(100),
Cidade varchar(100)
); 

insert into Clientes(Nome, Email, Cidade)
value
('Paulão', 'paulo0000@gmail.com', 'São Paulo'),
('Miguelito', 'miguelodoidao@gmail.com', 'Rio de Janeiro'),
('Tyrone', 'tayroneleu@gmail.com', 'Rio Grande do Sul');

select * from clientes;

update Clientes
set Cidade='São Paulo'
where ID=2;

Delete from Clientes 
where ID = 1;


create table Fornecedores(
	ID int auto_increment primary key,
    Nome varchar (100),
    Telefone varchar (100),
    Categoria varchar (100)

);

insert into Fornecedores (Nome, Telefone, Categoria)
value 
	('Suse Arantes', '(11) 94898-5952', 'Alimentos'),
    ('Amarico Fernando', '(11) 95115-3239', 'Brinquedos'),
    ('Viviane Don', '(11) 96454-3246', 'Água'),
    ('Givanildo Santos', '(11) 92546-5468', 'Ferramentas');
    
select * from fornecedores;


update Fornecedores
set Telefone = '(11) 95150-2369'
where ID=3;

delete from fornecedores
where Categoria='Alimentos';

set sql_safe_updates= 0;

create table Cursos(
	ID int auto_increment primary key,
    Nome varchar(100),
    Duração time(100),
    Professor varchar(100)
);

insert into Cursos(Nome, Duração, Professor)
value
	('Arte', '00:55:00', 'Robson Blade'),
	('Matemática', '00:55:00', 'Biluteeia'),
    ('Música', '00:55:00', 'Miguel'),
    ('Técnico Informática', '00:55:00', 'Pedrão');
    
select * from Cursos;

insert into Cursos(Nome, Duração, Professor)
value
	('História', '00:55:00', 'Joseph');
    
update Cursos
set Professor='Carlos Silva'
where id=4;

delete from Cursos
where id=2;

create table Compromissos(
	ID int auto_increment primary key,
    Descrição varchar(100),
    Data_ date,
    Local_ varchar(100)

);

drop table Compromissos;

insert into Compromissos(Descrição, Data_, Local_)
value
	('Vou à praça', '2026-07-20', 'Praça da Discórdia'),
    ('Comerei pão com açúcar', '2026-02-23', 'Pão de Açúcar'),
    ('Vou jogar na casa do Paulo', '2026-02-19', 'Casa do Paulo');

select * from Compromissos;

update Compromissos
set Local_='Sala 3'
where id=1;

delete from Compromissos
where id=2;

create table Animais(
	ID int auto_increment primary key,
    Nome varchar(100),
    Especie varchar(100),
    Dono varchar(100)

);

select * from Animais;

insert into Animais(Nome, Especie, Dono)
value
	('Bicudo', 'Maritaca', 'Paulo'),
    ('Nina', 'Dog-salsicha', 'Miguel'),
    ('Bola de fogo', 'Piriquito', 'Genildo'),
    ('Bola de neve', 'Piriquito', 'Kalinka');
    
update Animais 
set Dono = 'Maria'
where id=3;

update Animais 
set Especie = 'Gato'
where id=4;

delete from Animais
where Especie='Gato';
create database Livraria;
use Livraria;

create table Livraria(
	ID int auto_increment primary key,
     Título varchar (100),
     Autor varchar (50),
     Ano_publicação int,
     Preço decimal (10,2),
     Estoque int,
     Data_cadastro date
     );
     
     insert into Livraria(Título, Autor, Ano_publicação, Preço, Estoque, Data_cadastro)
     value
     ('Exaustos: Imaginando saídas para o cansaço diário', 'Lucas Freire', 2025, 55.12, 23, '2025-05-30'),
     ('O segredo da empregada', ' Freida McFadden', 2024, 39.99, 15, '2024-08-07'),
     ('O filho de mil homens', ' Valter Hugo Mãe', 2024, 45.67, 4, '2025-07-18'),
     ('Asas reluzentes: 1', ' Allison Saft', 2025, 42.84, 9, '2026-01-20'),
     ('Sociedade do cansaço', ' Byung-Chul Han', 2015, 28.00, 7, '2024-06-29');
     
select * from Livraria;

select Título, Autor, Ano_publicação from Livraria
where Ano_publicação > 2020;

select * from Livraria
where Estoque < 10
order by Preço desc;

select Título, Autor, Data_cadastro from Livraria  
where Data_cadastro >= '2025-01-01' and Data_cadastro <= '2025-12-31';

update Livraria
set Preço = 150.00
where ID = 5;

delete from Livraria
where id = 5;

delete from livraria
where Ano_publicação < 2010;

set sql_safe_updates = 0;


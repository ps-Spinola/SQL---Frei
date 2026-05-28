create database escola_db1;
use escola_db1;

create table alunos1(
	ID int auto_increment primary key,
    Nome varchar(100),
    Idade int,
    Curso varchar(100),
    Período varchar(100)
    );
    
    
    insert into alunos1 (Nome, Idade, Curso, Período)
    value
    ('Paulo Spínola Santos', 15, 'Informática', 'Tarde'),
    ('Miguel Costa da Silva Castro', 22, 'Informática', 'Tarde'),
    ('Pedro Miguel Lima Simões', 16, 'Informática', 'Tarde');
    
    

    select * from alunos1;
    
    insert into alunos1 (Nome, Idade, Curso, Período)
    value
		('Letícia Zeuli Valverde de Lima', 16, 'Inglês', 'Noite');
        
	select * from alunos1
    where Curso = 'informática';
   
   update alunos1
   set Período='Manhã'
   where id in (1, 2, 3);
   
   delete from alunos1
   where id in (4);
    
    delete from alunos1
    where id in (1, 2, 3, 5);
    
    update alunos1
    set idade=15
    where id = (2);
    
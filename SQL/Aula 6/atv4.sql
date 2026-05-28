create database clientes3;
use clientes3;

create table clientes(
	ID int auto_increment primary key,
    Nome varchar(100),
    Email varchar(100),
    Telefone varchar(100),
    Cidade varchar(100),
	Profissão varchar(100)
    );
    
    Insert into clientes(Nome, Email, Telefone, Cidade, Profissão)
    value
		('Ana Laura da Silva', 'ana.laura@hotmail.com', '11 95654-3500', 'Rio de Janeiro', 'Gerente de RH'),
        ('Bruno', 'bruno.silvac@gmail.com', '11 5064-9800', 'São Bernardo do Campo', 'Engenheiro'),
        ('Fabrício Alberto', 'fab123@yahoo.com.br', '11 95247-7632', 'São Paulo', 'Desenvolvedor'),
        ('Amanda Carlos', 'cara@outlook.com', '11 954262-5748', 'São Paulo', 'Desenvolvedor Júnior'),
        ('José Roberto', 'jrob@gmail.com', '21 91534-3200', 'Rio de Janeiro', 'Desenvolvedor Sênior'),
        ('Bruna Loyola', 'bruloy@hotmail.com', '11 5064-9800', 'Campinas', 'Assistente Administrativa'),
        ('Mohameda Juliana Silva', 'mjs456jjs@yahoo.com.br', '41 95123-7892', 'Paraná', 'Desenvolverdor Júnior'),
        ('Pietra Valentina', 'ppval@yahoo.com.br', '11 951252-5200', 'São Paulo', 'Assistente Administrativa');
        
        
    select * from clientes
    WHERE Nome like 'A%';
    
    select * from clientes
    where Nome like '%o';
    
    SELECT * FROM clientes
    WHERE Nome LIKE '%Silva%';
    
    select * from clientes
    where Email like '%@gmail%';
    
    SELECT * FROM clientes
    WHERE Email LIKE '%@hotmail.com';
    
    select * from clientes
    where cidade like 'S%';
    
    SELECT * FROM clientes
    WHERE Cidade LIKE 'Rio%';
    
    select * from clientes
    where Profissão like 'Eng%';
    
    SELECT * FROM clientes
	Where Nome like '____________';
    
    select * from clientes
    where Nome Like '_a%';
    
    UPDATE clientes
    SET Profissão = REPLACE (Profissão, 'Desenvolvedor', 'Programador')
    WHERE Profissão like '%Desenvolvedor%';
    
    set sql_safe_updates=0;
    
    update clientes
    set Email = replace (Email, '@outlook.com', '@hotmail.com')
    where Email like '%@outlook.com';
    
    select * from clientes;
    
    UPDATE clientes
    SET Cidade = 'São Paulo - SP'
    WHERE Cidade LIKE 'São%';
    
    select Cidade from clientes
    where cidade = 'São Paulo';
    
    update clientes
    SET Telefone = REPLACE (Telefone, '21', '11')
    where Telefone like '21%';
    
    DELETE FROM clientes
    WHERE Email LIKE '%@yahoo%';
    
    delete from clientes
    where Nome like '%Carlos%';
    
    DELETE FROM clientes
    WHERE Profissão LIKE '%Sênior';
    
    select * from clientes
    where Telefone like '%00';
    
    SELECT * FROM clientes
    WHERE Nome LIKE '_____ %';
    
    SELECT * FROM clientes
    WHERE Email LIKE '%a@%';
CREATE TABLE Usuários (
	id int primary key auto_increment,
    nome varchar (100) not null,
    idade int,
    email varchar (100) unique
);

drop table Usuários;

insert into Usuários ( nome, idade, email)
value
	('Paulo', 15 , 'paulospinola24@gmail.com'),
    ('Miguel', 22 , 'miguelcostadasilvacastro@gmail.com'),
    ('Joana', 25, 'joanabraga@gmail.com'),
    ('Roberta', 16, 'robertasilva@yahoo.com.br'),
    ('Carlos', 18, 'carlosalemao@hotmail.com'),
    ('Dididigie', 24, 'didimoco@gmail.com'),
    ('Arlequinalda', 17, 'arleuqi@hotmail.com'),
    ('Alessandra', 26, 'alessandralele@gmail.com'),
    ('Bernardo', 15, 'bebe25lindo@yahoo.com.br');
    
    
select * from Usuários;

-- 🟢 Nível básico
-- 1.dicione uma coluna telefone na tabela clientes.
alter table Usuários
add column telefone varchar(50) not null;


-- 2.Adicione uma coluna cpf do tipo VARCHAR(14).
ALTER TABLE Usuários
ADD COLUMN CPF VARCHAR (14);


-- 3.Remova a coluna cpf.
alter table Usuários
drop column cpf;


-- 4.Modifique a coluna nome para permitir até 200 caracteres.
ALTER TABLE Usuários
MODIFY COLUMN nome VARCHAR(200);


-- 5.Renomeie a coluna email para email_principal.
ALTER TABLE Usuários
rename column email to email_principal;

 
-- 🟡 Nível intermediário
select * from Usuários;

-- 6.Adicione uma coluna status na tabela clientes com valor padrão 'ativo'.
ALTER TABLE Usuários
ADD COLUMN status VARCHAR (20) DEFAULT 'Ativo';

 
-- 7.Adicione uma coluna data_nascimento do tipo DATE.
ALTER TABLE Usuários
add column data_nascimento date;


-- 8.Adicione uma restrição NOT NULL na coluna nome.
ALTER TABLE Usuários
MODIFY COLUMN nome VARCHAR(100);


-- 9.Remova a chave estrangeira da tabela pedidos.
ALTER TABLE Usuários
drop column id;


-- 10.Adicione novamente a chave estrangeira entre pedidos.cliente_id e clientes.id.
ALTER TABLE Usuários
ADD COLUMN id INT PRIMARY KEY AUTO_INCREMENT;

-- 🔵 Nível intermediário/avançado
select * from Usuarios;

-- 11.Renomeie a tabela clientes para usuarios.
RENAME TABLE Usuários to usuarios;

 
-- 12.Altere o tipo da coluna valor da tabela pedidos para DECIMAL(12,2).
ALTER TABLE Usuarios
MODIFY COLUMN idade DECIMAL(12,2);
 


-- 13.Adicione uma coluna forma_pagamento na tabela pedidos após a coluna valor.
alter table pedidos
add column forma_pagamento varchar(100);


-- 14.Adicione uma chave única (UNIQUE) na coluna email_principal.
ALTER TABLE usuarios
MODIFY COLUMN email_principal VARCHAR(100) UNIQUE;

 

-- 15.Remova a chave primária da tabela clientes.
alter table usuarios
drop column id;
CREATE DATABASE SistemaEducacional; 
USE SistemaEducacional;

CREATE TABLE Loja_de_Brinquedos (
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR (100), 
classificacao_indicativa VARCHAR(3), 
estoque INT, 
preco DECIMAL(10,2)
);

INSERT INTO Loja_de_Brinquedos (nome, classificacao_indicativa, estoque, preco)
VALUE
('Carrinho de Controle Remoto', '8+', 45, 129.90),
('Boneca Articulada', '3+', 60, 89.99),
('Blocos de Montar 500pçs', '6+', 30, 159.50),
('Urso de Pelúcia Gigante', 'L', 15, 199.00),
('Jogo de Tabuleiro Estratégia', '12+', 20, 145.00),
('Kit de Pintura Infantil', '4+', 50, 42.00),
('Pista de Corrida Veloz', '5+', 25, 210.00),
('Quebra-cabeça 1000 peças', '10+', 40, 55.90),
('Dino Robotizado', '6+', 12, 280.00),
('Cozinha de Brinquedo', '3+', 8, 320.00),
('Bola de Futebol Profissional', 'L', 100, 75.00),
('Drone para Iniciantes', '14+', 10, 450.00),
('Baralho de Cartas Mágicas', '8+', 80, 25.00),
('Patins Ajustáveis', '6+', 18, 189.90),
('Instrumento Musical (Teclado)', '5+', 14, 135.00);


-- 1. Selecione a classificação indicativa do ID de número 7 utilizando IN
select * from Loja_de_Brinquedos
where id in (7);

-- 2. Faça a atualização do preço do ID 5 para R$40,00
update Loja_de_Brinquedos
set preco = 40.00
where id = 5; 

select * from Loja_de_Brinquedos;

-- 3. Selecione apenas o nome e o preço dos itens da tabela
select nome, preco from Loja_de_Brinquedos;

-- 4. Selecione os brinquedos com classificação apenas de +3
select * from Loja_de_Brinquedos
where classificacao_indicativa = '3+';

-- 5. Selecione brinquedos com preço maior que 20 reais e com classificação maior que +3
select * from Loja_de_Brinquedos
where preco > 20 and classificacao_indicativa > 3;

-- 6. Faça a atualização do estoque do ID 5
update Loja_de_Brinquedos
set estoque = 32
where id =5;

select * from Loja_de_Brinquedos;

-- 7. Selecione a coluna preço com valor entre 100 e 200 reais
select preco from Loja_de_Brinquedos
where preco between 100 and 200;

-- 8. Selecione os produtos da tabela por ordem de preço decrescente
select * from Loja_de_Brinquedos
order by preco desc;

-- 9. Selecione apenas os produtos que começam com a letra A
select * from Loja_de_Brinquedos
where nome like 'A%';

-- 10. Atualize a classificação indicativa do ID 10 para +12
update Loja_de_Brinquedos
set classificacao_indicativa = '12+'
where id = 10;

select * from Loja_de_Brinquedos;

-- 11. Selecione produtos quem tem o estoque maior que 25
SELECT * FROM Loja_de_Brinquedos
WHERE estoque > 25
ORDER BY estoque ASC;

-- 12. Selecione produtos que tem a categoria indicativa de +5 e +3
SELECT * FROM Loja_de_Brinquedos
WHERE classificacao_indicativa = '5+' OR classificacao_indicativa = '3+';

-- 13. Atualiza a tabela modificando o nome do item com ID 2 para Quebra-cabeça
UPDATE Loja_de_Brinquedos
SET nome = 'Quebra-cabeça'
WHERE id IN (2); 

-- 14. Mostre somente os itens com preço menor que R$ 100,00
SELECT * FROM Loja_de_Brinquedos
WHERE preco < 100
ORDER BY preco ASC;

-- 15. Mostre somente a coluna estoque dos produtos com o preço maior que R$ 150
SELECT estoque FROM Loja_de_Brinquedos
WHERE preco > 150;

-- 16. Mostre produtos que tenham a primeira letra sendo P
SELECT * FROM Loja_de_Brinquedos
WHERE nome LIKE 'p%';

-- 17. Mostre os produtos que tenham H no nome
SELECT * FROM Loja_de_Brinquedos
WHERE nome LIKE '%h%';

-- 18. Adicione uma linha com o produto sendo um carrinho Hot Wheels
INSERT INTO Loja_de_Brinquedos (nome, classificacao_indicativa, estoque, preco)
VALUE
('Carrinho Hot Wheels', 'L', 120, 50.00);

-- 19. Mostre a média dos preços dos produtos da classificação indicativa +5
SELECT AVG(preco) FROM Loja_de_Brinquedos AS média
WHERE classificacao_indicativa = '5+';

-- 20. Atualize a tabela alterando o preço do “Baralho de Cartas Mágicas” para R$ 75,00 e mostre o preço máximo dos produtos
SELECT * FROM Loja_de_Brinquedos;
UPDATE Loja_de_Brinquedos
SET preco = 75.00 
WHERE nome = 'Baralho de Cartas Mágicas';

SELECT MAX(preco) FROM Loja_de_Brinquedos;

 SET SQL_SAFE_UPDATES = 0;

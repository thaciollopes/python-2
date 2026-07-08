--Criando uma banco de dados 

CREATE DATABASE anafit;

--criando primeira tabela 
CREATE TABLE cliente(
    cpf BIGINT PRIMARY KEY,
    primeironome VARCHAR(50) NOT NULL,
    sobrenome VARCHAR(50) NOT NULL,
    datanasc DATE NOT NULL,
    peso DECIMAL(5,2),
    altura FLOAT,
    email VARCHAR(100) UNIQUE NOT NULL
);

--Inserir dados na tabela clientes

INSERT INTO cliente(
    cpf,
    primeironome,
    sobrenome,
    datanasc,
    peso,
    altura,
    email
) VALUES
(12345678901, 'Ana', 'Silva', '1995-04-15', 62.50, 1.65, 'Ana.silva@email.com'),
(23456789012, 'Bruno', 'Souza','1990-08-22', 78.30, 1.30, 'Bruno.souza@email.com');


--Lendo todos os dados da tabela do cliente
SELECT * FROM cliente

-- lendo dados de uma coluna email
SELECT email FROM cliente

--selecopmar um cliente por nome
SELECT * FROM cliente WHERE primeironome LIKE '%Ana%';


--SELECIONAR UMA COLUNA DE UM CADASTRO ESPECÍFICO
SELECT primeironome, peso  FROM cliente WHERE cpf = 12345678901 

--Uptade - alterando o peso de um cliente especifico
UPDATE cliente SET peso = 65.00
WHERE cpf = 12345678901

--Delete - excluindo um dado especifico da tabela 
DELETE FROM cliente
WHERE cpf= 12345678901;

--Deletando com esse uptade - e um possivel erro
UPDATE cliente
SET peso = 70.00;


delete FROM clientes
WHERE cpf = 23456789012;

--Deletando a tabela cliente 
DROP TABLE cliente

--deletando a tabela

DROP DATABASE anafit


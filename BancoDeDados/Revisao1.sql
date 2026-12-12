DROP  DATABASE IF EXISTS Clinica;
CREATE DATABASE IF NOT EXISTS Clinica;
USE Clinica;

CREATE TABLE cliente (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100)
);

CREATE TABLE servico (
    id_servico INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    descricao VARCHAR(100) NOT NULL,
    valor DECIMAL(10,2) NOT NULL
);

CREATE TABLE ordem_servico (
    id_ordem INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    id_cliente INT NOT NULL,
    id_servico INT NOT NULL,
    data_ordem DATE NOT NULL,
    FOREIGN KEY(id_cliente) REFERENCES cliente(id_cliente),
    FOREIGN KEY(id_servico) REFERENCES servico(id_servico)

);

INSERT INTO cliente(nome, telefone, email) VALUES ('Ana Clara','71985458789', 'clara@gmail.com');
INSERT INTO cliente(nome, telefone, email) VALUES ('Jose', '71945786325', 'jose@gmail.com');
INSERT INTO cliente(nome, telefone, email) VALUES ('Luis', '71985219634','luis@gmail.com');
INSERT INTO cliente(nome, telefone, email) VALUES ('Vivian', '71945687412', 'vivi@gmail.com');
INSERT INTO cliente(nome, telefone, email) VALUES ('Livia', '71952468971', 'livi@gmail.com');
INSERT INTO cliente(nome, telefone, email) VALUES ('Cliente Teste', '999999', 'cliente@gmail.com');

INSERT INTO servico(descricao, valor) VALUES ('Limpeza de pele', 120.00);
INSERT INTO servico(descricao, valor) VALUES ('Massagem relaxante', 150.00);
INSERT INTO servico(descricao, valor) VALUES ('Drenagem linfática', 100.00);
INSERT INTO servico(descricao, valor) VALUES ('Design de sobrancelhas', 80.00);


INSERT INTO ordem_servico(id_cliente, id_servico, data_ordem) VALUES (1, 3, '2026-12-13');
INSERT INTO ordem_servico(id_cliente, id_servico, data_ordem) VALUES (2, 3, '2026-12-25');
INSERT INTO ordem_servico(id_cliente, id_servico, data_ordem) VALUES (3, 2, '2026-12-14');
INSERT INTO ordem_servico(id_cliente, id_servico, data_ordem) VALUES (4, 4, '2026-12-12');
INSERT INTO ordem_servico(id_cliente, id_servico, data_ordem) VALUES (5, 4, '2026-12-14');



SELECT * FROM cliente;
SELECT * FROM servico;

SELECT nome, telefone FROM cliente;

SELECT * FROM cliente WHERE id_cliente = 3;

SELECT * FROM servico WHERE valor > 100;

SELECT * FROM ordem_servico;

UPDATE cliente SET telefone = '71985472545' WHERE id_cliente = 2;
SELECT * FROM cliente;

UPDATE cliente SET email = "vivian@hotmail.com" WHERE id_cliente = 4;
SELECT * FROM cliente;

DELETE FROM cliente WHERE id_cliente = 6;
SELECT * FROM cliente;

DELETE FROM servico WHERE id_servico = 1;
SELECT * FROM servico;
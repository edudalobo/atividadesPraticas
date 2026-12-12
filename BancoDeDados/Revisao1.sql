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

INSERT INTO cliente(nome, telefone, email) VALUES ("Ana Clara", "71985458789");
INSERT INTO cliente(nome, telefone, email) VALUES ("Jose", "71945786325");
INSERT INTO cliente(nome, telefone, email) VALUES ("Luis", "71985219634");
INSERT INTO cliente(nome, telefone, email) VALUES ("Vivian", "71945687412");
INSERT INTO cliente(nome, telefone, email) VALUES ("Livia", "71952468971");

INSERT INTO servico(descricao, valor) VALUES ("Limpeza de pele", 120.00);
INSERT INTO servico(descricao, valor) VALUES ("Massagem relaxante", 150.00);
INSERT INTO servico(descricao, valor) VALUES ("Drenagem linfática", 100.00);
INSERT INTO servico(descricao, valor) VALUES ("Design de sobrancelhas", 80.00);

INSERT INTO ordem_servico(id_cliente, id_servico, data_ordem) VALUES (1, 1, '2026-12-13');
INSERT INTO ordem_servico(id_cliente, id_servico, data_ordem) VALUES (2, 3, '2026-12-25');
INSERT INTO ordem_servico(id_cliente, id_servico, data_ordem) VALUES (3, 2, '2026-12-14');
INSERT INTO ordem_servico(id_cliente, id_servico, data_ordem) VALUES (4, 1, '2026-12-12');
INSERT INTO ordem_servico(id_cliente, id_servico, data_ordem) VALUES (5, 4, '2026-12-14');


SELECT * FROM cliente;
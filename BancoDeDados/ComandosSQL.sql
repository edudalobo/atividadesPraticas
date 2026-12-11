DROP DATABASE IF EXISTS Loja;
CREATE DATABASE IF NOT EXISTS Loja;
USE Loja;

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nome VARCHAR(100),
    email VARCHAR(100),
    cpf VARCHAR(14)
);

CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    data_pedido DATE,
    valor_total DECIMAL(10,2)
);

ALTER TABLE clientes
ADD tell VARCHAR(20);

-- DROP TABLE IF EXISTS pedidos;--

INSERT INTO clientes(nome, email, cpf, tell) VALUES ("Carlos","carlos@gmail.com","123456","4002-8922");
INSERT INTO clientes(nome, email, cpf, tell) VALUES ("Lara","laris@gmail.com","456789", "0800-1225");
INSERT INTO clientes(nome, email, cpf, tell) VALUES ("Rafaela","rafa@gmail.com","789123", "2157-5454");
INSERT INTO clientes(nome, email, cpf, tell) VALUES ("Felipe","felipe@gmail.com","101112", "1258-4758");
INSERT INTO clientes(nome, email, cpf, tell) VALUES ("Milena","mia@gmail.com","131415", "7989-4257");

INSERT INTO pedidos(id_cliente, data_pedido, valor_total) VALUES (1, '2026-05-12', 100.90);
INSERT INTO pedidos(id_cliente, data_pedido, valor_total) VALUES (2, '2026-05-15', 68.50);
INSERT INTO pedidos(id_cliente, data_pedido, valor_total) VALUES (3, '2026-05-12', 255.48);


DESCRIBE pedidos;
SELECT * FROM clientes;

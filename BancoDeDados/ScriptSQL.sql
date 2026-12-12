DROP DATABASE IF EXISTS db_oficina;
CREATE DATABASE IF NOT EXISTS db_oficina;
USE db_oficina;

-- Criando tabela cliente --
CREATE TABLE cliente (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nome VARCHAR(120) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
);

-- Criando tabela servico --
CREATE TABLE servico (
    id_servico INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    descricao VARCHAR(120) NOT NULL,
    valor_base DECIMAL(10,2) NOT NULL
);

-- Criando tabela ordem_servico --
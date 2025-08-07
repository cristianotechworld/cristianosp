CREATE DATABASE cristiano_tech_world;

USE cristiano_tech_world;

-- Tabela de Contato
CREATE TABLE contatos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100),
  email VARCHAR(100),
  mensagem TEXT,
  data_envio TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de Depoimentos
CREATE TABLE depoimentos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100),
  texto TEXT,
  data_post TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de Serviços
CREATE TABLE servicos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titulo VARCHAR(100),
  descricao TEXT
);

-- Tabela de Imagens
CREATE TABLE imagens (
  id INT AUTO_INCREMENT PRIMARY KEY,
  url_imagem VARCHAR(255),
  descricao VARCHAR(255)
);

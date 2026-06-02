-- -----------------------------------------------------
-- Schema DesenrasCar_Rental
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS DesenrasCar_Rental;
USE DesenrasCar_Rental;

-- -----------------------------------------------------
-- Table DesenrasCar_Rental.stand
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS stand (
  id_stand INT NOT NULL AUTO_INCREMENT,
  contacto VARCHAR(20) NOT NULL,
  rua VARCHAR(100) NOT NULL,
  codigo_postal VARCHAR(10) NOT NULL,
  cidade VARCHAR(50) NOT NULL,
  PRIMARY KEY (id_stand));

-- -----------------------------------------------------
-- Table DesenrasCar_Rental.veiculo
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS veiculo (
  id_veiculo INT NOT NULL AUTO_INCREMENT,
  marca VARCHAR(20) NOT NULL,
  modelo VARCHAR(50) NOT NULL,
  ano DATE NOT NULL,
  tipo VARCHAR(45) NOT NULL,
  disponibilidade ENUM("Disponivel", "Alugado", "Manutencao") NOT NULL,
  localizacao VARCHAR(50) NOT NULL,
  taxa_veiculo FLOAT(10,2) NOT NULL,
  stand_id_stand INT NOT NULL,
  PRIMARY KEY (id_veiculo),
    FOREIGN KEY (stand_id_stand)
    REFERENCES stand (id_stand)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

-- -----------------------------------------------------
-- Table DesenrasCar_Rental.funcionario
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS funcionario (
  id_funcionario INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(50) NOT NULL,
  contacto VARCHAR(20) NULL,
  cargo VARCHAR(20) NOT NULL,
  stand_id_stand INT NOT NULL,
  PRIMARY KEY (id_funcionario),
    FOREIGN KEY (stand_id_stand)
    REFERENCES stand (id_stand)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

-- -----------------------------------------------------
-- Table DesenrasCar_Rental.cliente
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS cliente (
  id_cliente INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(50) NOT NULL,
  contacto VARCHAR(20) NOT NULL,
  PRIMARY KEY (id_cliente));

-- -----------------------------------------------------
-- Table DesenrasCar_Rental.aluguer
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS aluguer (
  id_aluguer INT NOT NULL AUTO_INCREMENT,
  data_inicio DATETIME NOT NULL,
  data_fim DATETIME NOT NULL,
  funcionario_id_funcionario INT NOT NULL,
  veiculo_id_veiculo INT NOT NULL,
  stand_id_stand INT NULL,
  cliente_id_cliente INT NOT NULL,
  PRIMARY KEY (id_aluguer),
    FOREIGN KEY (funcionario_id_funcionario)
    REFERENCES funcionario (id_funcionario)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
    FOREIGN KEY (veiculo_id_veiculo)
    REFERENCES veiculo (id_veiculo)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
    FOREIGN KEY (stand_id_stand)
    REFERENCES stand (id_stand)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
    FOREIGN KEY (cliente_id_cliente)
    REFERENCES cliente (id_cliente)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

-- -----------------------------------------------------
-- Table DesenrasCar_Rental.pagamento
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS pagamento (
  id_pagamento INT NOT NULL AUTO_INCREMENT,
  estado ENUM("Pago", "Nao pago") NOT NULL,
  data_pagamento DATETIME NOT NULL,
  forma ENUM('Cartao', 'Transferencia bancaria', 'Paypal') NOT NULL,
  montante FLOAT(10,2) NOT NULL,
  cliente_id_cliente INT NOT NULL,
  aluguer_id_aluguer INT NOT NULL,
  PRIMARY KEY (id_pagamento),
    FOREIGN KEY (cliente_id_cliente)
    REFERENCES cliente (id_cliente)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
    FOREIGN KEY (aluguer_id_aluguer)
    REFERENCES aluguer (id_aluguer)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);
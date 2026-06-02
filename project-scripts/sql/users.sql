CREATE USER 'contabilista'@'localhost' IDENTIFIED BY 'contabilidade1234';
GRANT SELECT ON Pagamento TO 'contabilista'@'localhost';
GRANT SELECT ON Aluguer TO 'contabilista'@'localhost';
GRANT SELECT ON RelatorioPagamentos TO 'contabilista'@'localhost';
GRANT SELECT ON AlugueresPorCliente TO 'contabilista'@'localhost';
GRANT EXECUTE ON FUNCTION CalcularTotalReceitas TO 'contabilista'@'localhost';

CREATE USER 'rececionista'@'localhost' IDENTIFIED BY 'rececao1234';
GRANT SELECT, INSERT, UPDATE ON Aluguer TO 'rececionista'@'localhost';
GRANT SELECT, INSERT, UPDATE ON Cliente TO 'rececionista'@'localhost';
GRANT SELECT ON VeiculosDisponiveis TO 'rececionista'@'localhost';
GRANT EXECUTE ON PROCEDURE RegistarAluguer TO 'rececionista'@'localhost';

CREATE USER 'gestor_inv'@'localhost' IDENTIFIED BY 'inventario1234';
GRANT SELECT, INSERT, UPDATE ON Veiculo TO 'gestor_inv'@'localhost';
GRANT EXECUTE ON PROCEDURE AtualizarEstadoVeiculo TO 'gestor_inv'@'localhost';

CREATE USER 'admin'@'localhost' IDENTIFIED BY 'admin1234';
GRANT ALL PRIVILEGES ON DesenrasCar_Rental.* TO 'admin'@'localhost';



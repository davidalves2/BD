DELIMITER //
CREATE PROCEDURE RegistarAluguer(
    IN p_data_inicio DATETIME,
    IN p_data_fim DATETIME,
    IN p_funcionario_id INT,
    IN p_veiculo_id INT,
    IN p_cliente_id INT,
    IN p_stand_id INT
)
BEGIN
    DECLARE veiculo_disponivel VARCHAR(20);
    DECLARE cliente_existe INT;
    
    -- Verificar se o veículo está disponível
    SELECT disponibilidade INTO veiculo_disponivel 
    FROM Veiculo 
    WHERE id_veiculo = p_veiculo_id;
    
    IF veiculo_disponivel != 'Disponivel' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Veículo não está disponível para aluguer';
    END IF;
    
    -- Verificar se o cliente existe
    SELECT COUNT(*) INTO cliente_existe 
    FROM Cliente 
    WHERE id_cliente = p_cliente_id;
    
    IF cliente_existe = 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Cliente não encontrado';
    END IF;
    
    -- Inserir o aluguer
    INSERT INTO Aluguer (data_inicio, data_fim, funcionario_id_funcionario, 
                        veiculo_id_veiculo, cliente_id_cliente, stand_id_stand)
    VALUES (p_data_inicio, p_data_fim, p_funcionario_id, 
            p_veiculo_id, p_cliente_id, p_stand_id);
    
    -- Atualizar estado do veículo para 'Alugado'
    UPDATE Veiculo SET disponibilidade = 'Alugado' 
    WHERE id_veiculo = p_veiculo_id;
    
    SELECT LAST_INSERT_ID() AS novo_id_aluguer;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE AtualizarEstadoVeiculo(
    IN p_veiculo_id INT,
    IN p_novo_estado ENUM('Disponivel', 'Alugado', 'Manutencao')
)
BEGIN
    DECLARE veiculo_existe INT;
    
    -- Verificar se o veículo existe
    SELECT COUNT(*) INTO veiculo_existe 
    FROM Veiculo 
    WHERE id_veiculo = p_veiculo_id;
    
    IF veiculo_existe = 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Veículo não encontrado';
    END IF;
    
    -- Atualizar estado do veículo
    UPDATE Veiculo SET disponibilidade = p_novo_estado 
    WHERE id_veiculo = p_veiculo_id;
    
    SELECT CONCAT('Estado do veículo ', p_veiculo_id, ' atualizado para ', p_novo_estado) AS mensagem;
END //
DELIMITER ;
DELIMITER //
CREATE TRIGGER after_update_aluguer
AFTER UPDATE ON Aluguer
FOR EACH ROW
BEGIN
    -- Se a data_fim foi atualizada e é no passado, marcar veículo como disponível
    IF NEW.data_fim < NOW() AND (OLD.data_fim IS NULL OR OLD.data_fim >= NOW()) THEN
        UPDATE Veiculo SET disponibilidade = 'Disponivel' 
        WHERE id_veiculo = NEW.veiculo_id_veiculo;
    END IF;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER before_insert_aluguer
BEFORE INSERT ON Aluguer
FOR EACH ROW
BEGIN
    -- Verificar se data_inicio é anterior a data_fim
    IF NEW.data_inicio >= NEW.data_fim THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Data de início deve ser anterior à data de fim';
    END IF;
    
    -- Verificar se data_inicio é no futuro
    IF NEW.data_inicio < NOW() THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Data de início deve ser no futuro';
    END IF;
END //
DELIMITER ;
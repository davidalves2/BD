DELIMITER //
CREATE FUNCTION CalcularTotalReceitas(data_inicio DATE, data_fim DATE)  
RETURNS DECIMAL(10,2)  
NOT DETERMINISTIC
READS SQL DATA
BEGIN  
    DECLARE total DECIMAL(10,2);  

    IF data_inicio > data_fim THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Data de início não pode ser posterior à data de fim';
    END IF;

    SELECT SUM(montante) INTO total  
    FROM Pagamento  
    WHERE estado = 'Pago'  
    AND DATE(data_pagamento) BETWEEN data_inicio AND data_fim;  

    RETURN IFNULL(total, 0);  
END //
DELIMITER ;

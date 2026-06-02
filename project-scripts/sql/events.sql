DELIMITER //
CREATE EVENT verificar_alugueres_expirados
ON SCHEDULE EVERY 1 HOUR
STARTS CURRENT_TIMESTAMP
DO
BEGIN
    -- Atualizar veículos de aluguers que terminaram
    UPDATE Veiculo v
    JOIN Aluguer a ON v.id_veiculo = a.veiculo_id_veiculo
    SET v.disponibilidade = 'Disponivel'
    WHERE a.data_fim < NOW()
    AND v.disponibilidade = 'Alugado';
END //
DELIMITER ;

DELIMITER //
CREATE EVENT atualizarEstadoCarro
ON SCHEDULE EVERY 1 HOUR
STARTS CURRENT_TIMESTAMP
DO
BEGIN
    -- Atualizar veículos de aluguers expirados para "Disponivel"
    UPDATE Veiculo v
    JOIN Aluguer a ON v.id_veiculo = a.veiculo_id_veiculo
    SET 
        v.disponibilidade = 'Disponivel',
        v.stand_id_stand = CASE 
            WHEN a.stand_id_stand IS NOT NULL THEN a.stand_id_stand
            ELSE v.stand_id_stand
        END
    WHERE a.data_fim < NOW()
    AND v.disponibilidade = 'Alugado';
    
    -- Atualizar veículos de aluguers ativos para "Alugado"
    UPDATE Veiculo v
    JOIN Aluguer a ON v.id_veiculo = a.veiculo_id_veiculo
    SET 
        v.disponibilidade = 'Alugado',
        v.stand_id_stand = CASE 
            WHEN a.stand_id_stand IS NOT NULL THEN a.stand_id_stand
            ELSE v.stand_id_stand
        END
    WHERE a.data_fim >= NOW()
    AND a.data_inicio <= NOW()
    AND v.disponibilidade != 'Alugado';
END //
DELIMITER ;
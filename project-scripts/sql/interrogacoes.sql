USE DesenrasCar_Rental;

-- requisito 1

DELIMITER //
CREATE PROCEDURE n_alugueres_a_acontecer ()
BEGIN
    SELECT
        COUNT(*) AS total_alugueres_ativos
    FROM
        Aluguer a
    WHERE
        a.data_inicio < NOW() AND a.data_fim > NOW();
END //
DELIMITER ;

-- CALL n_alugueres_a_acontecer();

-- requisito 2

DELIMITER //
CREATE PROCEDURE lucro_aluguer (IN id_a_procurar INT)
BEGIN
	SELECT 
		a.id_aluguer,
		v.taxa_veiculo * DATEDIFF(a.data_fim, a.data_inicio) AS custo_total
	FROM 
		Aluguer a
	JOIN 
		Veiculo v ON a.id_veiculo = v.id_veiculo
	WHERE 
		a.id_aluguer = id_a_procurar;
END //
DELIMITER ;

-- CALL lucro_aluguer (2);

-- requisito 3

SELECT 
	v.stand_id_stand,
	SUM(v.taxa_veiculo * DATEDIFF(a.data_fim, a.data_inicio)) AS lucro_total
FROM 
	aluguer a
JOIN 
	veiculo v ON a.veiculo_id_veiculo = v.id_veiculo
WHERE 
	YEAR(a.data_inicio) = YEAR(CURDATE())
	AND YEAR(a.data_fim) = YEAR(CURDATE())

GROUP BY 
	v.stand_id_stand;
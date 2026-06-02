USE DesenrasCar_Rental;

INSERT INTO aluguer (
    id_aluguer, data_inicio, data_fim, funcionario_id_funcionario,
    veiculo_id_veiculo, stand_id_stand, cliente_id_cliente
) VALUES
(1, '2024-05-01 09:00:00', '2024-05-05 17:00:00', 2, 1, NULL, 1),
(2, '2024-05-10 10:30:00', '2024-05-15 18:00:00', 3, 3, NULL, 2),
(3, '2024-05-20 08:45:00', '2024-05-25 16:30:00', 4, 5, NULL, 3);
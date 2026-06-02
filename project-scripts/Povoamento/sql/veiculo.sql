USE DesenrasCar_Rental;

INSERT INTO veiculo (
    id_veiculo, marca, modelo, ano, tipo, disponibilidade, localizacao, taxa_veiculo, stand_id_stand
) VALUES
(1, 'Volkswagen', 'Golf', '2022-01-01', 'Compacto', 'Disponivel', 'Lisboa', 45.00, 1),
(2, 'BMW', 'Série 3', '2021-01-01', 'Sedan', 'Disponivel', 'Lisboa', 75.00, 1),
(3, 'Mercedes', 'Classe A', '2023-01-01', 'Compacto', 'Alugado', 'Porto', 65.00, 2),
(4, 'Audi', 'A4', '2020-01-01', 'Sedan', 'Manutencao', 'Porto', 70.00, 2),
(5, 'Fiat', '500', '2023-01-01', 'Citadino', 'Disponivel', 'Faro', 35.00, 3);
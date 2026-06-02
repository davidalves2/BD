USE DesenrasCar_Rental;

INSERT INTO pagamento (
    id_pagamento, estado, data_pagamento, forma,
    montante, cliente_id_cliente, aluguer_id_aluguer
) VALUES
(1, 'Pago', '2024-05-01 10:00:00', 'Cartao', 180.00, 1, 1),
(2, 'Nao pago', '2025-05-04 00:00:00', 'Transferencia bancaria', 260.00, 2, 2),
(3, 'Pago', '2024-05-20 15:30:00', 'Paypal', 140.00, 3, 3);

CREATE VIEW VeiculosDisponiveis AS
SELECT 
    v.id_veiculo, 
    v.marca, 
    v.modelo, 
    v.tipo, 
    v.taxa_veiculo,
    s.cidade AS localizacao
FROM 
    Veiculo v
JOIN 
    Stand s ON v.stand_id_stand = s.id_stand
WHERE 
    v.disponibilidade = 'Disponivel';
    
CREATE VIEW VeiculosManutencao AS
SELECT 
    v.id_veiculo,
    v.marca,
    v.modelo,
    v.ano,
    v.tipo,
    s.cidade AS localizacao,
    s.contacto AS contacto_stand
FROM 
    Veiculo v
JOIN 
    Stand s ON v.stand_id_stand = s.id_stand
WHERE 
    v.disponibilidade = 'Manutencao';
    
CREATE VIEW RelatorioPagamentos AS
SELECT 
    p.id_pagamento,
    p.estado,
    p.montante,
    p.forma,
    p.data_pagamento,
    c.nome AS cliente,
    a.id_aluguer,
    a.data_inicio,
    a.data_fim,
    v.marca,
    v.modelo
FROM 
    Pagamento p
JOIN
	Aluguer a ON p.aluguer_id_aluguer = a.id_aluguer
JOIN 
    Cliente c ON a.cliente_id_cliente = c.id_cliente
JOIN 
    Veiculo v ON a.veiculo_id_veiculo = v.id_veiculo;

CREATE VIEW AlugueresPorCliente AS
SELECT 
    c.id_cliente,
    c.nome,
    c.contacto,
    COUNT(a.id_aluguer) AS total_alugueres,
    SUM(DATEDIFF(a.data_fim, a.data_inicio)) AS total_dias,
    SUM(p.montante) AS total_gasto
FROM 
    Cliente c
LEFT JOIN 
    Aluguer a ON c.id_cliente = a.cliente_id_cliente
LEFT JOIN 
    Pagamento p ON p.aluguer_id_aluguer = a.id_aluguer
GROUP BY 
    c.id_cliente;
    
SELECT * 
FROM VeiculosManutencao

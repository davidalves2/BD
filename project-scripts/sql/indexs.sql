-- Criação de um índice para a coluna veiculo_id_veiculo na tabela Aluguer
CREATE INDEX idx_veiculo_Aluguer ON Aluguer(veiculo_id_veiculo);

-- Criação de um índice para a coluna cliente_id_cliente na tabela Aluguer
CREATE INDEX idx_cliente_Aluguer ON Aluguer(cliente_id_cliente);

-- Criação de um índice para a coluna aluguer_id_aluguer na tabela Pagamento
CREATE INDEX idx_aluguer_Pagamento ON Pagamento(aluguer_id_aluguer);

-- Criação de um índice para a coluna cliente_id_cliente na tabela Pagamento
CREATE INDEX idx_cliente_Pagamento ON Pagamento(cliente_id_cliente);
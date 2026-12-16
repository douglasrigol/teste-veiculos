-- TESTES PARA FUNCIONAR
INSERT INTO marcas (nome) VALUES ('Toyota');
INSERT INTO marcas (nome) VALUES ('Honda');
INSERT INTO veiculos (placa, modelo, ano, marca_codigo, tipo) VALUES ('ABC1D23', 'Corolla', 2020, 1, 'CARRO');
INSERT INTO veiculos (placa, modelo, ano, marca_codigo, tipo) VALUES ('AEK2E24', 'CG 160', 2020, 2, 'MOTO');
SELECT * FROM log_transacao;

-- TESTES QUE PRECISAM FALHAR
-- Placa repetida
INSERT INTO veiculos (placa, modelo, ano, marca_codigo, tipo) VALUES ('ABC1D23', 'Corolla', 2020, 1, 'CARRO');

-- Modelo nulo
INSERT INTO veiculos (placa, modelo, ano, marca_codigo, tipo) VALUES ('XYZ9K88', NULL, 2020, 1, 'CARRO');

-- Ano menor que 1950
INSERT INTO veiculos (placa, modelo, ano, marca_codigo, tipo) VALUES ('XYZ9K88', 'Corolla', 1900, 1, 'CARRO');

-- Ano maior que o atual
INSERT INTO veiculos (placa, modelo, ano, marca_codigo, tipo) VALUES ('XYZ9K88', 'Corolla', 2030, 1, 'CARRO');

-- Tipo que não existe 
INSERT INTO veiculos (placa, modelo, ano, marca_codigo, tipo) VALUES ('YXH8J99', 'Lancha', 2020, 1, 'BARCO');

-- Tipo Nulo 
INSERT INTO veiculos (placa, modelo, ano, marca_codigo, tipo) VALUES ('TZO4H54', 'Lancha', 2020, 1, NULL);

-- Marca inexistente
INSERT INTO veiculos (placa, modelo, ano, marca_codigo, tipo) VALUES ('XYZ9K88', 'Corolla', 2020, 99, 'CARRO');

-- Marca duplicada
INSERT INTO marcas (nome) VALUES ('Toyota');

-- Nome da marca nulo
INSERT INTO marcas (nome) VALUES (NULL);

-- Excluir marca com veículo vinculado
DELETE FROM marcas WHERE codigo = 1;

-- UPDATE E DELETE
UPDATE veiculos SET modelo = 'Corolla X' WHERE placa = 'ABC1D23';
DELETE FROM veiculos WHERE placa = 'ABC1D23';
SELECT * FROM log_transacao;
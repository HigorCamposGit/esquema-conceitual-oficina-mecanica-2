USE oficina_mecanica;

-- 1. Clientes (PF e PJ)
INSERT INTO clientes (tipo_cliente, nome_razao_social, documento, telefone, email, endereco) VALUES
('PF', 'Carlos Eduardo Almeida', '123.456.789-01', '(41) 99811-2233', 'carlos.almeida@email.com', 'Rua XV de Novembro, 410 - Centro'),
('PF', 'Mariana Souza Lima', '234.567.890-12', '(41) 99722-3344', 'mariana.lima@email.com', 'Av. Republica Argentina, 1250 - Agua Verde'),
('PJ', 'TransCuritiba Logistica LTDA', '12.345.678/0001-90', '(41) 3322-4455', 'frota@transcuritiba.com.br', 'Rua das Carmelitas, 890 - Boqueirao'),
('PF', 'Rafael Henrique Costa', '345.678.901-23', '(41) 99633-4455', 'rafael.costa@email.com', 'Rua Mateus Leme, 1500 - Centro Civico'),
('PJ', 'Padaria Pao Quente EIRELI', '23.456.789/0001-11', '(41) 3244-5566', 'contato@paoquente.com.br', 'Rua Jose Loureiro, 320 - Centro');

-- 2. Veiculos
INSERT INTO veiculos (id_cliente, placa, marca, modelo, ano_fabricacao, cor) VALUES
(1, 'ABC1D23', 'Toyota', 'Corolla XEi 2.0', 2021, 'Prata'),
(2, 'DEF4G56', 'Hyundai', 'HB20 Vision', 2022, 'Branco'),
(3, 'GHI7J89', 'Volkswagen', 'Delivery 11.180', 2020, 'Branco'),
(3, 'JKL0M12', 'Mercedes-Benz', 'Accelo 1016', 2019, 'Azul'),
(4, 'MNO3P45', 'Honda', 'Civic Touring', 2020, 'Preto'),
(5, 'PQR6S78', 'Fiat', 'Fiorino Endurance', 2023, 'Branco');

-- 3. Equipes de mecanicos
INSERT INTO equipes (nome_equipe, especialidade_principal) VALUES
('Equipe Alfa', 'Motor e Injecao Eletronica'),
('Equipe Beta', 'Suspensao, Freios e Direcao'),
('Equipe Gama', 'Eletrica e Ar-Condicionado');

-- 4. Mecanicos
INSERT INTO mecanicos (id_equipe, nome, codigo_matricula, especialidade, endereco) VALUES
(1, 'Paulo Roberto Silva', 'MEC-001', 'Motor e Injecao', 'Rua Chile, 100 - Reboucas'),
(1, 'Lucas Fernando Dias', 'MEC-002', 'Diagnostico Eletronico', 'Rua Brigadeiro Franco, 510 - Centro'),
(2, 'Andre Luiz Martins', 'MEC-003', 'Freios e Suspensao', 'Av. Batel, 780 - Batel'),
(2, 'Diego Ramos Ferreira', 'MEC-004', 'Alinhamento e Direcao', 'Rua Brasilio Itibere, 920 - Agua Verde'),
(3, 'Thiago Augusto Nunes', 'MEC-005', 'Eletrica Automotiva', 'Rua Comendador Araujo, 610 - Centro');

-- 5. Catalogo de servicos (mao de obra)
INSERT INTO servicos (descricao_servico, valor_mao_obra) VALUES
('Revisao completa de motor e troca de fluidos', 380.00),
('Troca de pastilhas e discos de freio', 220.00),
('Alinhamento, balanceamento e revisao de suspensao', 190.00),
('Diagnostico de falha eletrica e alternador', 160.00),
('Limpeza e higienizacao do sistema de ar-condicionado', 150.00);

-- 6. Catalogo de pecas
INSERT INTO pecas (codigo_peca, nome_peca, preco_unitario, quantidade_estoque) VALUES
('PC-OLEO-5W30', 'Oleo Lubrificante Sintetico 5W30 (Litro)', 55.00, 120),
('PC-FILTRO-01', 'Filtro de Oleo e Filtro de Ar', 85.00, 80),
('PC-FREIO-DIANT', 'Jogo Pastilhas e Discos Dianteiros', 420.00, 35),
('PC-AMORT-01', 'Par de Amortecedores Dianteiros', 640.00, 20),
('PC-BATERIA-60', 'Bateria Automotiva 60Ah', 520.00, 25),
('PC-FILTRO-CAB', 'Filtro de Cabine (Ar-Condicionado)', 65.00, 60);

-- 7. Ordens de servico
INSERT INTO ordens_servico (numero_os, id_veiculo, id_equipe, data_emissao, data_conclusao, status_os, autorizado_cliente, valor_adicional, observacoes) VALUES
('OS-2026-0001', 1, 1, '2026-10-05 08:30:00', '2026-10-05 16:40:00', 'Concluida', TRUE, 30.00, 'Revisao preventiva e troca de oleo'),
('OS-2026-0002', 2, 2, '2026-10-10 09:15:00', '2026-10-10 14:20:00', 'Concluida', TRUE, 0.00, 'Barulho ao frear e trepidacao leve'),
('OS-2026-0003', 3, 2, '2026-10-15 07:50:00', '2026-10-16 17:00:00', 'Concluida', TRUE, 80.00, 'Manutencao de frota - suspensao e freios'),
('OS-2026-0004', 4, 1, '2026-10-20 10:00:00', NULL, 'Em Execucao', TRUE, 0.00, 'Perda de potencia em subida'),
('OS-2026-0005', 5, 3, '2026-10-25 14:10:00', '2026-10-25 18:00:00', 'Concluida', TRUE, 0.00, 'Bateria fraca e limpeza do ar'),
('OS-2026-0006', 6, 3, '2026-11-02 11:00:00', NULL, 'Aguardando Autorizacao', FALSE, 0.00, 'Orcamento enviado para aprovacao da empresa');

-- 8. Servicos por OS
INSERT INTO os_servicos (id_os, id_servico, quantidade_horas, valor_unitario_cobrado) VALUES
(1, 1, 2.00, 380.00),
(2, 2, 1.50, 220.00),
(2, 3, 1.50, 190.00),
(3, 2, 3.00, 220.00),
(3, 3, 2.50, 190.00),
(4, 1, 2.50, 380.00),
(5, 4, 1.00, 160.00),
(5, 5, 1.00, 150.00),
(6, 4, 1.50, 160.00);

-- 9. Pecas por OS
INSERT INTO os_pecas (id_os, id_peca, quantidade_peca, preco_unitario_cobrado) VALUES
(1, 1, 4, 55.00),
(1, 2, 1, 85.00),
(2, 3, 1, 420.00),
(3, 3, 2, 420.00),
(3, 4, 1, 640.00),
(4, 1, 5, 55.00),
(4, 2, 1, 85.00),
(5, 5, 1, 520.00),
(5, 6, 1, 65.00);

-- 10. Pagamentos das OS
INSERT INTO pagamentos_os (id_os, forma_pagamento, valor_pago, data_pagamento) VALUES
(1, 'PIX', 715.00, '2026-10-05 16:45:00'),
(2, 'Cartao Credito', 1035.00, '2026-10-10 14:25:00'),
(3, 'Boleto', 1855.00, '2026-10-16 17:10:00'),
(5, 'Cartao Debito', 500.00, '2026-10-25 18:05:00'),
(5, 'PIX', 395.00, '2026-10-25 18:06:00');
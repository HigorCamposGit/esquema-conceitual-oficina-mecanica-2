DROP DATABASE IF EXISTS oficina_mecanica;
CREATE DATABASE oficina_mecanica
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE oficina_mecanica;

-- 1. Clientes
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    tipo_cliente ENUM('PF', 'PJ') NOT NULL,
    nome_razao_social VARCHAR(120) NOT NULL,
    documento VARCHAR(18) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(120),
    endereco VARCHAR(200) NOT NULL,
    CONSTRAINT uq_clientes_documento UNIQUE (documento)
) ENGINE=InnoDB;

-- 2. Veiculos
CREATE TABLE veiculos (
    id_veiculo INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    placa VARCHAR(10) NOT NULL,
    marca VARCHAR(60) NOT NULL,
    modelo VARCHAR(60) NOT NULL,
    ano_fabricacao SMALLINT NOT NULL,
    cor VARCHAR(30),
    CONSTRAINT uq_veiculos_placa UNIQUE (placa),
    CONSTRAINT chk_veiculos_ano CHECK (ano_fabricacao BETWEEN 1950 AND 2030),
    CONSTRAINT fk_veiculos_cliente FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 3. Equipes de mecanicos
CREATE TABLE equipes (
    id_equipe INT AUTO_INCREMENT PRIMARY KEY,
    nome_equipe VARCHAR(80) NOT NULL,
    especialidade_principal VARCHAR(80) NOT NULL,
    CONSTRAINT uq_equipes_nome UNIQUE (nome_equipe)
) ENGINE=InnoDB;

-- 4. Mecanicos
CREATE TABLE mecanicos (
    id_mecanico INT AUTO_INCREMENT PRIMARY KEY,
    id_equipe INT NOT NULL,
    nome VARCHAR(120) NOT NULL,
    codigo_matricula VARCHAR(20) NOT NULL,
    especialidade VARCHAR(80) NOT NULL,
    endereco VARCHAR(200) NOT NULL,
    CONSTRAINT uq_mecanicos_matricula UNIQUE (codigo_matricula),
    CONSTRAINT fk_mecanicos_equipe FOREIGN KEY (id_equipe)
        REFERENCES equipes(id_equipe)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 5. Catalogo de servicos (mao de obra)
CREATE TABLE servicos (
    id_servico INT AUTO_INCREMENT PRIMARY KEY,
    descricao_servico VARCHAR(120) NOT NULL,
    valor_mao_obra DECIMAL(10,2) NOT NULL,
    CONSTRAINT uq_servicos_descricao UNIQUE (descricao_servico),
    CONSTRAINT chk_servicos_valor CHECK (valor_mao_obra >= 0)
) ENGINE=InnoDB;

-- 6. Catalogo de pecas
CREATE TABLE pecas (
    id_peca INT AUTO_INCREMENT PRIMARY KEY,
    codigo_peca VARCHAR(30) NOT NULL,
    nome_peca VARCHAR(120) NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    quantidade_estoque INT NOT NULL DEFAULT 0,
    CONSTRAINT uq_pecas_codigo UNIQUE (codigo_peca),
    CONSTRAINT chk_pecas_preco CHECK (preco_unitario >= 0),
    CONSTRAINT chk_pecas_estoque CHECK (quantidade_estoque >= 0)
) ENGINE=InnoDB;

-- 7. Ordens de servico (OS)
CREATE TABLE ordens_servico (
    id_os INT AUTO_INCREMENT PRIMARY KEY,
    numero_os VARCHAR(20) NOT NULL,
    id_veiculo INT NOT NULL,
    id_equipe INT NOT NULL,
    data_emissao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_conclusao DATETIME NULL,
    status_os ENUM('Em Avaliacao', 'Aguardando Autorizacao', 'Em Execucao', 'Concluida', 'Cancelada')
        NOT NULL DEFAULT 'Em Avaliacao',
    autorizado_cliente BOOLEAN NOT NULL DEFAULT FALSE,
    valor_adicional DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    observacoes VARCHAR(255),
    CONSTRAINT uq_os_numero UNIQUE (numero_os),
    CONSTRAINT chk_os_valor_adicional CHECK (valor_adicional >= 0),
    CONSTRAINT chk_os_datas CHECK (data_conclusao IS NULL OR data_conclusao >= data_emissao),
    CONSTRAINT fk_os_veiculo FOREIGN KEY (id_veiculo)
        REFERENCES veiculos(id_veiculo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_os_equipe FOREIGN KEY (id_equipe)
        REFERENCES equipes(id_equipe)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 8. Servicos incluidos na OS (N:M entre ordens_servico e servicos)
CREATE TABLE os_servicos (
    id_os INT NOT NULL,
    id_servico INT NOT NULL,
    quantidade_horas DECIMAL(5,2) NOT NULL DEFAULT 1.00,
    valor_unitario_cobrado DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_os, id_servico),
    CONSTRAINT chk_os_servicos_horas CHECK (quantidade_horas > 0),
    CONSTRAINT chk_os_servicos_valor CHECK (valor_unitario_cobrado >= 0),
    CONSTRAINT fk_os_servicos_os FOREIGN KEY (id_os)
        REFERENCES ordens_servico(id_os)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_os_servicos_servico FOREIGN KEY (id_servico)
        REFERENCES servicos(id_servico)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 9. Pecas utilizadas na OS (N:M entre ordens_servico e pecas)
CREATE TABLE os_pecas (
    id_os INT NOT NULL,
    id_peca INT NOT NULL,
    quantidade_peca INT NOT NULL,
    preco_unitario_cobrado DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_os, id_peca),
    CONSTRAINT chk_os_pecas_qtd CHECK (quantidade_peca > 0),
    CONSTRAINT chk_os_pecas_preco CHECK (preco_unitario_cobrado >= 0),
    CONSTRAINT fk_os_pecas_os FOREIGN KEY (id_os)
        REFERENCES ordens_servico(id_os)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_os_pecas_peca FOREIGN KEY (id_peca)
        REFERENCES pecas(id_peca)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 10. Pagamentos da OS
CREATE TABLE pagamentos_os (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_os INT NOT NULL,
    forma_pagamento ENUM('PIX', 'Cartao Credito', 'Cartao Debito', 'Dinheiro', 'Boleto') NOT NULL,
    valor_pago DECIMAL(10,2) NOT NULL,
    data_pagamento DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_pagamentos_valor CHECK (valor_pago > 0),
    CONSTRAINT fk_pagamentos_os FOREIGN KEY (id_os)
        REFERENCES ordens_servico(id_os)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;
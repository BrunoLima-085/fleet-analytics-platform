-- =============================================
-- Fleet Analytics Platform
-- Schema: operacional
-- =============================================

CREATE SCHEMA IF NOT EXISTS operacional;

SET search_path TO operacional;

-- =============================================
-- Tabela: municípios
-- =============================================

CREATE TABLE operacional.municipios (
	id SERIAL PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	estado CHAR(2) NOT NULL
);

-- =============================================
-- Tabela: contratos
-- =============================================

CREATE TABLE operacional.contratos(
	id SERIAL PRIMARY KEY,
	municipio_id INT NOT NULL,
	data_inicio DATE NOT NULL,
	data_fim DATE NOT NULL,
	valor_mensal NUMERIC(10,2) NOT NULL,

	CONSTRAINT fk_contratos_municipios
		FOREIGN KEY(municipio_id)
		REFERENCES operacional.municipios(id),
		
	CONSTRAINT chk_datas_contrato
        CHECK (data_fim >= data_inicio),

	CONSTRAINT chk_valor_contrato
        CHECK (valor_mensal > 0)
);

-- =============================================
-- Tabela: veículos
-- =============================================

CREATE TABLE operacional.veiculos(
	id SERIAL PRIMARY KEY,
	placa VARCHAR(10) UNIQUE NOT NULL,
	modelo VARCHAR(100) NOT NULL,
	ano INT NOT NULL,
	status VARCHAR(30) NOT NULL
);

-- =============================================
-- Tabela: rotas
-- =============================================

CREATE TABLE operacional.rotas(
	id SERIAL PRIMARY KEY,
	municipio_id INT NOT NULL,
	descricao VARCHAR(200) NOT NULL,
	km_dia NUMERIC(10,2) NOT NULL,

	CONSTRAINT fk_rotas_municipios
		FOREIGN KEY(municipio_id)
		REFERENCES operacional.municipios(id),

	CONSTRAINT chk_km_dia
        CHECK (km_dia > 0)
);

-- =============================================
-- Tabela: manutenções
-- =============================================

CREATE TABLE operacional.manutencoes (
	id SERIAL PRIMARY KEY,
	veiculo_id INT NOT NULL,
	data_entrada DATE NOT NULL,
	data_saida DATE,
	tipo VARCHAR(100) NOT NULL,
	descricao VARCHAR(255),
	valor NUMERIC(10,2) NOT NULL,

	CONSTRAINT fk_manutencoes_veiculos
        FOREIGN KEY (veiculo_id)
        REFERENCES operacional.veiculos(id),

	CONSTRAINT chk_datas_manutencao
        CHECK (
            data_saida IS NULL
            OR
            data_saida >= data_entrada
        ),

	CONSTRAINT chk_valor_manutencao
        CHECK (valor > 0)
);

-- =============================================
-- Tabela: abastecimentos
-- =============================================

CREATE TABLE operacional.abastecimentos(
	id SERIAL PRIMARY KEY,
	veiculo_id INT NOT NULL,
	data_abastecimento DATE NOT NULL,
	km_hodometro INT NOT NULL,
	litros NUMERIC(10,2) NOT NULL,
	valor NUMERIC(10,2) NOT NULL,

	CONSTRAINT fk_abastecimentos_veiculos
        FOREIGN KEY (veiculo_id)
        REFERENCES operacional.veiculos(id),

	CONSTRAINT chk_litros
        CHECK (litros > 0),

	CONSTRAINT chk_valor_abastecimento
        CHECK (valor > 0)
);

-- =============================================
-- Tabela: motivos de indisponibilidade
-- =============================================

CREATE TABLE operacional.motivos_indisponibilidade (
	id SERIAL PRIMARY KEY,
	descricao VARCHAR(50) UNIQUE NOT NULL
);

-- =============================================
-- Tabela: indisponibilidades
-- =============================================

CREATE TABLE operacional.indisponibilidades (
	id SERIAL PRIMARY KEY,
	veiculo_id INT NOT NULL,
	motivo_id INT NOT NULL,
	data_inicio DATE NOT NULL,
	data_fim DATE,
	observacao VARCHAR(255),

	CONSTRAINT fk_indisp_veiculo
        FOREIGN KEY (veiculo_id)
        REFERENCES operacional.veiculos(id),

	CONSTRAINT fk_indisp_motivo
        FOREIGN KEY (motivo_id)
        REFERENCES operacional.motivos_indisponibilidade(id),

	CONSTRAINT chk_datas_indisponibilidade
        CHECK (
            data_fim IS NULL
            OR
            data_fim >= data_inicio
        )
);

SET search_path TO operacional;

-- =============================================
-- Dados: municípios
-- =============================================

INSERT INTO operacional.municipios
(nome, estado)
VALUES
('Fortaleza','CE'),
('Sobral','CE'),
('Maracanaú','CE'),
('Caucaia','CE'),
('Juazeiro do Norte','CE'),
('Crato','CE'),
('Quixadá','CE'),
('Iguatu','CE');

-- =============================================
-- Dados: contratos
-- =============================================


INSERT INTO operacional.contratos
(
    municipio_id,
    data_inicio,
    data_fim,
    valor_mensal
)
VALUES
(1,'2025-01-01','2027-12-31',180000),
(2,'2025-01-01','2027-12-31',120000),
(3,'2025-01-01','2027-12-31',95000),
(4,'2025-01-01','2027-12-31',85000),
(5,'2025-01-01','2027-12-31',130000),
(6,'2025-01-01','2027-12-31',90000),
(7,'2025-01-01','2027-12-31',110000),
(8,'2025-01-01','2027-12-31',80000);

-- =============================================
-- Dados: rotas
-- =============================================

INSERT INTO operacional.rotas
(
    municipio_id,
    descricao,
    km_dia
)
VALUES
(1,'Rota Centro',120),
(2,'Rota Serra',180),
(3,'Rota Industrial',130),
(4,'Rota Rural',220),
(5,'Rota Norte',170),
(6,'Rota Sul',160),
(7,'Rota Universitária',140),
(8,'Rota Escolar Distrital',200);

-- =============================================
-- Dados: motivos de indisponibilidade
-- =============================================

INSERT INTO operacional.motivos_indisponibilidade
(descricao)
VALUES
('MANUTENCAO'),
('SEM CONTRATO'),
('AGUARDANDO PECA'),
('SINISTRO'),
('RESERVA TECNICA'),
('FALTA DE MOTORISTA');

-- =============================================
-- Dados: veículos (script geração dos dados) 
-- =============================================

INSERT INTO operacional.veiculos
(
    placa,
    modelo,
    ano,
    status
)

SELECT

    CONCAT(
		CHR(65 + ((n*3) % 26)),
        CHR(65 + ((n*5) % 26)),
        CHR(65 + ((n*7) % 26)),

        (n % 10),

        CHR(65 + ((n*11) % 26)),

        LPAD((n % 100)::TEXT,2,'0')

    ) AS placa,

    CASE
		WHEN n <= 70 THEN 'Mercedes OF1721'

        WHEN n <= 130 THEN 'Volksbus 15190'

        WHEN n <= 160 THEN 'Marcopolo Torino'

        ELSE 'Iveco Bus 170S28'

    END AS modelo,

    2018 + (n % 8) AS ano,

    CASE
		WHEN n <= 150 THEN 'ATIVO'

        WHEN n <= 160 THEN 'OFICINA'

        ELSE 'PARADO'

    END AS status

FROM generate_series(1,169) n;

-- ================================================
-- Dados: abastecimentos (script geração dos dados) 
-- ================================================

INSERT INTO operacional.abastecimentos
(
    veiculo_id,
    data_abastecimento,
    km_hodometro,
    litros,
    valor
)
SELECT
    v.veiculo_id,
    v.data_abastecimento,
    v.km_base + (row_number() OVER (PARTITION BY v.veiculo_id ORDER BY v.data_abastecimento) * (50 + floor(random() * 80)))::int AS km_hodometro,
    (40 + random() * 260)::numeric(10,2) AS litros,
    ((40 + random() * 260) * (5.20 + random() * 2.00))::numeric(10,2) AS valor
FROM (
    SELECT
        gs AS veiculo_id,
        (DATE '2025-01-01' + (random() * 530)::int) AS data_abastecimento,
        (50000 + (random() * 50000)::int) AS km_base
    FROM generate_series(1,169) gs
) v
CROSS JOIN generate_series(1,3) g
LIMIT 500;
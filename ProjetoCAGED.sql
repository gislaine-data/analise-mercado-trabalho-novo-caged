
-- ============================================================
-- PROJETO: NOVO CAGED - ANALISE DO MERCADO DE TRABALHO
-- FERRAMENTA: SQL SERVER
-- PERIODO: JANEIRO/2020 A DEZEMBRO/2025
-- REGISTROS: 72
-- ============================================================

USE Projeto_CAGED;
GO

-- ============================================================
-- 1. VERIFICACAO DA IMPORTACAO
-- ============================================================

-- 1.1. Listar as tabelas do banco

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';


-- 1.2. Visualizar os primeiros 10 registros

SELECT TOP 10 *
FROM dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)];


-- 1.3. Verificar periodo e quantidade de registros

SELECT
    MIN(Data) AS PrimeiraData,
    MAX(Data) AS UltimaData,
    COUNT(*) AS TotalLinhas
FROM dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)];


-- ============================================================
-- 2. TRATAMENTO E PREPARACAO DOS DADOS
-- ============================================================

-- 2.1. Conferir as datas originais

SELECT
    [Mês],
    [Data]
FROM dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)]
ORDER BY [Data];


-- 2.2. Testar a correcao das datas

SELECT
    [Mês],
    [Data] AS DataAtual,
    DATEFROMPARTS(
        TRY_CONVERT(INT, RIGHT([Mês], 4)),
        CASE LEFT([Mês], CHARINDEX('/', [Mês]) - 1)
            WHEN 'Janeiro' THEN 1
            WHEN 'Fevereiro' THEN 2
            WHEN 'Março' THEN 3
            WHEN 'Abril' THEN 4
            WHEN 'Maio' THEN 5
            WHEN 'Junho' THEN 6
            WHEN 'Julho' THEN 7
            WHEN 'Agosto' THEN 8
            WHEN 'Setembro' THEN 9
            WHEN 'Outubro' THEN 10
            WHEN 'Novembro' THEN 11
            WHEN 'Dezembro' THEN 12
        END,
        1
    ) AS DataCorrigida
FROM dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)];


-- 2.3. Corrigir definitivamente as datas

UPDATE dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)]
SET [Data] = DATEFROMPARTS(
    CAST(RIGHT([Mês], 4) AS INT),
    CASE LEFT([Mês], CHARINDEX('/', [Mês]) - 1)
        WHEN 'Janeiro' THEN 1
        WHEN 'Fevereiro' THEN 2
        WHEN 'Março' THEN 3
        WHEN 'Abril' THEN 4
        WHEN 'Maio' THEN 5
        WHEN 'Junho' THEN 6
        WHEN 'Julho' THEN 7
        WHEN 'Agosto' THEN 8
        WHEN 'Setembro' THEN 9
        WHEN 'Outubro' THEN 10
        WHEN 'Novembro' THEN 11
        WHEN 'Dezembro' THEN 12
    END,
    1
);


-- 2.4. Conferir os valores da coluna Saldos

SELECT TOP 15
    [Mês],
    [Admissões],
    [Desligamentos],
    [Saldos]
FROM dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)]
ORDER BY [Data];


-- 2.5. Testar a conversao de Saldos

SELECT
    [Saldos] AS SaldoOriginal,
    TRY_CONVERT(INT, REPLACE([Saldos], '.', '')) AS SaldoConvertido
FROM dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)];


-- 2.6. Remover os pontos dos saldos

UPDATE dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)]
SET [Saldos] = REPLACE([Saldos], '.', '');


-- 2.7. Alterar o tipo de dados de Saldos

ALTER TABLE dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)]
ALTER COLUMN [Saldos] INT NOT NULL;


-- ============================================================
-- 3. VERIFICACAO DA ESTRUTURA DA TABELA
-- ============================================================

-- 3.1. Consultar os tipos de dados das colunas

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = '3-tabelas_Dezembro de 2025 1(Dados_Tratados)';


-- ============================================================
-- 4. ANALISES EXPLORATORIAS COM SQL
-- ============================================================

-- 4.1. Analise geral da base

SELECT
    COUNT(*) AS Total_Registros,
    MIN(Data) AS Primeiro_Mes,
    MAX(Data) AS Ultimo_Mes,
    SUM(Admissões) AS Total_Admissoes,
    SUM(Desligamentos) AS Total_Desligamentos
FROM dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)];


-- 4.2. Analise anual do mercado de trabalho

SELECT
    YEAR(Data) AS Ano,
    SUM(Admissões) AS Total_Admissoes,
    SUM(Desligamentos) AS Total_Desligamentos,
    SUM(Saldos) AS Saldo_Anual,
    AVG(Estoque) AS Estoque_Medio
FROM dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)]
GROUP BY YEAR(Data)
ORDER BY Ano;


-- 4.3. Classificacao dos resultados anuais com CASE WHEN

SELECT
    YEAR(Data) AS Ano,
    SUM(Admissões) AS Total_Admissoes,
    SUM(Desligamentos) AS Total_Desligamentos,
    SUM(Saldos) AS Saldo_Anual,

    CASE
        WHEN SUM(Saldos) > 0 THEN 'Saldo Positivo'
        WHEN SUM(Saldos) < 0 THEN 'Saldo Negativo'
        ELSE 'Saldo Zerado'
    END AS Classificacao

FROM dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)]
GROUP BY YEAR(Data)
ORDER BY Ano;


-- ============================================================
-- 5. ANALISES MENSAIS
-- ============================================================

-- 5.1. Identificar os dez maiores saldos positivos

SELECT TOP 10
    [Mês],
    [Admissões],
    [Desligamentos],
    [Saldos]
FROM dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)]
ORDER BY [Saldos] DESC;


-- 5.2. Identificar os dez menores saldos

SELECT TOP 10
    [Mês],
    [Admissões],
    [Desligamentos],
    [Saldos]
FROM dbo.[3-tabelas_Dezembro de 2025 1(Dados_Tratados)]
ORDER BY [Saldos] ASC;


-- ============================================================
-- FIM DAS CONSULTAS
-- ============================================================

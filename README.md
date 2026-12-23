# Análise do Mercado de Trabalho Formal — Novo CAGED

## Sobre o projeto

Este projeto tem como objetivo analisar a evolução do mercado de trabalho formal brasileiro utilizando dados do Novo Cadastro Geral de Empregados e Desempregados (Novo CAGED).

A análise contempla informações sobre admissões, desligamentos, saldo de empregos e estoque de vínculos formais, considerando o período de janeiro de 2020 a dezembro de 2025.

O projeto foi desenvolvido como iniciativa prática de aprendizado e aplicação de conceitos de Análise de Dados e Business Intelligence.

## Objetivos

- Analisar a evolução do mercado de trabalho formal brasileiro.
- Comparar admissões e desligamentos ao longo dos anos.
- Identificar os meses com maiores e menores saldos de empregos.
- Acompanhar a evolução do estoque de empregos formais.
- Desenvolver indicadores e visualizações para facilitar a interpretação dos dados.

## Informações da base de dados

- **Fonte:** Novo CAGED — Ministério do Trabalho e Emprego.
- **Período analisado:** janeiro de 2020 a dezembro de 2025.
- **Quantidade de registros:** 72.
- **Granularidade:** mensal.
- **Abrangência:** Brasil.

## Ferramentas e tecnologias

- **SQL Server:** consultas, preparação, tratamento e análise dos dados.
- **Power BI:** desenvolvimento do dashboard interativo.
- **DAX:** criação de medidas e indicadores.
- **Power Query:** preparação dos dados para visualização.

## Etapas do projeto

### 1. Importação e verificação dos dados

- Importação da base CSV para o SQL Server.
- Verificação dos registros, período e estrutura da tabela.

### 2. Tratamento e preparação dos dados

- Correção da interpretação das datas.
- Remoção dos separadores de milhar na coluna de saldos.
- Conversão dos tipos de dados.
- Conferência da estrutura final da tabela.

### 3. Análise exploratória com SQL

- Análise geral da base.
- Comparação anual de admissões e desligamentos.
- Cálculo dos saldos anuais.
- Classificação dos resultados utilizando CASE WHEN.
- Identificação dos maiores e menores saldos mensais.

### 4. Desenvolvimento do dashboard no Power BI

Foi desenvolvido um dashboard interativo para acompanhar os principais indicadores do mercado de trabalho formal.

O painel apresenta:

- Total de admissões.
- Total de desligamentos.
- Estoque atual de empregos.
- Saldo acumulado.
- Variação média.
- Comparação anual entre admissões e desligamentos.
- Evolução mensal do saldo de empregos.
- Evolução do estoque de empregos formais.
- Meses com maiores saldos positivos.

Também foi implementado um filtro por ano, permitindo explorar os indicadores e visualizar diferentes períodos da série histórica.

## Dashboard

![Dashboard do Novo CAGED](dashboard-caged.png)

## Principais conceitos SQL aplicados

SELECT, FROM, TOP, ORDER BY, COUNT, SUM, AVG, MIN, MAX, GROUP BY, CASE WHEN, YEAR, UPDATE, ALTER TABLE, REPLACE, TRY_CONVERT, DATEFROMPARTS e INFORMATION_SCHEMA.

## Resultados e aprendizados

O desenvolvimento do projeto permitiu praticar consultas SQL, tratamento de dados, conversão de tipos, agregações e análises temporais.

A construção do dashboard também possibilitou aplicar conceitos de Power BI e DAX na criação de indicadores e visualizações interativas, transformando os dados em informações que facilitam a compreensão da evolução do mercado de trabalho formal.

## Fonte dos dados

Novo Cadastro Geral de Empregados e Desempregados (Novo CAGED) — Ministério do Trabalho e Emprego.

## Observação

Projeto independente desenvolvido para fins de aprendizado, prática e composição de portfólio na área de Análise de Dados e Business Intelligence.
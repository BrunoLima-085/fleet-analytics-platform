# 🚛 Fleet Analytics Platform

## 📊 Visão Geral do Projeto

O **Fleet Analytics Platform** é um estudo de caso de análise de dados aplicado à gestão de frotas.

O projeto simula uma operação real de transporte com o objetivo de desenvolver habilidades práticas em:

- SQL (PostgreSQL)
- Modelagem relacional de dados
- Criação de massa de dados realista
- Análise de indicadores operacionais
- Preparação para dashboards em Power BI

---

## 🎯 Objetivo

Transformar dados operacionais de uma frota simulada em insights analíticos, permitindo análises como:

- Custo operacional
- Consumo de combustível
- Disponibilidade da frota
- Eficiência por veículo e município
- Indicadores de manutenção

---

## 🧱 Estrutura do Projeto

SQL/
├── 01_schema.sql
├── 02_seed_data.sql


### 📌 01_schema.sql
Contém:
- Criação do schema `operacional`
- Criação das tabelas principais
- Relacionamentos e constraints

### 📌 02_seed_data.sql
Contém:
- Inserção de dados base (municípios, contratos, rotas)
- Geração automática da frota (169 veículos simulados)
- Geração de abastecimentos simulados

---

## 🧠 Modelagem do Banco

O banco foi projetado com foco em análise de dados e simplicidade estrutural.

### Principais entidades:

- municípios
- contratos
- veículos
- rotas
- abastecimentos
- manutenções (em desenvolvimento)
- indisponibilidades (em desenvolvimento)

---

## ⚙️ Tecnologias Utilizadas

- PostgreSQL
- SQL avançado
- Função `generate_series()`
- Funções de janela (window functions)
- Modelagem relacional

---

## 🚛 Dados Gerados

### Frota
- 169 veículos simulados
- Distribuição por modelos e status operacionais

### Abastecimentos
- 500 registros gerados automaticamente
- Dados com variação de:
  - quilometragem
  - litros abastecidos
  - valor do combustível

---

## 📌 Status do Projeto

### ✔ Concluído até o momento:
- Modelagem do banco de dados
- Criação de schema
- Inserção de dados base
- Geração automática de frota
- Geração de abastecimentos

### 🔄 Em desenvolvimento:
- Manutenções
- Indisponibilidades
- Views analíticas

### ⏳ Futuro:
- KPIs operacionais
- Dashboards em Power BI
- Análise executiva da frota

---

## 📈 Próximos Passos

- Criação de tabelas de manutenção
- Cálculo de custo por veículo
- Análise de consumo médio por km
- Indicadores de disponibilidade da frota
- Construção de views analíticas para BI

---

## 🎯 Objetivo Final

Construir um portfólio sólido de análise de dados, simulando um ambiente real de operação de frota, com foco em:

- Tomada de decisão baseada em dados
- SQL aplicado a problemas reais
- Preparação para vagas de Analista de Dados

---

## 👨‍💻 Autor

Projeto desenvolvido por profissional em transição para área de Dados, com foco em:

- SQL
- Analytics
- Engenharia de dados leve
- Power BI